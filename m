Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844674;
	b=bdlGuk8RoflKLVUAd2idyOzQ3n0TGzmaCZ1Lsp6TPZVgyvqun4THMGiJhq4lKZIQeTHT
	 RAzTO8hhD4X45eptq4iVGj1G/CLUJheF9dsQH+8ZekW/5UE3otq1Tu2Lq2Jm9bHHynsUu
	 /hzshnPIWGYeCrbT0KkW3ZEvjECNT+ypSs+htZcxsKqmbjdeKrGSKzUf9FDx65E40lYWK
	 ksJuGGylRhwA9IZI3aD/IHpUK2Ls963EpNg9o770UY6YCrOnOoIEJxF86T44z8VqpMw44
	 A+2m6GcMLxl82o7/+gdGGnj9Uyov2AAEy+3gIKT36cqT3p5+GWmj2gPMUafHGQZyfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844674;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=/oqrWwarqxyhv5sQ+r+JQAIICu4IYGtu+EGdUh22c4Y=;
	b=GnLvFXXro1lOSF1rhvRsjxwMT20YFOpA6xkWgL7ESUDYurt1djO4+GIP4HfRXx4uJT2o
	 JeAzCuGl6FvSEtC/tw5pcXDGKEazlAAnFHXskd3J+hvy9PhJ7TSDp9yTdztKDg6LT5nXF
	 Kfa/AVCEv1F3xcnKQU1VAMiscM2+qfqTlo/PWJNu5VYGIw1yEUpbAbEHiQpIPRbpq+Am3
	 xuXOgNAZxO723Ab6oXaWaDJqrbTEsf+360PxuycMH+fYKZuOF6jESXOekeVvl84uFvLD2
	 FdP4c19U+hJEF4/x8G/uBj5mlWYoGRscwIS2a4G/ZD2MXqeHCjRAwIRPAaARM5zkr6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lcZTbJqO;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35395606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35395606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lcZTbJqO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id ECB29C6344B
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:04:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EA6B7608D0;
	Fri,  1 Jan 2027 23:04:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C23C311550075;
	Sat, 02 Jan 2027 00:04:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844672; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=/oqrWwarqxyhv5sQ+r+JQAIICu4IYGtu+EGdUh22c4Y=;
	b=lcZTbJqOziLvojvxm7Dlte/IEQ3Z95/rCrYF+aUW60dlkIboNQrSkB3G0A1/KYhlTX8TNf
	s7rQ+O90JnYHr4XRbZlZp/14JiR6L9v/85Aw3Z2290eZlR87wmaQUCI7fIfUN2kRpud9E2
	motKvrW/d8ozYuVmKGGnj21WCaiuOcF6AodW/PAwcEYISW1lRBnFa//LkUV1iAZDSgvV1q
	P1Dc9I6BpKPwyUkQuEQrn0f+cYkdqnjw4KpouK2EJmg3o4XeoYmXSDTI+W6uMyPko4EuSi
	MnoUkAVGcCWe0o3it4xmgcNb8aNBahjW7WhNYV5cKSHilmJ5mTUHn1aM+X5lWg==
Date: Sat, 2 Jan 2027 00:04:31 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: gary.bisson@boundarydevices.com, linux-rtc@vger.kernel.org
Subject: Re: [PATCH] rtc: m41t80: Fix potential stale square-wave clock on
 removal
Message-ID: <179884453908.3048436.6668329884014887375.b4-ty@b4>
References: <20261201-52610d65e6-rtc-m41t80@mail.sdu.edu.cn>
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
In-Reply-To: <20261201-52610d65e6-rtc-m41t80@mail.sdu.edu.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 01 Dec 2026 20:28:50 +0800, Guangshuo Li wrote:
> The square-wave clock and its OF provider remain registered after probe
> failure or device removal releases the managed clock data. Subsequent
> clock operations can access that freed storage.
> 
> Manage both registrations so the provider and clock are removed before
> their backing data is released.
> 
> [...]

Applied, thanks!

[1/1] rtc: m41t80: Fix potential stale square-wave clock on removal
      https://git.kernel.org/abelloni/c/5a3e96849c98

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
