Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984223;
	b=aPyYY5kpo8/G/dOQNHOOFyTh8vn2y0pzR5KgPjGmtKaiXgZ82eADRvEA2VZ6nXVZnTm6
	 4x6fT5B788M8AB7Z7SBxygByA1wptGjz3PrgmHqgsKiV+efycAAFr/r3X4VMElvoCoFVp
	 ka+OMGxCHYzBGXaqAiD14qD4wOfmuBH+ondve1ZtE5RtTO/gpAJ58zr+HLQbz4xfcoHJz
	 DWx4e/y5xRgferGpHs1q5QhAdUl/M598uwDjN+HtRdFLa6XDeVDD4WHwuDigCRdihqC+u
	 m2/+0p3UvIpBlNZ3sRiWG1982ZbtaxOjC30EhcOtQRjKJJMjGP70SpjJg1K06BN5i0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984223;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3by/qY7f1dylzJTz2mM2zouNgeHSAxrfEsRDQlirvQ8=;
	b=GVn4vsj7Y+L+r3Mdjo4oMgJ6stOyAJhznH0CVEL/nNQVNUGUXVPf4hJqSJ5cuyXv+qKO
	 qeNYbEEpHsX+deUjF4KvBsv15xxL020OjNjN+pdQbNsIf7cYJxNT3syws2vGb24cHbdj6
	 z1nVlFEJ9QqYOITHXpuceaeLF+QczQ/Y7qbYcgBePxmAtxXLdP9LycKGPIfoCOWhKhOf/
	 NxMUc7sjiRG5twczskR/9KqYVSp947zDUkfYD/kdbBIBkDYLAtwm5DZ7TtHfGYG0i+H66
	 lM2uleQC9QZVpfKX5z2Gr4pvysN0XkLj6oy1m2ALvzCgTBUyYl+U9ZsgtIMsCgwup+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=DhJrNssF;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB083606A690;
	Fri, 11 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB083606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=DhJrNssF
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984215; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=3by/qY7f1dylzJTz2mM2zouNgeHSAxrfEsRDQlirvQ8=;
	b=DhJrNssFkBuKUTgkHypNUkrRnSQAvCH1riMdy4yvceSQN7+g19wdCUg05fxwKUoOYJDQIXYaPma1I96sTcsxqlpj8IGGc5vAQLmgQ7+k1iIXMetSSDc+kyzUemlvr1Cv73tPG/Rci+WN7lZ5XW0V9jh6TWE+bT1xizdVemJz+jU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08416548|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0125296-0.000815197-0.986655;FP=10901029086307126439|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLg4qm4_1796984214;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLg4qm4_1796984214 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:54 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: alexandre.belloni@bootlin.com
Cc: guozh23@xiaopeng.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] rtc: rx8581: reject a set_time call with an invalid day of the week
Date: Fri, 11 Dec 2026 18:16:54 +0800
Message-ID: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

Refuse a day that does not name a day.

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/rtc/rtc-rx8581.c | 3 +++
 1 file changed, 3 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the real RTC hardware; not exercised at runtime.
diff --git a/drivers/rtc/rtc-rx8581.c b/drivers/rtc/rtc-rx8581.c
index cf4dab94c337..4c3bc6d98557 100644
--- a/drivers/rtc/rtc-rx8581.c
+++ b/drivers/rtc/rtc-rx8581.c
@@ -140,6 +140,9 @@ static int rx8581_rtc_set_time(struct device *dev, struct rtc_time *tm)
 		tm->tm_sec, tm->tm_min, tm->tm_hour,
 		tm->tm_mday, tm->tm_mon, tm->tm_year, tm->tm_wday);
 
+	if (tm->tm_wday < 0 || tm->tm_wday > 6)
+		return -EINVAL;
+
 	/* hours, minutes and seconds */
 	buf[RX8581_REG_SC] = bin2bcd(tm->tm_sec);
 	buf[RX8581_REG_MN] = bin2bcd(tm->tm_min);
-- 
2.50.1

