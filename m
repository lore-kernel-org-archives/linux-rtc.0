Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811507;
	b=mlA7APxh/1PF4BwF03pTwiIBMkjM5mdIzM8rsOV3FJszycJsLleK2hKgP2RSBRsSAHPa
	 r4eGA94AZSUlKLpWKgOfSAbpW3uDpEcUpWg1XysJVg9ttyEnOKpk/jyahKZs4ZxaKgOnh
	 z+uBYDLs1+eXEJKANWEdGLMotVoiSyYJjiiI2ouVA9U04+d9D8KmMC8SJv0ZYKJVCj8nw
	 J9JEz39cnFz+ZJquMGY6e9g+dpWCX2oQkJXrBMJDlTtYg8WsYIU8gmi7JQu9IHvAhPnjD
	 Lx2JBWSdKw5SdKOfstbfkIk6AkYRoF5w9EN7aI4u620to/ZKt7p6Ubi8ezcBlTTk/Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
	b=w1OujbZPi25ZFZ8e+GKNlm+fit5HsbKvwWqX3On+MkwBqcsukaMzHFebZY3MrDFiYxe7
	 Zcf4APZmmwkHMIPTUmA1v2FUkRPNtWM5pfx+C+y6mQxXyH46FFE9JCoKB/webKkxJNnxo
	 Hvbd18zYGpBf8BYO0wYPZPEOB1LJ22m10QcFEXtVUst3xKTxTXoHv/zrJ8qBVBg2O3Y3o
	 Cuhj65mJvmp3o94tiTASgpR+mmcIiVbNcvfoEFn7bCSfFR2gme87zfeTd6F1eLqBAuZ7I
	 39fo1T25jMNTEsorlEI+ztbNBV3wCW77V9P5Pt+F97z3RXZD981d27TT5SI1mMcyzHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6505D606A335
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 00:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6505D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCfEPvX+
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so31898145e9.3
        for <linux-rtc@vger.kernel.org>; Sun, 20 Dec 2026 16:05:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811506; x=1798416306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=uCfEPvX+NaouQKUJrqdLdyVJCBYdXkTm8GvXuyHauNUGLE0uDSVBLrotEYLs1W0Iev
         0nWgdIM77xUcuMNbbuErszbd30ixL+LJPkohv2wVWLhcZzhgQmFAmqw1sHD9ZtBzi6hR
         k/B5INhr7+nzFk3XXAaWSl3jjDfmgKYtA30DH+suzRmFNEsrEHpOxLI5QCd9fNayHqDz
         ZarUFuih5vwJNZfyvglLK8wgL1IkGEJCUkT3cv6M95CpVkMJD5eflyFWkvO7Jl65cDjN
         A18XDovs2y9W9eso83CANKeM79PPShXnmmwYwB0qZ3j86jpdOJh5ghC8COizAxHol0sj
         AEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811506; x=1798416306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lewQhGSDPDdU4g+mJ5Nl/zRGijkmlPTN0e4EKoYpw8=;
        b=tyo6VDsXMCv+rC99/WpiIItk/M2uH8s5lcfSRkrGQDVG+lxnQzN+/hKCJxjK8Xh+Lb
         xyd5BBwiByssGvcYZc93oCioaEGnihqHgT0KuD0QBqmuYxA31vocLIGZv3B4i8msUAYj
         f+lCU+TdpPvwapeu2bCU2kUN/6FUZevDrPS1Lo5bBBuXjwcUdl4rjKTogEjaRiA2+Jma
         IM7IA3wzgRnIGSS+e5QevoSboZ3goQy0OYKzcktNiLoepMnh1vqzFgoeJwe2nQzNT+gs
         /Lp6oO7Eos0zcTWFlh/tsSna1orPTPra8uLWMfVjh1IVt0GJcNA9306hCsx8xUM1U3Tf
         RGOQ==
X-Forwarded-Encrypted: i=1; AL+hErHi/Vz1qsEf+qxKyg7pPYFWp0gULep5QL7siDVWKWOFrTRVo6PnxsjfqkHdi2cMJG7KGayhNPRS57E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRmhxlwjQjkIRd4qD4JxBo6oc92+pHeWk+TIlAMSonc2La9zWK
	bn6kh1r+8WtWEjZ+wEgmp9OtT0kK/HYWip/zZniayxU0JgSjoA2m8jyp
X-Gm-Gg: AZFdTZdPME6rX42BXDKGh0ST4j0U+r1hIPvR2Fqz1+o6Q3Xya7jRj9p0c1B2vFHD0Vm
	AOCqbw+HyJYWBhzSvAQsI5iI/m9wN/Qi66EvYnKrdbFTjkMqHPPvklXw6Kzm3sspqOgyfQPsJfi
	Ma2voRv1aknJwI5BDL0F838R4ZhLTaGFI2FXderzA8LEu3yrJwFgL/Ih+TgoMda1v9axdGWFjIE
	qR0A97sJBP8nhf8VLT+dK6/IMzmbQs1RaSs9vBiMBB/AsExSSckczoo710+FcSg59nNrfJiEL2t
	S5THzRIoGcfrhD2a6+oKJKpGc8rm+qTuDlDq888pYA+CQnRh/MGXDlQVkeyrmnn8yKuCBAFsftJ
	RkZZ2UH6WEoq3G9F6MmaWwOjSk+B74kZbGEwyON+Whm5cJ5ZXIkRGHi0lDw9eXRxhcRkV0D/GNQ
	tjLlUEIuQOJguQJGf149nqq+oZpAi385PjFOIrTvqqOg2vUkmHvVRRkp/Ei24pNPq9MnoB37CgL
	oJfEDosdqw1EXb0sfvXp0gOp2uPRwJYnxxqiNywa8f1q3qPUFXQPg5RUgrFaFrBrNZ5zydPIH6T
	432qNzQey06NlMhnzpS9IyvxAuMFwGaZbO+mGTkVkBTHG2swGsnvP++1DZPDt0K7sa2qS0Wb9YY
	sGO6sGkQvuj8=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:993d:39e7 with SMTP id 5b1f17b1804b1-4bdb2540389mr98060185e9.9.1797811505639;
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm173369355e9.13.2026.12.20.16.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:05 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: rtc: trivial-rtc: add rohm,bu9873
Date: Mon, 21 Dec 2026 02:04:57 +0200
Message-ID: <20261221000500.765193-2-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add the ROHM BU9873, an I2C RTC, to trivial-rtc.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 Documentation/devicetree/bindings/rtc/trivial-rtc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
index 0bdf0ab4ff97..ea1883a22278 100644
--- a/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
+++ b/Documentation/devicetree/bindings/rtc/trivial-rtc.yaml
@@ -81,6 +81,8 @@ properties:
       - ricoh,rv5c386
       # I2C bus SERIAL INTERFACE REAL-TIME CLOCK IC
       - ricoh,rv5c387a
+      # ROHM BU9873 I2C real-time clock
+      - rohm,bu9873
       # ST SPEAr Real-time Clock
       - st,spear600-rtc
       # VIA/Wondermedia VT8500 Real-time Clock
-- 
2.43.0

