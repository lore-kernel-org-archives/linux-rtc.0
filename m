Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846363;
	b=AA3CMexIft0y9d8ePmCw5A+Oyxetzmxwz5ig1hw4fj5WBI/zRpJxECJklMhDm1puu3eZ
	 95Mq9F34ozqKbS7WXodpZn3SyhBFbBbP79lgsOjizJx2SGahjoUQt0hth3IhUPF/Q/4hR
	 TsoZ131+teg/kWonTtl1YpcuMYTHeetEc91z7ixtS+HN4n1fxmg9uE1uJq36tN0OoRJVa
	 MTqU2Xtb8VoLIMIJxy/NrnOy9tY1O5t62UriV5OlvHxd5nmI0FxGUlUUdaG0S8vHCWmnM
	 IGf0D8h3SXa0FaxEfM49MCU95X4CVYciP8n6i8tyUe4fvmhvjfb7p2F8KGTCgjrkluQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846363;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=fMaJt3x8cAtlAcLp8ucD7FGbl/Txz239wtg3SCl8Uw8=;
	b=z0SDMbyeAvrwCPKEhMB4A086vyjPvLxtWfW1WmQP8cI2V+71tn79YEQtXyrole0lXLiP
	 SjCmz2pCXHHHKH5JN/rpnmYsbB3oE1FMqqEg3ZcUjHLHC2BNWWVavgvjLzsfYxZaaArvd
	 LHl4J/BGJgSk2m/NyO9nMsOoismbt7/ZdJSyoLFA089ML1RykxksjuadGDP0jHIRCFqnL
	 XkDN6dmko4aqUE1UPwdX/TnlXrAza8ktnCo7TCYPItQzl/IkVOaRTd7XZ53o6AArqRQoj
	 Oe+DmZEQPQr+XtLC7Ez9b+aHX3IwLYfMHoWFqxYJfQWHP2KfLLDCftmd0RCqnB2VZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wKK0vUhm;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BFC606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wKK0vUhm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 840444E4059C;
	Fri,  1 Jan 2027 23:32:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 46C71608D0;
	Fri,  1 Jan 2027 23:32:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 65D2C1155006C;
	Sat, 02 Jan 2027 00:32:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846360; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=fMaJt3x8cAtlAcLp8ucD7FGbl/Txz239wtg3SCl8Uw8=;
	b=wKK0vUhmUZ9jGUnqJ06i/NXVgOIJyskDiFNgekgxxVT3qjUlbiKJtQU5S0xi6z9WIiSUfv
	jQdx5aLwdPCzpO4q4lYLlBmlRk1Jldwwgi/jc333QwdhDHIWd9xDCqN+jDRBcbIysP+TH0
	L4TQgKpG+bnWi2ON44FYOoleVArZyw2r8CfJrDXJcYdRUmPS9CJRsA36lwfx6sWf2QN39B
	SVWJwz+r9w5jbgKpTeofJ6LHll5a+r6snBAokDcohvVhXF0IXcMPT1nyC78//OxU7MAz0F
	goh0xWC7XWrBs77kx9gB4nvWc3L7uuzUCgzPbOzPMNnUv0FAaXHqI1LsmyiEEg==
Date: Sat, 2 Jan 2027 00:32:38 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Dianlong Li <long17.cool@163.com>, Thorsten Blum <blum@kernel.org>
Cc: linux-rtc@vger.kernel.org
Subject: Re: [PATCH] rtc: sd3078: Fix BCD encoding of the month
Message-ID: <179884633935.3057784.5032642451878941115.b4-ty@b4>
References: <20261124134309.237707-2-blum@kernel.org>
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
In-Reply-To: <20261124134309.237707-2-blum@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 14:43:09 +0100, Thorsten Blum wrote:
> The SD3078 expects a one-based month encoded as BCD, while tm_mon is
> zero-based. Adding 1 after converting tm_mon to BCD incorrectly encodes
> October as 0x0a instead of 0x10.
> 
> Add 1 to tm_mon before converting it to BCD.
> 
> 
> [...]

Applied, thanks!

[1/1] rtc: sd3078: Fix BCD encoding of the month
      https://git.kernel.org/abelloni/c/4bc74972a98c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
