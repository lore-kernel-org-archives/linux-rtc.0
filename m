Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844562;
	b=O5SbJahy07MA2H/8pS2KeZWUHTabFsFZIPk9pEuqRJHS0g6GsDcltbOYLbXS1K3VSASV
	 ly23vy0mwm+bFLU2IDbTqScfTF3NrgzzJQnTzxpg8HV01L2pRAEXB7qf4libFbTs4iaf3
	 UkCdiePxoKcgEXIQIIrqHqyUrK38pcf8CRW58blJPRVElmsWX8jFrlXe68RqkIvTvbPW+
	 UQfZbME5eA+7VrdJn3EPFO638SRHj2HMy/6ZQCi9xPFY+Rq16CGyBTF4T8IFUCXxeMssP
	 WEwwQ/Dx2RI2WUQYgLq93eYT6jdAsAfzZeEAgUtGkMYxteb+gjvOy+48ArzejN5UFCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844562;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ZL7gNZSuoo3bebUdoGeCSOhXgwc799Vsmt9DXONxB28=;
	b=XVmfatb21mKaJ5gD85AX//IByXerwvLLf+CFbSA0SLd0Q+jurYdlwx/TV4YMNY0d+h9R
	 607vpHXuK4oKL5KTVOspLsOcig7Kp1MKfqw+fBA6rge6mBTI0E432k+XmaJLxUWkytS+b
	 neCpCVfQufY6gvc6Jolv4WOuolCoCgaT1/3qff/gIR48FxopyjFFC8XA4IH621X66B6Pt
	 Y/aw3LhQW7THS2FgiKLOFgxsp3mSalu81j4RK1uMshbz7X5BaJrLkUdw5P7vQNtQdvECd
	 NV/4ROs2bgYzTGjJcWKefdSeLWc36RsDFU2sPM9XSN7IYmSaQge0cjPNRcelMk24SGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JrKyPowc;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA37606A31F;
	Fri,  1 Jan 2027 23:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JrKyPowc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 42C4B4E40582;
	Fri,  1 Jan 2027 23:02:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFAAE608D0;
	Fri,  1 Jan 2027 23:02:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8A83B1155006C;
	Sat, 02 Jan 2027 00:02:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844554; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ZL7gNZSuoo3bebUdoGeCSOhXgwc799Vsmt9DXONxB28=;
	b=JrKyPowcCxShGLpw8Xr6RyZwvKQi0W2Z9KGO4L3Rkcb8AmJJlfVF2brZQDPvhUHdgazuzO
	oFGU6n7DxUKq8FeGyL1okfWa+QkZ00+ZeiVUrfJJ6DJzxX2fNjmhOrMJtkqW9kVXMPqNlc
	WRAa7YUBflLPPXBX6R3ZlIvhxQ9eCohTecn9pvjjaj8uOqzB8mDzI19FCc9hjbpkVOKSxK
	vBXgsG4w4PnohRF4sbpiK5BT4WcTH+dSTOlNmeGjUpkOEXIqnpR8HXGMAxPN9wexnAhjXu
	X0/CpZQkhzoPhuo2hdbeR53jwsZkLQDL5+w2tlZlIlR7TbRtIZqG7RWsf5pJlQ==
Date: Sat, 2 Jan 2027 00:02:32 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: as3722: check return value of platform_get_irq()
Message-ID: <179884453900.3048436.8970176176124681823.b4-ty@b4>
References: <20261107160839.422-1-akshatrawat095@gmail.com>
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
In-Reply-To: <20261107160839.422-1-akshatrawat095@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 07 Nov 2026 16:08:39 +0000, Akshat Rawat wrote:
> In as3722_rtc_probe(), the return value of platform_get_irq() is
> assigned to as3722_rtc->alarm_irq without error checking.
> 
> If platform_get_irq() fails (such as returning -EPROBE_DEFER when the
> parent interrupt controller is not yet ready), the driver logs an
> invalid IRQ number in dev_info() and calls devm_request_threaded_irq()
> with a negative value. This causes devm_request_threaded_irq() to fail
> with -EINVAL and abort probe permanently, breaking deferred probing.
> 
> [...]

Applied, thanks!

[1/1] rtc: as3722: check return value of platform_get_irq()
      https://git.kernel.org/abelloni/c/b154e4b5dd1a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
