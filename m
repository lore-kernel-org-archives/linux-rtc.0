Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695820;
	b=0F6oknlIjX89e428P1YNluakriBE5AZ19lI35RSCeN7gHfx57mZ1FVtAQ0MUns4BvHm/
	 k8ekcbWF32b6F54WlOXzUPvY9vCritVBJ7GcFWOEHeG6CYGoVqafTNDSfVObAyBTKtEkb
	 VwuERrNaf5dB4juMt9J8EXHUgImC0UXI8cAEQUZr8WlDGu2VqmY9x7YDMvt3OBkebsCJp
	 4FMVTc2r42zrrNV87VtBFo8DQ7eYOekieXP9pVuF8ZeZsi7KUXGwD1a6gQxFjXKYLZ6ck
	 20MbpL4At2Q1KuUZjYUdUjwZyzZgiybcn0S6aQwUk/3CWeZv8rc9WvraFZRFZan0vXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
	b=uZUE517gdncWxrRfb96oaervRFhZZHAQNfk2kEgdhdlXawfl1X3sxpdvugC7zJ4aufZt
	 rm74MwyAzTr6j74QZ1oopYW9pzXAMdK8dMKovE6n2V5F/Z1blMbNTUTay6++KKTSUEOA0
	 6B55JQc2hksBAbC3FJIT7KRQNTQyL2mfg8yQHW18VDqiNMuCmtg+kOrGQzjoDRz0v+00h
	 q5GO0HOc0WMZvgYe47Imfgcl99QWwebuzCzqfyUbc3+Z/Vp2bqwmx/L3TlOIQHJMOZgfi
	 ceO2U7vdMSLAraPSe8VG/w9UcFaC+MaH8vhXaD3ZIXwFJm3p7g5U3Zq/sBd/MhSs8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DE7606A338
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 15:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DE7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SdGiCAKz
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so22460635e9.0
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 07:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695819; x=1798300619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=SdGiCAKzCYmZ842cMdjsSrAXGQgO+BdfriiEVQyb4xQr0KYwRkUNUBWoj+3sdQLSIw
         Vc61W/ay2IZ+tIMELJSgmAJNbG8ksp7rU2+TrxC1IxWVQ4f7YT9yVIODiGuZSiFNGmg4
         f88yLdE3hJpZex80zugHngbCGzWBKOXy63X1KzWmarHbUbvhLFyOTAtQUbqE/994LyDS
         ZxmzXjibPMEqAjzVxlURNm/nmwC1YyE+IrDVk5QLdR+5fsZGdr7JI4Ds/XLgqAdEqQDz
         8QM4fUL5qc6Qifb6RfVNZu6F/IoRoGmL+MtUxM75zxWxBnemfgakXb54jYTy73s3l8wc
         7xkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695819; x=1798300619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bK6XBFz3prwmSthn2pvCUMb7FvbCqsuibA1u7f1xy4=;
        b=AbjpEXeFpNCamDc2Gm8O6BgZOIhf281jo0oL60PAjveTDLhHc/j0madglCj6nzd+4/
         1rqCK19Ln5vl16JLEHl4/VUYhxDXo0DOPC6RIR/lyhVUDy85suuzHrnbTDK2QvpbddLH
         roQ4iBoLhWCaXWAjHhKh/NklCENTPYmhAMtZawUi7v9sTbUCYDwR5BIww1d2n3P8gilL
         qf3z6rcwb1l+xG8VZWcmj/0o/ifEFzOoONTMbWA6Lv28Gpj7JMmTB8e0S+/aFBKR9XnP
         wNgrav4k7jikQ0gdG5e/JymRjn8sax0eJpWwMfFOiPhVFEWb3Fqs8fpGdXR4C8aQDY8b
         Y6Sg==
X-Forwarded-Encrypted: i=1; AL+hErF8QbK7n3Jshmm2LYLCxvEtGheaohnE4bZBVo3SgXq3dmByLfcYQEuGIZ4fOzuiKWnH3Stz0z5HuQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9KYYnytdV+vkGfw4V7zTvfa9pUgyqSdVi73RuTk07/V5CqF/Q
	tdf3efg3lfTdYs5c8pdhDXNGH2yc68quoVvg+UmGFCO6B59XvsAxWm2d
X-Gm-Gg: AZFdTZepk2YNCb80lkI+UoUZoxbr2yHRrrN3Eq3AW+H4tJvBuOnmilOPGCNSYZ7gpua
	wrg1FcDSuox2IkhZ4ZSv4sBRC+XDVKCadjqWAsuL17BVeZIdUFQaENBIM14mil3oNNjr9TT6nEM
	t8ZqdQxjNQ379ajJp0G09C7qQphk67IIvgTR68CqQ7p2x6atK7xgLmKH4nmGlckVUS9K/BuFd6v
	jmKLp+iH9wos9G1NyDt6Zl+uUm5jMKYJlCag+ojpq9o9qeQwdGTcLYy/dRIIQETWr5Qe7s5/vHt
	PEoNANraMFbKUdtQhwWZyNsrwrab4417kHb0nD4iiu64hhiX1zyjxuB7pUAVuqMpwZR/C7KOWDX
	rzgvwI8gdDpIRxchej7ySpNkPDUCDdVOs8pQCAxjUwqCIw7wT3HkEY+Y9PbtEmSu9tySuqSgAMH
	RHbVInHTRi1fpHUI7bAJvlIYtRREzi28HT3htuf4YIHPbPBhzF0pO1xe1kuTaRrkWjBwVfbI7RZ
	7TRt3GuuzQ8oSNoAOWc42nAg/OFq+P1As7mfsjFOmfx8A1xilHocNABRNo7/ajP5k8jCnkmx6mR
	ouPhGzIAFobR8e/ego2wtkzRSFx3gQUBCGX/uNJGUuqIgrod84mnAwF41M/CZS9EvVo=
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr25116195e9.1.1797695818893;
        Sat, 19 Dec 2026 07:56:58 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:57 -0800 (PST)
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
Subject: [PATCH v4 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Date: Sat, 19 Dec 2026 15:56:51 +0000
Message-ID: <20261219155654.97927-2-oo.hehir@gmail.com>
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

Describe the RTC in the always-on domain of the StarFive JH7110 SoC.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Hal Feng <hal.feng@starfivetech.com>
---
 .../bindings/rtc/starfive,jh7110-rtc.yaml     | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml

diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
new file mode 100644
index 0000000000..ec69203f46
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
@@ -0,0 +1,86 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: StarFive JH7110 Real Time Clock
+
+maintainers:
+  - Hal Feng <hal.feng@starfivetech.com>
+  - Owen O'Hehir <oo.hehir@gmail.com>
+
+description:
+  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts BCD
+  time and date from a 32.768 kHz clock and has an alarm, a frequency offset
+  adjustment and millisecond and one-second pulse outputs.
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: starfive,jh7110-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Millisecond pulse
+      - description: One-second pulse
+      - description: Alarm and calibration events
+
+  interrupt-names:
+    items:
+      - const: ms-pulse
+      - const: sec-pulse
+      - const: rtc
+
+  clocks:
+    items:
+      - description: APB bus clock
+      - description: Calibration reference clock
+      - description: 32.768 kHz counter clock
+
+  clock-names:
+    items:
+      - const: apb
+      - const: cal
+      - const: 32k
+
+  resets:
+    items:
+      - description: 32.768 kHz counter domain reset
+      - description: APB bus reset
+      - description: Calibration reset
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/starfive,jh7110-crg.h>
+    #include <dt-bindings/reset/starfive,jh7110-crg.h>
+
+    rtc@17040000 {
+        compatible = "starfive,jh7110-rtc";
+        reg = <0x17040000 0x10000>;
+        interrupts = <10>, <11>, <12>;
+        interrupt-names = "ms-pulse", "sec-pulse", "rtc";
+        clocks = <&aoncrg JH7110_AONCLK_RTC_APB>,
+                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
+                 <&aoncrg JH7110_AONCLK_RTC_32K>;
+        clock-names = "apb", "cal", "32k";
+        resets = <&aoncrg JH7110_AONRST_RTC_32K>,
+                 <&aoncrg JH7110_AONRST_RTC_APB>,
+                 <&aoncrg JH7110_AONRST_RTC_CAL>;
+    };
-- 
2.43.0

