Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790529;
	b=chmGgk1SonI5OT78Zc2OMELmZvBNIQfLWCvZvmtrWSD+r8NT3DueKruwH0GgJeDFDBrQ
	 O+fBFjUkDNW0jQMaRSoaj5waDq3nYBsTrADsJmVZPDu+AiyGGLGxHsLccOMAr7lEPKoxx
	 RnyJL3KOfp9z1h1w5WRfbfF4nAKOziZKIyvzbN91tLc7WFMHNfBgJU1wXH/WjUZqo+Gf2
	 BWnFylhuiHz0YTTr8v2kq66T4cnz2LHwfXjtY/EWjb4ipXkxhooyVQI0el7ovolsd0RV2
	 wPkR+H+lBbGeHxwVQV/oDl2saowR6WQIZA/waFXJPONlD+3Cm87mqIIujOtAmFujphQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xpAH3pnQ7BwbXSp1i0vwcd1dRkBMSRc8FSq1CNjotJw=;
	b=gb7kkSUgTHJAQ8urppIYNG/dvRhwvPphLqAt/MBmY0hnajOvx7ljMV4K8KG6yEarvZaj
	 4iqeFc5UkHaG60rH81zff6y1WwiRaeeznhrZ3TZlStP681HHGzpv/yAORJyL+r5OjlHFL
	 lpIgY0h+3v0VXsHNNMHMAR2uSi4+nZLHwFc4KQHhuV2MKkuEoKn4TZcWIGk7UKp3s7Jsy
	 DiWlIEukbY5cXithI0bHx9ptZi0wxW/rlI8/m3HRGWLG1mx88loifZOtdH6MA2NgcgUQ0
	 1jCTQK2OKvWXMwN60yH0OlV+je43534eRCBub4jMhWqDHVleRoI2xUEq3dUkYsYnmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dt9JiX/z";
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0D0606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0D0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dt9JiX/z
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so5795868e87.0
        for <linux-rtc@vger.kernel.org>; Fri, 01 Jan 2027 00:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790527; x=1799395327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xpAH3pnQ7BwbXSp1i0vwcd1dRkBMSRc8FSq1CNjotJw=;
        b=Dt9JiX/zHNv6iL/R7bcB3yYbUZ4UtfKzc/Lac458uBxZM1aiHXkuE8o3CMVq37Y13n
         Gqjcu6pEMKQ8h1VMZwMKbLO7xk21PqggolF7e/uksbrsMepHbyb/LjyuY8t3mmP1PVVQ
         pCN4pHziiMEz1Jg+sKC5OcX+eDpF1XEZG8SfW2QwES1dPufgt7SRLY3d2FwivabeTjr8
         mnie2/WIbtLYq06Y5yvyzOSdwtm8jNILc0pPGvj3DQFNZcmujL9dDU9xDDLy3VB235VK
         cL6uY+OAhZ0RnLlezDs3b0HFAZ/UCQqFVzLkiFCbX8Tp1MMs5xRzCwgMtzxo5T3GAu86
         +xow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790527; x=1799395327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xpAH3pnQ7BwbXSp1i0vwcd1dRkBMSRc8FSq1CNjotJw=;
        b=fYdvGU8+faAG6zMzh84z3DxWB5NX7RKxydyQBKd+ccZQe3wNHknrh2gu4KwXbAR9Vq
         ozw43Da8mC/TkU8D0/hat+grHCYSbwnHqi+0cxpXGcraCw1yON4nTtuHJRS4uf1rNAgu
         bhzbmiThFatgkHOqGWjEQtYD8xwWX8nsGBlF+trxIZZBm2C/ySA1hjpyskeZbVPWc6lO
         5gbV8yw56C1DZB0O7qe0FrADfyvWrW8b0kTU9SjbG9ZvVKnj9XRQDgpw9h/jmuMr7g8u
         LfA+M2Dqx2KoLMa7xv+7Zfafpm31IG/LGkxzyIzbNBlRIGYcw2Yp8cgG/Ogo+diYagsQ
         XSQw==
X-Gm-Message-State: AB4q+uH3eLf61eEGjVH54MbbkpiquyJrOr7f6fJiyKCSWvO3D/hMUyUs
	AlqxTghA7EQUjktIMMRPrRcd9jwRyKliVmaFxwNuq8cZFFMJ5Lq8cLShAP7bpO0xfzghjg==
X-Gm-Gg: AZFdTZcJqbPhKVfcFa0th6mCdHXLLhpnDVimq/KKIbiZ8AD4EE3lvOXfyvhE1ScHhBG
	+BTy1A+14ShkxrjpCiRxF0yKN7t53PX8LOIRI9JHnrsHgh49HNNPdMB5USOfALWCDu4RmqGIi/8
	EC3/ahnEjooX266qW+mHNWDuXC4WA5pernZe60DIKM0Q64MhDcucbzwYY5/Jf3j3WBbvCJRkoxT
	fSF3IlaIEUAHsgFZZehLdS183JW291+vX4nAQdN5hNbFrBa/8XhX8pYlOhWPWEZOIeZZxRByscu
	zoHmCTVp8jFHFL+mt0tCKV/lxYS0vjIeLbowGXCwuZtDBEdexYwegUHPKEXmpeO5Wqe8SEa2soL
	PSIx8U6dLGSythaB8e03NzjsjuY0R7AZ0euZUz1PXz6TqDsUgCWTJ84ANz7zyUNUXNGL5M4oFWj
	K7FOan0I2X9TZ/P3l8/4JfkIoPFiXQo8ZcX2djJeUBXKaYKa6Hm2Nr/PIVEFB3rFwtaJ7+ksCnG
	uN4Pg6Szv2BNCHoVpJZ1z94P6dOcm/ARxlc1FayImUvTLTae85gnGEDPZJYiQ5yHdsKsCbh7M7x
	QsGftDbFdLVWUK6ALRMfJ/NN0D3kRfvis7wLAsQRjVvS3ym4qDM=
X-Received: by 2002:a05:6512:2514:b0:5c5:cd01:a167 with SMTP id 2adb3069b0e04-5c5cd01a3f9mr5517031e87.40.1798790526664;
        Fri, 01 Jan 2027 00:02:06 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: ac100: propagate RTC initialization write failures
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.506-1-liu1298662399@gmail.com>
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

Probe sets 24-hour mode, disables the alarm interrupt and clears any
pending alarm through the AC100 RSB regmap. It ignores all three write
errors and can register an RTC before those settings take effect.

Return the first write error so probe stops before registration and
device-managed resources unwind.

AI helped review and draft the changes. QEMU/KUnit injected regmap
failures into the production probe; no AC100 hardware was tested.

Fixes: d00a18a42c14 ("rtc: ac100: Add RTC driver for X-Powers AC100")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-ac100.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-ac100.c b/drivers/rtc/rtc-ac100.c
index be57a33ecf53..55317b612daa 100644
--- a/drivers/rtc/rtc-ac100.c
+++ b/drivers/rtc/rtc-ac100.c
@@ -581,14 +581,21 @@ static int ac100_rtc_probe(struct platform_device *pdev)
 	}
 
 	/* always use 24 hour mode */
-	regmap_write_bits(chip->regmap, AC100_RTC_CTRL, AC100_RTC_CTRL_24HOUR,
-			  AC100_RTC_CTRL_24HOUR);
+	ret = regmap_write_bits(chip->regmap, AC100_RTC_CTRL,
+				AC100_RTC_CTRL_24HOUR, AC100_RTC_CTRL_24HOUR);
+	if (ret)
+		return ret;
 
 	/* disable counter alarm interrupt */
-	regmap_write(chip->regmap, AC100_ALM_INT_ENA, 0);
+	ret = regmap_write(chip->regmap, AC100_ALM_INT_ENA, 0);
+	if (ret)
+		return ret;
 
 	/* clear counter alarm pending interrupts */
-	regmap_write(chip->regmap, AC100_ALM_INT_STA, AC100_ALM_INT_ENABLE);
+	ret = regmap_write(chip->regmap, AC100_ALM_INT_STA,
+			   AC100_ALM_INT_ENABLE);
+	if (ret)
+		return ret;
 
 	ret = ac100_rtc_register_clks(chip);
 	if (ret)

