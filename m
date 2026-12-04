Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350772;
	b=BRAjCR8qEYxihWFGlBjF6EHQEb3mybCO5Mx2Rhou5h4TDJbme25ppWxGKq1DZ2hUPEf+
	 mwcpx2gWBtSbt81Pv0/lvaydNt7l/iRD5LitJluFrVODDXWpZXKbluJHPL2NxOXcomG5h
	 TnIt7xbKtNhnrxuz5IBDBfu1iqMJGNK0RfDVF1J0Ufl+5XG/RubxJuWvSJCRUGmAD+WUH
	 sF2WLfK4s1R5zxlIgiEuJyggOpIFkZe+JhEHriImSdiq6PKEJ00VzvICKC9EClmkoYiSm
	 e4Wkj9ty10UqssddbXmI5FlewxE5/6SSAxcrsDj7ywVJ3+2c5RqdbXmYLnETa1Wxx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350772;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vRf5nhJ4VlSWmZ/4Jy24X8rHvCElQSttLmj+J9hu9UA=;
	b=tq/K058i8/qRq3gwQXS4zRT5oNwPUmox9Yy2jb5L5qQ+3KKh6+v9gkrkgPXQP1xdVWp2
	 UH7c/nNv+y9iZpX8hN3cylWMvCoZF+Pd6Cb3fLOBkMptQZi2Hb/bcJCUeUG2HCZgFqYws
	 8FVumdKXXO7RDyCM/VmAvF1ec4w+iM9VN6TM9f+ON180HUYC3fs8hmqh9LFFrDT/akjAQ
	 iY4u+Y1sy2BY76n3vO8HnpVkkC0Le1qRbNGmd/90ASZC7/Fmu/e0ExbCnodSAKg1QS7Di
	 X2GtbOP4H+6YjZwMuMgDWTBN7vYFtRmTLKYjHxB47xr9xcxE1cCGzikcU18V6Lcm9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PWtU4Q56;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177ED606A322
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 02:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 177ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PWtU4Q56
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vR
	f5nhJ4VlSWmZ/4Jy24X8rHvCElQSttLmj+J9hu9UA=; b=PWtU4Q56y8AVXREVn3
	qx0gNup3P3UR/B+VbMdIJPXCIjrsP3FWn4NttysrTZLmTbTv8Z6oqO/O5eFSfVfD
	9X6CJfMyMwMqOGf+DxZpwqnMtLuu9adofmAY4ryfa/eKymFK4BeiswbpzBUoRGcX
	w/KNYgsT4qr6CJPRAnFaJo+aM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3P0IrIxJrR9goNA--.1622S2;
	Fri, 04 Dec 2026 10:19:23 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] rtc: ds1307: use IS_REACHABLE(CONFIG_WATCHDOG_CORE) for DS1388 watchdog
Date: Fri,  4 Dec 2026 10:19:21 +0800
Message-ID: <179635076106.74470.3473459520065643348@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3P0IrIxJrR9goNA--.1622S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1rGr4DJw45Jw1xtFy5Arb_yoW8Cr1kpF
	WDCayUAr4xtF1xWaykAa4DZFyrK3Z8trW7KF1rG3WS9asYy3WqvFsYya1UG39rGr95Xw4S
	gr10kr13WFW8A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhTm-UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Qsy+msSIysS6QAA3k

The DS1388 watchdog operations and registration in the DS1307 driver are
guarded by the built-in watchdog core symbol. They disappear when both
the RTC driver and watchdog core are modules.

Make both guards test reachability. Keep the existing DS1388 model
check.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: fd90d48db037 ("rtc: ds1307: add support for watchdog timer on ds1388")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built rtc-ds1307.o on x86-64 with GCC 11.4 and W=1
(CONFIG_RTC_DRV_DS1307=m, CONFIG_WATCHDOG_CORE=m). No runtime or
hardware test was performed.

 drivers/rtc/rtc-ds1307.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc2f1815d771fa5878cc207958c6a748ca0..d2f05719a7305171691d9d2c0bf32ddbdb4287d6 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -890,7 +890,7 @@ static int m41txx_rtc_set_offset(struct device *dev, long offset)
 				  ctrl_reg);
 }
 
-#ifdef CONFIG_WATCHDOG_CORE
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
 static int ds1388_wdt_start(struct watchdog_device *wdt_dev)
 {
 	struct ds1307 *ds1307 = watchdog_get_drvdata(wdt_dev);
@@ -1819,7 +1819,7 @@ static void ds1307_clks_register(struct ds1307 *ds1307)
 
 #endif /* CONFIG_COMMON_CLK */
 
-#ifdef CONFIG_WATCHDOG_CORE
+#if IS_REACHABLE(CONFIG_WATCHDOG_CORE)
 static const struct watchdog_info ds1388_wdt_info = {
 	.options = WDIOF_SETTIMEOUT | WDIOF_KEEPALIVEPING | WDIOF_MAGICCLOSE,
 	.identity = "DS1388 watchdog",

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

