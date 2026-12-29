Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504535;
	b=qe1RvD06yfts+b8adJXHsCpTfbjLKQrln9EkESr64c6EuyDNA0L6PdWYH2QN2qYkSwd5
	 ghsAXJHTzv4v4q5vjywXNIi03Z6CxEun4rbIyWwES6OGeceXMpjOM2SNcNO3Mz2ryxyh4
	 kVhMVi5Dn3lyaAWSp8vYOXt9cHkXHYndoog/1u8XGcDClmtkQW4M+ctn3Ldckd90ykLeo
	 bktRQEt0/L3atwFpD4zqP9nDkpCsDK8mwxacnr7O8m5ay5VK4OqRD52RNwB4YzMpPlpMV
	 +hu0cOf+yhdM4fNpWLNz/SEvZlYt1SiJmXPr5yIeGiJbyalq0cY1EjH7EDe1BXc4b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504535;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=q8D8x+vLnE4LNQcltb/6YuOOGVxnFmnN6rx6URPbS2o=;
	b=EgGznhs7QxuNamh2DxCxd4Pv2RRr+eCNHLBnf+cVRczeJ3QbsLnsE8d7HHwcw4r2dRg4
	 hpT/RtBsI4gGrv2ppSmOuHgAkXAipWnGjHqmMXv+nZGr1WSHMMcjrDamSfG112LLhhl3V
	 JP+5rDN8er75dfh9WWOFnJ37vi40e/H7zi3dq/TeyI3WlIvf7ta7uqIgg+gMx4wVTcBrs
	 8QA4/CrdCTEduWHkScalx0MxJw2Hkh9JP9ZgFEa3MMVPV3ME82JWI0UQWGF5WNi2DC4jT
	 kHjekh/WfjqP7DXmjY8bFXL4JITnwxsK/aGmgCshHkOJ/nW/3J6l4tRUFgeQcEF8J8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="yVHlRWM/";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AA7606A31F
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yVHlRWM/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F322BC12D6B;
	Tue, 29 Dec 2026 00:35:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92F6D608A6;
	Tue, 29 Dec 2026 00:35:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 997C61155006C;
	Tue, 29 Dec 2026 01:35:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504532; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=q8D8x+vLnE4LNQcltb/6YuOOGVxnFmnN6rx6URPbS2o=;
	b=yVHlRWM/Re5gKvvlqAgV3yJ76c3FIoAQvqdvZ1BVPe33k8Sx7ThzEuXn0lS2YgVIp1U9rz
	0FEN1SbJkSKzMRq5GJMVYof0Ls9c+/JYFAkHeY3haejIvS+TR79rSjTQUtrSFqmWc+STvy
	gCUwtt97wq0wxQfdl/n9gfWcoxfg30pJZXFa7jagABY8CoDUceQJdFW06fKsZg92BgrYVt
	wIe4/NSJBNOpTouciMtptjRwiAQJp97p2sGnyYtPNoXu3rOLi/WPesrtWFMre2ykh1uWAY
	1VHb63Nwcx9HaJW6DVEUCo4eNPCxyryMgJzBSfm1pEF9f/nzPK6Xkd38FVobYA==
Date: Tue, 29 Dec 2026 01:35:30 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Valentin Caron <valentin.caron@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	linux-rtc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: stm32: fix clock leak on pinctrl probe failure
Message-ID: <179850444200.2685085.10957802154515433117.b4-ty@b4>
References: <20260918095853.1348694-1-congnt264@gmail.com>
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
In-Reply-To: <20260918095853.1348694-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 18 Sep 2026 16:58:53 +0700, Cong Nguyen wrote:
> A failing devm_pinctrl_register_and_init() or pinctrl_enable() in
> stm32_rtc_probe() returns directly instead of going through err:,
> leaking rtc_ck/pclk -- and since -EPROBE_DEFER is routine here, each
> deferred retry leaks another.
> 
> Route both through err:, and move the pinctrl setup earlier (right
> after stm32_rtc_init(), before the RTC device/IRQ are registered) so
> disabling the clocks there doesn't race a still-live IRQ.
> 
> [...]

Applied, thanks!

[1/1] rtc: stm32: fix clock leak on pinctrl probe failure
      https://git.kernel.org/abelloni/c/8f8b7027110d

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
