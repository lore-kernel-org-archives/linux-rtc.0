Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295936;
	b=N8BkXr2ddBEFi5cpQvBZxeBr7pMS7v+0MhJ/eVacmdsUKbknHwxfK6c8xhUu1WxN+15y
	 pSt6Wvx0FZpurVAKP8xXZvsjNfSq6bjudjOs7oacuTmvRsnIzGcKRf4IqYAqXRxHh4xS9
	 KCDgCl5D/2KSnLrsuj8jKZ8i7Ox+WYFbT+dTMdyYZ11gTqIZM3VzVHDNTkX9O5wVFuwVR
	 bYdhJqG42xr0msDVTGRVNk7gewa/lupgw+MgBqf93wrPcoZZTh8C8U0vJ5lqMusZbrIpP
	 OjTCdRjxdiKYu1qDGITshlnXHYLmTOptZ2zNq+/TeNs5mpwELRhuVLx6ZnTS4ijIm3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=jYXxazJjQLxhD1NOlSmrTSc+Ld4FmofE8uAfT8CZ2/4=;
	b=PBclSbN1jVNv3OpOVPD5kalskpNP6qiVnayqB2qY3BK+uyldJWpWCz1TrjEoOWLmkl28
	 LLO0zhtrkE75hbqCypllMFYsDmnxNeFphDYLDrlIj0GG7vuNUm1oiWewFaYJuQyMp53l/
	 QKthwfvbnpIRzPXyDZ7IgZl80HkOOsBqvUYRUNu12pL/4CSqp6LAZdIywBVAs/TaXdsN0
	 kQc8akCXEGBqZ6tRQSokohiUrS5P9w9iMiRyFEfC9ZR/haIaoR3pFbfgrNZWyG5Zen3Mx
	 UDmwKs5ovUkVYuE2IOce0WVJ0hDSdG0CEudMd6YkwA/rH7Ae8CJSFEXOCg2ulXHib2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYlm0hnU;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDC3606A322
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 11:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYlm0hnU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f037bc348dso111201175ad.0
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 03:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295935; x=1796900735; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jYXxazJjQLxhD1NOlSmrTSc+Ld4FmofE8uAfT8CZ2/4=;
        b=DYlm0hnUMpHdD2jehtdSkuU1WLzb9vfEklmxidp6PranczXINsJCwTsNckb4f7c3/3
         k3W0gTVg/WRnB3No5FyQ9jJD4NH/Eg0FMS78JJhn/Eqh/DMRayOicGtVc0tEEYPfWY/u
         q2Yh0SutrXbp5oczD4iKf55E3VmpvcdgrHblHzTe0unEx52ltXx629mvDzpqsD2D+pC4
         76dXAChzZnxpnrU4FCGDLnpyZCZjA7okIofzqFf9hJp39O/hz0xLeTJ7B+2JUqOhs7x5
         /Y9WKitD0LJObQ29/KhpvxXFeNsTAHVwJUfuEEQkgS5ftuMTknChv56SYW9deEYpM3yT
         ocfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295935; x=1796900735;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jYXxazJjQLxhD1NOlSmrTSc+Ld4FmofE8uAfT8CZ2/4=;
        b=uGKql6Y3hPa3lhw+r+SS6UgnTfMkS6eJOLkA0cJU4oltZqDN+gwBcwj1vZURrXd1Be
         hSI0WKC4yKkVypWfylRxt0TTeXCaTmrIh1gr+nDftaR9CxDGAJtCX3G8iYWXh30jdRDo
         1TTxBtCLJ/dDJ6ypsla6dKBbNayyoSG51LpjplLZUxm7p2TX3zGlvYPBuZsMfNFIv+G8
         Mazjp1Z5+OK/i0F5FmNraJASwiam7ouSw4V5rcEAsn78peXXMSEZRr/ygJR7r1OHRiFZ
         qZN7kVpJqTM5R38CGYhY/LkwyPgLeUQYYm4Ksvj9y6uAjjP+tc5bDa+f5C7uJfdz8N+f
         MegA==
X-Gm-Message-State: APuU4Z/w+VEBizd/mf0KWCYabOiST34mbWZL1UYIlw0QGp/ICXiUw6MH
	RYm0a43+8lsNDRRG7P1tm1i7hgh/Qwtgw3x4MZ2rDfkkqxS9Ysu/xB6U
X-Gm-Gg: AZFdTZf30lhqcRHN/9+PdYxMgybEg6TKdiWrzeXeD5Us33HrdafwQH+ZIghs9edMCKT
	x1z5PHzdT+QGPD/jF5Gq7GxSdMyf1SIqv63qlwRgILZ4A0SI/1hlXgpjX/OScJk98fRd9yVv369
	uCNvN0fVsP5hc2FSachDeaLZcnvlrt23PkdfSRNAgxc9wzv16/K8vSnMXs+b94WoU23ov+f1N7Q
	SEW13mJSr0BpNQFmX9YbbLbmvMJ6KRcjXmU+2OUizOiyRaeirenN+XEAgQ4bohytYuL+ZaOxFis
	rMDQiJCHxP+ZWCY3f4IR8KLUZkFqwhB837XYvTVlnJ+DEHEYCf+xIefaq7vL366XKJPnfN70ZMw
	mjnGrdkraaWMrgRtQ1uleUSMMwrg4Z9T2NCQt6paYqcfZZ7bb/Z86SXZC3J2VP5ZBdiQDoirPET
	K5QzEiHwtvKo54R3dG4x6bhtm4HOgtJ7Wq/+65FTuJBzlc/p99+hmH2cXBRbU+mF6ecyO7lHLyS
	qibv5Zr7edoid4tVFZuPNFi8Kv51c6tTX4RnhaaXMHO7OWmsGScdBhDAJopLVouxDKtFBKZ+0O8
	jBC5FVVjEZGN+LSHuip/GUE3+nvqG4z3kwrtBGZJGaSOlnwaGGftlxWqPHKkv0tpX9zDpDi/lOJ
	lUkI2XXDGAW8NrptBoR+VJz8dTrsTZA/dPVzs7w==
X-Received: by 2002:a17:902:c401:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f18f603f21mr31673255ad.51.1796295934826;
        Thu, 03 Dec 2026 03:05:34 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm118845265ad.54.2026.12.03.03.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:05:34 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, Sebastian Reichel <sre@kernel.org>,
 Rob Herring <robh@kernel.org>, yusuhao <2025461029@korea.edu>
Subject: [PATCH] rtc: cpcap: propagate IRQ lookup errors
Date: Thu, 03 Dec 2026 11:05:34 +0000
Message-ID: <179629593405.27484.15275923845867532852@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

From: yusuhao <2025461029@korea.edu>

If the alarm or 1 Hz interrupt cannot be mapped, platform_get_irq()
can return -ENXIO. The probe passes that error as an unsigned IRQ
number to devm_request_threaded_irq(), which rejects it with -EINVAL.
This hides the reason the RTC could not be registered.

Check both IRQ lookups and return their errors before requesting the
interrupts.

An AI coding assistant identified the unchecked returns during source
review and drafted the fix and changelog.

Fixes: dd3bf50b35e3 ("rtc: cpcap: new rtc driver")
Signed-off-by: yusuhao <2025461029@korea.edu>
---
 drivers/rtc/rtc-cpcap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/rtc/rtc-cpcap.c b/drivers/rtc/rtc-cpcap.c
index d6c4b2730994..6c8fef531c42 100644
--- a/drivers/rtc/rtc-cpcap.c
+++ b/drivers/rtc/rtc-cpcap.c
@@ -267,6 +267,9 @@ static int cpcap_rtc_probe(struct platform_device *pdev)
 		return err;
 
 	rtc->alarm_irq = platform_get_irq(pdev, 0);
+	if (rtc->alarm_irq < 0)
+		return rtc->alarm_irq;
+
 	err = devm_request_threaded_irq(dev, rtc->alarm_irq, NULL,
 					cpcap_rtc_alarm_irq,
 					IRQF_TRIGGER_NONE | IRQF_ONESHOT,
@@ -284,6 +287,9 @@ static int cpcap_rtc_probe(struct platform_device *pdev)
 	 * every second.
 	 */
 	rtc->update_irq = platform_get_irq(pdev, 1);
+	if (rtc->update_irq < 0)
+		return rtc->update_irq;
+
 	err = devm_request_threaded_irq(dev, rtc->update_irq, NULL,
 					cpcap_rtc_update_irq,
 					IRQF_TRIGGER_NONE | IRQF_ONESHOT,
-- 
2.56.0

