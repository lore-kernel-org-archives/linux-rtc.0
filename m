Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504527;
	b=bOEb6HXyp2lER0SaA1RAdJ6Rl8qwBugfVMQokH7mlpu9EGNpbjUhS6ejG1OUYClr+Off
	 CYhhgDl9NIL8KqHZY/GhrCg9BjA491u4cUpJ2UsM6rUTd0rNiOR6dXJSvin5BGWnNPPSX
	 4lr6PnQ0HzFaiwbNUbVXQhYuCNCbL2HoBVcLm/H2U7Mcr0Kr44qf26MS9s9tIHsA0z+mb
	 t6H19/6Hxsl0kEi+pTHKjf1wkrBtquV5xcxAbg5AthBnECi4eV1Kk8TQzgB4HiQ8Ttp/2
	 LOWb2Z4jVRPvmJ/KWmt0Baw6m8nh1Z2NapjO3KGDdXeGsI0vHTO8wjtjSVvJbKHZ3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504527;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=;
	b=ZgNPQAb2j0cqLI+hJt1cHN1PEbslCNOYgLjh4927D6hU08ewpDmozU2S44rA3k8+CZfD
	 LIWyihYikeu6wJB93eyUweaIXCO4XLtxlK3bnsVz2zeNSmQ+B/MPBigXPgKBblkK0WDCp
	 k+Q20+HK5KFU/UPyONd/rl/qcPBxF2mGfUpT9f82bU5mJK6ukkEymU4p2yz0V9yO8e4Yl
	 JoFo9djlkxboS8pnI6VYhw5E8ZRWomC1EyRj0h9FsLMAYzeAKTnRRknsw91r9hujYeKKC
	 c8K3fllhELu6ZmIDpSPENBZbe8Cp0amDKFND9FXBf+UVGub/BPzDUH/rpT9ddwTRqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Loy/RpFx";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B05606A31F
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Loy/RpFx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6BE46C12D6C;
	Tue, 29 Dec 2026 00:35:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0D174608A6;
	Tue, 29 Dec 2026 00:35:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D55821155006C;
	Tue, 29 Dec 2026 01:35:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504520; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=o+bT8i2dH2PlZYja3iWpw29zXI8A/c/R9zLVLOQSPx8=;
	b=Loy/RpFxUYgY747l5gbQStnviwM3JkY2/BnX8R6GgbjIwzEJkzDNF1DZKhq+er9oWSOzMN
	acUSNLEsgi6Q6k1WrkJlvHqIWDMn/cmE3qgbgImztkMAxhKY0ZP7BNiDeSicG12jxjkfoj
	vbDA8UMgjvcWpsr1D4FECVKRv7Z2LEX8+vzd2K+NvKRLLhrrRknUNG4vDEq/HDId3fjL7i
	0KieGbaGSvBKKoKCm6sl6oHlqdy8/qLNLbPCRJt4N1hIy+s9aupnpcS1UC7uFl3GOelcxH
	dgljE/sUcTlutzxiAxid8H383w/lTNnL/hr7Kq/BtpW40AplgFb9e8dVGDVmrg==
Date: Tue, 29 Dec 2026 01:35:19 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: ma35d1: fix unchecked IRQ error and
 IRQ-before-rtcdev ordering
Message-ID: <179850444197.2685085.14567019180617824438.b4-ty@b4>
References: <20260925072345.2632042-1-congnt264@gmail.com>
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
In-Reply-To: <20260925072345.2632042-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 25 Sep 2026 14:23:45 +0700, Cong Nguyen wrote:
> platform_get_irq()'s return goes straight into devm_request_irq()'s
> unsigned int param unchecked -- a negative -EPROBE_DEFER becomes a
> huge positive number, so probe fails outright instead of deferring.
> 
> The IRQ is also requested before rtc->rtcdev is allocated. devm
> teardown is LIFO, so unbind or a later probe failure frees rtcdev
> before the IRQ, and an alarm firing in that window has
> ma35d1_rtc_interrupt() touch freed memory.
> 
> [...]

Applied, thanks!

[1/1] rtc: ma35d1: fix unchecked IRQ error and IRQ-before-rtcdev ordering
      https://git.kernel.org/abelloni/c/d611906e4941

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
