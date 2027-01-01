Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789992;
	b=DWLHSv0+EP7Y4e10Rye2+Sc52R5O3rELaOe1bkdPkTHAkT+Pk2q7hplwwnkMUIMPrrR4
	 lvVGVKUtN53U+86QpKKZCOLj7ukWkW9weSxH0eF4i7W5iUE9Lk7xbDV4qLiGeUjy080kN
	 GJ1s4RvEoPty0P1atwTxvtVCINaux28e57C5q0toof9Mll3TYiv4YWAIzFaFZboJnpwKd
	 AeSMOOk8WH6b1K89eMjbqvbGvjF8JcCH8razzUHDUJ1z1Y7YecSH1q50ftD1+9p5atVQv
	 NFB2MwUsnqIuIh72ymuwwBsW0z4XYejWEfjM0UHmJcBm8h6Uw5ovW1QWdiB4tSeevHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ew81ZcNdy0FZsJ9d5hdGOUaFjUlcPmimdl/P6VPK9oY=;
	b=DPkDRBlztZ0UAJ6f8B3M+uCJAOhnxOuwAgf33wqjY6E11hBvGE4CJoHKeerF1gZED6ox
	 RppQyPcy3Ys3kkmZT4hwwX/62oSqw/0PkS4M8n35dE779E9oPhbmWzP0TjbaFyuljxsAZ
	 Goh6i6Qh/3wXFOlXNbZbMFOTaaFTBEYpg+Uh9ar+dEiVgdTN7F16m9aUhbTclJTacf+iG
	 n46tEFC+LNM2OzD83PFUo0ZEHSAYw8NJebVDHi7TG9MTtTIEISfJhhvASoZy5bRJRhcAt
	 h5P3Wr2y5+SpoLW+Hf2znjuBLKyb8DAcqL/B8RLWd+wzIqBvvsZXxRBcLR+eG/+B73A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgjb49ST;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C872606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C872606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgjb49ST
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c2b7c03566so61566461fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789990; x=1799394790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ew81ZcNdy0FZsJ9d5hdGOUaFjUlcPmimdl/P6VPK9oY=;
        b=tgjb49STkhxH6W9iUwrL07RyymCe6Q22sRM5PORQhv+Ld3FlLRftsEZq8mQqPB63NW
         iFJAejBcWCa0dhMYSJQDipmK44LJGFBMc28t2TVD0Q4G6nmng1EhSf/4gB89yzadDCli
         tcI901AP437BGBoH4Nhk0l8odgjn2hQNG4I2obdmOqHyQ8Ttk77DTIOakxUhtCouI8ru
         ZABCiwua+XOea3aa0YlStlEKpBzjLLWT9T2cXze0/Qd9JpP7wbtIVccF3i6IpSQXO+Kz
         GpdPrFkhgBzi7+0vrQLpMBVPUb8UVXZ5ABKlgRYIpqklG4KZIywdrE6vF1bmAS8BsNQk
         TG6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789990; x=1799394790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ew81ZcNdy0FZsJ9d5hdGOUaFjUlcPmimdl/P6VPK9oY=;
        b=HoA1ZW5co+olgLkYNETqHK/ruJoseaRdiSIfzzf+ivm8K/cxTG/e5uIg7PBJK+Y3g4
         4usiOdYLNgRVNmJpe9gBjpGeoLB7wOxyhK+LfQ7evKXn/vMsFUY2mKIgtPz3aLKbkxIU
         90tzXp1mwxzEgtQtTkR9FIyfk4ASk6kXT+dCLXAYPdoiJYFCyUijjY00Af767YLjPA/Z
         d/6kHyswav1lSHXGnpNyCf/QIUkCe3je/6X1o6JrcAfo37cec5DkikvzYX6/sT4c0vLr
         yUnzSFIa3uuK9Y+G7wVrSdUe6poorvWy4AD8o1mdRVYvOOtSil2piQRUeXl1Totr85I1
         ynrg==
X-Gm-Message-State: AB4q+uHPpsCexvE0HiWtbefATqzGwV7CATSzN8Fy3SADxPMjSDDvdxQO
	jMwKk0upoP0KSi2msx+V5gqU6CXcdeoS9jBeBzBtDDI9RZ2p20rTxd4n
X-Gm-Gg: AZFdTZepX6bqxbgsKIfujnx5H+B2L8Gdw0VDRq7r5XygwgnDojiu/qAsOE8HcJWp8xd
	mSZLelApswFisbBZ/1i2TTwPp1c5aIIIvCJ+kQb5P4xbBahSS43U4mS2uD4j1C+TKIjIyt9AWRu
	dGJjgklik7EbZLbzSMgKMQEvChFGLWzRCAmCZCMpPHkWJQ/f+HW7zE9pqMMfwSOUjTJO46ZhN7E
	+c1tfsmk4xkTLIMkFIkEmjMesuDwUKMlqqaS/m6LK58hyx/u2f0GDYIYkfstbl5oFitlYhwuQMZ
	v18Jt3hlzstU5HM3X5Jeytb8lUcyJjjP2NYcRiyukwmIzXnq9vlY4vyzbwcQJNmJKvikXbzQnbF
	4B+fvASOoHZYsm4akbp+vc2pTNKNhcnXwBCnSf/+jp+4Ene7tK2abXlNaBoaZ5PkZLGRFn7mSLZ
	Xe5n7ANLt5jFsUqW/yuJFKkqRV9iCifVyWVBINWmLRZpI3BXYcITyGWD8RkuQm/cPxR92curbqL
	8ea/fN+g233QIIIY2wYzCmTYkt8RWoOqtJTzXopEI85PMtOeeVCBiciJlaHnlClU/qNeccKy2p/
	jI04fCl5QOcnsP3rt7M9udytHvWKMTggNZNWZZvgmGb5fP55W88=
X-Received: by 2002:a05:651c:4112:10b0:3ac:471e:649f with SMTP id 38308e7fff4ca-3c254b20197mr44750211fa.28.1798789990106;
        Thu, 31 Dec 2026 23:53:10 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.53.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:53:09 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 4/5] rtc: tps65910: restore prior running state after failed time write
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.7-5-liu1298662399@gmail.com>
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

TPS65910/11 clears STOP_RTC before writing the calendar. A failed bulk
write can leave a previously running counter frozen while read_time()
does not check STOP_RTC.

Read the control bit before stopping. On calendar-write failure, start
only if it was previously running; keep an already stopped RTC stopped
and preserve the write error if recovery fails.

AI helped review and draft the changes. QEMU/KUnit modeled partial
register delivery on a synthetic bus; no physical TPS65910/11 PMIC was
tested.

Fixes: 0e783980b84e ("rtc: tps65910: add RTC driver for TPS65910 PMIC RTC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-tps65910.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-tps65910.c b/drivers/rtc/rtc-tps65910.c
index 8b2f04dbaa45..534c2925dc7e 100644
--- a/drivers/rtc/rtc-tps65910.c
+++ b/drivers/rtc/rtc-tps65910.c
@@ -100,7 +100,7 @@ static int tps65910_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	unsigned char rtc_data[NUM_TIME_REGS];
 	struct tps65910 *tps = dev_get_drvdata(dev->parent);
-	int ret;
+	int ret, was_running, write_ret;
 
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
@@ -109,6 +109,11 @@ static int tps65910_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	rtc_data[4] = bin2bcd(tm->tm_mon + 1);
 	rtc_data[5] = bin2bcd(tm->tm_year - 100);
 
+	was_running = regmap_test_bits(tps->regmap, TPS65910_RTC_CTRL,
+				       TPS65910_RTC_CTRL_STOP_RTC);
+	if (was_running < 0)
+		return was_running;
+
 	/* Stop RTC while updating the RTC time registers */
 	ret = regmap_update_bits(tps->regmap, TPS65910_RTC_CTRL,
 		TPS65910_RTC_CTRL_STOP_RTC, 0);
@@ -118,11 +123,12 @@ static int tps65910_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	}
 
 	/* update all the time registers in one shot */
-	ret = regmap_bulk_write(tps->regmap, TPS65910_SECONDS, rtc_data,
-		NUM_TIME_REGS);
-	if (ret < 0) {
-		dev_err(dev, "rtc_set_time error %d\n", ret);
-		return ret;
+	write_ret = regmap_bulk_write(tps->regmap, TPS65910_SECONDS, rtc_data,
+				      NUM_TIME_REGS);
+	if (write_ret < 0) {
+		dev_err(dev, "rtc_set_time error %d\n", write_ret);
+		if (!was_running)
+			return write_ret;
 	}
 
 	/* Start back RTC */
@@ -131,7 +137,7 @@ static int tps65910_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	if (ret < 0)
 		dev_err(dev, "RTC start failed with err:%d\n", ret);
 
-	return ret;
+	return write_ret < 0 ? write_ret : ret;
 }
 
 /*

