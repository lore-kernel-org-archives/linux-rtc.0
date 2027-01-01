Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790041;
	b=jvSZAhbwM+KGC5xkNSBQO7MQ9eGz6b/XAdCP/1wE7tNcI6QZBE5INkz9jhvobX23WJxh
	 0H+rwXNE2UCiHURlXyJVyeo0Yli/UX6EOTZNwKD6VlXKm8ApvVLBBz5hAYHIUsW+JxKsS
	 MJnVbOJXVqV/DyCPLWHt8FIYDzc6pBJSgq17/zETky4IRLy8uDgBuOZDp19HgQaFeMvyP
	 ytIiEQ4xM1ceeewiN4G7eYuiChDyX7ODSVBytUx47VguUzh98kYBUAGDW1XnORX4PA8n6
	 WLAm3i1b8AyEFcqwOfU1epf/vNQJt9CNUUjXydvQAFcvFBJowYk0G5VvrFWvPWR+WMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kzbMLUW0p8IDeFt1sWLoBbnjnpq7L8faQoh7gscWac=;
	b=18KbULVxWatWdGkpwVaVxKzhI+6ijli3mTpFAedzDMWgc0cnuwt4H5GuEOiFyrs1yOQD
	 31ul+SdVhDMksoAHbwIVwbo9IlwoQKtXP+Nl5zBg336SfSb8LOOvfFLkVIk1A1VFWNXzp
	 Gf84mB+XOB/pIu1zoYMVojNCOzPaoMz6pQL91sxrY/HtFzJZr0e0T6sAf855ykOgoKmZS
	 I/rpCE7R9xE3e2to6bDlCy00y+knzDYQQq0iKPw5Uq5QAlf/h6kfy32JLQtUpZVpsyfTA
	 rEKiKUidbcX/M2j4kDH2B64HHhz78hqHaUnEQcxUPWxo3lEYS5+vT9HOe2Tv456OF2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXXjfh+G;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B7F606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXXjfh+G
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3cf6c1f7a67so5525671fa.3
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790039; x=1799394839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kzbMLUW0p8IDeFt1sWLoBbnjnpq7L8faQoh7gscWac=;
        b=TXXjfh+GHAKBfk43EgCnUp33+/xRuoQhh/Zl9MzE2n8rv//tHHOl2GKCpk6mnJ23WV
         Om91Ht5BB97PDxi5JgNObkClF1MNv9JfBp545FzIsUPLfvrawod2SvC3XXh9+6/3HdnN
         PdpUjdH2NMTVKnADzXsqJ5EqDFux0nGSfVypKyEacSrEcJRu/6p6GdmEJebsvx8IjDlO
         ejQTpKxluj249S57PTFLmKKX6Ir+91XRIEdudxVvQuUQWRShfkvSl/bphSqIqMu8rhHq
         M3VBEVHFZ8bUrVmPBuRckhrLRORy4TmJKkOmE6+LghOFqbFg1aN4333OgJRSk6/mNDph
         Ogfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790039; x=1799394839;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kzbMLUW0p8IDeFt1sWLoBbnjnpq7L8faQoh7gscWac=;
        b=K0agK3stLwvFIDjTOaT/tLlVDDhUBAinqxJ9pDMAca5TNkaz5x/MOen/mkoVd43k0y
         ydU3Nxzgkc9u5rP9OSzL3V2L2EmI29+cMznSjeFOJxfGdmqB7QQRad7XOV5vFivqMY7t
         IQDXPM8Ejki4KpZksDV+3Tqqjrx93DceAJ5eZRFPQ9EuX+P8piw+2OeVwdEf063cQ6do
         TYcSI7eeIwnAbTxqogslrmeY/8MX2H2iae4eOn00NptdHOQZHhupBpzP3LpvW/0jYsIR
         DHxCg6v6fcQBolj5ifAXCGvzWGWgSZjjixvtqV+hG5WJnI/DE48AavHI/alpkMNU5xW2
         ni0A==
X-Gm-Message-State: AB4q+uG+wOa0NT/0D6iOz/bsSC5F3/Yxtp9TtXns0YXXWgojpa6wQqcB
	hs6m3Um5cT395xWRai+FXGfwSBVLZW4CqmCFRUL7f02+UM8nZgSeZ4JwW0h7/TWlCEybDw==
X-Gm-Gg: AZFdTZdH2tBtiQHI/TIrlErCKnVH1S0F7tXIzwLj+9YbZEO1OcEiEIcwaGMYvdtcBPG
	TkmnTfc23KPcF4mu1kHiR3U0Jd5bGWCuGPFw4cg/if93iiC7uEF8aPriYmzFeD3qSGGQL0ZNKNn
	LyLeTcO527gPWvBkFeES30JKnOMa7R0twjd/jn2i7E8uQ9H4B7UEzuvPJdap8hzWFvEzEs9uDxB
	lec0nwyR02PVUQ8zdu3b6hHIHsjot05qyENQA2JGlsRiIdkP7gLDhsZV46LskzsnvEk1zb3hQxv
	ziITsBChzc0XfV+8CYKZ2wYZ0ZImMGdIlxUoy3kkP7GEASa5WQa7asJC/fESti2QO2wj+vxRdET
	CUiDb1zeGbSn5bzxroeNDO/vljnAkxslDvmV92eY+APV9elkVW16m6ublB1B3pzyNa3ee6CEmxV
	lDCi80yEdNHV5So0BA43EEA9PLpGwn9EKXLmJFGaTiZww4uV8I4dj4vaTsuCjXWKdYROON0SP8t
	RdW6CxQ9mXcGIVltVK06Ih2aaV5du5tW725hB6i4QMiAPHHeZ+TmViO0uFIB3CxaM0evxYBWonC
	DVpOo3ppSweVCHHl1w81wVEOQ7wcY7ydVuo0P+NMiYudnZvKe1c=
X-Received: by 2002:a2e:be0e:0:b0:3c2:87a9:dfb4 with SMTP id 38308e7fff4ca-3c287a9e167mr78300481fa.6.1798790039337;
        Thu, 31 Dec 2026 23:53:59 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:53:58 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 2/2] rtc: ds1307: fail probe on DS1337-family control errors
Date: Fri,  1 Jan 2027 11:45:55 +0400
Message-Id: <20270101074555.44-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.44-1-liu1298662399@gmail.com>
References: <20270101074555.44-1-liu1298662399@gmail.com>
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

DS1337-family probe configures the control register to restart a stopped
oscillator and select the alarm output, but ignores an I2C write error.
Later reads can succeed, allowing RTC registration without that
configuration.

Return the control-write error before registering the RTC.

AI helped review and draft the changes. QEMU/KUnit probed a synthetic
I2C client; no physical oscillator or IRQ was tested.

Fixes: be5f59f4b67f ("rtc-ds1307: oscillator restart for ds13{37,38,39,40}")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-ds1307.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index d950053deb55..3ab4ed03eef8 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -1965,8 +1965,10 @@ static int ds1307_probe(struct i2c_client *client)
 		if (want_irq || ds1307_can_wakeup_device)
 			regs[0] |= DS1337_BIT_INTCN | chip->bbsqi_bit;
 
-		regmap_write(ds1307->regmap, DS1337_REG_CONTROL,
-			     regs[0]);
+		err = regmap_write(ds1307->regmap, DS1337_REG_CONTROL,
+				   regs[0]);
+		if (err)
+			goto exit;
 
 		/* oscillator fault? warn */
 		if (regs[1] & DS1337_BIT_OSF) {
-- 
2.34.1


