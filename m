Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894986;
	b=VwUsTh27yzgsOaVO00K6A0XYJygqhgqQifTGS8P3H8EsHh3pVFzkgDcw0P6pP0PJZjzq
	 6aTmSRqTsHhtnI1WsN++YViC9NLVKL338ZtqwCKDteUywwPG3+FWY/6oemTd1rcahanWy
	 gZ6OeLYp4xRNGTQ/xMnDB/71nGr0JYz+GMcaw7luItnnx4aS2LNTqWw54d9hX4wQ0THZD
	 6ZyuSh+w1gKogT468pVKvR2ZvtIUn3vA8hYHMz1zN2fa6PXUw4NnP31+/YncEWmwQdBZv
	 ddxCaGElU+qOLedfeDRTmd4z3qJZWbyPlCpsiUBX8awg682hkY8kpeUPWeVjuE3s9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894986;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=BjGJknVfNc7+iKTJBmSHxT4mjLBGEWvBWOs+I30qjnE=;
	b=Ot3UQlBIelDl9DivZFq2qEwrUVZecJx8d782Wrl2YVCDeOcB5xC664gkDSbrMYgKW9sC
	 vJ08WDjFZFRjgXQWjH/rZVYHO35Lyxppjw9NKc3HveqqPwxLZcpmstOUOVLya+R4kXjO7
	 0RyKu1CkZ+5UpCR9FVByNKOtgwvSNiiboyZybn8peH+s2lyofVZL8KuKjwoccJLitCHiZ
	 SUOPUAQfK8vRpJtblT9KYUmFzVN71VelWowpNsp/cHvcOkz0u2POWX2axM4sLjk612jkf
	 ryCHtRmLpWooxY48gbIJjsyjANDpchjLtdLyWAHe6RDu8BX4rF+5LMl8V4q14JSO9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMbY23S1;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B25606A683
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B25606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vMbY23S1
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A26714E405FB
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:03:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FB33608CC;
	Sat,  2 Jan 2027 13:03:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AECB211550051;
	Sat, 02 Jan 2027 14:03:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894983; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=BjGJknVfNc7+iKTJBmSHxT4mjLBGEWvBWOs+I30qjnE=;
	b=vMbY23S1ZqQZiZx3IkFTFBoK5/VBqOI59pJ8vmNCVTtiB+pB3EZ6lhZnDPam5GPbKubl72
	C6AXXs4NzPPHwO+0Zu0OBgb32HzM47pnTTGkpc+muiOk7TcKQxF7Xqv7I8RZBPv02pR20W
	peYM21FGOUHmiXT+jXEgr2SzjlIEoPwenVWN2Inj+n7tsWCD0dau98J9ELz9kMt3xUKivX
	KYY1L1nbC3Es3R6NySSjccKZPT8ycS+ezd0VTueGUkWLo1r4VV2IkPN0H2A37Scuoz1kQR
	FalbLLa4+fWI6vh6ixgf+YFlE1HNQJEpRDc3qJFfwaCotbDnKGNy6nAcosTfOw==
Date: Sat, 2 Jan 2027 14:03:03 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ds1307: Check the calibration register read result
Message-ID: <179889490515.3079238.17137275400206979127.b4-ty@b4>
References: <20261112071627.154412-1-zhujun2@cmss.chinamobile.com>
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
In-Reply-To: <20261112071627.154412-1-zhujun2@cmss.chinamobile.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 12 Nov 2026 15:16:27 +0800, Zhu Jun wrote:
> m41txx_rtc_read_offset() ignores regmap_read() failures and calculates
> the calibration offset from an uninitialized control register value.
> An I2C transfer error can therefore be reported as a successful offset
> read with an arbitrary result.
> 
> Return the read error before decoding the register or updating the
> caller's offset.
> 
> [...]

Applied, thanks!

[1/1] rtc: ds1307: Check the calibration register read result
      https://git.kernel.org/abelloni/c/223e617a0182

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
