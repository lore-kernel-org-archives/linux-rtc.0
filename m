Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844635;
	b=JPpjq2AgUqDiL/1FVUz6ie/RtIEBaSQVlwWQU4TuRkg58WR+qRcKXxKR0kJOvfXEwDbo
	 5B1DZMFhnuQn1jGdvDKQTFAktCJgEMdTaY/w9yNFICjLWKNK8/eJk2uKqFpvcWU+jH+A8
	 csBEzr8ZMN5DSoYwN6OdP+ETNcn7ufM2PUtJv1yw6kAaW41jeeedJCbqFFoT/dbIP/cPz
	 5JJBueK83xMDneFwekUa4jqSvqdYliz7TXAowofhHgmsWPst/acbXy3UYrIQbyi8qXw5x
	 O5d/yRYDSLyA4SoiapYYmHMUFcIsJq/TuTgGSMlFLYJiCcsFHq3llQExepurYvlz8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844635;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=IRhvjvChWPZk593lwWTs1WoZ1dkiHGotmPoXUc6YpX4=;
	b=I6Q2hgN/XIpBlzWxm/BqGj7Skp8J2zcmhircNTGj52vqoaxZrjjtFu++gKMLzGcTK7UM
	 yrymXhAVlGqPFxzx57kzQDH0S712eVM+NMFswADGcpsTSdHqyrJuB946l/TIHsDrLzNMZ
	 t0sKD6uvaBU0eDEVTc66KkvrTMtwi1zee7elPFE4RSLuJeOs+ulfKsg8mZkXZTNL3fe0o
	 56C0+zgpVVrTv5cBebg+pBSFHMMPHN+f9ldhl+aTCMswBdHFl6EYA1uGYkAvSSn4zd4FR
	 kiBISEOJFzmToq9Fo8R9fEzNu7mXLpM7V8BzkQvjFJPNb33jl0Cv37JT9rRpmzxXVug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mmtvP3g1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D03606A683;
	Fri,  1 Jan 2027 23:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48D03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mmtvP3g1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DED934E4059C;
	Fri,  1 Jan 2027 23:03:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B3439608D0;
	Fri,  1 Jan 2027 23:03:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D84AD1155006C;
	Sat, 02 Jan 2027 00:03:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844632; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=IRhvjvChWPZk593lwWTs1WoZ1dkiHGotmPoXUc6YpX4=;
	b=mmtvP3g1U5twyWWEi6vBiJIJdSxLyYRGbgYTSok8oO0qkP4bWEzAs+mekKm7xHuO9tGUtx
	3E3wGhy4X8fV8lmWaq7eqLyFIuNA5Px2J8A+8sU3caBqzv3zK362Ja4/h/USRAz6ssIkCO
	zqX+rrGT5caNoSzviwCc9Zqk4Q+CcGM9FPAARqTS6o88Ki8zJGqm+R6Nm6XiA8HcclBV5Q
	HHq1jpvYVApb/bixEwNp6OIAg0dWUCpRHBRv7SO3LOn5hcQeIiJNH0vdce8GUTZ1dcl55k
	8r291D0SzkF7lVpeyvUVYXdji9LqT/QmWf99FlssufMYKZjNRRd67ExrBd5U9g==
Date: Sat, 2 Jan 2027 00:03:50 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Shubhi Garg <shgarg@nvidia.com>, Hungyu Lin <dennylin0707@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
Message-ID: <179884453898.3048436.10283355925475132648.b4-ty@b4>
References: <20261113231327.22109-1-dennylin0707@gmail.com>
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
In-Reply-To: <20261113231327.22109-1-dennylin0707@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 13 Nov 2026 23:13:27 +0000, Hungyu Lin wrote:
> nvvrs_rtc_suspend() enables IRQ wake, but nvvrs_rtc_resume() returns
> early if the I2C access to clear FORCE_ACT fails. This leaves a wake
> reference held across later suspend and resume cycles.
> 
> Disable IRQ wake on the error path before returning the I2C error.
> 
> 
> [...]

Applied, thanks!

[1/1] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
      https://git.kernel.org/abelloni/c/6927464f1346

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
