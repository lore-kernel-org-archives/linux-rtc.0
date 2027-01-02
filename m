Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893694;
	b=TZ3yR+gBobbT2ghJw2fiqQed6HlMjkrFAAzbNM+i55hM5qlS8gfw7i5kaxbJ4G8SdXu3
	 gJlsHecW58AFkMfMh+aMXKY4JyPXpfXDBpCBCMiYgZ6Cf1p+x9gNkC58aWsj7ixlGdr00
	 Al6ZSCfH2RxCGAH1ZOB8meGym+ID7oyauf2cYggHJGb0CXbHO3o/evSiCElGI3d253eIW
	 NJRrMbv8Ca5fZvEBuSinJ3CKlTupTvrlHQ2X9W5zFhk2jAIdfv12qlWQVXPqx+GhHP0lv
	 VBF8DOlvMxTtLw+5DecxLAFRXRawGxRlseQOFga+HALKmT4Z7KRc8iANr8VxjBtf5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893694;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=d8FovMz8GrFWVWivbb+9s9riSBeYNzkVTO5WneKYOkU=;
	b=omIBOtAWFK+ITMlbAGIWRAsJi1TwyGGuFUhpMg3BzBi10DhoUMOxuYeyurnAx02CyGeX
	 ZusWjNSfdZRSMOyBBfTyVY2LVLAFTjlGMZmQmBAFna5BpcJwlyaYBrMCl/f589bbk4gWQ
	 89BCDm5WAeYo9i8LwMUGKcpJgrufxJjD4cKdqrXO+0xRkG/hs3D0RvsV3IzTY1/s+TbFd
	 MlPbG216IpzUDPzLzlN6UhQU6horXnbYWP7uwGPhrh/0FXCcuZ7z0SdL4Ci3jyO58szoD
	 UTMyCIxfLgcWNSjmWMbmGAcq/evnflKG/wtcpT2jbZRKMVV0BU1x5Trwe6u2Pi7F7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UmPK3qG5;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B02F606A684
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 12:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B02F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UmPK3qG5
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4583EC63454;
	Sat,  2 Jan 2027 12:41:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 378C3608CC;
	Sat,  2 Jan 2027 12:41:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 606B81155006C;
	Sat, 02 Jan 2027 13:41:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798893689; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=d8FovMz8GrFWVWivbb+9s9riSBeYNzkVTO5WneKYOkU=;
	b=UmPK3qG5XN/Z3qwwe/xYZTMEdq2EKXyx/p0EXpImr5L8i7UoOIM9+vuwWfAsMxdJNas0RN
	8Tf5c1wwos+xlItuVqLGBBF0wjtBulJUTQGVuj+tbGwHVC6DTP42mQvl7bBBRkUjOf3I9g
	tI+CY9lt7PjN1fOyyl6uH2xufPm8ZO1xlqkgmF6ts2kSHD/WACYRCxsF/P2kG8lYQ7jQwO
	UA9ir0pn1eoqpRUHInTMC3qceH5EXT2hcrxNaDzLPMV6Ph+zStTxI8XldCi+Dk1pXA5h14
	ajGGecWx3K/l0MXbrXNG/IXjn9Y5MSb+DgYfKH6sMw4ZwLEo1tXq3bP/2fafFg==
Date: Sat, 2 Jan 2027 13:41:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-kernel@vger.kernel.org, "Maciej W. Rozycki" <macro@orcam.me.uk>,
	"open list:REAL TIME CLOCK (RTC) SUBSYSTEM" <linux-rtc@vger.kernel.org>
Subject: Re: [PATCH RFC] rtc: m41t80: Support SMBus adapters without I2C
 block transfers
Message-ID: <2027010212412704c42032@mail.local>
References: <20261103225027.1248035-1-f.fainelli@gmail.com>
 <ccee564e-c705-4669-aef8-e0ed284fb776@gmail.com>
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
In-Reply-To: <ccee564e-c705-4669-aef8-e0ed284fb776@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On 17/11/2026 09:46:22-0800, Florian Fainelli wrote:
> On 11/3/26 14:50, Florian Fainelli wrote:
> > The M41T81 on the Broadcom BCM91250E (Sentosa) is connected to the
> > SiByte SMBus controller. The controller supports SMBus byte and word
> > transactions, but not the I2C block transfers required by rtc-m41t80,
> > so the driver refuses to probe.
> > 
> > Use the I2C core's block-read emulation and provide a byte-write
> > fallback, retaining native block transfers when the adapter supports
> > them. Propagate transfer errors and reject short reads.
> > 
> > Individual byte or word reads do not latch the complete clock register
> > set. Recheck seconds after reading the time on adapters without block
> > reads and retry up to three times if the clock rolled over. Return
> > -EAGAIN if a consistent sample cannot be obtained.
> > 
> > Maciej W. Rozycki proposed SMBus-only support for this RTC family in
> > 2008. The same SiByte limitation was discussed again in 2018, including
> > register latching, seconds rechecks and a possible regmap conversion.
> > This change revisits that approach using the current I2C helpers.
> > 
> > RTC access and date retention across a reboot were verified on a
> > BCM91250E. Host tests with mocked SMBus transfers covered native and
> > fallback paths, rollover retries, short reads and transfer errors.
> > Alarm operation and retention after a power-cycle were not tested.
> > 
> > Link: https://lkml.rescloud.iu.edu/hypermail/linux/kernel/0805.1/1778.html
> > Link: https://lkml.rescloud.iu.edu/1811.1/07408.html
> > Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> > ---
> 
> Maciej, Alexandre, any feedback on this approach?

Seems good to me.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
