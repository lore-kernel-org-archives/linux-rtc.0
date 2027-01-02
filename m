Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894932;
	b=pOXbhu9KEd1vhuM6vWa6fO4SI6B5+mXcgcT983/W8MrxLhxyxOgB1H7g/6+5uH8uAELM
	 HpCmHZ62oybFidErXw2ez9R1vOnC8Z4XJHE7L2cxCIXyHLP+UpL1z4FiTn741QpUvmUJ/
	 O5biRWxzEL4KDeI4cVqNVUgFSvc00RjEIdLu8fnIolY7uVuvakMqxcpL57HcYLrp0JGTd
	 dFqFnQIk4XspMEgVmUtny6w1Pw+3f5/jebiRsB1/qQ6GzYss0rEAg8mR3bznbFeaXXWhO
	 LyZvMNFCeaKfxHj+dqq14zFS1DiQdiftdbX3ZLL7D3YNzYdb+lpu5Q+NINPhTnmcVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894932;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=bMTgT1Jh8HvSmqbHCbcen4XNF5lhJwZZ44MMVsTVlTSwFpjc+tsiM099RaGmAFuxSbiJ
	 y7evx5CPOHcSKfMGlk7LGlsL6vRbnna2Njw7hW8DMz0hrH1plYUnLXFupuZPsHNEk28GH
	 zEXD7n3arj0Jp8Tf5bRr5uQjiZqtSS3s0/LAld93vgnGmo9sLaybh8v+oY/a9CQlM04Px
	 3U2fwZ7lNJynl6CakoipffclokDE/lVZj9HBk28K4iZ6nqFXBgZ/MZGYsVPGFO5iIvIPI
	 dvC+Mqz3VQh0IaF49xMckice/J7jNmIinmtlgWku4c2qBnfst0fTmTN4PAOuKq9jOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DA0606A683
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DA0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0oTxbLIY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B848B4E405FB;
	Sat,  2 Jan 2027 13:02:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7DCBC608CC;
	Sat,  2 Jan 2027 13:02:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2639211550051;
	Sat, 02 Jan 2027 14:02:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894928; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=SPvzW5XICaN4n/AxAvga0juYRceyYDP/PL7ZB8OcKR0=;
	b=0oTxbLIYhPh5GWVtIyC+uTV4xGR+LbYzAqT7kB4y4YykoydzQP1pfnEieMtIAZlRo8O3RM
	/2T+HlZ6LwrtG/fnEGwdhxON9dctfYxYk0vUbrCxqSvQuHb7GHYwBdQk1OLngU8kRmhJhm
	GPpg8JlTKhCVTZv4MKuBizTauQsVLCIorDvbM4lQSn+vnU+FQ5TH9pu8XPWj00cC8K2H0M
	N9suyG6YOt9kSmgUMABTafBMuA6Y4f61PUwbtcI1kO0m3Xi12vxHykkxVt971moplzmY22
	q6+QmbZ3kxdbFIl2Kveu+oKobwzgnUXf0BkroQNi5Oe47s1tHphz687+EkdjDQ==
Date: Sat, 2 Jan 2027 14:02:05 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: cminyard@mvista.com, Changwei Zou <changwei.zou@canonical.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	nmydeen@mvista.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Message-ID: <179889490518.3079238.8109528545966366890.b4-ty@b4>
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 16 Dec 2026 17:42:20 +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
> with no backup battery (here rtc1), remove power long enough for the
> oscillator to stop, then boot. At boot, the driver reports
> "Oscillator failure", which means OF is set. Then set the time, check
> that the driver took the OF path, and read the time back:
> 
> [...]

Applied, thanks!

[1/1] rtc: m41t80: Write the time after kickstarting the oscillator
      https://git.kernel.org/abelloni/c/d7f54aceb083

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
