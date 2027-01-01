Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790480;
	b=YNq7PQOV1YItMnzRITRkj0fNvx6qmr897BpQhDdKA4OOVQGFX3CSkCZ22CTGPjQeSxC1
	 tfW8wi7/NtcjWMyUhEYKQ9Z6s+Uc006rZ04fI56eo7aD334IpZBvbKCtIzqBTSAXtkBxs
	 EVcyOOl0oeOYgmGbgvrtvI265YQtNRJqpvENy3ybwFGPUlwhZ51D+7QfnYM+9Xfx7u506
	 R9bAMMmatXWJt1TPZP1bxiA2J3Ki40EOBf3bYr7WAYhNAqygd5VKQLmO4W7l1/Jm0gME+
	 BRkCt4REygWN8QEHtuxOnzh9VKRtj/U5LMQRRzeTTxIGCul4EnmG9lUaxsqXARLRX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HYkTu6zHjg/AA5zY50YWcZudcbqR+LCJEVq6ltW/Z0k=;
	b=hUsovcw9RkmWtq22efYO2Rs6UUiQFwRGZOV4OMM1aV25lPpbNoCBtk9+k8JlX9jBv9Ec
	 p6iJLBLpFY403GWPR/Rm3ZSGi1sseyNtBpb/bIBZ0nuqVKWfsjgezKPaabwOZNJD8UsjJ
	 JPPcCj0YplhPFUQ5PqXHdmDkySwlGRGXwfWBWjnAsKGEiNjvim//EhtADkQvOz+0oB6ce
	 zOtE9ZJsX6QVouht3o+4m5bObMV2xIPfvesbLMjxP5/K/k6Cbf3vF3A/0mudy05MZsFsA
	 QgkA3KXCdWt4sPvcOP8SYMmNq0pb6UAu7sSuQim2smn1ZHkwUJaSibCJkCK4suBQbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtJmxdpe;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016DE606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtJmxdpe
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3c50f9a4c51so41372361fa.0
        for <linux-rtc@vger.kernel.org>; Fri, 01 Jan 2027 00:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790478; x=1799395278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HYkTu6zHjg/AA5zY50YWcZudcbqR+LCJEVq6ltW/Z0k=;
        b=QtJmxdpe3fTz0D0nE2FIZCSbk+Qri/PmiYBNNWJ8niG99L1fP+Ch0zdzEPouNAYVkp
         vli/sfAQMc5vjW6QRfyjn2F782ZAVoUh/jhdXlLVHJdwjyFtYdBnrn+Vzp/eJZrogZ4t
         QryRcngM9dsYLeXXSH+8fwoXpxJAypXp1G6QTJ61sxmyTZZx+VU3lk1s5Ko/5lyF61Yl
         5mr8CY5XCgZuYDa3juVzBuzLiFlViHIVqsdX6Tzig9hpCWJDkV38zns64brYjzk1kfXy
         TzlvWqBc17n5X2oeM0vWaAN4ytITXfdzigntkPTnIkeopsob7Z2Q7oeGon5zCQHtw6be
         h4Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790478; x=1799395278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYkTu6zHjg/AA5zY50YWcZudcbqR+LCJEVq6ltW/Z0k=;
        b=myxYw67sNW8xYUV2TUCzjm9hbwCLHkJefCtCrf5sBQALp/8KuNdY9zCpkl1gcFs7X0
         z3R2y0MbhuRWZJtPgMrpuQi0AOa8A6g6vjFT6n8qjPzm4COjdYO044LNxatZ/HjBmSMY
         dfJrtaM5zSBB+GlB88vFZRH89C1J44dmJXSlEK/4rdlXmVqg8dE+LGvpajZRcvb2+A1l
         TNTLiGeyM9hsGyZryALa0zv9rsm2+BWxmoDpBRkOqniMT3aRdBdDlGmTx2SKp78qkCZc
         ddxnedHW/AEec87dZDWVSb8MQxhSlL2vVmw7y8bajUV1ErNW7Kj1m0hjNUYhANg+WVsF
         E7Zg==
X-Gm-Message-State: AB4q+uHzOHyXMRppIbi3uOChd9YFvQ2naaya03g0RAEFSRI0KAa2NgBk
	iJJDWUgEOEPuZh4ExLLqtkdPDJqs9DSzoizr20dDo0VthPIu4z+/u1zc
X-Gm-Gg: AZFdTZf6yckH4GVxTXbzzslFihDVRpUkB4XelqXEFicNBADL9CQDBBgEEwQjNfL0hQd
	Mpc+lMrFVuVERB5Q6dphCMamty8jngLM/b1MGfytoN7Ag6IuvMPmG8E+dgKJCUxLR6u5LsKa4Ne
	pktexEbqb28ilo/kaDwDxmK84pokHkQ2kdLU1vs/7vUAAKU276gMtKLNn37L6IOVqtM0uFbhJXC
	Yhd7b6l0+o0JWlXY0UHhCUBSQc2W/Ne1y0RhmSGL0mrIdnr1CBXRgjeUa9px6G3ohzhz6DqifWe
	/8zrF4OSOXg+k6w/oLQdJJdc75GaDl7ZfM6ZywwKvr2Wzlubgfrzk8/xhdKJWIzcF69Pfjy/sSQ
	/3hCx2mHOKxGqkeZVSv/WTxyvYt0MepGOHu4PG3XDAQUssENFNejTs+8pquBHbwWiCVagx68DOd
	eQw4OjkUHoIGPqb7lYnFPjyGjvSByNClmTQ3pWSEjE+aQlNnVG1cdSoENx26hPJHZJLSrIgtQ+F
	MW0/DrCvwNNjTrkCbwJz25YYIB1UczZpUR7fLyybM8XKNB79s0qmyC2JF7BBWY7riSDSHAORwzk
	41pQ+bKFkxPHW3TB7eItAAE4tACiyS4lgZ1Gy8I+iuqAnTGHVNQrnb3+YCUWWIUaA8kDDkYG
X-Received: by 2002:a05:651c:a336:b0:3c0:d19e:a12c with SMTP id 38308e7fff4ca-3c25367e765mr70402561fa.5.1798790478076;
        Fri, 01 Jan 2027 00:01:18 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:01:17 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Dianlong Li <long17.cool@163.com>
Subject: [PATCH] rtc: sd3078: check write-unlock errors before setting time
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.450-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

SD3078 time registers remain protected until all three WRTC bits are
set. Probe ignores errors from its unlock writes, so a later set_time()
can report success without changing the clock.

Unlock during set_time() and stop before writing the calendar if an
unlock step fails. Probe can still register the RTC for reads, and a
later set_time() can retry.

AI helped review and draft the changes. A targeted QEMU/KUnit test used
a synthetic I2C adapter; no SD3078 hardware was tested.

Fixes: 1d67a232105b ("rtc: sd3078: new driver.")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-sd3078.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/drivers/rtc/rtc-sd3078.c b/drivers/rtc/rtc-sd3078.c
index 2c61f0e204a4..09193194ef18 100644
--- a/drivers/rtc/rtc-sd3078.c
+++ b/drivers/rtc/rtc-sd3078.c
@@ -32,7 +32,7 @@
 /*
  * The sd3078 has write protection
  * and we can choose whether or not to use it.
- * Write protection is turned off by default.
+ * Write protection is left off after setting the time by default.
  */
 #define WRITE_PROTECT_EN	0
 
@@ -44,11 +44,22 @@
  * 2. set WRITE2 bit
  * 3. set WRITE3 bit
  */
-static void sd3078_enable_reg_write(struct regmap *regmap)
+static int sd3078_enable_reg_write(struct regmap *regmap)
 {
-	regmap_update_bits(regmap, SD3078_REG_CTRL2, KEY_WRITE1, KEY_WRITE1);
-	regmap_update_bits(regmap, SD3078_REG_CTRL1, KEY_WRITE2, KEY_WRITE2);
-	regmap_update_bits(regmap, SD3078_REG_CTRL1, KEY_WRITE3, KEY_WRITE3);
+	int ret;
+
+	ret = regmap_update_bits(regmap, SD3078_REG_CTRL2,
+				 KEY_WRITE1, KEY_WRITE1);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, SD3078_REG_CTRL1,
+				 KEY_WRITE2, KEY_WRITE2);
+	if (ret)
+		return ret;
+
+	return regmap_update_bits(regmap, SD3078_REG_CTRL1,
+				  KEY_WRITE3, KEY_WRITE3);
 }
 
 #if WRITE_PROTECT_EN
@@ -122,9 +133,9 @@ static int sd3078_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	rtc_data[SD3078_REG_MO] = bin2bcd(tm->tm_mon) + 1;
 	rtc_data[SD3078_REG_YR] = bin2bcd(tm->tm_year - 100);
 
-#if WRITE_PROTECT_EN
-	sd3078_enable_reg_write(regmap);
-#endif
+	ret = sd3078_enable_reg_write(regmap);
+	if (ret)
+		return ret;
 
 	ret = regmap_bulk_write(regmap, SD3078_REG_SC, rtc_data,
 				NUM_TIME_REGS);
@@ -153,7 +164,6 @@ static const struct regmap_config regmap_config = {
 
 static int sd3078_probe(struct i2c_client *client)
 {
-	int ret;
 	struct regmap *regmap;
 	struct rtc_device *rtc;
 
@@ -176,13 +186,7 @@ static int sd3078_probe(struct i2c_client *client)
 	rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
 	rtc->range_max = RTC_TIMESTAMP_END_2099;
 
-	ret = devm_rtc_register_device(rtc);
-	if (ret)
-		return ret;
-
-	sd3078_enable_reg_write(regmap);
-
-	return 0;
+	return devm_rtc_register_device(rtc);
 }
 
 static const struct i2c_device_id sd3078_id[] = {
-- 
2.34.1


