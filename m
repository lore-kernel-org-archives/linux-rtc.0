Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691160;
	b=deJ592SiDsjR9tbHIb4a9VJcqzgDlJHgxr7iLalJwo5SC2g85wEy43A3lnlu8cWwR2JM
	 hcHXYfxze6t06sbfJxZrzsqBTOeBOeqIAG8jpqv/mXptkcgdmr4AqNxshHKTblawKkSyI
	 vwYwXwPUgUWD2XTqITiv2pxVExTWJ2KMSBOD7RDwnCa2GTa63XOYgLtiiSFuwOh21akv4
	 W2YpJijyvcElBR/aib5vcslj+edGNG1j9gZeMjMdDrUch6kQLI7r+Fd8uu754BgmK8bjF
	 E2BFnbPXNJN3Cu2yXqQ9ULE7nXJ43yTYD4Xmj/CHvx+CbkP3oyBLoMci2j3WpaxvAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5+INe4CBZiM3FbkJ2lcBfzodqASrJoFlSZ85ldsOEBY=;
	b=r3rwq37s4A6ozlWwgS4FNwc+SPLEGGMKPaxBCY4sLHuUDf1Zml77bJ2mEyORocNxmLZk
	 ERbedybd/O9TYIHo27aAq/sl7KgwiBla4PoxFM9toJJsWA1mBw98wuNqtMyxV3dQBS7qZ
	 nUQRYMT/d2l2gXPryGQZ0WkLV9MkOQS4ale91iZMtb4iccvlg1/Hhk1Es8KeaDf8gsC+V
	 irFgH3MPcETi6eeLNFEL5A2lYwTgEK+sU/g6vYgJNOOMsu9v38nS2LtbthiYRELsvXwI+
	 jU/0WL2q71xTUlOAxGaI3GKkSPZ6/E1/jrfXuej/vqKlm6J4bdh+ZTOIDy4mqsze/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWrhC7ZD;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9E4606A681
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9E4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lWrhC7ZD
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1308289a91.3
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691159; x=1798295959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+INe4CBZiM3FbkJ2lcBfzodqASrJoFlSZ85ldsOEBY=;
        b=lWrhC7ZDGMyo1SxbmXuJ+pS3zM/L2mkJOyr+pHW3E5YY3Pp1Iem3WVIUjLamg8rXWn
         JbXgS4Afw2qJejU+jdiGUxVYTHB+8kZYHb0LbGjcWsxC/YhsE636abQHBX3Uh5/xuutc
         yMKVXpEJg5VXJnT//Z1xg3hjzX6pls/70aqEIGg5OTOnp/3xYpYgF91KCWBB36dWruV3
         BNze1hz4Gi4uKnvLr7RmjnYGJOR247te6JqsoDeQIvFJQxRppJKF29hncPaOD2qXJjso
         +kQhU5CSM4keEoYUZ/BHMBZrw9jmEFQ+07r8miDjBrC91q5svC06yPkXxFtcJslY1IIO
         dMRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691159; x=1798295959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+INe4CBZiM3FbkJ2lcBfzodqASrJoFlSZ85ldsOEBY=;
        b=Z4Fj4QRQgCyyqhQd7ouw1W3RFKqB298DzfaCr5bvpuV/x4r0jgqp2t3VF2eUoyS1NR
         9YC80JnvAJqCCEkqO2YXVXGh8Wx0ZavJTME0FWfOilKUY3p6Yq7Pjt9GY3V4m0bZYcrZ
         IA6vNRse08HXCZsOUgljOvSnMnhvNBI6fen+6tFAW2xEyboVC6vsduNHrM92x6tPQgdj
         FIt8bvNnE7pQpV9sCzkyVwSZhr1/udYuLYB1NS7EsapUEU4P0n4ygaH2YhwV7oTAqLW9
         C3RBQdzFiDVj0+98miDKzZi3Yf5gw8dh3u9Zhcy/V7Kyaz7VC/UlNZX9+tA4Pk4JRlrZ
         4HPA==
X-Gm-Message-State: AB4q+uF+/XPpOIRVhBDQKzwVB5lDXt5aDk6o+aE+yaSAdaQjWZyf06xR
	47IlX/dX5STX6tEA3avGMhMgZqSxZATYGIzjqi8SrCBBm9CjodRhWs3m2uuLDvFxJBlYwuhU
X-Gm-Gg: AZFdTZftHZ66aAhwUK4/oxivR9Nq+7/MfKSNI1J2W01T+m+Bmc7F+3W3GDOLamL1x8T
	9PU69MB1Iq74obN9eXnAwI2qdVcjanmKhaUOnujJ/M/2byvsgs/IDYxLycUmTCyt87rHgblm8FM
	VsQfPrUfmc9DJN7TmWaCbA8MhA+IamG8hrZZ6TBf5JnqeXPDX3hoTbGb8MRaq+hSPeQRRazBg6H
	QPXjUxWOVCyDeQRPIHZVgoKRCm+9zp8OJZKhELdhyT8rpnH/zuxLiuIYBIGu1k9sLgASvk//UFl
	8emUtOdYqJF31bwY85RgY1pOCfOD0/g/vtluZ4zm182TDmscb1Af/l0+jvdEak13HPqXyx/enbn
	bKa7bgm5dtGt7GN+DnJA7zJlKmCtrqVWFWb0Kos9+YQv0P5xp9Vo+tEs8id+XC0hL4uvIIo59a9
	7FuhNih4EcvbXNuvfdy7nOS2ktNPQzdo8BNu4qnOGuZ/jwoRgKT5wFz/fKaUW7TsjtGFVtLYm5J
	ri3WONTsLVVcSz1ggyVCZNi8XjJpOR4ni8OnQSXuLHLCmcvBe+/0M5kCOWaVKXNHBbxhq+VXVnI
	cZ+DKxUQccMmnIe8qgCMQMf60x3SXT4IP++t6Xo6pAfkjWtNzgDV3SaLTBp2y/BVGPF7bzaTBpQ
	wo0GZetPeocIcq+iuzHozD/ZjKyeeqfouTrLy7iI5xZAjtubY/K+7w3mmCw34T3W/aMuDNL5dEG
	Yzdn0cbg04a10M/S6DdkI=
X-Received: by 2002:a17:90a:10d6:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3b9b404d244mr1042890a91.49.1797691159158;
        Sat, 19 Dec 2026 06:39:19 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5118778a91.3.2026.12.19.06.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:18 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	clement.leger@linux.dev,
	linux@kumba.dev
Subject: [PATCH v2 1/4] rtc: ds1685: Fix the day of year after February 2000
Date: Sat, 19 Dec 2026 23:39:06 +0900
Message-ID: <20261219143909.1935-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261219143909.1935-1-carsonwhite060@gmail.com>
References: <20261219143909.1935-1-carsonwhite060@gmail.com>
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

The DS1685 read callback combines the year and century registers and
subtracts 1900 to populate tm_year. Passing that value to rtc_year_days()
makes the helper apply the leap year test to 100 rather than 2000. This
leaves tm_yday one day short from March through December 2000.

Pass the calendar year to rtc_year_days() and keep tm_year relative to
1900.

Fixes: aaaf5fbf56f1 ("rtc: add driver for DS1685 family of real time clocks")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/rtc/rtc-ds1685.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
index f27d6ae4f783..5907c3018566 100644
--- a/drivers/rtc/rtc-ds1685.c
+++ b/drivers/rtc/rtc-ds1685.c
@@ -294,7 +294,7 @@ ds1685_rtc_read_time(struct device *dev, struct rtc_time *tm)
 	tm->tm_mon   = (ds1685_rtc_bcd2bin(rtc, month, RTC_MONTH_BCD_MASK,
 					   RTC_MONTH_BIN_MASK) - 1);
 	tm->tm_year  = ((years + (century * 100)) - 1900);
-	tm->tm_yday  = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+	tm->tm_yday  = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year + 1900);
 	tm->tm_isdst = 0; /* RTC has hardcoded timezone, so don't use. */
 
 	return 0;
