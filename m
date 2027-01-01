Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844573;
	b=Olz+X3ps2VON31DDzBJwVA7sSojHlITQzskCBoePT9IchXeyPRHiFWhLJp2/ytIPI5oC
	 FN2qVjc9cGKrwfIqLdB9Z8B8SgKZ377EwSxGclaA/ODYaSUar0mEGxoNywoYISNQwqk1F
	 KC61t9Anzu5pYivYsspflCPm90iEJxLOapN4wDMHDhArd1UtbrD/LD5QhMkvXd/XSsBeh
	 flD5KhAREOjbKWwo0Wwc/1sncY+pXYM13Sqpmy0z/p8WEKfJ3qDI4rbrbRDzmhBIf7aH5
	 1oMB3On7ujTD8xfPtdVURwmOadYHsaSpygvfxJKc32I0ufHYsHSPTkUWLbJR8ph/k1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844573;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=L1xBIYiP00ILYmbQKI1QemVCb5nWpI72erceHtvDMws=;
	b=0Bb/qIL66M/fNTJJjVZN+dCgm3aMgp81QmodsxPppbcbCTY6vcUq53CvT2OGDXe2Miu2
	 CuFe9DwA4FYbGNmr2bxN1+/4iIUnryDsZdv4s5ZZURSuZz3DBZde9g80k20fEJhLeOp8c
	 5KSji8JZlB50roPH31+s6YsAcps/Mef3IfWyrzOtM9+yJX49oFd1lvg3P0WjGUyqJ2bd9
	 NQZ9735yMaP3caRWs3Y9QVPEzXkQemsxRrAIb3bpHElYe81azgAlAkopfaHsQHAem3u6y
	 aThQsql6zjNXg7qUkmMxkTC52Asy8E974oxvZzuanyocUlUpx6gA/TYBVOW6PeQhD3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XsS0Sa1H;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB118606A686
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB118606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XsS0Sa1H
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6E429C6344A
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:02:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FD35608D0;
	Fri,  1 Jan 2027 23:02:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07CA21155006C;
	Sat, 02 Jan 2027 00:02:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844570; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=L1xBIYiP00ILYmbQKI1QemVCb5nWpI72erceHtvDMws=;
	b=XsS0Sa1HaAfflQ1RGJe5IbkONJFQIHWjduiHXhQFDoXMS3xlexC9j2bRcTyRwtsXH5VHCN
	uBCGIajX6TjhSegYSinvJI0xx70pM21ZR5nh0HiQ3Jv3Ne674yizldSZ68yFkZl5pwFcNA
	JL+z+KuT65p/bjktYGPwMerLnMY+v+mn6X8gE6Ke08x34TnHpljKagUxAxjGHN6LvOnRXV
	xQB49Z24GeyoOYYrz/ABryquqdlymkKrjlMj0ds/O3MSRl2kPelTvFkCShbZ0Bb6nAaAsH
	QwsjZ/ABeI8wFko4xT6P9YHi5ZzVCyr1QyAz1fUstfnSykLYUDuiCp35yQEZSA==
Date: Sat, 2 Jan 2027 00:02:49 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Alexander Grec <alex092lap@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: hym8563: report the alarm to the RTC core
Message-ID: <179884453893.3048436.3489497770759232607.b4-ty@b4>
References: <20261229132211.1408577-1-alex092lap@gmail.com>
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
In-Reply-To: <20261229132211.1408577-1-alex092lap@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 29 Dec 2026 15:22:11 +0200, Alexander Grec wrote:
> The interrupt handler clears the alarm flag but never calls
> rtc_update_irq(). The alarm can wake the system, but the RTC core does not
> hear about it: a program that waits for the alarm on /dev/rtcN blocks
> forever, and other timers in the core's queue are not handled either.
> 
> Report the alarm when the alarm flag is set. When it is not set, return
> early instead of clearing it. Writing 0 clears the flag, so an alarm that
> comes between the read and the write would be lost without a report.
> 
> [...]

Applied, thanks!

[1/1] rtc: hym8563: report the alarm to the RTC core
      https://git.kernel.org/abelloni/c/ce43776f9624

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
