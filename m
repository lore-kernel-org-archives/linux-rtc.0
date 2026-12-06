Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=3kQN0fNuD7fdsfyEWew/Ozs7FiJQlpAg5HeFJ549wUoS95jFmVAOMEhfrkCPMHJa/a+d
	 yo5xDRdSH68ZRvyibQyIRWg7quOseL/f8Gzrg9LngefM43EjOit2H6mdvh599Mb4Kd1nr
	 72PMAiBUN/VRe/zwZiz1iah0eAf1ZyC1YG/y+pagfYu2duEBHLiMNszVfEw3jDU3aIAfM
	 XRIj7ikYrXG1p+0zNDddSRhp7KuhEhyVb71+sjY4IQQtHw4hkB4+DeuD1ZuaI7nL83crD
	 +e28mMoa6p6105voNCTu78VQB65FCskEGo/RYGGr1473cNTIL9WGCuxI+ghcm2Rs4NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=ksWBIQldQW0EWhG2LPd7280/ioMVc1pqzSjhi+J6BRvGL9I8iZPLa+gruGtGe0KwLlr7
	 AVNs25n2ZZgmDTlTzOPxciVVCzZF5hiTz8M3NnCG1rleEyxaW/PD1EXOcdyqreX+9CRkR
	 U74CVbnqZdZw8V05mnGYrs6V7QVyzcj2BWAH3tz8TDNPamLZfNka5yIUGvBkMnRpO1Nw3
	 bcLdyw2hjJ3vMZ3o0G9p8qriXxlsyyms3iyKLnXYX/9QiibUri9Q7fjGrPMaHwhtavc1z
	 uUZhchZilh9LKRC2dhFABrFYd3TYsGwrrw8lzT9HSmIePjsWpNAn5zQE2aQaz2G3fyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12830606A32F
	for <linux-rtc@vger.kernel.org>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12830606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5df1f13so2512481c88.0
        for <linux-rtc@vger.kernel.org>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=l7BuU2TY8aC0xOjIS+s06rmOq5cmWSEaxri+WiQHr59634S+b1BIc5ADxLRNmQu9HZ
         GWByi6Y6laH7P0aRHOxcx0vJr0iBzxi5BktnMlVAA/jftEnWuKGjyKWJPNe9gOYHkzG7
         CAik/OwBZN16HIWPo1KHszUOCf71SHKsVyd4IVq7+dgl7j+3zvbEdxLn3TuAVgbDAZ+p
         Hm+pfOfrtJ8UyP3YRC5d71nYNQYvVPb/qAXWv8v3XvtffWNWqTooUfe8bkYWJxfI5d7S
         aWBJqOxCgBbHIi5P6vKX3V3/y3sb08cGAAsmV71Xlsn8qVGPIpe7Nb0IgHAKTr+yBVf4
         8QyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=RHTynuASwWGBgx8Zs+jvMC6rSafYxSg4MZM7ZnBxkb8xk2SpABSidYNEtvqv9kTPBm
         SCUAx27TqKVHQ4awua6KLTU251Wv4BC3RNrpLaSWkiHifxPoxajYvuJeW2N9ysnSVgI2
         ngcXIGMvs36jEtLes5cU3llxQoXym9BkSvhA4PnAERFu4uKjoDWavP+psujRCO3H8VZZ
         9d5m1K3IZDAfZVzQ7+S2BRcGqsVerfYg7DLopAedVZ1NhVQpHLcj1t4qtSX48zmo46ae
         jDxenkVmCIs6yYL0B8bnZ5pt2XfGgiyNfBuE/l5JY1Ojpvx00rsJQGyKGQx8usJZlXor
         dKXA==
X-Forwarded-Encrypted: i=1; AL+hErFuEf4u41hHiB3Ej/vzFRBbG82HtaqQxdgoaH0wI3cr9ZW3hkWf9jmWu7h+yihCQwgEs0RqkddMeq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE++Fwkzy7ritSWZZe89MChPt8UIvKzvjWF/5Q26gbL96+6Xw0t
	2j+mTfETNdHAuOqmbIeXkgquS91mC2BbtGZKi4ED3ltv27I3D5X3XBg=
X-Gm-Gg: AZFdTZeWw0xH+QkAPaJfp/qreUdYUH51oSmXkpsH5NUJEKF21Gvf7jiEDOw6JBxc8WL
	GBh9YC3RVjYFh0lxTs7hYKyKqjMlIN4oAGkg6tQvGF+xUns3Afwea1C/8WeUgKZFnJMtJCSMghr
	CwevctTvqUX7XReWKdjOYc2VT2fbxT58V3AZTEWY53oFnxWvvfNAYH0ZPIDV2aw66OtdCtYHiem
	HvfLoqA57zCfixQsIYoP5HT4eqDEHnuYUz4psAdbcythogt7xcU8jxRn1VoRrexVCj6lWMSXCyW
	CCojPKQomXELzqECeupTuh/SE7LuywskbNuFIjBXudMavEeyTGA9KenrVOx7kYclchJVVt1bxkU
	D1/UxXK4yoVkSRE0n72SQxA0nCyVWCXhCagplSqDsgBDmPgNKi9r82Q/evVDyR1sf3gv9b0Drvj
	8nTVVREyv9hW/x5+a4i7BeIPlUeIdTyVXcJIbyhtW/8WBeI6xF7yn3ajfPDVWgoV07QnQcpiRMN
	7vwSH1PlcIieOzIo0SwWjIFs+rx8qIpbigShAOvXzKmvqpvBPXZIq2l5CxvqokrKRsa0+a+3aXf
	+tWDRy86hRgdHS0HYDW63mAHUEP4zgIVrgv4mDFWBLuSZOmpeBx5PVQ1PxobwWc=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
