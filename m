Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844564;
	b=FpbYogcyaPNOwwWfU/C7lrn1AWd3ibeQY4/D/sG7Xw7+Ma7jvUjmSVn7UBEnwteIO/Th
	 3HQxxnA2eGuG/bLHz9VnNcWl6aiNuYRtodhazqv6Gz0AUDy/vuOVBQAueIavOGByF0/ty
	 LbDrHNgj9oNEwBPW6wSjLgJF5QBRNG9leYYFtsoeOS70ucMXx672p6RQqa4unA271XB6E
	 gEllLRY4XPNNMq2UaHzAU05T2TBtOSZ0lftfski7VWX7JAnFMFTh5TEXl+DAA0REKkRjd
	 dgyVysP8D1du8pEVIv/DpSh1dsPGtpWMfVIIl4PF52GBsHYBGVDS92+LgN5zH6gi6Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844564;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=kRHEkoqLpxF0gPW6YE3Enwigd1snv4bA2XL+MIhkPzM=;
	b=vekBA9pVVgwdIIMTXJKHXVB4MrBxgUaaliqvqkfz7nAyfs6RqOKHQgsaEbLFPjcijDLG
	 ABiN8F5wimBLJGEgriE5jRYQ2HpdKO6mALJXyV3gR6sxziUIHHr9MICkgC3etcG2f2tec
	 E9t7dnZDELvQSiyGFIUGYYSMWdIC4B6eNstUpkHW2PyZmEq6MqzG3AjvAEJVBzBrOBQM4
	 q5HeX3a/VS61Lax4EfHrCNaPEB7zp9fZ6EEO7HS0lOIQ6SwANTZ2qhVHAc8Vy6LeMRysQ
	 wa3i5krKlofmBAb+dhggAGl9PmCrrtHlskDBQYOJpRf83TDoxr3abQyDL3Gn+Bn6mPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elmMVT63;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E27606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E27606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elmMVT63
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9437BC6344A;
	Fri,  1 Jan 2027 23:02:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95189608D0;
	Fri,  1 Jan 2027 23:02:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D2161155006C;
	Sat, 02 Jan 2027 00:02:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844562; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=kRHEkoqLpxF0gPW6YE3Enwigd1snv4bA2XL+MIhkPzM=;
	b=elmMVT631hv2XtFHguz3mZ4sp1zTb1RryeS+uSsRwDY6749ysnL/6xALWJCpN7gEEvT0zQ
	IoGvQ9+kdlE0zfGxG/nY7UPa+b+oUcOWpAmQWIPf7h02lli9E/6bQw+nAQ1+ohDlEhgKQf
	Nmhn9xZZWKb8wXCuBkHoeNBb5CJL/VkkPDqZAHXk9+PNF+vr/eIHZF15rZF3Ms8kyvxeyc
	L7jwPQDdqA1HpnnGxaW7pza2nnyAQM0kgb8YslXv0hw25c6JfkudNlreKUwR5KOsx1YtRZ
	Ng58YjmT2GghFamn1q3L0yqGLs/Nqs8tEsZuuzOkNKx9tAuyKLEj/ASnoAT/2A==
Date: Sat, 2 Jan 2027 00:02:40 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Akshat Rawat <akshatrawat095@gmail.com>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Elena Popa <elena.popa@nxp.com>, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across
 probes
Message-ID: <179884453903.3048436.4819868876050740675.b4-ty@b4>
References: <20261125151108.423-1-akshatrawat095@gmail.com>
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
In-Reply-To: <20261125151108.423-1-akshatrawat095@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 25 Nov 2026 15:11:08 +0000, Akshat Rawat wrote:
> Both pcf2127_i2c_probe() and pcf2127_spi_probe() declare config as a
> static struct regmap_config and update it in place based on the chip
> variant.
> 
> In pcf2127_spi_probe(), if a PCF2131 probes first, read_flag_mask and
> write_flag_mask are overwritten to 0 and never restored. Any PCF2127 or
> PCF2129 probed later reuses those zeroed masks instead of 0xa0/0x20,
> breaking SPI register access. Modifying static max_register and flag
> masks also races if multiple instances probe concurrently.
> 
> [...]

Applied, thanks!

[1/1] rtc: pcf2127: fix regmap_config corruption across probes
      https://git.kernel.org/abelloni/c/9af6aee46e7a

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
