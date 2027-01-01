Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789956;
	b=BfqKtfoShk+XWiCL3oxkfGcJqyww+1yKhmt6TND2/p//nsx/gpt3BPdCedAjdqMnW5Fu
	 vO0YgRdxo8MlIIoVHlYlv7ZC2LfVZ3VZRXTt65XTpMUV8hu1h+fYtg1xebENBfwjYQt8v
	 XCmctgjQAZj6aPOqdhZbriFn3cy/Yca65NW6xlTLepzDHQqmo5BwZl1E7wZqpGWC0W5Cu
	 CO2BF2eYOhLCYxrpqXdD1GijTutgpqIn5yP5VxxqqqmpOLCbkaREJw9Za71E4LlTundd/
	 qVO5ps4/ViW4nXKXS+gIEkNeH2tDm6FILciNz9oXGSiDSXAmuaBqUorFt5rZThk2zMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dr7KqbRaIGwGNayH1u5z1eCTqEUokxVR3VtOUBBm20w=;
	b=i3K9vauueSn1W9EUSaJcNTskOzg34Ag1fGdX0L33z7/hoUt48O5MonoQV5CBatC/u1/I
	 kaNcMsNbo32AaUoVNDxMw6po2G6s/8UySRmJTn/CuaKun7i6uqshF7IX0mOcQCp8Iy66M
	 YRThIk3sj5EehCtnato2OZ9ONHP6NoygEM+5xGHyPhpGa9YLRe0lmtPLWL8lKoiD9rYZ9
	 nl6gIN59ZSCTydjw2ckMKFasXuYvP70xyMuXwIMAhytglwbg2GGpu/z0oCDmZcUyUm3oZ
	 8lcPf7DPPqpUBzIpUsaUYyog9Sp7rRtXJlZvp9oJ9ZPr2ZG0lYYy2rpDh8VLNBt1FGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UegMXc;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DFD606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1UegMXc
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c344338b16so80639821fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789954; x=1799394754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dr7KqbRaIGwGNayH1u5z1eCTqEUokxVR3VtOUBBm20w=;
        b=Z1UegMXciM5+/1rd9e1bLPuuCQepPHXHUsEXS0fh/R7HaHK3bBAEtN+ONoGETRw7zY
         CLNckofwQ8k+/XyVX2dBP4FLjuJ9N4PShq6gJWorQyZEL7UUtADKR6fJByr1X2rJkIze
         ZIJgDSn0PsNfwWY1QppezNMGwxaHMBPwz+x68mQpD+r1Q1U4L0XTLPs5PaCfBF+eych2
         BpYW7Dk0IhIi+wJrGwylW81z3HdqkMrv5xXhkX05tsJdHAvrY52/3mSimODWTdMyYI0n
         Lk8eacQ4iJ3JhBvrAmjndeI/+ZOI/uvu07YibYbcJTfARnv2lB6aMpNtlgmMJHCjPpPl
         PNsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789954; x=1799394754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dr7KqbRaIGwGNayH1u5z1eCTqEUokxVR3VtOUBBm20w=;
        b=s0somXOaNRmt8Zof1mupM13DnolzO3w6OCg5VDFpxxbo9n2JR0xtlWmCc1Y4sIOqb7
         lHEDSlscCaJW7HE04lP1IATx/VX7hZVDOJSXnEq9c6Gw3D9IaIq4fUklYRoWIE/JTEVW
         xaZG1lm2pPm9aPztQth6wGIQYgk+vGsALHADh6WRc0Yxs96DjktgJJDIH3UZktiMfleM
         HWfoa0oJKMUTDlYFk/zXyWC/vQJe5kUfTTCOIXaT7Sr7eUpJkyx3XrJL9ZGRIacYcfmp
         7WpYGl6R+oPMI5rdYvfEqIFRiazt305WPNcnnFW/YMSKDInClSCcswX5SDiIlqLQeOyL
         lBeg==
X-Gm-Message-State: AB4q+uGQTKezfDUtZydrQc0UQpPxOIKVYW6bHtkOf1nKkpKK4QAC4YVx
	wXHjy91eEvRwriNUwGrGUKR+KU7XT4nKVhFHmKvynw54oswwPtUzngGU2rfRfwHvuc1KgQ==
X-Gm-Gg: AZFdTZe07AMGuGGmk2+WAlb7rIhDUhA7k8Et4Nj5Ter0VZm0BuAjBd0Sy2TmZaBB4bO
	BnnOFNJM4G3lclSnx/j0veVzFE17xnRNZqkxtL6HoS7sWyOhLB0hyd/WanOAflJ0nbmOKd8MU/d
	lCICyjGbAr8Vs9vLvfYm8Xrx8pcwoicjvxogGEtqrxMfHMgNmMExHrTXlEd9rXTOR97rKZ16Fli
	Zpv8voBoovFJYHs0CoSSMcKms561CdmIjmPHnJCquIAPWgT0woC8w5yXubtWXDCmlAN8PQpQZiK
	VunDAwxNeMGXpCEzag0aCGq0aiLC3A1BMl3KqrQiPPz0MT2LkzOIFZdudtVTgWm1i2Kvo7whvjd
	nLnNcsYJMOus5dPivCIaTukEMsSrAcGJh70Alxk6NEzmAuYuceXAzWhtHNZi6NzIdnu/cm6CSwD
	7PPZgOt/iopZQE4VaGqr24NDDefvq7jYUW5C3IuWOdx5KyYO6o3m8cdoNT/bnwnrbGUXaKObNxS
	DI1qnKFiEr0GAg7rzr6P+y6D86lUNMr/j8bxyI2LLqJbaMuCgqeaonZcR4qU+vweHhgUFkW6piS
	n7k/ZjxPGU9OglaKj6EyPxGPv3I+rGoBv25ZuqPZNgrsZOCfs3RgHkc8MAs4dRQU5DZ1ZfVB
X-Received: by 2002:a05:651c:1545:b0:3b0:604:1b40 with SMTP id 38308e7fff4ca-3c1f03f4ba2mr63957941fa.19.1798789953946;
        Thu, 31 Dec 2026 23:52:33 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 1/5] rtc: pcf2123: restore prior running state after failed time write
Date: Fri,  1 Jan 2027 11:45:51 +0400
Message-Id: <20270101074555.7-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.7-1-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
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

After STOP is set, a failed PCF2123 calendar write leaves a previously
running counter stopped. Starting unconditionally would also be wrong if
STOP was already set and the failed transfer changed only part of the
calendar.

Read CTRL1 before the update. On calendar-write failure, send the
existing start command only if STOP was previously clear. Keep the
calendar error if the recovery write also fails.

AI helped review and draft the changes. QEMU/KUnit modeled partial
writes and control errors against the production callback on a synthetic
bus; no physical SPI device was tested.

Fixes: 7f3923a184bb ("rtc: Philips PCF2123 RTC SPI driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/rtc/rtc-pcf2123.c b/drivers/rtc/rtc-pcf2123.c
index 95654be6f725..f16af00a23b0 100644
--- a/drivers/rtc/rtc-pcf2123.c
+++ b/drivers/rtc/rtc-pcf2123.c
@@ -205,10 +205,17 @@ static int pcf2123_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	struct pcf2123_data *pcf2123 = dev_get_drvdata(dev);
 	u8 txbuf[7];
-	int ret;
+	unsigned int ctrl1;
+	bool was_running;
+	int ret, restart_ret;
 
 	dev_dbg(dev, "%s: tm is %ptR\n", __func__, tm);
 
+	ret = regmap_read(pcf2123->map, PCF2123_REG_CTRL1, &ctrl1);
+	if (ret)
+		return ret;
+	was_running = !(ctrl1 & CTRL1_STOP);
+
 	/* Stop the counter first */
 	ret = regmap_write(pcf2123->map, PCF2123_REG_CTRL1, CTRL1_STOP);
 	if (ret)
@@ -225,8 +232,16 @@ static int pcf2123_rtc_set_time(struct device *dev, struct rtc_time *tm)
 
 	ret = regmap_bulk_write(pcf2123->map, PCF2123_REG_SC, txbuf,
 				sizeof(txbuf));
-	if (ret)
+	if (ret) {
+		if (was_running) {
+			restart_ret = regmap_write(pcf2123->map,
+						   PCF2123_REG_CTRL1, CTRL1_CLEAR);
+			if (restart_ret)
+				dev_warn(dev, "Failed to restart RTC: %d\n",
+					 restart_ret);
+		}
 		return ret;
+	}
 
 	/* Start the counter */
 	ret = regmap_write(pcf2123->map, PCF2123_REG_CTRL1, CTRL1_CLEAR);

