Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790003;
	b=3qNHjR1X/jqG05hpyQWjEmTAg/XrwpM4iuLBCrClOGNRZZhUKVs1rrnJCLCcBSP5CH1q
	 Q2uxUkoEcEYClCTuuBJ1BEKz8K7o6PV0ZwPIfLoVfaDxjnMkUV110GvautycxRUI7wVnR
	 SgbTGrcsQkN+URuur+X639eH/XS0+4yVyqBkcGySHmIffritsaXJHwrGOXIIronEZqQMx
	 /u5l8n3r3As0gWJnV6WPVQJpH8UkQptkuVWLiaDJPyd7aM3RQhL2zCnry8Ye2ttJTyF9M
	 HLLiTdW2GrXgz9VdGVM1ALRJobOAMWFPN3xGUw5bL9M4FcgbFFKC8GsT2+TcpXXo8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cF8PHdO2xBqnAjuX+tQk09IDYexSIRVPa2/Cfsflb7w=;
	b=UXrp2l/yyIJwkn8eKNJeYV6Xg3agMYIRutYBCtX7G8cG96eBjnQw3dDqIifBMjopBL0N
	 MkdMexxcdAjP5cbUR2heFkS5znKqna3xmQjVMzHUkHJP4HuHgq/jbPLcOLBTDLXg4YlCa
	 OJ0yWLraj8IDwjatpfhFmbHtNcnJzJ2B0L7hukV3pYq6rgdlyGcbBwfu5itvVb6nyWLIv
	 kAL8CZAyhuyW8ia2ywQZp/7WV3D059waEk2qd9ixa7VTJOyABUwC0aoNiS0h5CBAHGMDX
	 nw6Q+0FAa3oddpC3L1BW38pyXxgtZahaRBzbjkI/CrH4guocQJ3EolaZG5zHZbVxzuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3PCJR4X;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBA3606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBA3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v3PCJR4X
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c2b7c03566so61567101fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790002; x=1799394802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cF8PHdO2xBqnAjuX+tQk09IDYexSIRVPa2/Cfsflb7w=;
        b=v3PCJR4XYIMEBpsZ92PnPicG20zPWLwrtrSCF3GBmoY67kWayk6BzHKjk4xTEP6Cbh
         iz00DdXO0Vqs2Y4QWMc71DQzkNLxci93LdhWrMn8I32Eo0130+NQbv/NAmrBKiaIMkLh
         6XR8IlFU8V/tPFwyvLcj+UdHzAJCODaXVeM3bd0jzFIn9bSGvv4Muol4ligdJkwjRzh6
         Tsz/RzsYQAuEp+5cwDnJ+vlCMqGzKQ5sbkLyT61cgFCe9p/fjj58u4yTrgmYXDTKpuhM
         u7+JUfe4EDhI8G/B9gkaDx1Zc2hLzzkxx6ZxCjxJgKW1UMNviTb7tW01ld1UFMIkXRmf
         B1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790002; x=1799394802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cF8PHdO2xBqnAjuX+tQk09IDYexSIRVPa2/Cfsflb7w=;
        b=tianLlz/vOwyOUjNGwkCzbLklT9rP/6toGKvxpaBvFQG/j3TIuZ3XxFbXrrWkZ2Opl
         ZgVP/KkjBFVgfh7+Rtx0uO0WbNGZtosKY2JrM5IUDjsBhcf16ZBJ7SO5v5jBZRssq/bY
         ApFQr+4hv86NrRtQJPnpig0ZaCQpORuoZk/oJDPttv5oQFy4s/Qm9AJ9GXiqz3FLBsEX
         lKSAPtbe5smaZ8VEHSfL4l3RShdn43AF7oKmyMzrI1DtAzsYTfAKEgxSXLBRLulR1XeM
         JB1fU2KRIY3QovpLoU0hxEEg3gWSEhs+s/mwoTT7GcfpTIx1pmVmBNrPM5COGabJoWg7
         e1IQ==
X-Gm-Message-State: AB4q+uEck9/94fseFJKiQ826ivO/ULxgUysmgt3yNHfy2Gb/78wbNvYy
	zwe+iuZCD9BINPwEI/dIuAe+YaavZg9pciEIZSHXETX8CUHVPfkirOcp
X-Gm-Gg: AZFdTZela/tlCtFkE968i6wTV4e3KLCC9KtvHuUHnkXaqVbDD01FFwbgG05NKn/bTA6
	YAlijnntVOur8JWubnrjY5NAnpCClFRlsbhZpGi5rnKlejumsMWzHld3OSZj/EUHmpW4bngDoMo
	mTzLQBWbLHePvW42fTS+N4cOubAOXom7TppxnTPP1HFebzYtjHS40o0IKtQTDuqgJu1LwEDW3a8
	PnOyWu/jy6lXiWf9vUSKaTVnTP3tSuSHA3bdg43527sZR9mRAi3cN4fJc+qC8EjrM+NilfEnsdj
	qzTSpswBGtKnIHIbIm0pSbdO/LcDP13sJfQBjpZdtVFCFad/xLM55h3iYGRWoVA5nJH9uQn5Tiq
	G0bsY4mcIeseYx1giKoFaBmOxzIicBEbWakLMWNUcf1nMeRtaMLlPOiYAGJpEed1X8ng4sXnN1b
	thVLnu9Pr1+SeFi7MkR5241qvPsyhrDaNVWsqG1KGaJWCo03KClvRF1I7KNX+RRutXnhmfhC8tD
	ooe54BiXNPClruq52WizbHD1aV46Ht3IcJYsF4o86v60spiRhCIObe+6A3Iat3Nfnjg2M4f8LrW
	JL5KzhyKRr9g07bHCLfrPJZ52tv6opUEjxGi7rGc+Qea9wwNdAY=
X-Received: by 2002:a2e:a914:0:b0:3b0:205e:f42e with SMTP id 38308e7fff4ca-3c25367f51dmr73555001fa.4.1798790001510;
        Thu, 31 Dec 2026 23:53:21 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:53:21 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 5/5] rtc: twl: restore prior running state after failed time write
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.7-6-liu1298662399@gmail.com>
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

twl_rtc_set_time() stops the counter before writing the calendar. If the
TWL I2C bulk write fails, a previously running RTC remains stopped while
read_time() can still decode its frozen registers.

Use the control value already read to restart after a failed bulk write
only if the RTC was previously running. Keep an already stopped RTC
stopped after a partial write and preserve the bulk-write error if
restart fails.

AI helped review and draft the changes. QEMU/KUnit used TWL I2C
substitutes to model partial writes; no physical TWL4030/6030 RTC was
tested.

Fixes: f96411ab7364 ("mfd: rtc-twl4030 driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-twl.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/rtc/rtc-twl.c b/drivers/rtc/rtc-twl.c
index e6f12071c4b6..3b9a1cb7d782 100644
--- a/drivers/rtc/rtc-twl.c
+++ b/drivers/rtc/rtc-twl.c
@@ -328,7 +328,8 @@ static int twl_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	struct twl_rtc *twl_rtc = dev_get_drvdata(dev);
 	unsigned char save_control;
 	unsigned char rtc_data[ALL_TIME_REGS];
-	int ret;
+	bool was_running;
+	int ret, write_ret;
 
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
@@ -342,22 +343,33 @@ static int twl_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	if (ret < 0)
 		goto out;
 
+	was_running = !!(save_control & BIT_RTC_CTRL_REG_STOP_RTC_M);
 	save_control &= ~BIT_RTC_CTRL_REG_STOP_RTC_M;
 	ret = twl_rtc_write_u8(twl_rtc, save_control, REG_RTC_CTRL_REG);
 	if (ret < 0)
 		goto out;
 
 	/* update all the time registers in one shot */
-	ret = twl_i2c_write(TWL_MODULE_RTC, rtc_data,
-		(twl_rtc->reg_map[REG_SECONDS_REG]), ALL_TIME_REGS);
-	if (ret < 0) {
-		dev_err(dev, "rtc_set_time error %d\n", ret);
-		goto out;
+	write_ret = twl_i2c_write(TWL_MODULE_RTC, rtc_data,
+				  twl_rtc->reg_map[REG_SECONDS_REG],
+				  ALL_TIME_REGS);
+	if (write_ret < 0) {
+		dev_err(dev, "rtc_set_time error %d\n", write_ret);
+		if (!was_running) {
+			ret = write_ret;
+			goto out;
+		}
 	}
 
 	/* Start back RTC */
 	save_control |= BIT_RTC_CTRL_REG_STOP_RTC_M;
 	ret = twl_rtc_write_u8(twl_rtc, save_control, REG_RTC_CTRL_REG);
+	if (write_ret < 0) {
+		if (ret < 0)
+			dev_err(dev, "RTC restart after time error failed: %d\n",
+				ret);
+		ret = write_ret;
+	}
 
 out:
 	return ret;

