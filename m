Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901794;
	b=yGsZurcObLuFWPm9B/5+9kn2Yy+bNFEjjhvi/iz+9qk5j44i+xVgVsiIcG5y/SRUM7V0
	 wbL+ihSMj5WiQxGsf7uZjHIEkClHTEpiE3pNZGoku/Sid4yrMBYg7s2UZAeRj59eJ1lQ4
	 FKYMI2AX3W7Fxc89flecBa8GpJLkH+Jx66YR4Geaiv6j+VVTe7ErRE+cDE5W1RwKHT/UL
	 IezkbQqs1zuO9A2xZp2664ATyI5jQkGhVH8G98+2j2ZRhvOv2pG7+nO3SGlRLellZGC+t
	 LBPIoMlcpPcjfxbHRt5c016t/zrbW5EDqKqZafKiFFUIv10h5OG5ccI78vXJH4sE1NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901794;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=1jq3imzpeaFC5lUAhsrse9usnHddHyNJWpsczcOhVEQ=;
	b=DRYwY3CTD9rHXYHiyTXfk/sReYscQVR28jKjKyLjC/a4beWcQLF5+ns9aDJT8zNjFNZ8
	 76xq3whxFDoDoOY6bNb7EBz/k2Kh1eL/Oc7t7nYifMf9bqydUyw/OMm67Hs3PIQYc+COW
	 CqKqvw3dnygs+yQYy5rnzqjPNFrC+csJHkdwHJTbD561Rs9FTr6ODHplaOG0j0gTkA4fQ
	 V7QO6j2qyPIvYNqzRcXJIhS6VuJGB5atV5+aYmT4JfcpgtJBqLEX1tvvzfqnYyMY1gvMJ
	 y/YoU5zm9YfVsXnvjApnU6PBU4CCIY148yvQ91YIulr7SSFWwY0td5Dz9/4qTS2HYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qcIjBtUY;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A400D606A683
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 14:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A400D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qcIjBtUY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E2673C63454
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 14:56:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D866B608CC;
	Sat,  2 Jan 2027 14:56:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 236CE11550051;
	Sat, 02 Jan 2027 15:56:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798901791;
	h=from:subject:date:message-id:to:mime-version:content-type:in-reply-to:
	 references; bh=1jq3imzpeaFC5lUAhsrse9usnHddHyNJWpsczcOhVEQ=;
	b=qcIjBtUY3j8KThfQXNDBe2xg++WOsyQob5Kjkk9jB14C3HFT2aeKMSae2W3c9apAANc1fr
	RlaVeC+7eMwEFNdIInGrS07u4F5lZFz2a/5h+jV0hzHACVvaLAgFND8CBajwImL6ccqVJx
	0241ntPcqMvMGJ7uuHfAeaqCQssoFA+RwoNVUxh1UlYO7poLhlkv0K0Dh0f9V8a9fQmGUn
	urch5W0g6YDd49bco/v4fYieDep55VX/SSLjmZIo9RPcFw9eSOgmxR4vCOmgp1QdhBWswK
	AsICcgBmUerbUAss1bH7hpl1IDgcrewaD+gQio41FqFzuQqqBEwUGXHdkmZQ9g==
Date: Sat, 2 Jan 2027 15:56:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	lirongqing <lirongqing@baidu.com>
Subject: Re: [PATCH] rtc: interface: skip the RTC read in rtc_timer_do_work()
 on an empty queue
Message-ID: <179890175725.3129387.170140576100176608.b4-ty@b4>
References: <20261105073742.2193-1-lirongqing@baidu.com>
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
In-Reply-To: <20261105073742.2193-1-lirongqing@baidu.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 05 Nov 2026 15:37:42 +0800, lirongqing wrote:
> After rtc_set_time(), the RTC core schedules rtc->irqwork to re-read
> the clock and reprocess the timer queue.
> 
> When the timer queue is empty, there is no timer to expire and no
> next alarm to program, so reading the RTC is unnecessary. However,
> an RTC read can take up to 3ms on some systems, blocking the CPU for
> a significant amount of time. Even on faster systems, it can still
> take around 50us.
> 
> [...]

Applied, thanks!

[1/1] rtc: interface: skip the RTC read in rtc_timer_do_work() on an empty queue
      https://git.kernel.org/abelloni/c/f5669177a5a0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
