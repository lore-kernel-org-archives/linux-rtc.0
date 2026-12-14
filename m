Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236563;
	b=EHnWk9g21FFDJsHRQq6XIxg/lPIGKTWbESgxa1Syo6UeisewmKQA4KGldXV4/u+binAR
	 eVCXzWRytxq0bMBgwu72gt8zMD+D5sfbCKTif9ONbBEYf8xyz7T52Iy3hJtx/L5ulGKLs
	 guJ786HgPhDbNos196rd/plF03vyKIKMSWwxxhibfkzdO1yHZq3daR649mkH+ygKUmXck
	 13UxtL3gc6pJWU2C4Rt+BbKMPbW2wuZtD/pAJPFGEEg/CXnZF40UncqdKYj13WYqsUT8g
	 RW90nFNZrpcvH796qy0Z2/5k25ceXeWOu92sMqHz0S5x0NVHrMcW8bsof7HIC3Isjwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236563;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JvpoM0T1GvxVtr5Nh+spsOEyqo1BbAVVh4Zu2W+JSHg=;
	b=B2EftAsT9fhniTvMZVFyxha7taBXzXxI168tRHbLJrHRL7DR+sgjzDtvP+QE+jVNgdje
	 0GyRy+GHILpUSNQe+j458VZCpzHNpbWLu5iNKAEC3bSCQLCx+rNNlKvJ1XOS4zg5Tz+4V
	 3cvDRuIUgo+Qdiw+cymmDV0evLewWPk4CWXE6X4tIiC6Wc1HHrZ5nPWF9oCo3KQQ2g4eL
	 bwfFT1xaW0U1WovjZ5omKwkeqlahtI0p/Huccuxav9VqYUn++F26FKpmRIN6Bb0Yo4FDH
	 4coXjsa41hSfPhnf35+eld16g2Hh4ilOV8ksVIw5tKZbPH8NEX//C1eTA/nAWsRatmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=plXSI9sn;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC731606A68F;
	Mon, 14 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC731606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=plXSI9sn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236553; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=JvpoM0T1GvxVtr5Nh+spsOEyqo1BbAVVh4Zu2W+JSHg=;
	b=plXSI9snFh/6eBnPFEyKFGW2VdnAYN64ubzqaChkHXr4HXGeX06kkb4mcUt9YK4lE6KITdanqB0Fby9tIWclXHlgHJFU17qhLzll0RZrC/K+8HcKigHY6iE7DXUcgZrlDGKw8Ba7lfjHoXozU8/rwZIIeUUOC0Gz/8tQO9r4qaI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436798|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0475752-0.00378607-0.948639;FP=525582065189076135|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kNLK1I7_1797236553;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNLK1I7_1797236553 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:33 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rtc: rx8581: take the day of the week from the date
Date: Mon, 14 Dec 2026 16:22:33 +0800
Message-ID: <20261214082233.52729-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
References: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Liu Chao <liuc63@xiaopeng.com>

The day of the week is stored as a bit position:

    buf[RX8581_REG_DW] = (0x1 << tm->tm_wday);

The RTC core validates the seconds, minutes, hours, day, month and year of
a struct rtc_time, but not the day of the week, so the value that
userspace passes to RTC_SET_TIME reaches the shift unchanged and a day
above 31 shifts by more than the width of the operand.

The RTC core leaves tm_wday unchecked on purpose: userspace is not
required to populate it, and rx8581_rtc_read_time() returns -1 when the
day of the week register reads 0.  Refusing such a value breaks a tool
that reads the time and writes it back unchanged.

Take the day of the week from the validated date instead, as pl031 does,
whenever the value names no bit of the register.

Fixes: a7fa9851b6dd ("rtc: basic implementation of Epson RX-8581 I2C Real Time Clock")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/rtc/rtc-rx8581.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

Derive the day of the week from the date when tm_wday names no bit of
the register, instead of failing the call with EINVAL.  Rejecting the
value broke RTC_SET_TIME for callers that leave tm_wday unset and made a
read-modify-write fail when the weekday register reads 0.

Tested in QEMU with i2c-stub: RTC_SET_TIME with tm_wday of -1 and of 9 now succeeds and reads back 1 for 2026-12-14 (a Monday), and the time read with a cleared weekday register can be written straight back.  Compiled in an x86-64 allmodconfig build (zero warnings).

diff --git a/drivers/rtc/rtc-rx8581.c b/drivers/rtc/rtc-rx8581.c
index cf4dab94c..5facd2d1b 100644
--- a/drivers/rtc/rtc-rx8581.c
+++ b/drivers/rtc/rtc-rx8581.c
@@ -130,7 +130,7 @@ static int rx8581_rtc_read_time(struct device *dev, struct rtc_time *tm)
 static int rx8581_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	struct i2c_client *client = to_i2c_client(dev);
-	int err;
+	int err, wday;
 	unsigned char buf[7];
 	struct regmap *regmap = i2c_get_clientdata(client);
 
@@ -140,6 +140,21 @@ static int rx8581_rtc_set_time(struct device *dev, struct rtc_time *tm)
 		tm->tm_sec, tm->tm_min, tm->tm_hour,
 		tm->tm_mday, tm->tm_mon, tm->tm_year, tm->tm_wday);
 
+	/*
+	 * The RTC core does not check tm_wday: userspace is not required to
+	 * populate it, and rx8581_rtc_read_time() returns -1 when the day
+	 * of the week register reads 0.  Take the day of the week from the
+	 * validated date for any value that names no bit of the register,
+	 * as pl031 does, instead of rejecting the call.
+	 */
+	wday = tm->tm_wday;
+	if (wday < 0 || wday > 6) {
+		struct rtc_time calc_tm;
+
+		rtc_time64_to_tm(rtc_tm_to_time64(tm), &calc_tm);
+		wday = calc_tm.tm_wday;
+	}
+
 	/* hours, minutes and seconds */
 	buf[RX8581_REG_SC] = bin2bcd(tm->tm_sec);
 	buf[RX8581_REG_MN] = bin2bcd(tm->tm_min);
@@ -152,7 +167,7 @@ static int rx8581_rtc_set_time(struct device *dev, struct rtc_time *tm)
 
 	/* year and century */
 	buf[RX8581_REG_YR] = bin2bcd(tm->tm_year - 100);
-	buf[RX8581_REG_DW] = (0x1 << tm->tm_wday);
+	buf[RX8581_REG_DW] = (0x1 << wday);
 
 	/* Stop the clock */
 	err = regmap_update_bits(regmap, RX8581_REG_CTRL,
-- 
2.43.0

