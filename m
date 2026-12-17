Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514334;
	b=FdE0OUDSSsLA2lgCvsnOzWNI2Z1z3l0Q9N+wNquvjs0C55jMh5zQizpZ3zM9n1vjvCWn
	 QSrrx7MBqisExWhXh2KRGQn5YIONvhR76pVi2DlFLc5Gx362DTMqF2aezo2WuSP9Wjh2o
	 bgYOV92ZgwRB0FmJd0QQ4D6mk04WDWu8rRvhvyOQzVHmPVRH6CkK44dKFnJsN6PH6l2zM
	 wQN7G9IubWt8+4xBGdidGxrPaBVnIyB8PYaxIzMjgglFWC3+aMeKNEpx8SMjM04UpqyH4
	 mXZp+L6eH6WZMLb2c5K7fnWGtFhUoYsa69lr8lRhMIMxo9o/DqSJzK7+YSmwDYPMSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514334;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=Gp56h+462jZ6dIHaHILuXQwsJBLv+u5pstKFS4p8yOzg6G9/xkmSkvwge87FGYWB7XBn
	 Ck2ySGVtRVMLkV/i/Z+acHeYDZYkbonHPV+d2Aw9DjYeSqY2/EunnjIMFkoVB88KrZac4
	 Ok+t6Frkw5gb7EXPTDBrDVCre+HCbnUhStrsya9vuVx5bZl1dMvLwhK0odqZhnMKGzhUE
	 p2v96Q0/9x4YR5IGRTzedhXlFL6IWVEPH/2Tb0Ehc7TOy7y2dUK7LxP8aY6+cJ7jb05XX
	 zmBWzaBt+t8YcBM5mrh2Fdk9YWmCEjAXa5sKXxN7inwdzfrgV7Rj2cxMbMj6BonofVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y31QzxPa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="U8L/6YH4";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6C7606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 13:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D6C7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y31QzxPa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=U8L/6YH4
Date: Thu, 17 Dec 2026 14:32:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=Y31QzxPaAxk9VZ0vw/+UrPKLuf4EB5mYCtUyK4AqVMDmTq5H1+kXMKgXcKzpZWyRjmTvuv
	huhhsrZxiV9hCZ4OWdKNJwGzP6ePox0m0pBaeJL7Bsr6Wir90+e4UeMgIFi5u2qat6rsfh
	H6d2LeQAT4Ty6/bxKB1QkifFYImzK9ETgqxuA+KMQw8N6UlZhlcKPzHvNjJhNwT+hmB79a
	Eqh2cm3XG78XQKWELwoTBBLX5D1ZN70OPGwDWVjSjKq3WyF1QT0MZ5A6scT1qs29e8geBg
	OMUoePSVVH5JNIbSBOhxgk7PfuOSZhgOUUrZYX1kwK+Nz1KwJWmYkCxBE2NcEg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=U8L/6YH4gd9Xqv8pK/6QeVBtxWtA0wSHP1nFgY/U7db2O8HzuBmg16Ynp1Yj+oCfXDc2Gs
	axA4U/+y81xNLfBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm
 interrupt
Message-ID: <20261217133209.3GRZ7Rdr@linutronix.de>
References: <20261217130431.2742015-1-sashal@kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217130431.2742015-1-sashal@kernel.org>

On 2026-12-17 08:04:31 [-0500], Sasha Levin wrote:
> 
> Found with slockdep.

Just to be clear: this is not a new tool, this is just a typo, right?
(coming from the typo king).

> Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
