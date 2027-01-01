Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845730;
	b=BRt9qPmfdhHaA8Vttb/v+2T/tCvlVIZcDOpQa9gm2uGK2v7HpOX0pIdOUIOoVpgiq6oj
	 qv6sPNToT6sGEEp/XxkL2JqtJMjv3T0CkuhmWbx+/neRUNolMh+Bl5E+HtrkwVCj45Nb/
	 g6AHYvd04U8eOOyuYwm97VNbyjbsgzFZxlt3+xb/lF/EzxDJPenr6iglVVVkt2ovXGclu
	 b+kWm7vDrxCKLSRQxCQSgTLtxibzbQZ8ROzN/DHPdhc27dUIyNPVP4EZGcAZz1oMzYmax
	 OA7CaPwvTTdxMHIo/LvhBq0xDqYUz1Nuir7tTYkcoFYGiPf/b0DYLZkrzk2Ld2ObY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845730;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=xcjktRd26M6ou/ILqHUKsGkbGPCNs/A3bCHMuXGOKq0=;
	b=T6FGIc3fD5ytmvTnSZ9rcSXg+S2HP7fek2hvjCh9fWalytUNPWifLXg0uVuHn+r6XdtZ
	 /45Uav7EYK7PeV8gjfyatliWP8uuA0+hLUtCBhVicjbNuCOLmG7Vv7ZyD4blopf5v78fg
	 EEV1Uz98Jjt8Gio2WFp8SV40nrS4DXZO5jDE2MwarHwVTjj2aL1l8PrJD3AynTvTZ7Xoz
	 a2zJI8LbR9w4oSwul/qAbeMJCFviCTi/wYfAfze6qSYlwX1pG1fHyHG6LxwF6Uirv4qKS
	 bdy0LZqOl1Ra+Wn9G/zWyTNxmMfq2H2/7Y3Wi2Aw3GYNbZi/VTrFnni2VGTiLUDCFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q6cDgEmv;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F81606A31F;
	Fri,  1 Jan 2027 23:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=q6cDgEmv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0B9844E405A2;
	Fri,  1 Jan 2027 23:22:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2B9F608D0;
	Fri,  1 Jan 2027 23:22:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CFF8511550051;
	Sat, 02 Jan 2027 00:22:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845727; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=xcjktRd26M6ou/ILqHUKsGkbGPCNs/A3bCHMuXGOKq0=;
	b=q6cDgEmvNAV1PBCo0NsaEtwDpo6YZfPLHNX2OUyEHF3QeeoGWlRpGIFxaWUJKQnKIuVuIW
	vfw1+LPpC5/5mfPJNo1ag02+Sqved8ZoNYNRxxOPJj4mlMLMRBYgIZNVzkp/7EiyGyTIo3
	Y31d4MrlaJJboI6L09wIR3++9/92NuHcLv4fo759V8QazWRkfULGmd6dsIiMocnwir1edH
	9b0jyGmrQZjlTKu63NM7zwEeGJDqk6rR3XIOAeUojy0QzmQQeO9qwNVSmloJZW2rUAEG5H
	E9nxoIKZkJV39/d8/7ARMEL9bpH8LYO7Vmp7SL+9LTUkQWHdZDl7tz+gDCMQYg==
Date: Sat, 2 Jan 2027 00:22:04 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Aryan Sinha <sinha.aryan03@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com, linux-rtc@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: raspberrypi: do not mark the file comment as
 kernel-doc
Message-ID: <179884571390.3054512.11073617430534093320.b4-ty@b4>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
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
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 04 Nov 2026 20:28:30 +0530, Aryan Sinha wrote:
> The file header opens with /** but is not kernel-doc, so kernel-doc tries
> to attach it to the RTC_TIME define below and warns about it. Instead use a plain comment.

Applied, thanks!

[1/1] rtc: raspberrypi: do not mark the file comment as kernel-doc
      https://git.kernel.org/abelloni/c/3d673f345fa4

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
