Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140751;
	b=4Zc0PV26AoLT2F4OHN+3PEWxtSbwe6h1qle9HyKLYaNF7NowEN7aEZ10itr40XX0u6Z+
	 KOlXpyRvf6ixQojjW2wQ6M9XUg8uNngplNJaefOSLXabGCKiB03odN1awMUJvBpVUN0xp
	 Hyb1zOxS36LeWEAZACLfvf1Mq4mZP8FFPQlfqM2gTMODcHRePpUE3SaptvDGcIZj5quaM
	 k1qH6ZOO8RC0U0vArwWnM0M+TcXnPqsLstk8ohZQ9cPRfCVIWuwSr6TP1ZjPEORic6D7X
	 PJ5bJlE+UX0EjuNOeteXWc6XJJ8qiuCFcwN+rHiHczdenjM62SNIVm/FFqCAlOh1hQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140751;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bkdqsjtDBNRe972nuEUCsFUt7EnytktSOuRbg1Fyh14=;
	b=fcbp5SNqEpl8Xj37frm0lfXJnLb/8alVmpAKahodEn0eZHBW7PLPGKqHZgHW0/mJ97hJ
	 fjgPyEfjYi2P/ww+prIGpN1lFoGBZ2fQpPGInYP+T/e7YvilHorjkYKZcQWqL0JFcW5L9
	 xyzTaAZet5XEUHVaY7TRCBhM0taRi6mcWY08r8/dvzxQdv3OuBLYOtfGC1W6J8ROxYu4/
	 lE7ek1Fmk5yr2nmmetXm4g7fSVdmrUKhMwv58bio2yqKCqMcQJLOOAQ83wKdplJOFZ6hB
	 firkYe+92Ol1KwZ13VBS9TxOsB1ig9HsqMt1ASUrhQ1iN20NDonGywY0/omJd1Il7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r+CFff2P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1TfDBSyY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA7B606A331;
	Tue,  1 Dec 2026 15:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA7B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r+CFff2P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1TfDBSyY
Date: Tue, 1 Dec 2026 16:58:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796140741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bkdqsjtDBNRe972nuEUCsFUt7EnytktSOuRbg1Fyh14=;
	b=r+CFff2P8BE8zzJZj8KGQVBGOqBDtbm+Swlz30XUW6NZ3xk3vRfv5H6XsRJ/uep+18BZCE
	5XXVMXFo8o/QAHc1+te0LoyqFtC7HNz3YkrBoUvZ+thR0URELm1EzUqe8l8xvcZjOC87Fa
	cznhhQknZItBQvKUx+akmQGsEPWgD2dxCb0Fe//ptn++mZOA8pXm6UEfEE3sv6T20moYxG
	tjl9+Lg0BOG+3KSSBkEjgt6NkXBHqadQJy/ejYXQf+uqHGi8dmf3OgUUODTlcfTDeqXi9o
	R8VR+EYgKu4F64EzKCPgDpkw399q/lGdwJozZmYQHpU1YRoRS0NtIo9EGg7NKg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796140741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bkdqsjtDBNRe972nuEUCsFUt7EnytktSOuRbg1Fyh14=;
	b=1TfDBSyYI6zPhQhErvKlPsR3EBSqLMQz4odj71ZPoyaz4GjSfkAF495Fa3AVVWc8h5u2X7
	ACUQtW4nfh5cuHDA==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Cassio Neri <cassio.neri@gmail.com>, linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] rtc: lib: Implement rtc_time64_to_tm() in terms
 of time64_to_tm()
Message-ID: <20261201164720-058ad8f9-f9b1-4a69-a186-1c37d95db3e4@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
 <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
 <20261130202232ce193cec@mail.local>
 <20261201100019-fbb75e1d-0447-44b9-bcd4-b46c0df1a64e@linutronix.de>
 <202612011510006ee51fd9@mail.local>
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
In-Reply-To: <202612011510006ee51fd9@mail.local>

On Tue, Dec 01, 2026 at 04:10:00PM +0100, Alexandre Belloni wrote:
> On 01/12/2026 10:05:36+0100, Thomas Weißschuh (Schneider Electric) wrote:
> > On Mon, Nov 30, 2026 at 09:22:32PM +0100, Alexandre Belloni wrote:
> > > On 30/11/2026 15:20:49+0100, Thomas Weißschuh (Schneider Electric) wrote:
> > > > The core timekeeping code already provides a function to convert seconds
> > > > since the epoch to a 'struct tm'. This can be reused for a the
> > > > 'struct rtc_time' conversion.
> > > > 
> > > > time64_to_tm() can handle a larger range of dates. It is also
> > > > 20% slower, but this function is not a hot-path anyways.
> > > > On the other hand this saves ~600 bytes of .text.
> > > > 
> > > 
> > > While not in the hot path, this is actually time sensitive which is why
> > > I always hesitated doing this change.
> > 
> > time64_to_tm() has been optimized by Cassio recently.
> > So the absolute performance should be much better than the original
> > rtc_time64_to_tm().
> > 
> > > I guess I'll apply both RTC patches in my tree.
> > 
> > The full series has already been picked up through the tip tree.
> 
> Was that so urgent that this had to be applied right away?

It's not urgent at all from my side and I wouldn't expect tglx to have
an issue with dropping it from tip again.
On the other hand, as (a functionally equivalent) v1 was sent three months ago
and didn't get any response before now, the assumption that you don't care very
much either way was legitimate in my opinion.
(But I can't speak for tglx's reasoning)

Side-note: Is it intentional that the .tm_yday returned by rtc_time64_to_tm()
differs from the one returned by time64_to_tm()?


Thomas
