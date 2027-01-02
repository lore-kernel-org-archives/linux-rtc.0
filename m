Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901801;
	b=q5V6oV5CAqERL2UXSdX7Ogzd9vLXv7f/ahY8X/ZyusLb0xTnnCi1duR8dDtlxYtmoHGQ
	 r6NSVIfuDiPvZQTUK9+bwXCY6leqQsSZ6FO7UhksLAf7ARHlGjWPNGjPWlaEinSm4lSe+
	 yCetq2S3W249yIPlKqjidXY8b5EISFJJ5oi+2SOIr38ku3C9G4UWAeCiDCnejkXsMteYO
	 3mThfC6pQwAUvqWzR1NxBTy7T2yD2928TX2M1TLKYfPdf7sNxnR8kWONP8miCneJl3QGA
	 NsQGuOXqtuQv89lHXSKDoZfTkmoWC37r+HYCfewuVqsYrGoriXoedpxo32wvDtLntuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901801;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=99AwfVBSzhbGeCSZy6jALCbaKXv7LoNR0K8QupcLuu0=;
	b=Ju7OQyCmstmWgZ8chQU8AucBswJe9sTiv4ycaPEc+oJefnMOTFdoH1eQdOgWN9M6Yrc5
	 S6ubu+MkGW8TOzkwXuaLQhJhIWnEJuDMfbRwaQUhcvAXMzEm6lGjZW1OJ49lefKU4bSLn
	 HUGJgcHEMcFjlX9Tty1pzoZsaZlD/bIiYGbkTyzj557ReZRFH0LEi3k9cfZ9yJUKi64+M
	 GZcEy4UO2lWs6B35xZRUV6igCd5D4sPgL756dNPw3MlyvXXzIQLlIzgQGaKdnb9tW9D0u
	 2DKe3wsfu0wk2pRXUmps9CRn1Ji9bE/iNgTzzIquCLY75DbPvqxD1g0k9E1scE1nFNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TRISP31y;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDFB606A31F;
	Sat,  2 Jan 2027 14:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDDFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TRISP31y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 86860C63454;
	Sat,  2 Jan 2027 14:56:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 904B6608CC;
	Sat,  2 Jan 2027 14:56:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6EE7311550051;
	Sat, 02 Jan 2027 15:56:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798901799; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=99AwfVBSzhbGeCSZy6jALCbaKXv7LoNR0K8QupcLuu0=;
	b=TRISP31yWrvuvjlqkHDzkMIxMflXcjzoxuwngfltph4a9DclkwwZ8lMJ5Jahwf106iLBjq
	ajzOk3kN16rx4kK6PY+8Kh/Jl4ihBYt94YNdWeWkhhBFFDgbJaqQPc1mvZwgri1JqmMs0J
	ify/7LHNOFx543ZAsuwBPRAZ6ZajG8P9HLOid8aLw1plRsrhkHOw2QMPvNoCM6mDLRNShS
	OEymqpUq1V0yYitz7lhfOYDbGz22Hrc9eGLYxCtsLWabqjRpfT3IHFJXqSQrAGz7UGBls/
	7ZHcP+zbm5vUNHSPz+yO/P+D3vuGPaOOgi1vdibLq6HmRa2nCk7bQ5d51BRdXA==
Date: Sat, 2 Jan 2027 15:56:37 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: isl12026: Fix EEPROM dummy client leak on probe
 failure
Message-ID: <179890175729.3129387.4783671146409801054.b4-ty@b4>
References: <rc-b1-20261110-vc-22-300211a8c5a0@gmail.com>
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
In-Reply-To: <rc-b1-20261110-vc-22-300211a8c5a0@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 25 Nov 2026 17:10:00 +0800, Yige Jiang wrote:
> isl12026_probe() registers a dummy i2c client for the EEPROM at 0x57
> with i2c_new_dummy_device(), but only isl12026_remove() unregisters it.
> If devm_rtc_allocate_device(), devm_rtc_nvmem_register() or
> devm_rtc_register_device() fails, probe returns with the dummy client
> still registered. Every later probe attempt then fails with -EBUSY in
> i2c_new_dummy_device(), because 0x57 is still taken by the leaked
> client.
> 
> [...]

Applied, thanks!

[1/1] rtc: isl12026: Fix EEPROM dummy client leak on probe failure
      https://git.kernel.org/abelloni/c/e16f7c6c5165

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
