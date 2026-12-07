Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655156;
	b=jYKYaAlaTFFvjkC28ib4DbSF+o2HTWpf8GZ0UmOBQzaJeJCUKJzjI2J7gDvD7QnyBMzL
	 NuyGGWxYCGR0tHH+vXz40yNZL86tavDGJbjRgmhbAu6/75cp0XjYYkm8ltE6SskNFXt+h
	 XK4gk6uQjpm8X8LedCMfG72RPi6fFlEUUOBSJz3P2pcYabW7tYH3Cdv455eBtj2p0GcVL
	 Blft51kQNm5rxffVZeOtJIcP6ELb39o3ZLHBTErRErN6GmEWskXXjbBNVcsEOMlqFLsUG
	 wM6g33Cp20E2IZywQmfu8POcPX2jJpXFDEOI6HgCiBal2vrEoWuSq48Y8aun13zIkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
	b=lB245FE1/wXJf+ohOCzRZFkXZ+RsVBkwtWB2QQimUaW1a7YFx5C+Vauxl2ZE/VwwR/CZ
	 eqsHkJXchM8ruYNJpK0mub4dWsTWAPKkcLZrajx+zcxvyRtzwZgQdj55FY7Ice81oePpA
	 YrcPUAZyPfHEYEpgBrkLXk3fFuw7w/nSOPRT8WT7aASWSPiVsbvOxUoU+vVa75WGUYRZg
	 0CNopbTNXSyrIbRdieGftdwUUfTbkqbKGczP5szak0wKbISJOrWySgl0YKHSfxWZMa2HK
	 h/BwODWAZfJQ9xB81P1uW7xnO+FMDiEly6gKBPUsu74qPPAW2UNXNOO9VYjl/b+BftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD543606A322
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 14:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD543606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bE5hs59s
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so26960175e9.3
        for <linux-rtc@vger.kernel.org>; Mon, 07 Dec 2026 06:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655154; x=1797259954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=bE5hs59sSiPRCnGKjP2gAc3gW+0xbRbv0qHI4JGZNYHOjJ81dhVosQz/SPacUTUzTZ
         DvCzdmPtgZrJVVeDGONh17ozfM9E8+uvuy7hFtpQMf1vvWhGe/MGK4e/YQLWqmpefjdn
         Wke3vF/AQb+oq9siuVOTvX4eoeraPb23atO7l3B1COIuCPSEY4BVgdUEh5/LtOB4JhUL
         DIZKhdAYYhyaeS35oPJ93p4mYDrpgUmnNkgKOLIZAcl1r+VWMROEEoriHyexXZ5vzFt/
         L+28iT79QtJ7k6caXkewC99BX3P8/bZCGgG+Wwsz0jTZNuAVmDEGvGU+QiOU+G/iKLvt
         xBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655154; x=1797259954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KegdKGt+9wdD3nEbbBZeD64hNzrg01+Z5t6rcPrZnsw=;
        b=UDZL4Ms3uWrwDq1G45SMlbnjjUZd5gi5He0hN3ECC7LO2puBhoR2YJi1QOWUultIZz
         Oiv5FAH1PhlIRg0DjI1Ig6DTJRk8xOKXGKSvfdEXpzeLjvcEtwxDW2SBZ3vIsPt20m3x
         gmrsDCRbLMWy9MZXQR95aaz2s5eubGbuH+RUMC2WCUGC8K9AScQyf4+Znlw73ukAcHhi
         AgMEFR4daH+gF3yjmkIk9tSSVraGqXtnP/dtsnZ9VzDyYsT1X2gavODeSQn2eZcXhwUh
         sK5axICLUU5SCRp5Uopx3pCM2dxu6PAtNU2T0DPeUbFyb/dZn81C8QrbEktGWfXPLJJ7
         WoCQ==
X-Forwarded-Encrypted: i=1; AL+hErHTQxqaB4L97447So8jUhIA/kx1R/Udp6mo+SVSRrPC43s61pstgSwg+aoaakmbhDyXYyZ2tjH0kpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CYJejMHJMDY7WUGIJhl0zGszL0dOLfTtEKWmKlV4QPUNHTwx0
	jcIBvmFmUCNaKQoWZjS7AkbC9OG+P71WRzUYEzJC/ld5o+D/I+lpl7ug
X-Gm-Gg: AZFdTZeErS0rEvVjzZ/E/HDR9FFGJ/Y1vrfCxrT88OhB9+4zdK2WtXU17CE1M7ZjsAa
	MtaLwhyDO/fYn9kVI61/e208UpJFNOiC75wVaziI4Bl/nFzCieWLevO+RU/SWunUoqHvjhzNDhF
	HxONMAAUrPncx3PHKWz8s5HkZzf+ZXVHD2urnwl8yH40O38kOo9K0MaclSmsHGnWCmuDD5DnOO5
	IVwRCm0GwbxdHCBtsKUKDT77gH9ppTAQJBzzf1L8EVeWpmKYQWPRiPh2ukN+Bwwc2mo2ql22h+3
	Z6BxWXTihf2NvAbT38KmOG+UTbWxBoTu5i99kPCsmdEbKXX6OTQ6yaaAxWf1jUg5ovUYZe71M7S
	1KIQIDgQRTHrWRcIwW7CMHhGYqKn8uRuq3vj+U9d8sM/q5G1rKn9JnvgMamPuPKW4MY5LoQspyM
	mD5wygVpys/TZLVX7XMjiRQTyce2veJaVhT39fsidJnEOoEfAxMdHnRIjPsDv4u/1tS1Moj9Kry
	EmZxH3pEaAMM7XvK3J7H/Wd9oxODZH90alvlJhrwshpYiEzlv60jsFfYomffiQAV44nHEMMiWWh
	4E66392Slk928RNY4TCYST9OHUuVh5a3No/jSwn3NXmZUJQbsKOM9B53GIGJp5mUyFqnHnUR2hJ
	2KMmE6ySigADPJg+5+DfF4Gdbzloxx4IrdeI=
X-Received: by 2002:a05:600c:3104:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bbeb8c8fcamr232176005e9.12.1796655153823;
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm24220424f8f.15.2026.12.07.06.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:52:33 -0800 (PST)
From: Denis Pisarev <pisarevden@gmail.com>
To: arnd@kernel.org,
	lee@kernel.org,
	mfd@lists.linux.dev
Cc: arnd@arndb.de,
	brgl@kernel.org,
	linusw@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	alexandre.belloni@bootlin.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Denis Pisarev <pisarevden@gmail.com>
Subject: Re: [PATCH 10/14] mfd: remove unused rc5t583 driver
Date: Mon,  7 Dec 2026 15:51:28 +0100
Message-ID: <20261207145128.19039-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-11-arnd@kernel.org>
References: <20260909132153.1596191-11-arnd@kernel.org>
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

On Wed, Sep 09, 2026 at 03:21:47PM +0200, Arnd Bergmann wrote:
> Ricoh RC5T583 support was added in 2012, but no upstream code ever
> defined the corresponding platform_data, and there is no devicetree
> support, so this is all dead code.

I tried to disprove this and could not. On mfd/for-mfd-next the probe
still returns -EINVAL without platform data, and nothing in the tree
instantiates the device. The NVIDIA Tegra vendor kernels carry a copy
of this driver, but the board I found using this PMIC (Cardhu PM299)
registers a separate downstream "ricoh583" driver, so I found no user
there either.

One bookkeeping note on soc/board-remove-7.3 (1982025236bc): Bartosz's
cover-letter ack ("For GPIO:") is on no commit of the branch, including
the four patches of this series that remove a GPIO driver (rdc321x,
adp5520, rc5t583, wm8350). His reply predates the fold of
gpio-rc5t583.c into this patch and quotes a diffstat without it.

Build-tested on for-mfd-next (93360adf2793) with ARM tegra_defconfig
plus the four RC5T583 symbols enabled, then again after the patch: no
warnings in either build, and the rc5t583 objects are clean under W=1.

Reviewed-by: Denis Pisarev <pisarevden@gmail.com>

Thanks,
Denis
