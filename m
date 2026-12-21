Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811510;
	b=iILPdTz1sKmjVg2iJ/mEQ7UclL2OFBanmsKXxNtAC0RA+23QYUgtW0Xkq6mYUdq1NixJ
	 N5UqqMlqPFE4AGQN3+zQ62IxnDNjVPi7Mr7taH/z8KEHFcjOgslDHhROkzVcMKdvdNL6C
	 X58DpmXlESLFGSc5XLP1fwcRZoytlIs/JiPn2zGvFY9SS0Qgp3YdrcVzd86PiILj6TSV2
	 0grZ3FrDRiWi45UbACJHzLqESt/NwSMgpJFgnYrcNuhEDIE5bvXkeyvoe1KaF6P/sEH/d
	 Yfj+lOKrmcT2yOc1D0BitOnxbPsR1g61jcbLnJi/DKmhrTw7YtyZWzglcp3xyOqNV6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
	b=g7qQMegOLP/cn6Xl2xYTFPwODHFIDhOOoRZ7aiZj4qFh2zJKjBZ1a5bgQXvc5BM+vsU3
	 01NdCz3P7+nfJg5gpehjFnes54DYJpcz7ppFEnfeMp1G/JbAPZ0Vet8sXy50Ht1kyT+wb
	 O9hJHSNjI/s4In/fYWjHjPubsbn6yb0h6tDn9mN2qg6PuLD8AwpRfMF/ID/MPdAwT3hLt
	 LNRvSWDoazHmywvd9KeYUCdM717XJfW+oci8jvHVJW+N4ot8guO4tv14Q0EQA+KeT0W/b
	 YgqaJlD5L5JD/u1HMcD+bw7qizlX2rV6Wxi5c1lLGF8O6fMm4SU0b5318Hnl0NlCQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00573606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 00:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00573606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso8212955e9.3
        for <linux-rtc@vger.kernel.org>; Sun, 20 Dec 2026 16:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811508; x=1798416308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=t+L+qC1f86dMQWBpmjMPXPxzGQtyYmOmslDQcEjtJ7+hz68TIBTI0PbDgtO4uxYhnO
         761wY3OuZUoemm1/lXRY5NTrLiF02sCQ7lUuezdoboFvmrI/7enzyOi+FzcqpRvpZL33
         SSZRgZRSZjQrFDefQWtrxXibhsGP8N5HifCoh5vG4i3jc3AzR3ztTdjwz/uX+3x5dAWN
         2UQjcWf2Pco0k6+qAXLtDNzdpM0kLvMG0L8hxEqyaSxlN7C/WBqDRXY+OT1vSPxs9XSD
         IY+3cMjQ5g48pxZsnHZItnMBv27cn+218OITHxOzWUa5ebuNh3kteb2lNmLrcaxcswie
         qYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811508; x=1798416308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=Qqi8XoY1NTni4Zgmk/q11Iq9cUvFbPHZj0A0a7Bt7Do7fzyJVMXBYGHgeARr2mJ0VL
         R7Fo11VECq24boPuNGICs3nuDp0vaEQI4AAvZnqjn8KYkzkWlotJcT+YkWoIPOqDGCm9
         wijQlsf+1gUAUEyb4QCjhNqHWfD6AoP4ELPED8hAJm3alga31b7dHp5CGwYTLJeIpAB2
         dgkEUot8+1URQqZElzZkh2BdmzHkG6VFR8CLxmLwZmZEbF28FE5WeArJqWQ9F6QFqpXh
         AxjfwmqSvGhuK4/ii2/7U1+QRjmFrzXIf+n0sv4gzcuU7pZEnLB/C1Zi+KX0qb/6g6y+
         L+3Q==
X-Forwarded-Encrypted: i=1; AL+hErGmBt34Ela+0B7SD7qOiuCOh+dhDeqV3QqQdRePagH30THQXt/eWky1svAP7sMJnO24y5Ge+JC8tac=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW4IiKh6Z0QjWScLh/cYqOseJWtOYBrAUfIaSStYVgrQKJsod9
	Isjus4HXsqoUcKv8AMdD2UF+//KJ57GaGpapf/a/1FS5YahVkbn1b0Eo/zZ8xw==
X-Gm-Gg: AZFdTZdpMq4ns4Xc4yw+TEuV71aJJBwerDL7rIemaEJxidNa8DEcn7ZJ3aY8w03Ochb
	X3cq8N2fysK/QdrKnJx81LMwV9RcCbriI6KJtxU/mN/m49Sxyr6CbG+0huekQbcDfhLbD5b9dUM
	67M2bJ6F0sBNqkz7my0JGzwNZPTieDcntM8adKU7EWmwULE5wiR/GPrCyedAvw2pwZrutseABiO
	HVtBogrsigXLczLeu1v+aPjYttbOMWEfxsMZ7I52S3mpsqpLBvD2ZjbGtU9urcWez0D2Bnutwhd
	D06V0iccNBTAy8Lz07WvAM9YHnRk8aEMmTAMR0bjF2bKe/yct1feNsk70dvUubhQAsft+vTvKrv
	Mg4qIP6KOQzX1isSQPZHX6CBV3509u8yyO62S54vHUWsopI/RGcQZXcZzUB93XcHl1BTCyvjmuq
	sWbk3YwavdbgvhBr7g2Biw1YDaud4k3cRo8WYFI06TZpJ3znmIGzuE7NhnSBPag1iUBdYadtJAc
	8X4P81OojIRBkkQ/aWYCteDRAxvlphWqugI1XJXBgkjMAAkBcnCm++yoS4IQHTJzweZvkmqbXn+
	2PUcHymOLStq0UnvL4PdMFAZ3Y/skalMmOwu10DtI7V9brOqJsXZrkIRB6uOqrK2jN2/sD+n+0y
	XvatewDvTUA==
X-Received: by 2002:a05:600c:6308:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdb7757795mr62181695e9.12.1797811508425;
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm144368825e9.0.2026.12.20.16.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] rtc: rs5c372: use the client name in the probe message
Date: Mon, 21 Dec 2026 02:04:58 +0200
Message-ID: <20261221000500.765193-3-michail.tatas@gmail.com>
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

Instead of adding a case to the chip type switch for every new chip,
print client->name in the probe message, since it already holds the
chip name.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 drivers/rtc/rtc-rs5c372.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index a4bd042908b8..f1416e9f5862 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -908,19 +908,8 @@ static int rs5c372_probe(struct i2c_client *client)
 		goto exit;
 	}
 
-	dev_info(&client->dev, "%s found, %s\n",
-			({ char *s; switch (rs5c372->type) {
-			case rtc_r2025sd:	s = "r2025sd"; break;
-			case rtc_r2221tl:	s = "r2221tl"; break;
-			case rtc_r2223x:	s = "r2223x"; break;
-			case rtc_rs5c372a:	s = "rs5c372a"; break;
-			case rtc_rs5c372b:	s = "rs5c372b"; break;
-			case rtc_rv5c386:	s = "rv5c386"; break;
-			case rtc_rv5c387a:	s = "rv5c387a"; break;
-			default:		s = "chip"; break;
-			}; s;}),
-			rs5c372->time24 ? "24hr" : "am/pm"
-			);
+	dev_info(&client->dev, "%s found, %s\n", client->name,
+		 rs5c372->time24 ? "24hr" : "am/pm");
 
 	if (rs5c372->type == rtc_r2223x) {
 		bool eco = device_property_read_bool(&client->dev,
-- 
2.43.0

