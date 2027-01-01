Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790066;
	b=mcuChGB3YKZLgqUjFXWXWCaMeryYXcwT2zcruLBpPOT95FNzNMm63yTCVjy4a1YKI7GD
	 Hu7isArstxB2Fv6RGIjx/ufe1h+v9T6WODeSpLypo2swL/w/5l6JF8R1dYaJchIXRBqBC
	 RbUOs0uzfRwesolNzEnqd8SVDaz9wKEaa9nHarZUSOXNKoUMeAbEbF3lE32j3uqHEwhAD
	 Pb+Y8Fntkl/o676aucnz9SeHfSEmETcEG7QbBPSYHqqE0kOam9Fvt2ayH7dQTqrnHQ9hX
	 tynmOyDZrzlGtf/hilzHy6uPwP7WtlLYcwqMLX5TAI9lDLbPeOrpmurAcePN4rf8Szg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wEJySNDv7uQaOjufjoKr0nam4XIZYDeisa4UQuQ9rAE=;
	b=F1Jirm8B+naP7gtIZM9LYVHlKp7yGrwUQxbudb7vUuaeytIuWiZKIIubOjMFGwb1J2QC
	 aRkOhFGniK2HRb9quIZYXhEFvW+oS5+maA0QX/0QmTYr8zizCIwijgWbJWv5r61kZx/yt
	 f0Sh8vcCvaC45mnw/N+v0iCpV/ha6KAacebT0Ov8+FMoqQDNsptMEYIud4MauMdnqAqYk
	 zP7EVvknhL67cG7TfiYCvzlX37LAWI8QbDRy8mLSUJ5TPTLBl+4JszAeNlhDIawr9ue71
	 J8iWh5A1cQhs7qsw7zvzDEXH2sT8aA924mvntwRfqnU/T4bBdAnXjhOzeyXXnFey1/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q18bu/hF";
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F30B606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F30B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q18bu/hF
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3cf68dd5a2eso8120771fa.1
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790065; x=1799394865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEJySNDv7uQaOjufjoKr0nam4XIZYDeisa4UQuQ9rAE=;
        b=Q18bu/hFrb3L8ImL/yjVdPsR39IZC5pumETKqRfRKv5GSc9qb6vBQZnww+j4EuKnUM
         sL+skRY1ax9ABLLhRW46e6XmTte8V1LtJe4wElKP4Ecol69wk4ktt8E9t3TTkoeEejIT
         t3AATMKeUGj/PLyqN5y4vhuvH6UdfiH0RFtqfuxYbhX/IUFAtlkmOoU3waZOybuOvbBJ
         IXVOdFCqOYgKMSRFqhQtbg80iOatrP0GGG5fkCOZE+1FozGsJlZF1y+kv03KwY0Kexwi
         mylyg96f7SFbuH7UlahH3OD69r5i3BPRY8BvZE9QNT8jMuTJCc3G7/e2QK6QmSs23reo
         z9ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790065; x=1799394865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEJySNDv7uQaOjufjoKr0nam4XIZYDeisa4UQuQ9rAE=;
        b=mKzpKjbFMuE7NbK+U/oEz55ea2Bly37LSTr8SvQcqUNICA3XabAtgDDkVRcTP+Edn3
         u2MoC/ljU9mDdMsZenmqQ3LpCfm08Vaza+xhkKCWX1+m41vj97wQECuCWhb18ozma9m9
         kGa3Vv3kTnYIEjbDWAquNQXDQQYlXk0fYlPbZT9LC78xRFmlABagpyS6RSTRlGsQIInx
         HWVsHNqZ+JP+794e15jPyal56r32rTdpArdbGsCXoD1uFnvyU+5g7WIVDsDNPzcVG8xN
         fHJ8Gy1cQvvY7oAHYrnmza+NIdS80NRnu+OqiOQC2oWqdv2rIt4hqsQUmpbrujo/7gD5
         mBdA==
X-Gm-Message-State: AB4q+uGkWAHWq4VOw33B2sV4l7R3U6q4luwG7F6Qjk+iORU9zHv2rj0M
	UETDrjtIoYjCiM3kIn8+YMh0rmn7xxo8HA3sNyay7d/R96QE2LSLGuh/hbRFpZKV2TX6cQ==
X-Gm-Gg: AZFdTZdJirTK5X8nQxeLRQL0Ksu6+weWg+DauYQMV2ssekdSpKXo0FJHYrxtDyerXJC
	iNvoGlribBdPkGmnPQUZdIXhmvZXkJgY1UdNg9y6UYbvaCz0282OzeRjp22oQLDQOOKBh2JsiVi
	iE9I9lGJIh2qKUwYp77r1g61kb7SGZ1pSHKKRoDpumk5aJOxjbh6r09VEeYkJuJ5pmgzYzXVc7/
	dIB/7buBwqoghm94BFDOqksi7xibl2iAYbGX455n7hSeRvzw92xhcCrXdr/semXsjKSFBj73LbN
	EqCjxRlc2GUPs/cmVOLy4uxkzTb6c9gPnqWXnZGnIhHQQdAGjZprlLaVONXEGU8WAqpohh0GwMM
	95iBFj8z6bFReJoci/p1tJaUKugiK24eJ2SpI0N33qhJvEML5Z5aUb2Cb2QKYdug2wZdfeDG4Re
	J4Wu1t8fxrzwx29P4Baut/2/cfTMxMBzJZ04z4UxWEfB/l/b45zEUtcxmTdq/M/+ZXQpkGl7T35
	cttBtueaCq48KMBg5O52XnU5kWgKwyW+sDk5kCfv87cxZgbYD/G0eFqECmz+NQ42VUBmGXFcfBN
	ZRfxeifquyUtISbYS7TvYFbHx19T9aaquQ1mGZoLkJPVQ1zLYSk=
X-Received: by 2002:a05:6512:12cc:b0:5c5:976:a185 with SMTP id 2adb3069b0e04-5c5a4013b27mr7600934e87.62.1798790064484;
        Thu, 31 Dec 2026 23:54:24 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:54:23 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Biwen Li <biwen.li@nxp.com>
Subject: [PATCH 1/2] rtc: pcf85363: limit set-time write to calendar registers
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.66-2-liu1298662399@gmail.com>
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

pcf85363_rtc_set_time() reserves nine calendar bytes but initializes
only eight. Its bulk write starts at 0x00, so the uninitialized ninth
byte reaches Second_alarm1 at 0x08 and can change the alarm.

Size the buffer for two control bytes and eight calendar bytes, limiting
the second write to registers 0x00 through 0x07.

AI helped review and draft the changes. QEMU/KUnit checked transfer
length and Alarm 1 preservation on a synthetic bus; no physical RTC was
tested.

Fixes: 188306ac9536 ("rtc: pcf85363: set time accurately")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-pcf85363.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-pcf85363.c b/drivers/rtc/rtc-pcf85363.c
index 54f7ffca239e..0029deaa5669 100644
--- a/drivers/rtc/rtc-pcf85363.c
+++ b/drivers/rtc/rtc-pcf85363.c
@@ -178,7 +178,7 @@ static int pcf85363_rtc_read_time(struct device *dev, struct rtc_time *tm)
 static int pcf85363_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	struct pcf85363 *pcf85363 = dev_get_drvdata(dev);
-	unsigned char tmp[11];
+	unsigned char tmp[2 + DT_YEARS + 1];
 	unsigned char *buf = &tmp[2];
 	int ret;
 
-- 
2.34.1


