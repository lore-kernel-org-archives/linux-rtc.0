Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695823;
	b=sDQdeD9ARI+lOSSOIb0kqgBnv9sHgVLJW6ThyqV+i6rqimvrWcXpthc6/aV10zMuhwPz
	 QJVDTU7GOehRCmF+u7qEuhqdbF1CoQucRsm+G9Gn+50nuFYm/jLy6sjWi/yqD1+0CnW7r
	 rX9jZBadMXe4VZrc8v8LyghVojE5O+fTZpNllT/7Ul7bUFg9WWZnl5EfTW72Iizfokdpv
	 v1g+WEyxEQ86085SLh66ZHRK9/ZhLMPKOuCEwhaRl431+hEM8N3M1JgGnCAB90692SJ0R
	 yoKl1WMmtJ5o2d/uKF8Mewz1bvoOvlo4Z+pO971ORI5etqKg7zkvIfkRwoAcSA02ULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
	b=IFeG67r0iYmuVyhZ2nV3ef8UaIW97VdxAvXn6hVTXaRFxEr33VcXcAm6+bb+Uy1KqmNA
	 S3EemiMzCivLPEiZHZOJAQo3tp0VL/PSIK3dd6+Gewbi8zYyecIA5Zr0T6o5nUG5Z13LR
	 2nNla9gocgAyVAQ/vGm0xkMjHS9ovkqv3m9zDdbINZYdtkqKN9+LKV+qobW7TddtGB72J
	 /elNZpZTBcWuQa4YhBlNL7fHEDx/Id1SKe+Q/YqPLXx0RmYOsZ9boUsoGDWnpfvg0oKzf
	 h9lwgAX5wU0zzpFRKpNyC8f3fz44nH0Ew23EEyGbiURE26NJAt//ISa5S9azNdlnb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64949606A690
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 15:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64949606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso2662175e9.0
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 07:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695822; x=1798300622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=ZR7FgmKQL1T8C7I/0mNobNk8BYQax3EXVk9GdG4XMV+CqUbPPuFJyJ2zLtt0jR+KBl
         AsQ57RVExG2UDcZSe0figaKWxeco0rnOhJ+pr3hQFvq9N3mhf1ttVD2hLo1GgY8DP1B+
         0wOJyaqqBGl7xJWTBnqUUBysOw+wkTmsiTb/skl27SbVg++VP6QYEI77EjWBre8yhqe2
         fe0JYkSK3D+27seFTXxqD77U0WD/d9LsGD6nGLE/TCFOzFcDvK2XIkcA6HjZfkidCK0Y
         KntkOk5HYuR/XuHVczWGHFcXpyGt4iPLfU/m871VGLPj2WLMowuJhYhDyDwUJNu3eFjr
         EYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695822; x=1798300622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=Ld0PWa4PsKorRYt3hk96NOiC/5Dkdl91guA3Htw2AXHGKnuprduVDLxhXNILdWQSel
         sodE6WEcM6rQfJOoOqtW1RiO4sqvsab/mSDxkU7wq32Vlknv38DiU71QVkak/qVo3k95
         4Ee6zPD+eNu8YhMxU6ym+iAbIUHZCmgex6S4h2NhV8gvscupO1laLYJxgnYIIroRXbX6
         xvlChjVcfx86/RKkoSbfb0+LueEBksgF38J6zdhndugm+4N4zzSoqXnM+PZs9MOP/KP+
         0u8pb44I7CBe9IfhVSQkxWNt2fm93gDy+7KqWJqrNZZQPM5NyKF8zOYk4Kf8ZPuhn0+/
         PMkw==
X-Forwarded-Encrypted: i=1; AL+hErEpz3U0X4SqwhZqJR9yuq3XtyVXB2/nlqesSn+AqADmEEqsch7ytzU4beM7ZU7cqkce+uXmVI4BxWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPByEnFdMOdQkjlaHotHs1/Ds6EeFq0UdzXaZxuwI7fBTX2v+I
	EyaUg2oxcQIb+oqpBGKkSFMic/33RYc3gbwig8U0ZNvaoaculYvb8po4
X-Gm-Gg: AZFdTZeDG4iKz6bAksIJFyQmcWsAE4BsfV9l9Ut2R+NxgvtxJnBHjOQlr1hfvx4CZX4
	t8ggUzuUbKflSnLhI431UyzGVusY0ViHmNj+9kGq3y/Teu3R26Bo4tmHNAHrIyBbE5d76cspXPw
	2ciJ1z7pZGc1ddmxaclNKE2bOPMKkW0O090hWWKRHqMqAXldsaeyFuPQT/pJRBUBbax4jc9r+dh
	vbGpuz/vIioQdhqDqb0joTYKiZPvjYgryJ8yqK6tk7re9dqqoIpNC+EoaUWWWdxiYBURsdRLPOV
	muuBgtu8oMuDE/I1dkR8kEaNAOWmacc3IsbqJ97Wl3/cRCRQ+WLYENoGQircgYuEwj4wGzv+Ucv
	cbOdWU5wSX3WSozFea1MqaIZdG73VmIvSWbOsWt0THR3SNpaxs7qpHiJQJwARgayoqdEPeKWO5j
	5vnhUCSK+MSpFUisM5GY16XhCI+Kk9ai3JTH6gqqz5KtLk0o1KfMqdUf2TTRal2deN3lV8cekgF
	ybr1fCwmleHedWeleHZqyJQL9eOTPhxL1tWv+Om/jE9oY8aAfnhzuza/wymVHsxuP8DBzWCqu4w
	ZWFljokWBHsnwfUnHsBHEy9sxz49thkEIC5PpMyVtHhCcrF9aU3+wRlusLItuvJAbk/jqnyyfU3
	UVUurQSRfLKSs
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr33182215e9.1.1797695821485;
        Sat, 19 Dec 2026 07:57:01 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:00 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Sat, 19 Dec 2026 15:56:53 +0000
Message-ID: <20261219155654.97927-4-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Add Hal Feng and myself as maintainers of the StarFive JH7110 RTC driver
and its binding.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075..ade1361b48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27359,6 +27359,14 @@ S:	Supported
 F:	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.yaml
 F:	sound/soc/starfive/jh7110_pwmdac.c
 
+STARFIVE JH7110 RTC DRIVER
+M:	Hal Feng <hal.feng@starfivetech.com>
+M:	Owen O'Hehir <oo.hehir@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
+F:	drivers/rtc/rtc-jh7110.c
+
 STARFIVE JH7110 SYSCON
 M:	William Qiu <william.qiu@starfivetech.com>
 M:	Xingyu Wu <xingyu.wu@starfivetech.com>
-- 
2.43.0

