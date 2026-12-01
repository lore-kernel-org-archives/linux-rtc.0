Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115940;
	b=gOERzzxDTRGPaNH/4bJN0+hBtH9FKNoixreNu5QPu9OEMZsnb5Ktj3rjyHwaS5YyoqDR
	 aqNaulpIr1QBQUwIuVOL8RMF1MDoGyum5G6S2MBWmZqAXuweJ0bX+lSG4X4KPDpx6kQSP
	 vkbM1O2RCJwKIV5Z+ebkVmyBC2zedbH2N7N3MqioD4g2gSaJ8hbAsEZ0ZR5EiF2suVajm
	 C97RV9nbLPygnerWj6R1VxWNgLDqur3kKayDVAmZAjZl4lKJUqur47GriE4mG+8GIuUbM
	 bmRl4xFwIiVpH+hCpv5EQA/nwVoSyFoeMu5Tyj3aqyDy92hVtOg1l/+RqNeJCXPWw7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115940;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=32YvzrLlRyJKcIATWRSS7rU0KfU7C18anfN5NS6GR/E=;
	b=hgJGhNn/a9XP0lMoF0fIGQJ34ntECWgoVjmoL6bFyTsIEQJHLcsdy8ptuwrHE9ewKQKa
	 AgowoU+VZNZDhZwHSM9nuH/bMzjUHbw+n4/+G+tAGSeMg8j9gwvydZxACkCfU+sOWRuSE
	 TFnBKItXsZb7xhTIA20X0UkGRhD8DxHbEj0kMyIUT0rfsF6o3slpV6m92tknJeu7Y68Kf
	 SI2qgYn2BVfuad0hZfBrCntEQ7msxGOWIUeX0fFiF2IIzEw7OAqPJS9c3wCPB/5x8OoOM
	 M0Yh8+UWgUiZ1sHKO4Xc+Ixi7por4VrazqMaPQdxc9T1GmH5ZMVEXq4j0B+rfeLZ+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QTowYbtl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OZnFIukA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCC3606A31A;
	Tue,  1 Dec 2026 09:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QTowYbtl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OZnFIukA
Date: Tue, 1 Dec 2026 10:05:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796115938;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=32YvzrLlRyJKcIATWRSS7rU0KfU7C18anfN5NS6GR/E=;
	b=QTowYbtljACyt0+7OpVZmj+FKzbzBOKI69tlQCnON+KyZRnqOja40D6Z5M+jKgPNcsbXnd
	KLWo3KZ2H1MN/YFL/QcnKPK9kyi2AKNIoSjDnqEjueEBnjSnx3PiaJ9SkAn79eV8tu0g4j
	S0/BZWobrB6sCDwR783P//4oFz+Nw7UOfMipq3zWDW6nVuWQCawNLxL9ajdsteYsD3WhQj
	JkVBhc8zEnqMTYQshEDzUTMihvUK7Piu+kwmvRa+ji5TGTA41mdJHw9RHfHHq4KX9Fx2FK
	gRC8wqSFGWfSOjHisLW0tvc0smycK2H43VUClblm5QkTqvnE2xEJmI1zvoc6Yg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796115938;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=32YvzrLlRyJKcIATWRSS7rU0KfU7C18anfN5NS6GR/E=;
	b=OZnFIukAmACjqbd9IpikuDJqz1q9QG8bD3UgtN4qN2vx+EHEk7Y5tS3svijdpqgzFJcQsW
	cQOlPM2GxuG9AIBA==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Cassio Neri <cassio.neri@gmail.com>, linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] rtc: lib: Implement rtc_time64_to_tm() in terms
 of time64_to_tm()
Message-ID: <20261201100019-fbb75e1d-0447-44b9-bcd4-b46c0df1a64e@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
 <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
 <20261130202232ce193cec@mail.local>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130202232ce193cec@mail.local>

On Mon, Nov 30, 2026 at 09:22:32PM +0100, Alexandre Belloni wrote:
> On 30/11/2026 15:20:49+0100, Thomas Weiﬂschuh (Schneider Electric) wrote:
> > The core timekeeping code already provides a function to convert seconds
> > since the epoch to a 'struct tm'. This can be reused for a the
> > 'struct rtc_time' conversion.
> > 
> > time64_to_tm() can handle a larger range of dates. It is also
> > 20% slower, but this function is not a hot-path anyways.
> > On the other hand this saves ~600 bytes of .text.
> > 
> 
> While not in the hot path, this is actually time sensitive which is why
> I always hesitated doing this change.

time64_to_tm() has been optimized by Cassio recently.
So the absolute performance should be much better than the original
rtc_time64_to_tm().

> I guess I'll apply both RTC patches in my tree.

The full series has already been picked up through the tip tree.

> > Signed-off-by: Thomas Weiﬂschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
> > Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
> > ---
> >  drivers/rtc/lib.c | 117 +++++++-----------------------------------------------
> >  1 file changed, 15 insertions(+), 102 deletions(-)

(...)
