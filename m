Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236561;
	b=cGZDQLfUG1+1Yr06Ti0evgUIYLkhIbwSRaoE0F3PxH7CFw5sILqWTnXzU+7lTYWUU/OR
	 OVAyeYG59prkZIEwWAMQO8XPHTdT6EgV1DK5wMSbXJI/GeGJuUCT2RCtV1RXhxH3DiMA8
	 ylD8617MH9sdDGohWIJ+pd8bYgVHUOIF6LZQSBrQ0i/atzzJtP7GuEInSEMvmO7yOXGGJ
	 jIa/WeX7fvabq3WaYw5bOoW5Bmt+3Ybgokgh9JayxL93LCx04qKA674iJc5giAWCtpNEw
	 3za39KjgWahCKx27KsifvqvBQj2g9RVqn80HasGwIJYS2G00E7kgYHkhNNEcfZpQy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236561;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yax80pz2mMrfTkhBtGh9kZesn0Nl21YLv/+6Src/OlE=;
	b=IHNvh5whW6vggahCHk7KWdt9Q7ReFqAoR0PHOYrywjZGStxKKKRL9QTQWcKX9+Fol1Qy
	 zD2Hm/333bZCvn3e8Jzv6MWW7FojUljbLvvgRZe223m6esKeDUzUOBieRnFQoTgYLdqgW
	 MB4nCCkjmXewY4H/2YHMTx6xOzm0drqtFrnfcj24qs/aI+yy7jo3jINhAHaDlDTXOJADT
	 4B0MXdsY0K6sQwNuGWpkwD+wIyLk7rLMpEfSbMnwsnldxRMSOpboH+P9+x+xVQwzoezU/
	 Cxx0a5TJARTEQw8l1F4P6vxi5TSQNiYcZ+rEXc1D/jtFV/b4V38x+Nuzsds5BE0982Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qn8geVxX;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF23C606A6A7;
	Mon, 14 Dec 2026 08:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF23C606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qn8geVxX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236553; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Yax80pz2mMrfTkhBtGh9kZesn0Nl21YLv/+6Src/OlE=;
	b=qn8geVxXfIk0W5OYip0zfRJc6H6WpKQ1nNqLtTqhUrg38xtu0h8ivw94859yiu0FYvn0flRfhbIFGHMmZzgjOyj+hY5LhzTR5uTg4Ivl2rQIAy+ZUm3TdvopN9MXsCZXXAm0ImzjO4WoHn5SWaRFpCJz+t7rUWdFMrumvZ4PsYo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07445618|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.0370996-0.00246958-0.960431;FP=1102102320236739751|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kNO.av0_1797236552;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNO.av0_1797236552 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:32 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] rtc: ds1307: take the day of the week from the date for rx8130
Date: Mon, 14 Dec 2026 16:22:32 +0800
Message-ID: <20261214082232.52708-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
References: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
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

The rx8130 stores the day of the week as a bit position rather than as
a BCD value:

        /* rx8130 is bit position, not BCD */
        if (ds1307->type == rx_8130)
                regs[DS1307_REG_WDAY] = 1 << t->tm_wday;

rtc_valid_tm() does not check tm_wday, so the value that userspace
passes through RTC_SET_TIME reaches the shift unchanged.  The shift is
performed on the int constant 1, so a negative value, or one of 32 or
more, shifts by at least the width of the operand, which is undefined
behaviour.

The RTC core leaves tm_wday unchecked on purpose: userspace is not
required to populate it, and ds1307_get_time() itself returns -1 when
the weekday register of an rx8130 reads 0.  Refusing such a value breaks
a tool that reads the time and writes it back unchanged.

Take the day of the week from the validated date instead, as pl031 does,
whenever the value names no bit of the register.  The other chips take
the day of the week as a BCD value and are not affected.

Fixes: 204756f01672 ("rtc: ds1307: Fix wday settings for rx8130")
Cc: stable@vger.kernel.org
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/rtc/rtc-ds1307.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

Derive the day of the week from the date when tm_wday names no bit of
the register, instead of failing the call with EINVAL.  Rejecting the
value broke RTC_SET_TIME for callers that leave tm_wday unset and made a
read-modify-write fail when the weekday register reads 0.

Tested in QEMU with i2c-stub: RTC_SET_TIME with tm_wday of -1 and of 9 now succeeds and reads back 1 for 2026-12-14 (a Monday), and the time read with a cleared weekday register can be written straight back.  Compiled in an x86-64 allmodconfig build (zero warnings).

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc2f..03c474aab 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -337,6 +337,7 @@ static int ds1307_set_time(struct device *dev, struct rtc_time *t)
 	const struct chip_desc *chip = &chips[ds1307->type];
 	int		result;
 	int		tmp;
+	int		wday = t->tm_wday;
 	u8		regs[7];
 
 	dev_dbg(dev, "%s secs=%d, mins=%d, "
@@ -356,12 +357,27 @@ static int ds1307_set_time(struct device *dev, struct rtc_time *t)
 		return -EINVAL;
 #endif
 
+	/*
+	 * The rx8130 takes the day of the week as a bit position, and the
+	 * RTC core does not check tm_wday: userspace is not required to
+	 * populate it, and ds1307_get_time() returns -1 when the weekday
+	 * register reads 0.  Take the day of the week from the validated
+	 * date for any value that names no bit of the register, as pl031
+	 * does, instead of rejecting the call.
+	 */
+	if (ds1307->type == rx_8130 && (wday < 0 || wday > 6)) {
+		struct rtc_time calc_tm;
+
+		rtc_time64_to_tm(rtc_tm_to_time64(t), &calc_tm);
+		wday = calc_tm.tm_wday;
+	}
+
 	regs[DS1307_REG_SECS] = bin2bcd(t->tm_sec);
 	regs[DS1307_REG_MIN] = bin2bcd(t->tm_min);
 	regs[DS1307_REG_HOUR] = bin2bcd(t->tm_hour);
 	/* rx8130 is bit position, not BCD */
 	if (ds1307->type == rx_8130)
-		regs[DS1307_REG_WDAY] = 1 << t->tm_wday;
+		regs[DS1307_REG_WDAY] = 1 << wday;
 	else
 		regs[DS1307_REG_WDAY] = bin2bcd(t->tm_wday + 1);
 	regs[DS1307_REG_MDAY] = bin2bcd(t->tm_mday);
-- 
2.43.0

