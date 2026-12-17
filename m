Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516579;
	b=DRh6TrrT/M+DjBOgiCqSke4io1HxZf6z7lpcMAwWA4yYdz8cZK6SzetCYdyEtEglyTaY
	 A5mzyB7LmoDVMpjdAhd6VRWPqH9L2upAwqIdA+7ayOKuhjjc+nMs4eXJGMD+MfDUjYNI/
	 4xLEKzYdrx9j0jRkpGmXl8HhlOaS3Yhi61Njs1cyVuk1R1VGBOvCLeZehfEMdJxYhdRvL
	 2r3pRgtAU4xpnWbLvjswq3yCAQ/vS3o0tFwh6H8fabr2aHAK0+YHPFzVnzyM/f+baex/Z
	 LxZbsCml+oZ9JUY4ErrBJnDA1XdOIZt4MPx8Wk2dimyTPWJFS6FljTm0OjG63z3mXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
	b=AjbejMyAfcEcH3vLdKV/0VQmQxqe1kg419rOdskpu8yQqE7KPr97bwLsliT3c7yMrou7
	 NvfL0N0gN1oO7Gqg0MDsh+C1hHjnCVEmkunSgxngnHO+vR2q6GWVRNfc7ON/U4kWiiXLu
	 n1QAIMMQimPRNePpVYtWoXlSOzOwCItd9DHSg/bWputIXxT+A5ZEjjKGmz4+ov2SUbk3X
	 c37dBRQ49IG6vXp7PRG3q7hYfLAVeyWU1teZf/R8kfmLYl5Vg7LGT8Lhj1dmElkdVtBpD
	 DuavtfxvqBAFICvx3ymB/2iZn2p1MOMx2j0eO98X07lT1sKg8lb/BJ452eMJIMFBSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=fZGIXvqD;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32C4606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32C4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=fZGIXvqD
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com [209.85.208.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 7C0BB3F93C
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 14:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797516576;
	bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=fZGIXvqDfgSE5IqSqzUP1LotuJbxl+fjtMda+HSZTKZkkrwSxwgOr4J9N807KpnU8
	 Hb1/2br7EosUEioSqDikyqd+AG84e5MGOrYTpYl2ZOEZf6QwbYE4266fnYgsqqxjcp
	 UjQUenuW2HwDeQeUrvINYwwLmjeSapPvleQNgCPzPVEYxPr95ZLG0edMoHG/+XQmIo
	 JPzHJSSqWHNk76sRkJ/EiM5jPLN6ZAqL4lHy1Pna3HQBO7tsypHPVsY885UN6f934r
	 TQy5tAUabwMPTcahk6hfBhczCkqEAbn9/HZn6tul85K/ShDtbRsCQ+4zCvEjQ6JitK
	 lrkXBclf7Ri1DESg4AfKiW5jYmNxAhXZNqykrvKLwGBsBf+yc2rcbXSycUDAfhKsuJ
	 KRUQ2PmNA8ZMO7asHwQAiAadf9qMTkoXj2BquUMbzPo1EhaWN8m35FPZNJgUgR029A
	 X9u5cWOdtcY56uhtMHxa6ADOFEFtCAs4xz8bGxwOWYZvb2bxKIi27IxJj+aiqm+3IW
	 0dvXkElnIHttiy6QIUhUJE+alLb1QiM87hEn2d2dpU4j8diDbUUvmBhkUUssvHEIP8
	 4mv8nR0XAzEmMxOjxcCGO1vNQp8u8v9KLExJ9qjwI4Svq4xUHGLNDWx/rrGHCVshNz
	 4ddxcTjvUGVn7S51oCp+VxMs=
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ad003ca520so2896841fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 06:09:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516575; x=1798121375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMf1Gb+oB73g3LgXSK6QT8TApcT03h44Ll7lA3BpQLQ=;
        b=R7IPv4nS9T3Ebi8eqD4mDPjboRATCwOlYv7fB5FlIdlAjauefRoorzsXY8DsUR26Lc
         Hvtzjs2fgsutiHX2JisAZHYIWnkhJ2mtgRVl8/eR18K8QyCBOjEZJEnumpYy3GvigC3O
         tOxYUIc+1jIutVyjaSaLe9vOsENbN77Ix+yZW6J8EaXP10vggFDyrFFHbfOcRjMXznfW
         Hlu5FvUeKJoJ1lEXX4Kt46SxnNVXkyBJG/916KfA0ufrwHzkR0mI4MZ6xR/TO+zK1BvV
         AdIBJziS+w/QWt8+5gCLuJgdL4AiWaXX2rPgy085sHq2xVewAsG6IjsSQJgcbPTHV3LK
         UBlw==
X-Forwarded-Encrypted: i=1; AL+hErHrXsbetSanksQGyCs1BwHMoznPayffqH/yqIuiXtXSVeYxkZkq5+UehXWdkr3zZI26m7tr6RfoKqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC/AxkRgWLgwyc0SsaJZyL6qMcyzz3ZNtVqGux0MQNAYte2hTY
	y9azNmKrkw+PXW9mGRxTwStgmSIeVz1ouIBGdhRAzmk9Ws1MdkWPf2l39RxN5gOmjB3aFDlpM+M
	WzQsZSCf0iGXxxxSpA9p++2SWvfB9S92Vc7RrXXipApgnzOHGN7wUaCxtUovkRC0O6q+LvlsQyt
	T2Ox5kxHIeDHAQ
X-Gm-Gg: AZFdTZcICppSJQSOiG1BAilYwiNvxG+p4M6Mm/B9xE34HvebmmSbjfd1TSkiKsJ/Ew6
	oq2avpK1taZDjYseuO/fY+Hirp6MLIQoQfm9vC6sDvW7bWEYTcYUb+DWjitScamZn+myLcsKy3T
	cIRnzNa3L8E9Kz4Eph7s5wz1eYODCuHPVuPMrRU24hJB+MMMQxZmZ1C2NYo74mHIqfmcZa338bm
	yuTa4pt41xJYVib1iUD9/WLdgIfPoqSbLGCoIZXf4t+BcHJRNgzJJkjuFuGcGHTwjp8jU2OWs2c
	rpa+iBJUIaGq3NkuY4Fop91cvczHs/LuiFG5sxC5u3d91IafZSTN4uMF1cY68anc9OCn0VeHEXO
	uBvcHHAKG4M4qS4s+HQK43BMO6H3sOFPDqrXhc0G4iTXo/HaIhaJXT1Bjq0wtw34IrMg18mOSQR
	4K+RJ7TpWN5KrC5e4fLEAt7pKV46e3GwEAPqXr9VKsmfmSuImXczQtSfk577mI/qKewnMYTXsb2
	2ZzWVO8FgX8
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582766e87.4.1797516575179;
        Thu, 17 Dec 2026 06:09:35 -0800 (PST)
X-Received: by 2002:ac2:568b:0:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c55ac81defmr582755e87.4.1797516574785;
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c551f95c67sm837276e87.56.2026.12.17.06.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:09:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 15:09:31 +0100
Message-ID: <20261217140933.3599389-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217140502e89a3e11@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local> <20261217133733.3580666-1-krystian.kaniewski@canonical.com> <20261217140502e89a3e11@mail.local>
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

On Thu, Dec 17, 2026 at 03:05:02PM +0100, Alexandre Belloni wrote:
> My answer there is just fix userspace so it actually sets the offset
> properly. There is nothing board specific here which was a very
> important part of the userspace interface design.. Chrony even gives you
> the correct value to put in the file so a very simple shell script is
> enough.

Fair enough, I'll handle it in userspace then. Thanks for the review.

Krystian
