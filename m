Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844617;
	b=T+ujOeyOwPyWdFWQyFWVJ/bvc3XCNen9PXAnmii77iJaGZHPaFJ7gr7NdM2A8mcXhGU2
	 w+4qqSC0jv68EWDYIoNQh7mzUSpn8Ts5XxWFMgVEY+wrJTvS0yYPTWLVdAmp4RVow5LVz
	 6MYssfFSsJp8Rv64wAhIBdYXa6qC7H47xK1aqw7Pv2fy/GCfUdSMi6Rw4j7aJ0HGICV5v
	 cJDUhuUddctSKHXOqv/jI006Nb1rxohHbXlVoTlWQ9uIW8IcZ+s/aeMUFqMQ1xzCSyxrl
	 evzpQheYf0TwugJzZzA58LcZTUA1JVBpRV3ZR6mOBHMJGF3Ot8fl5uI0Gfvi0uKG+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844617;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Q2CUqCtkZla1Tp8afitktHUlucICni/jVx3qH/SGJo4=;
	b=izMY0UXpr6frZ5C0e996OxYKTbU8CrlG82DJ1GpfaMrynN7S6KKp8Dl0/rLo7945gkP9
	 aCLwnTgzFO2Qgeya7MvA4K6w45DREUu6JiiIHCI/7Qll0kO7nPXbtd0pclz+jGzLnK456
	 4TOeAcPQxPzzv3+o6XXkpNrIBOt/FF5QKdLdnKpaACxJ6oR6TY8Qc7Oox6NuZS+o3z9uf
	 0gWVlvsxIyAWR3bs/aO3JWgCHA7KQYuNBtjvGYt2gTHhuPppNy+vwIRjb39r5BU22bS1V
	 mWFtKgCXr39jD3PGOm89KbtJBQgG83LNBir2bZFT3K0JTUXG3eZ6/zSMZq2vrKtoHwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bRaQnUS4;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66007606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bRaQnUS4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4BE541A03D6;
	Fri,  1 Jan 2027 23:03:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2168C608D0;
	Fri,  1 Jan 2027 23:03:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E0D11155006C;
	Sat, 02 Jan 2027 00:03:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844615; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Q2CUqCtkZla1Tp8afitktHUlucICni/jVx3qH/SGJo4=;
	b=bRaQnUS4lBBxcxz5MfqBR9/oiINus6F8LGTRLgktK+qy4K6u89hQpHrkqOcB6Bloo9claA
	XwuTg3OINdOsEe/pKX7AYBvpOpIjeHc3daxhFKGuu3BMbVHCgMIuzG9wmmEPvCEsFiRhSn
	N28ca9OHz9C3f3TD3myhkAy1tBBrEngkaUlESTFuG1jUuOT/xhC0qVRoDHzqOOk/vVHRnQ
	I3FtoooYfLQ4hHl0kGkVKYcYaZJQBPiMIWWi8Dnv4JVjIa8C/lT3T00zb1H2JKBXzgIrC/
	Tuo4URV3H/m1QYYYDNo07jBhoi7SpOBdUIwh5u2WafTK1IjrpHphnLpBtrOltQ==
Date: Sat, 2 Jan 2027 00:03:34 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: gamecube: Fix supported time range in
 gamecube_rtc_probe()
Message-ID: <179884453880.3048436.358712549095493896.b4-ty@b4>
References: <20261102022110.206609-2-blum@kernel.org>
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
In-Reply-To: <20261102022110.206609-2-blum@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 02 Nov 2026 03:21:10 +0100, Thorsten Blum wrote:
> gamecube_rtc_read_time() adds the SRAM bias to the 32-bit RTC counter.
> However, gamecube_rtc_probe() sets the supported time range from 0 to
> U32_MAX without taking the bias into account.
> 
> gamecube_rtc_set_time() subtracts the bias from the timestamp, and if
> the timestamp is smaller than the bias, the result is negative and wraps
> when passed to regmap_write(), storing the wrong time.
> 
> [...]

Applied, thanks!

[1/1] rtc: gamecube: Fix supported time range in gamecube_rtc_probe()
      https://git.kernel.org/abelloni/c/3b177b4a24df

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
