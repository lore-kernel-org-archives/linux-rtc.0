Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844666;
	b=A0Vlw59EiV/sR/0xeqijab9BrfxK5kBAi+uod+yuV3hAOwLRID+SMpxhJ+xB4LH7u4GC
	 x0F3PBPLI8T+Pho//rAr4WaxePNz+2cobo1GB8Eer0u6wvSF7T32YlBl9Bfmo8WcaSjlR
	 FhyLVfepS0q2OVwrWT1kDcPfG/aaTwCEN2nx51jP0lL8T0g/HCDhehKr/7tq7bOuSP8WM
	 PMLl4wxcREvcIFQWSQmC3C+o+aC+5FuaQgRwCEL50cF5rhAkQj8C9xok6jMYZbe1oD16A
	 9hVgVlAZXCTF/gkLzl3HmFhaYkZdUn7jEwbMQ9ww9mKzwv52yYAcLDNr18fgkXJt7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844666;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=eqjGixT9R5KEqJEL67m7V+Zfqxmq7eJwW2qBgOgjJ+Q=;
	b=s6GoeY4IQAudnY8bp9NB5QwlLmVzbQcWAbvWt4d1Qx5ZXfjyhlRgvFOsPJXCKTUKQVpb
	 U4tcZaUyssisKtV537hXKThuiQp3r0S/vVscqx3JjzT598RraiT1eIRUqLXsEcn/VfB2k
	 9qaVxEyV9KLUqQYHXKjY+Av8KVOA5Oy+0isAa7XkfTy17ttWbuAhYuIpAPkLyNugU+vQ0
	 ig8F36qZAbNT/2HomF5khbXw3BWc5aG3Y1bMqQNXATCtRkA3lslGBCfdkD9inI+K3COf0
	 ohEtXJjeSO7k32zEZToxVhafMtRI0OIajKcXgLvQqLoN32/qEgIgNTmzwVWtKUOh/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="N8JtKn/1";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0A3606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=N8JtKn/1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 266004E4059C
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:04:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E32D9608D0;
	Fri,  1 Jan 2027 23:04:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18E2D1155006C;
	Sat, 02 Jan 2027 00:04:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844664; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=eqjGixT9R5KEqJEL67m7V+Zfqxmq7eJwW2qBgOgjJ+Q=;
	b=N8JtKn/103xaIV16xrB7e3SAG0irCJeP6wevJrGPGWlU8yV444bL6Ivj10kFn6TZX/bWu4
	cdJ2+eu81uRdA55+yhkjpydAiyH9BOmhiO5MyV8Y/Jqvcb8+zi+9ttoyavQr/8qHuoT5Gu
	hqfpXJRyWN73hxUetsw+DIXsy5zmcUDNmEIFhht+AEft5aMNc6rbhWfcDQslFW//XoOmQ+
	PQr0nrUYz8GylrT14Tje4qvsxXvBJiO8ITiYyc84s1aUAHCzmmv7vImp2LrLU0w2rI0XzN
	rwPSu2nvULuWPjh2GojpQY3So+tFsD1mIxjfGZrlKVWJSdK7X4YZlVfUZ/pnLQ==
Date: Sat, 2 Jan 2027 00:04:21 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: hym8563: Fix potential stale clock after device
 removal
Message-ID: <179884453891.3048436.5635019917510067364.b4-ty@b4>
References: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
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
In-Reply-To: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 10 Nov 2026 22:32:28 +0800, Guangshuo Li wrote:
> The CLKOUT clock and its provider are registered without a matching
> unregister operation. Removal or a later probe failure releases the
> HYM8563 private data containing the clock hardware while the clock is
> still registered.
> 
> Manage both registrations with the device so the provider is removed
> before the clock, and both are removed before their backing storage.
> 
> [...]

Applied, thanks!

[1/1] rtc: hym8563: Fix potential stale clock after device removal
      https://git.kernel.org/abelloni/c/6f3619409f17

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
