Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504549;
	b=tOAOMOH+4YmOX5PiQGeFY8nz/mJYgr7Cw9zjT+2C2wegsLGvvF369IC6srqubYjhwxdA
	 07JKBcxWQl0DY0LM31wsLv6LMr0NCB9r6RgZ7Nr6cgA+Mu6SCWPaPQ+BJjaz7MzyQqkVA
	 1oCIJi+WcHrI7HhMHV6YYF65IJ0qB/FyInHmEtOVbDwi4ZCeVSTqlpg2/GXXRdX5jMMOE
	 N3kIBM/SAzFfg80zPVD7XPJqtE940zKp6Q6IjrfCwLj/ilKiiNsXJ74FfqQ9WPm24tnky
	 +HQCbLaUrZF5IKutcx9iAkFaSO4v/QGq6r4kqasp9d04sHZGDvpv/4Suap3R0by1XYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504549;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=623pgKspiRKKqy6f5MAIu+42vSQ/4hXim04pVI5Tr4w=;
	b=orRuCfnpHzcrPKdrblaIK8l24U7k1rf2B3yGOic09BKfV2wdZkjOiYhVwQ8XfnQmQEB8
	 g0VYXpb9QPhTbFI0aGhSXWM5cb0SJcxSajnhhOp9WnSQaGVp3exR2X5dNWRHnjajkzp4+
	 1W+rI/rk9rLip+GcQr4g4FqbUZbMHEd1knA3hQ5vMxigA6zIJ2cJyn+mX39glPYiRwyRB
	 EsJyRZ6PjmfT0GcF7OcpGibwGlrPXp7ED0dy2LiUO2EN5wWo0HwQqDPB2NbYHrCqoJSxO
	 +JIkOW/XCWdQKwHcnFSOzVb6XeVBYpO/cIu7UwLSZ8vsfVpqMM5WVm/yO/QRzdLJ31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hA4IKAWw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F307606A682;
	Tue, 29 Dec 2026 00:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F307606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hA4IKAWw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D4C744E41B14;
	Tue, 29 Dec 2026 00:35:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A3A4E608A6;
	Tue, 29 Dec 2026 00:35:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33C4811550051;
	Tue, 29 Dec 2026 01:35:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504547; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=623pgKspiRKKqy6f5MAIu+42vSQ/4hXim04pVI5Tr4w=;
	b=hA4IKAWwH0/P+8NW+96sO6T80hapg6gJdFc1RaRJZ1sJZUFmg9BXHNYzW808ePiwLKabhT
	ZI24I1NlktwLa842BIcXyPiu6wIARZd3NlDCRUArk8MBzGjCJkdksAdQ8FxJmnEkOYxOf3
	vjB4CR39QgLGzt2oKjh2F7xa9Pe9xxqWz7bhCx6ZhVCRu1adjakoOyRz4AtwnWoJ4Jfsaj
	PWPHw97qBsaft5yRlzfFuOGcnRK4DeHr77MzVuTDYpxIJVfNo1QUY2UDews63sGgSVvN/d
	MJrly1wc7tZ6qkljG14pRSJ6XBRVQJF75B/Aa6iaj5ea3odO6FG/bYa+4ndyEQ==
Date: Tue, 29 Dec 2026 01:35:45 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Subject: Re: (subset) [PATCH 1/2] rtc: renesas-rtca3: Initialize the RTC
 before requesting interrupts
Message-ID: <179850444204.2685085.15173863124343035650.b4-ty@b4>
References: <20261011225657.rtca3-irq-ordering.1@gmail.com>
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
In-Reply-To: <20261011225657.rtca3-irq-ordering.1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 11 Oct 2026 18:57:24 -0400, Myeonghun Pak wrote:
> The alarm handler passes priv->rtc_dev to rtc_update_irq(), but the RTC
> allocation is managed after the interrupt requests. Devres can therefore
> drop the RTC's allocation reference before freeing and synchronizing the
> alarm IRQ. Masking alarm interrupts in remove does not wait for a handler
> that has already entered, and a pending alarm flag can still be handled.
> 
> Allocate the RTC before requesting the IRQs so that the allocation
> reference remains valid until the IRQs have been freed and synchronized
> on both removal and probe failure. Initialize its operations and time
> range before requesting the IRQs as well, so an early alarm interrupt
> cannot queue RTC work before the operations are available.
> 
> [...]

Applied, thanks!

[1/2] rtc: renesas-rtca3: Initialize the RTC before requesting interrupts
      https://git.kernel.org/abelloni/c/fb976c8471da

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
