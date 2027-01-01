Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790079;
	b=wGm3oSM/jMK4gM0K0O4yyQOTArAEfT5By+8ytAB9NvB4BKU1zP0Hi4q/Xga2afqq7MRQ
	 lQRDlH8AfAU+1SXqqe3ETBZEKhLN+lL9Pl+8qEhkPgfZjSJGXikPe8iuKTLTCf/MWS2Ht
	 XZKuprluz28qBSlyNeBQpPlKxf5XyVR8CK6jWKQbahyR7Jih5OEtM0ldrcrbztWQQMTbf
	 yKIhdQAuFBO7NY0NMXAdufu/g/MT2yqq6YNecq62nU+bGZILNoWb87dsBMkJeyezVLHZP
	 svhrbwQeOFRyDLsqJOWVY1zbMqaWr7USTCKN4QRFgcIfRKJPll9ELeKxNvVTJFXROfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=junE98WvWOrj74z79nAdnw8ALeMhDLhSTGmPT85gVdY=;
	b=i1s3Ixuw5+xwe9pt8Jv2bZqlfIQIQRxDGWRzmgi+IOd62VSRYe7gT+CncbHSA8zuZRWg
	 +JjX8xn6ZzxQBW6oCsJ0SMZ4ff8lULXqkSrEyMfo8mEd5NTIiKjIrjky39ptCaOxqB7Pu
	 FENDkSsOIMLDBpfwnMSlwmmyZ5QfaNTI/dtFf3/ASld9C+W8/jU5Q5otOLdidZumGdn8n
	 yg61RaQtkt6Y5Ks1B/mag6vZ1lQq7bZv9nSQxxtzUXcfpA6s3rlFkNVZssihYqNNjpmVk
	 Sz/SbOSqeU5+QJY0a1wcGlkD8eQ6KlvYell0/G+P2ec8PqUsHTEE37g8hINscTWn5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbGxMEab;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001B0606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbGxMEab
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so72140561fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790077; x=1799394877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=junE98WvWOrj74z79nAdnw8ALeMhDLhSTGmPT85gVdY=;
        b=RbGxMEabbGjzA7uk/y2D5f527vv3DaweEvndbSbQd41fKr17SUplN6UcrPxuqrIiLV
         5R0ZMI2zejrkcve2x4N5Fjla1iX2tD1aQJPaHj6Rr51Y0dKqBMYEo2vaUZiaSq9cd+3y
         URGz11/dHYK9j2bCwLajobjAP3K13CxpTHzHwfx1FnhML8kLBTIMK7sCsWVwenRl8W0d
         XRfZhR5xHJ4JXBKDapqC9m7Y1nX6NpkQGiDHoUd32kcGv26uF5cCnX4n7sL0IisDi9HI
         6SY79cicIpR2bjYTak6CPionT8Sb9iyV5M+76DAGjcdKK1KPmV4Kx/MRVOhzFJ+GME9M
         MuzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790077; x=1799394877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=junE98WvWOrj74z79nAdnw8ALeMhDLhSTGmPT85gVdY=;
        b=vAVxAQKy5Z3jZyBHwOlinQdOWWZJs/DybHyiptNgt4K4dRtP7vD7T8SUTqn/l/ao3/
         YwczZd/UksgMTzzmVR9vbQabugh8uGhoAkht6AQhOtHXZDi/qi4Fv1f72iytM3OQc1Vm
         d7fvU4EwiATdLXL9oaCJBZajmPw2Ta4Qrw319BJtUDz8CMPC26oiICbI6Ljx/jQPKYwb
         2R8IWNS/adlhfHxsU7KRn61a7AACDCWGr50DkMOi4Y+MgP1Yh+/TlbCOIJxioEWmHt4r
         WeeNk2cLsIdkunEhM8wIp06MFuoF3jq5C3rVjSx0ZmVVGgsuuEsNm5SfKM4JTBEBphyv
         WXow==
X-Gm-Message-State: AB4q+uH1V6GUtp4EEo0uLu1qdu53Lb1HrV64IIKA7orVckWpYJHJDFUQ
	1F48bER7ijlh4ylz1Br9xa5i+KrQQUEDzfyYTARO7b+XzhVuPKs7tddLKmsvefKNWt5ksg==
X-Gm-Gg: AZFdTZfsEQ9AL+sSb7Q/zsXzVoPozc9eZqpVJZhvr2gCEtAHhapcVltmNmHO9Q3twKg
	ak10pPry9vSGOx/k5ot/BNzuZt4h5RPUpOy+KZPUo9BJOPNNcFljKVlXS3EsodyCeFANl3jdYPN
	HKtgypym3nzYyAxykz0xiYm6QJNDqWsbLaeOpU8TxZiy+5Q9l/8JMPEWt2w20d3bUH5fGZY4qg5
	qxxHMcXH6H24ItMLYGyrDJbOFnbp4OXkr1ROv+9Cfn+wXQrg1C+8IzZBN8hqyNLEDASrywPiJ+s
	YiOqrCGFILIoKxgGdMBtBGr2WvonvWfCK2f9k3K8tpev6e1Zl7wPWHFiFbTsFlbkXxXPsN97Nqj
	AW9wewHm4N5BvIYd1HAWTSSo93Ay8vhq1t+KZ6LmgRypdCcHDwIr0RHxgL/0FZLp9JrReyQ2MrP
	qA5N6nERxgcKL3dTjQWDw9bwGkC2a+Vl9Uuh/dPkk4grHfET86qxvEfENcmBUs0RruGN04BoQRi
	b2k6b9TLb360hrShXxteb7HGZrPlL3Jv4QS21g2S0jg9j0zApSG5buv3qej1CJ+oToyJwOLYJoc
	JKgonPJQe4NG48NEisJ7TOWILb18vFVd9w++sNeFYZBiyfbN7wg=
X-Received: by 2002:a05:651c:a146:b0:3b0:249c:6f3f with SMTP id 38308e7fff4ca-3c1ef45d7damr60999061fa.6.1798790076906;
        Thu, 31 Dec 2026 23:54:36 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:54:36 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Biwen Li <biwen.li@nxp.com>
Subject: [PATCH 2/2] rtc: pcf85363: restore STOP state on set-time errors
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.66-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.66-1-liu1298662399@gmail.com>
References: <20270101074555.66-1-liu1298662399@gmail.com>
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

PCF85363/PCF85263 set_time() sends STOP/CPR and calendar data in
separate I2C transfers. If either transfer fails after STOP takes
effect, a previously running RTC can remain stopped.

Read the previous STOP bit and clear it on those errors only if it was
previously clear. Leave an initially stopped clock stopped after a
failed calendar write, and preserve the transfer error if recovery
fails.

AI helped review and draft the changes. QEMU/KUnit modeled partial
writes on a synthetic register bus; no physical RTC or TS input was
tested.

Fixes: 7ef66122bdb3 ("rtc: pcf85363/pcf85263: fix regmap error in set_time")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-pcf85363.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-pcf85363.c b/drivers/rtc/rtc-pcf85363.c
index 0029deaa5669..a1d143e43ad7 100644
--- a/drivers/rtc/rtc-pcf85363.c
+++ b/drivers/rtc/rtc-pcf85363.c
@@ -180,7 +180,12 @@ static int pcf85363_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	struct pcf85363 *pcf85363 = dev_get_drvdata(dev);
 	unsigned char tmp[2 + DT_YEARS + 1];
 	unsigned char *buf = &tmp[2];
-	int ret;
+	unsigned int stop;
+	int ret, restore_ret;
+
+	ret = regmap_read(pcf85363->regmap, CTRL_STOP_EN, &stop);
+	if (ret)
+		return ret;
 
 	tmp[0] = STOP_EN_STOP;
 	tmp[1] = RESET_CPR;
@@ -197,14 +202,22 @@ static int pcf85363_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	ret = regmap_bulk_write(pcf85363->regmap, CTRL_STOP_EN,
 				tmp, 2);
 	if (ret)
-		return ret;
+		goto restore;
 
 	ret = regmap_bulk_write(pcf85363->regmap, DT_100THS,
 				buf, sizeof(tmp) - 2);
 	if (ret)
-		return ret;
+		goto restore;
 
 	return regmap_write(pcf85363->regmap, CTRL_STOP_EN, 0);
+
+restore:
+	if (!(stop & STOP_EN_STOP)) {
+		restore_ret = regmap_write(pcf85363->regmap, CTRL_STOP_EN, 0);
+		if (restore_ret)
+			dev_err(dev, "failed to restart RTC: %d\n", restore_ret);
+	}
+	return ret;
 }
 
 static int pcf85363_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alrm)
-- 
2.34.1


