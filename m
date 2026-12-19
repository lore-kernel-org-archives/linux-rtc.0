Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695824;
	b=1sqruXsrdecie0M8KnQrYloXYhLcPhEb5AFLEMFGkPTLdEc8JnJXJeu74f598dTLGbng
	 FxKubZ4cPgROKg3uwi912TOyWz8Q1uJ1X6hNXs9hONREWoi9+e9UVG9Or4Sz0/utfqx+9
	 LOrf5yPyQap8kawTqmUIQR0QrUWYYd0vmAhOzdVH7z+S3OOLpFCXLsXb/59WXnNToM6eT
	 75sxBvLKZb3/r+z59dJjE/HrOv+n3apyT1qoKMKXJoQKV8R6oA/vYSCzEb/e3pGjoo0HV
	 kbmuIB5qptcuCMD/YNwMruNoX63aBjGux7MqH23Db+ZWXMb8ZkLJ/Q7xznXxIIk+9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
	b=NZF5V9TvEl9ipwwhnLaFGDHv4x4eA31SjoaY048hUDPvP5JG593oTckFu8cvZ5iRLdc3
	 FyqZ6iN2A9TSzPB3jKWm0IJvl7NhUmIKk0J4yIEYb+6tV5FuDs9EC6r9vgY+90jgG4Ffl
	 jRaGcZOWtJqKwos89Y9iWHjmRFSEqPLeNWFVubahKKX30hI1dCWjI+XBpjgS/egSsPNXY
	 fPLzGDc+6N6gE5+6rmxD7T9OwPK0ArfYUVwEUZTMYEgHLUbdf7aLg6rJYEmlsDDyJwgG8
	 b0s/zQa9CSeZEz5JLzzpe/iNp/658xwJ+VKyzeIsXQbKGJ2ozAtfFjnffd//kej5c5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B66606A336
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 15:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B66606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9zymMe8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so29473445e9.3
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 07:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695823; x=1798300623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=q9zymMe8i85sipkP1wbXwptC4SkqYaTpY3JDqKq8M84pS7qudWy6VS60ymUGeLqq4o
         gs6ED7jLU5XRqCkb1HLVdRjLOz/43lxApkvLkzkYD6xfcIhbA7D15J+7x6dK1GlfT2IM
         Gem9VzcdtOuZNCCJeko0leOiFg6m1S9Q7EGd6D4Lt48iyzbar/yt6WYfQyyKF+oZ/cwC
         13Wy013cqO5tTVQ/xWKD7aiTreOqbkWwUvARpO+bevzCLUKAI6PAiiY8xYsZz3oVTVYv
         FJ2SJ34cyCmXJ/p5nVihNFffhmyOUJM7Mqv+82aPk5tCycZa+/RCQ2ac6WC3ylY+aDCi
         ED8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695823; x=1798300623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBmumbOwTcMQ2R+JssvlCHA9cLWxzOW/lOvMXlpN0tk=;
        b=eHVxoK9G/1mFboYHToCKZwa62zl5dKzTGppTjGGYSNfZzZ8RrPzbOBOTt0obpA7EUz
         CsWbtBLbgpWXs4HE7SSe6FSSut1d1enUW6TLtY1AEGcVYJE40HC4c/Hss6G7N+wCYlFi
         pskHh8BNrM9B7uMNqRLGZkXV35J7x/qqXqb0emGj65GyvAuHkkm81ocG8OFQl1AzryQ7
         Ak/NhSaAXDIN1UKKjlG1FhNx9Pi1lmnEOIwdS1Dg7h1M1ZwKLgxwnS+Okpc1S7Z7TWVr
         pQtR4q6fw/n+sXx3vwI02LfEOits1M6E/4ypDbdMl/W0s5X8uPn0soTIGE6jYINdauYC
         AChQ==
X-Forwarded-Encrypted: i=1; AL+hErE1AuLTkos/mSgk77Zf7/XtBo5HxRS8GRfMKjSx6U77XiI/FrcnZbgn3fu8bjqGEBWHZVFWduRZuQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwrhmsakdqMWiHmjKDsV8PPK9aHKSmLuWd/4W3EY0q/oyHPU5z
	0/kbyoeQDe/phDR2fNqVTQ6b+EhkeD0vyVe0ulJA3uXh5KqG7XVsBGFi
X-Gm-Gg: AZFdTZeW6wh7GrY4FwkZS0qOehvHBP41rcNSU7vJy2dFKdQa3N5m8OlQmWJ2TEzIZUD
	ky5ID7W0yE2k4LEfx2Gig03CO8B05/Z/MqjwrQDPJtDf2fMWsDdHoBmJ+sJoNoE4a0xquos0W2S
	P5wFt3PNM7wK7wbVRHG6CiUdUM5kFOpgGtbrIonvKyLCfy8lbib+CJcmXHKWPewFfDkv6C7GL7l
	X5PwoSdTNna4DuKdUctmDJHLf6NtK1un0ZcIhTjowqWzjErnp8EbVW0FojED6NnKfsf8No0jNHk
	jhPwATm5vG/3LVSstrpzLh+bcv7mo+7zxX9rYKpuyBnmkHE0yhUQPV4XWFmVwFsU8of9xPowB+V
	elGFMAyA4HxjtrkFHvcODq5RFOCBfvGWZ/y1xCJpOWOnN2pV5Os7wJqtxnY6HIl2B7BCTzig+qq
	0xZI3kZoBEpJJsgsaW7yy5kiXREdZRAMwpT9ebyWGz9Uvsj0uQ1Xc7lhdRmKve0Lzd1orKTJmgg
	LTFgjK+ydyyK/xEZlhUGuWufsgTx5CjTMS5GYX7z3rS3UrW8KIgokLzo6HzI6S/JFQv8JduGRRL
	pG40lO31/7DPzwH/+/PJaWhOjsHKLqvyg7ah8rrK05hQM2t+OlWK9q6zghR8fXL0aD8=
X-Received: by 2002:a05:600c:46ce:b0:4bd:b317:22e4 with SMTP id 5b1f17b1804b1-4bdb31724e0mr32321875e9.4.1797695822746;
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:02 -0800 (PST)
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
Subject: [PATCH v4 4/4] riscv: dts: starfive: jh7110: Add the RTC node
Date: Sat, 19 Dec 2026 15:56:54 +0000
Message-ID: <20261219155654.97927-5-oo.hehir@gmail.com>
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

Tested on a VisionFive 2 v1.3B.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A
---
 arch/riscv/boot/dts/starfive/jh7110.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/riscv/boot/dts/starfive/jh7110.dtsi b/arch/riscv/boot/dts/starfive/jh7110.dtsi
index 82ea63f715..817898eabf 100644
--- a/arch/riscv/boot/dts/starfive/jh7110.dtsi
+++ b/arch/riscv/boot/dts/starfive/jh7110.dtsi
@@ -1206,6 +1206,20 @@ pwrc: power-controller@17030000 {
 			#power-domain-cells = <1>;
 		};
 
+		soc_rtc: rtc@17040000 {
+			compatible = "starfive,jh7110-rtc";
+			reg = <0x0 0x17040000 0x0 0x10000>;
+			interrupts = <10>, <11>, <12>;
+			interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+			clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+				 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+				 <&aoncrg JH7110_AONCLK_RTC_32K>;
+			clock-names = "apb", "cal", "32k";
+			resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+				 <&aoncrg JH7110_AONRST_RTC_APB>,
+				 <&aoncrg JH7110_AONRST_RTC_CAL>;
+		};
+
 		csi2rx: csi@19800000 {
 			compatible = "starfive,jh7110-csi2rx", "cdns,csi2rx";
 			reg = <0x0 0x19800000 0x0 0x10000>;
-- 
2.43.0

