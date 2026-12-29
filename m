Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504517;
	b=4R+YMvsDVC9CRK67DlMegeMfEmT0YHXHG4YaP0hFOf0qrQOV0W2ot9LkoCGoS3dTHc+G
	 wPt6fPuhc5TnFPVhvWK/xemXXoU4kxMmDL9jsTLh6ywzVtsvJU91opSU/+G86KpwD+WMY
	 6EL8O4e3UEbu/LGSv/LLKC1D4bpJnRmLcAJz4pueUp45EgMmYKQlzTRgE695h6N554AXl
	 t1g8Hg6BIToIdt9F7PhAx0YVVnCxEoXWPutp9DSQGBpes4kQegWiCNhME7OEB1KjHfvmS
	 cZiIhdFmEUFe0Ej0to7/PWV9K3wl/AqdEbtSH+T61VlyypyqmqCCUEJcLIEPWfToVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504517;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=uaof4XzunNnO9XzRafeS9v0VrRzWlh2mJWB9QaxpEfo=;
	b=z/QnTtJkgq5GLUTeesP3pOIIw8zha+q6Nkov8WMN5SLAC+4urA5CSvx2KQoZb5IRAqDO
	 a8hfk2+6uZ1bak+KbCLWHIvtQS291c0Ag8NdSBBKsmhgofS6MLBytWr28nh1yCr+lhXTw
	 tOcMoYvQRskBI3qzdtguBsDKqQlkL91cXqgmcL02LzG3sbVlg3c9yxhLI0+AazxyYMHMa
	 2UNKRtV7Llifd9jMhVz50eFixr3a+Yi+5Tjpnskb5wgOXXOMPvmDSIQznB+vqvf+3zWx8
	 jnnqlH5DfQxPFy6y3YEBXETsqiQXM81R2HfmqzZ2RGm+DjARAJluO+jkEar8x57rmlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ekcmOCkv;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F37606A330
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F37606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ekcmOCkv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E104FC12D6B;
	Tue, 29 Dec 2026 00:35:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8129A608A6;
	Tue, 29 Dec 2026 00:35:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8353211550051;
	Tue, 29 Dec 2026 01:35:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uaof4XzunNnO9XzRafeS9v0VrRzWlh2mJWB9QaxpEfo=;
	b=ekcmOCkvSvwRLDWTUXVW1Nha/pKcGS+R6mThduFsPJX1aaMwxJDxSKSB/WjMSWIgQR8oFd
	xATsjf529tth1DPOX9M4ReVST29YrTAvRGCymp3wj+KTaYkBb6x1CS12x/nrKfHRzDSnzN
	xjhbgxYbv82ViAFnBAZzve+2fC/3QX5e8jhYLNUkerQj0ES5Dys7Bs0s6gE3IX6SdtPNFq
	MhbpvKt80fBMWC3I+0lFc1ougG8ekH++QPQY25rgoM696zi0CGaRDzZzrZP12cRqpRXBFa
	DTjxXHD1CJus5XA2Yjmavs70zRKa5AsqWeKrexSuuvl51ICr/wqADsk4uXl0xQ==
Date: Tue, 29 Dec 2026 01:35:14 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: pxa: fix IRQ leak on probe failure after
 pxa_rtc_open()
Message-ID: <179850444184.2685085.7950303716088951616.b4-ty@b4>
References: <20260914124037.2204337-1-congnt264@gmail.com>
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
In-Reply-To: <20260914124037.2204337-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 19:40:37 +0700, Cong Nguyen wrote:
> pxa_rtc_probe() calls pxa_rtc_open(dev), discarding its return value.
> On success that requests both the 1Hz and alarm IRQs. If a later step
> fails (sa1100_rtc_init() or devm_rtc_device_register()), probe returns
> without releasing them -- and pxa_rtc_irq() then dereferences the
> devm-freed pxa_rtc on any pending/spurious interrupt, plus a retry
> fails with -EBUSY since the IRQs are never released. Not theoretical:
> commit 34127b3632b2 ("rtc: pxa: fix null pointer dereference") documents
> sa1100_rtc_init() failing this way on a real Zaurus SL-C1000.
> 
> [...]

Applied, thanks!

[1/1] rtc: pxa: fix IRQ leak on probe failure after pxa_rtc_open()
      https://git.kernel.org/abelloni/c/a1826f25da18

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
