Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846387;
	b=1KxDG2i5SomPEDU9ZY9Y9e2bsIBrGf0FxwsjqPppVDlqCJ9KBsU1efcY+42JsXeXIQpg
	 2MUfscg+JwYRsLSmy3U+UhvEnzjtb9WD1XiHe7gXsAklrpKOH8t71VE6jRZ6J/YN0hU3d
	 GNcDc1vNyiWj3qypza47fC+FI04uBzeodh/lDqf9j2aheEkcAqwkgFksfYNSOf0gILT0L
	 2YNmPkjBLTkTOVWOQqIQ0StxU0eQAd5wIBTceGhbErdsWYIixR2akFYkwAmZ4GqjInSBq
	 2961W6AINW/wCL9G+m0/o2Bs7343X8jJG82J63WVBEt7mldHChyC7yExX4PFuW1AaUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846387;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=a19QCigOX3NDQdKRwoS4/PD8dr5xcoNVP0TSbiFOtz4=;
	b=udBSlpkP3GX+AivDw4zFMOdStJacjBb5NAN5asJ9Fz/6UIQC0jTcJ09Ik5QBEuwapobE
	 4E1yIQWS8Jnz2LDy1LvAewdLp83aDAMjITnJBOqRTTLXeL1l9u7M7O9c6UYQpGFEiAbB5
	 ej1sWuqYdYQl/pwrFAPQwtW8PLo6z+CueJsZopS/tGW49i57NrsWWXpbAornDtMHu5tSe
	 rrP+jEi0NZWSRFjW2adCdBNlLm3cEk5jcUAViyF1MnjxqvJLJV4TADM6dp38osYG9iodN
	 Takx0v/q/cmyWS7IFSZ+JZ6wYAc2ry9gFPFq+FIEDpEwXlHfyylU2jnt3DPO9siEbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DqMiy1hQ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBDB606A685;
	Fri,  1 Jan 2027 23:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBDB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DqMiy1hQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 21652C6344B;
	Fri,  1 Jan 2027 23:33:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1324A608D0;
	Fri,  1 Jan 2027 23:33:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8D4C511550051;
	Sat, 02 Jan 2027 00:32:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846384; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=a19QCigOX3NDQdKRwoS4/PD8dr5xcoNVP0TSbiFOtz4=;
	b=DqMiy1hQmpMu/A9GLe+E9rdtPtkOQGn0tdGDPzmtI9ar1qI5xOuNj/Djnc4IDbxSVyr6NV
	hCTI78YgfVipSjJO8t0iVHdD1GyyzyrY+qVcGruQlE6rnxTHmadTg14hEHpWC3ixDvt5CW
	06SBaynOLKe4xWuDTRd+79wYLjcldyqofk40Ki7tzrJpuQI/QjZg6t1Ljp6F3EIFuzLeO5
	VVcBo2FfK+l7LIV848wRBj0mmsJIlajenVAbI6mM2fB76KFD+B4+fKZnxTxJM+BaS3AEQl
	TdsAC9oEisJKqk0yNJ/NwgJGdlf6f1NZ2xQsGFitMea37vh3Lu952T5fuNdv3w==
Date: Sat, 2 Jan 2027 00:32:57 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>
Cc: linux-pm@vger.kernel.org, mfd@lists.linux.dev,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 0/2] rtc: mt6397: provide the RTC's 32 kHz output as a
 clock
Message-ID: <179884633926.3057784.12992585962652156792.b4-ty@b4>
References: <20261116-rbrue-suez-upstreaming-mt6397-rtc-32k-v3-0-179145eb7e89@gmail.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116-rbrue-suez-upstreaming-mt6397-rtc-32k-v3-0-179145eb7e89@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 16 Nov 2026 12:46:32 -0600, Ryan Brue wrote:
> The MT6397 RTC drives a 32 kHz clock out of the PMIC, which boards use as
> the sleep clock of a Wi-Fi/Bluetooth combo chip. RTC_CON.F32KOB gates it,
> and mainline never touches that bit, so the chip only works if the
> bootloader happened to turn the output on.
> 
> On the Amazon Fire HD 10 (2017), which can boot through U-Boot instead of
> the vendor's LK, nothing sets it in the former - LK sets the bit at every
> boot, and the MT6630 combo chip's Wi-Fi and Bluetooth never come up.
> Letting the RTC provide the output as a clock lets the chip's
> mmc-pwrseq-simple enable it. With the clock wired up both came up on that
> board in two boots out of two, and in none of three without it.
> 
> [...]

Applied, thanks!

[1/2] rtc: mt6397: rename the write trigger register offset
      https://git.kernel.org/abelloni/c/d7da201cdfdd
[2/2] rtc: mt6397: provide the 32 kHz output as a clock
      https://git.kernel.org/abelloni/c/bdb6c876064c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
