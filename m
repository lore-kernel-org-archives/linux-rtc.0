Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894980;
	b=uLPFMhqj4LygIfPWhgcXGkh+Xr+IoUYZ1GdTeQlU+Ij+z/dilddjtNjcIKPi24aoCWz6
	 0LiPdppmivvnrwlf2oM18UejZPEIYhQWdDmiGZCRfvNGLpuZv3HINfqV/293qbiVGAOIq
	 RsrM1IBO7m1cPhYdYh61e5MM5///zhMuZVZGbiap2trkq+Cj5YUjMxOfOpBSMynppRL72
	 hkH6FYYrSrHakOgNJCxIW+ZPc2tQgNM4k3Xt1iF3tttZhE2EmATZqAaZBqOIKfFw880j/
	 gARpkeQzsy6kWeIqvoVDpRhf8bMn6i4eEb8J/iBc7mTMuAy+XBeBecZbnkM/SDCX5LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894980;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=hhqKmtviI19yDPJ+8yPpveu8Rrhsm7zyYP06xseYzvk=;
	b=Wn/cfUPxIsYdcruZLlNxwIL+P8rEJ4dI/lyfmo+vMyjYckTqKXYWFT9T/OoW/GAxSget
	 dZjQIEyw0sKzK3EkFXZHWmn0q+lRN4yWn/hauWL77zi2br+3jYFpVDJhN8JVCgAGfjqrm
	 qIaOHkUW1ojmH5vYRqlFtQXQBKOOnp8GpduL3W/J9qy8Ysj/rR+y67GduZAhZzL6tGhXN
	 Sg9uyLk/jwjxVZxYg3Gm2xnrfxDMX3nmZk2S3GaB9hzkDs0WPZMsY65ps/uC2V7lb8J9/
	 9YJ+xk6xg+LuTQBeDXdstDCV4KJ35KksjGJ3ZdoPcDsXO2mvOk/42isb4Y0BymjHBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MKO3Rplr;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5BC606A31F;
	Sat,  2 Jan 2027 13:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A5BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MKO3Rplr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F08681A0334;
	Sat,  2 Jan 2027 13:02:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C5DA9608CC;
	Sat,  2 Jan 2027 13:02:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DBDA611550051;
	Sat, 02 Jan 2027 14:02:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894978; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=hhqKmtviI19yDPJ+8yPpveu8Rrhsm7zyYP06xseYzvk=;
	b=MKO3Rplri/wyHDfcqNrDIpzjrEw8CEd+Bv96+tkD8xu0cbhM67JqR2lp7+X7fd8m82aYmk
	o58G91BBJOpUJKLiYCyQabjw0RQhUUvZN2y22Hz2s6TwSN0lxTh4tYTA/DGCPj7B5zdZbO
	TJVepJT6S+/scbAZgVCkRopqM+3Mj2rgF3HATOgDo1mU2TxSMqq2TKElxgNVFSIbEiK+qv
	TAW90aMjOSwK3omcuHKm2SFBAkq/uJbwuKWmuU9QS8H9eSmJ/ht/KfITnwjg5i3ojiTTEI
	lRBgbflzrApNPyOvFB0zxDf7dNktsvPn9xD03e2axOUrmg/i2O4Cdj7Qn9E37Q==
Date: Sat, 2 Jan 2027 14:02:57 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ac100: Program clock divider encodings without
 subtracting one
Message-ID: <179889490513.3079238.11700550165690468308.b4-ty@b4>
References: <20261112071620.154398-1-zhujun2@cmss.chinamobile.com>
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
In-Reply-To: <20261112071620.154398-1-zhujun2@cmss.chinamobile.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 12 Nov 2026 15:16:19 +0800, Zhu Jun wrote:
> divider_get_val() already returns the hardware encoding for the
> power-of-two divider, and ac100_clkout_prediv[].val is also a register
> encoding. Subtracting one from either value programs the previous
> divider setting and turns encoding zero into all ones.
> 
> For example, selecting a 32768 Hz output from the 32768 Hz parent
> programs divider seven and produces 256 Hz. Write both encodings
> directly so the programmed rate agrees with the requested rate.
> 
> [...]

Applied, thanks!

[1/1] rtc: ac100: Program clock divider encodings without subtracting one
      https://git.kernel.org/abelloni/c/cef979dced83

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
