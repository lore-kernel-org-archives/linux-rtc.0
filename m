Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141310;
	b=I4c3Ky9WmKADsdn068/n5bSFcB+Ly1mCx54cJWFg+GhLOAOJzX1rzltlZiyj//zqGvxl
	 BGD3dUwnl6y/+3i82DGS/ZTsGvXCJpyKsZv28juq4QUeb8EN6a5fwUF9xu0glWItJlNHE
	 uxUg7QLg0hcNpVDWrAckrp1J2lRx+johJctVP/JUEN7+V6nShVLfRV1HFF4zAsrCGYdCq
	 PyjjV81s7OX5I4JD3eNAxr91tBj4jKAiCqsfrM11Wqd2FW28+2EBN2DN9o6Tnpy2pBEhF
	 XdpM0V3pgk+/F3N+N6nxxr5LSjztZpB3kdfhtTxtHIVqVr97gT2S9bZZZDPOpmiSUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141310;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=f86Usu0hCtCLzTiB9DD+kCE//Jian+hgbG1s1Asw6I0=;
	b=IS9xJh8IqwUe8OglkXx5b80k4f4dXDNWByTZf010/ioIFh7n15e895NRYFXvaFjCDpjI
	 s3rA/NMXLlxHmnA/um84Q2V7S4NP92qAyHB2BR9I2w5QeiVJRi7c5TAmc2yKmNJUBnWdL
	 pN8nPWY3RPn7Qkc/+aezYBIDkq5+95PfuSogQKWkgK7R7jowIk07Ix7NattqA6qMZm1tB
	 QTj3USysgJzyHJSFxyyp2lh7etYMGhkkvv4+ZX8ASnX2z59lq6FoLkOj2xB9ohCpB8Bpi
	 DrLJnZ3fXMQYPqiQhnsZbNdikByx7mEX0mkY76sRcm9YwQ22/xPF8/Ypcq9tbxU5Jww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HCJ+G7bG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f6KWKF9N;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601B5606A68B;
	Tue,  1 Dec 2026 16:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 601B5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HCJ+G7bG;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=f6KWKF9N
Date: Tue, 1 Dec 2026 17:08:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796141308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f86Usu0hCtCLzTiB9DD+kCE//Jian+hgbG1s1Asw6I0=;
	b=HCJ+G7bGa8ghM2wgmg/1SyoWzcvC2A1CjQKCCUKOextfcd1+iDiC7ZJAUyLQ1WF3bEJAnJ
	iK01z+ITTbE5wkQjWLuhPVi4yN9gQHTk6LVm7aixcvx4rJXL6NOA57rtYc0NvIrURXeMYc
	xirm+VjvmNV6pA78+U8JfmlrHN8rdl88MVtf20lL7Ni0eI0GY6zjCf7HEXUZKng3N/zqPn
	PZVdfgE5gEZzoHvg1coKCcukUPtBXBRRGeJRnCcWBzujjVAhDl430xDHp5yPcfkPI9ROTc
	sInZ6f4+yfbNuHrmIQOnZHcQvRi0/k/s6/BNQ+35jvUPkCCPgODmxdbT7wEDdg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796141308;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f86Usu0hCtCLzTiB9DD+kCE//Jian+hgbG1s1Asw6I0=;
	b=f6KWKF9N38MZgr5haRrRqJqequr+i4ejrYvVPj+EqZlc5jxd6Hl4zwxbWw6bG/Zb8ecbZK
	0p9TF+vYfjfdn5AQ==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	Cassio Neri <cassio.neri@gmail.com>, linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
Subject: Re: [PATCH v3 3/4] rtc: lib: Implement rtc_time64_to_tm() in terms
 of time64_to_tm()
Message-ID: <20261201165908-9d82d04d-5a57-402e-87bc-6009567d930a@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
 <20261130-time-time64-to-tm-v3-3-f68748ad4118@linutronix.de>
 <20261130202232ce193cec@mail.local>
 <20261201100019-fbb75e1d-0447-44b9-bcd4-b46c0df1a64e@linutronix.de>
 <20261201150447766c968f@mail.local>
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
In-Reply-To: <20261201150447766c968f@mail.local>

On Tue, Dec 01, 2026 at 04:04:47PM +0100, Alexandre Belloni wrote:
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
> 
> Well, rtc_time64_to_tm was also optimized so I don't get your point here.

My reasoning was that apparently the old version of rtc_time64_to_tm() was
already good enough. The optimization from Cassio looks to be a drive-by commit
because he could and was not driven by a specific real-world need to make the
function faster. So if that original version was good enough then the new
one should be, too. Faster would be better, but I didn't expect anyone to care,
so I didn't spend the effort.


Thomas
