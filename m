Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790029;
	b=2cQ9x6TfsOpNtjdnuhOEnB/wSHUwIK873j079Sg/ORz4/zOE9zCe5IAExz7OkRu27cwN
	 yxrY7CL+7OM0kWp+BfFLd5XXClTKQkKY4RxSGRSXM6NwuBktcNi0x23Lw+e4kxjhVC/58
	 N8TcVh7E9PlbMTnCr17z7339L74q2/dZZv8znw4jzs1pwvLH4FSP1KRf7pjnf+Sr2IGe0
	 x2r9vDH+Zj1wb5T4Vvg6UF8EVpZrx+yxCMtJMJYul2G6yK+qq4VL6UjXAmUnyBBuPXd04
	 wnGfOI4GbtPL6fY2FzR6O4OCNRutCGSYG22sLXsBJPQt0FuDrmyFiKdSPv8y2u8LeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oqvSVSW/cTmjdBeLYHgL/FlhmC3XlUtMoaEZBGNG9lo=;
	b=KyWHgWrVwal8n9yUDcOJ7jUyeA7HCNBJ5xbo9yTB8KBzl4z8Dsffh4YEpzaPL/ZRCia+
	 Z3dlHbT5tbcEw7ubL8myTh1FfjRgF6XYVF2b2cYs2hOmVlxLlL9xxqzVPvPHXRBrfM66b
	 YxZUi+CQYb/CcbyGFsEoTDbWUF8BLAd9/+JNa791P7C0tvvXRBm2p8AoiCshsXiO5SKp0
	 qkvGfFXz20ZhmXMrxr3E7V/Xzhms7VikicIH8GlOw518hxueTZ3j81B84MfOh/GJTpmpT
	 vukjoq1LB1NVAd18sUhQCcRsm1So+lqHW446ALL/8y2rK6Fg/laWjD15TJIph/QppVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDdefuAN;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BF8606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDdefuAN
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso72701671fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790027; x=1799394827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqvSVSW/cTmjdBeLYHgL/FlhmC3XlUtMoaEZBGNG9lo=;
        b=UDdefuANsZISAM2wBSaMlMJ+WWIEpD1LTZuMA963OExrV0omiMdm3SAYnwLs2d39l+
         o0OkNd1VrPxY9iHkt6x+WAue7zi2AfySjbk9pqOLq4Nksd+x4+lUN0U7zCNAy3Jh3SSX
         9Zhrw8QWawe6e/RCGqSWeyPP68fD9dhWXtPIRbyNtJyp6zOjS0/1zL/8xPQENvpeGJbr
         d2Yog/EZktpDGhjc/WmUoVM8BRL51LspGqPmU5Hj9+HT1Legkenu9HjbVpA789Ts8PFz
         ZeEi+WyK7ZbZX06xW5p3YHwa99tBTWyQs7xqVVzUjb68E9LL0ucURF8wJI+597RWoXgs
         WNZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790027; x=1799394827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqvSVSW/cTmjdBeLYHgL/FlhmC3XlUtMoaEZBGNG9lo=;
        b=iGYH/XBnNpcc73Cufx5LDjJc/cWp7T+TSV5LYrRNFaFtsXxXoMurdw7kqCDz3lPaXr
         e38biU48/OlrLiII7U9dJaXkkQbk3lasPdwW2V90vBek2m7mylX2z/vLW/QHgJfrhDDy
         ZfeCx1BTBBCXGN0+4PoEoimDie7lluPkxiSTPbD1j/fDYMcmI8rbtPG+LRzILWgEg0zv
         8ejEJ4+05U87ci9pqy8rcC9HZpLNG4IK2LfTqk8C/mtUpukzPR+Wbx5RPgaV1bhi1VN5
         E+wirgE8EpiDZgsAR0CQYuGihVwkduw89y5s3f0Q4La2qfbpcxJd1DH/Z1QFI1tZcJN9
         Fnaw==
X-Gm-Message-State: AB4q+uHFQyhA/6PQ9lURwja9csilqKZX0Dg4sL2vuD2qjTpyundpXLmh
	r9/9EPz9JFphgZ7vkZfhg75zQ4j/cLKiS2gOrj3R3HTh3pt5N69KmuCv
X-Gm-Gg: AZFdTZdW1SSqygrULJwXuk7DZA+e1lkBBPZuMKRviGwjdUKBdJCgxgjvGnW2ck42sIJ
	LO4tiaMO3kxcRpAc+esiGY6uqfQg14B1j4uTMHIZ/Ki2LzOZwfgUEFFuzIaSA+AvXPt60yccYdQ
	Kdx20G3AN25p3hoMN1nMClI3tGor24VYA893PNTv1367gkdayBhKpTBsWO4kQja8z8IIxnBb1Oj
	Oaee+92UwopY6VCn/XLDtipqovZm31E9GZ9u3TGoGHWm/+hMEZQyyVbGkG5cEVcrF3YGIh1rU8Q
	PCBarXsVn9D11sKBLelEew2yxgz1iIqw6mNglYSeINqALiYXQDpN4IpCOhdHj2x8PmSKAIj///G
	+x/QH5mBfnQ1x3PboOix+2WqeGaArwf78jI/Me+bjHrqDvARR+VHM2gIpNbg/pq96lddwJwF3S7
	h/rCTHQUPhBxSjC0eAKq2TXbsnk3yF0WmnGgzPj8Dk8w3fYcm8JXFKwhKJfQfgQloU/CHiu90ey
	rOWZDfXrwXGQfNCZxA5oooi0x6H+xZNzmVjv/o0FOHzh8Ig4yq7kYIHRMW3fGRI8r4hw/J4322B
	+eLc8WPebchlFp5zFN4ywrF7It/bIEkfZAF/sSPkFnvs7ibhlfkeZ+KSDI3KqtsCo/R0hQlk
X-Received: by 2002:a05:651c:1461:b0:3ce:ba04:a70 with SMTP id 38308e7fff4ca-3ceba040af5mr13467801fa.27.1798790026998;
        Thu, 31 Dec 2026 23:53:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.53.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:53:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 1/2] rtc: ds1307: report failure to enable a DS1337 alarm
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.44-2-liu1298662399@gmail.com>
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

ds1337_set_alarm() disables alarm interrupts while programming Alarm 1.
If the final A1IE control write fails, it reports success although the
alarm may remain disabled.

Return that write error. Keep enable as a separate write: DS1339 can
signal immediately if a pending alarm is cleared and A1IE is enabled in
the same block write.

AI helped review and draft the changes. QEMU/KUnit called the production
callback on a synthetic I2C client; neither a physical IRQ nor a
DS1337-family chip was tested.

Fixes: 5919fb97dd85 ("rtc: ds1307: ensure that any pending alarm is cleared before a new alarm is enabled")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-ds1307.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc2f181..d950053deb55 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -523,7 +523,8 @@ static int ds1337_set_alarm(struct device *dev, struct rtc_wkalrm *t)
 	if (t->enabled) {
 		dev_dbg(dev, "alarm IRQ armed\n");
 		regs[7] |= DS1337_BIT_A1IE;	/* only ALARM1 is used */
-		regmap_write(ds1307->regmap, DS1337_REG_CONTROL, regs[7]);
+		return regmap_write(ds1307->regmap, DS1337_REG_CONTROL,
+				    regs[7]);
 	}
 
 	return 0;
-- 
2.34.1


