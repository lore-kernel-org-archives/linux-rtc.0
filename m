Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811514;
	b=nQzLkX0L6FWcJvlDxV1vZaW2o9JmCCtkbkGBijBI3DIsNBtvd3vjTHLoaWKa1znFeTgP
	 dVUeZfUgqI2XIjhRVw2iPiy6kMUqREX5gaFDZljElOWb2f3mAOUEH8RwHrJHuEEj4wBxU
	 aJ6NGNj1VYv5XTaj7P91Xq0pYNN9npCIrGaGqfCW7gqExi+t01RmLTcXrpc2jHrX4bWiV
	 dUcYTOrLI1cWlZ7qsuJoYqwNWQh4dzi9VB/0APsnMbyUcStgeboAtIO88vEjTMN9Kvdu0
	 dgAZjfSoUqk8vK0o5hma4nwTzpkp+1qH9UsxDWdPEWAqR073v/irJgLF3sR9syk6xRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
	b=VeFleMzEP07sTWoVinhhJpvz99ZIElhXhhlaDD9x6tGeIwwBDXNKHxNckRScMrh5aJSl
	 w8KvEB4c83Mz5UBN13pqnOOYFAXwsGEZTL2b9MDnNHkSg18k1/XpVQKxt8kRYhA9IhMLs
	 Z/b32BfaTs8up2Z7847zFOP2jnMZVacN7it0i1JQAA4sn839XFa0GEfSeHccJU8NOnMXf
	 oP94W1j7M+4Itrqy7WknPlB6FYdTwiwo4k2aHtEVxJVMImK665C8YD/1sxlgQVWtXTGiH
	 tB+NxPsFD/zUlmiFO2J3lfROmswAeEzOK94lTngIhKsWYXxUPHJdiO9Ne9EgSPZD/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AAB606A333
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 00:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AAB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso295576f8f.3
        for <linux-rtc@vger.kernel.org>; Sun, 20 Dec 2026 16:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811513; x=1798416313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=EgdwrUIHCFCxZW03MjSwbZ0YuArDpxTQ+zJZbux1RUXobz5OkXE4pWxhLK41/iqNwb
         GawwHL15b+OdecrQBWlPALvvENkMT+mvo6N0kQEKUxg62LRDX2OfgvSij9cPFkmpH8L9
         lmt/bOODgaZwF1RuYSr70N+pJoew1FO95cun5FTT2s+nxcDaG/XOUkOXg8L3tjxqgU9L
         frhgjtR/iKULaZv/lBrr5WdYoBcpn2oBZXDZ1B7/UsxarYrFQimyvRJ3tJ0GmtP41Zte
         IJOkRiXZgwrq/UvAG1DZtfFCMsca0TxRpoTuKCl6EzZ94nB2b1YQVC97IHUThTzWA7vK
         igUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811513; x=1798416313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=RxRIv8mMSybymw3CrZlTw180At0VRvrz6oxIrTGrbxZafkamDyGCvD7GHQXOEIwqfd
         lblE4V0wqcxF1BaovWdWa8gPTySXBeGP8Q3Wtc7S5P1S3FOv0NVvcPdn8zrMqcpFWeUr
         GFQyBlGLqrtl5j8i4TfAJSIwrAVwyUZ/oG15tdg4TedcdZ8DHWh1etveayn0wVac4vSe
         WIrqMp79PBQZQ0Y0gbOZ4lvABj+GzJauSdXY960IrzNqHupb9R4s8z1G66C1ivH5K9xa
         mRIqdH/9y1ev1XwU9nipzk8QrCHMMSiHSo5MeSWtN1/t4v1Pw4z8odhVZMthKplv6IUM
         jQsQ==
X-Forwarded-Encrypted: i=1; AL+hErHwIocEz9dLlulAqt+zQHOqTntHSpIIP33QdvjrGKNKBGBHfLVMLBpRuOJ7dmtkUvwGzLGu02GQnxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHegZKSCOXoazijnQLLIecqo0TcZ3iFbexBdv+FK4SZbrXcZUsu
	re1WaGOdYeEEuY5sFD16zmkROodsJIvMdHFPK89nTfUZ77t2FGTJrUvw
X-Gm-Gg: AZFdTZe1Asr6V31DF0FmtkUlN6N1I0UMkBtmVO7rxei7rYkxO19+lDCtKARyTbrpg2f
	84GZ1Kf22IACSjAFZgMxPZpITcCK8X/nSWtP0P1A7vngC2PZn//tqe8exdSxGlZfZj5qirfduaa
	97H8UIF9NBuq9p0y8L4+8ymrvYmZX4mxYCho+9hfFO4ZcW0Tn5JGvADvepuhoIEJe/fNnbCGuSF
	l+rMh0ogMjdvbk7c8yhq+aLBMYWGHw2RNHxNwFRyJmgLcCd590H5BrJall7aq319e0yxkdvX08o
	CFpDeSpFeZ/M0/I879sJ9qY5KZh2wto2/t1QVEGzP/TmrAXu2JRx8YT3Dc7SX4f6RK5mSNyOgnf
	rEXKsYMXN+aj3CbnPm7blUyWIL9DGrvaX3wAmiiBgAYEd+rcL91cIWu5gAhbQdmKsVmQb6HYEjt
	gDczmBMcLGBey4bOewCs/9d9cLE4BK2G5VqX173sb73DuVn957OBXPlKVWOklCBtHra4OqIKR+6
	xsZ/an7pe6gsnEhUi2yhelcegkYEiY3PcluFhoVF+P+MZAK2vQwNrfUKRjQDs3uPukeKEDXpJAO
	iXYukObFKoAh98pr5wKJbuQtj5V7kcAYvaxecAV4CHbd3ylDN6wKzdfIy2ndLX8hmDlPLYFKc76
	DdWal6qCPQg==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr9059027f8f.6.1797811512959;
        Sun, 20 Dec 2026 16:05:12 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm13024236f8f.11.2026.12.20.16.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:11 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] rtc: rs5c372: add support for ROHM BU9873
Date: Mon, 21 Dec 2026 02:04:59 +0200
Message-ID: <20261221000500.765193-4-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add support for the ROHM BU9873, an I2C real-time clock used for
example on the MikroElektronika RTC 16 Click board.

Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0, so handle the BU9873 like the RS5C372B,
but leave it out of the XSL code, so that it always uses the
32.768 kHz crystal path, the driver's default.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

 drivers/rtc/Kconfig       |  5 +++--
 drivers/rtc/rtc-rs5c372.c | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..8792f16906e8 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -467,10 +467,11 @@ config RTC_DRV_RK808
 	  will be called rk808-rtc.
 
 config RTC_DRV_RS5C372
-	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A"
+	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A, ROHM BU9873"
 	help
 	  If you say yes here you get support for the
-	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386, and RV5C387A RTC chips.
+	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386 and RV5C387A, and the
+	  ROHM BU9873 RTC chips.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-rs5c372.
diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index f1416e9f5862..39ea474927ed 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs
+ * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs,
+ * and the compatible ROHM BU9873
  *
  * Copyright (C) 2005 Pavel Mironchik <pmironchik@optifacio.net>
  * Copyright (C) 2006 Tower Technologies
@@ -67,6 +68,7 @@
 
 enum rtc_type {
 	rtc_undef = 0,
+	rtc_bu9873,
 	rtc_r2025sd,
 	rtc_r2221tl,
 	rtc_r2223x,
@@ -77,6 +79,7 @@ enum rtc_type {
 };
 
 static const struct i2c_device_id rs5c372_id[] = {
+	{ .name = "bu9873", .driver_data = rtc_bu9873 },
 	{ .name = "r2025sd", .driver_data = rtc_r2025sd },
 	{ .name = "r2221tl", .driver_data = rtc_r2221tl },
 	{ .name = "r2223x", .driver_data = rtc_r2223x },
@@ -89,6 +92,10 @@ static const struct i2c_device_id rs5c372_id[] = {
 MODULE_DEVICE_TABLE(i2c, rs5c372_id);
 
 static const __maybe_unused struct of_device_id rs5c372_of_match[] = {
+	{
+		.compatible = "rohm,bu9873",
+		.data = (void *)rtc_bu9873
+	},
 	{
 		.compatible = "ricoh,r2025sd",
 		.data = (void *)rtc_r2025sd
@@ -777,6 +784,7 @@ static int rs5c_oscillator_setup(struct rs5c372 *rs5c372)
 
 	/* use 24hr mode */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
 		buf[1] |= RS5C372_CTRL2_24;
@@ -872,9 +880,11 @@ static int rs5c372_probe(struct i2c_client *client)
 
 	/* clock may be set for am/pm or 24 hr time */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
-		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b.
+		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b,
+		 * INTRB on bu9873.
 		 * so does periodic irq, except some 327a modes.
 		 */
 		if (rs5c372->regs[RS5C_REG_CTRL2] & RS5C372_CTRL2_24)
-- 
2.43.0

