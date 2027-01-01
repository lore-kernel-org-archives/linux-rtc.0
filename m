Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845742;
	b=jEtN4vMkKRQtR9jEZOy+5O11lZp1TwBAmL+0QOMlIWH6lYneVHehw2+ahnTS+cp9MhWP
	 ruk4OFXeGDgZJ6TQXH58UrSK5HpU/scTyxTtxV1HK/wNeHYPV4Vf3WqcPTLMX3QnhfELP
	 sRyFhDe3An7VjpjQtewH7Sy9kIkVQfjqY6HD4tRe4SVj4hIhU49jebeyI0AZpzWy1vnxr
	 Honux3oFF1UWBRUL16gl7FoyeWpxiSuxEDQwWKbBj5GrosGWEGtPSGR56wfAV2ZH4q1fg
	 4Gr85pL83+vVHKuV5nCUL4JGO9JI+LRh8meU5fQUYf9E1k0+47iCHg+7PY+nuWIQAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845742;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=H6SodgQ2/azfNjFe7yX2eyghF2DeybNH+Ac/1kpLXWY=;
	b=Eo6Ec2LGCQqZ99bwipuVxib3BvpgjlMRHBzzunuX7o2z5ntTVYjYVbMn/EZ2VVyg4ro9
	 Ek6zKQtMj8ms0RZ/q9bATP3k06EJtj+7XvdbLE+4aZ1bDxLUMZGuMdPtJiZBVV3gplgoG
	 Agu/PLf72qIV+V+n+O0ktdO9RTsQFTzaVfiWYhIuyJ0n+LHDt16XrD5HU5vUOBNwrRueW
	 y+UOBXq67soWKaWzYXiiimm+/tbsLuTt/OA65shnL9O2J3GgWZjtL7/5Dze6qwcrmfDhV
	 LpBStAu37lyQXmM7k7ZHapqWn8CAgfEYK7XEZA/HdBneUfYi4qMC/kvDJjR8iA48QqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zVzjN4vx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED81B606A31F;
	Fri,  1 Jan 2027 23:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED81B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zVzjN4vx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 530621A03D6;
	Fri,  1 Jan 2027 23:22:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0A29C608D0;
	Fri,  1 Jan 2027 23:22:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D1F21155006C;
	Sat, 02 Jan 2027 00:22:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845739; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=H6SodgQ2/azfNjFe7yX2eyghF2DeybNH+Ac/1kpLXWY=;
	b=zVzjN4vxD1eUAPupqj7eoDvQk5A+QtY4bOgYujhKML0RPUI5Rqwxkljw3eZ0jfMiRQn2za
	VsiWJb2BAkq8TOAN6wAvon+XeOXF4qf46VTxWBjr4FD2/K7GXOd4P5ZxAQ6THu8L56MO0Y
	HfO/gRygzjA4ayLEdbW2wmFDXK6tcchmLgb7Q70Bf18YjuCBC9DI4vGM8QCUgPrc6aNBUB
	R/C2C5+Lxy8xW88U7lqenY+kBv+SHfMWISdRb74d4C1tJs3J5gNehGrsX4I9urk+x2Imqg
	Ys5vH5kh9rVt5L7PidLx1DvlVzrjGYc5Q/MNR2tfxQh1s6IUCHuwtMJcfZZZpg==
Date: Sat, 2 Jan 2027 00:22:14 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: CL Wang <cl634@andestech.com>, linux-rtc@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] rtc: atcrtc100: fix probe ordering and alarm work
 teardown
Message-ID: <179884571393.3054512.331729814844053875.b4-ty@b4>
References: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 11 Dec 2026 18:29:06 +0800, Yuanfu Xie wrote:
> This series fixes two issues in the atcrtc100 RTC driver's probe and
> teardown paths:
> 
> 1/2 initializes the RTC device, the alarm work and rtc_dev->ops before
> the alarm interrupt is requested, so a pending alarm interrupt cannot
> schedule uninitialized work or race with the ops assignment.
> 
> [...]

Applied, thanks!

[1/2] rtc: atcrtc100: initialize the alarm work and ops before requesting the IRQ
      https://git.kernel.org/abelloni/c/51bd1653f1b7
[2/2] rtc: atcrtc100: cancel the alarm work on teardown
      https://git.kernel.org/abelloni/c/008b7c1804f5

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
