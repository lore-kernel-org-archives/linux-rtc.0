Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798845751;
	b=Jrh3MggMBBXsISNtofqK01WsqM2uokR46yoBIGEpaQtxMZSeo5k9G8cig//vvPeheJoQ
	 dUNGJhJ86l04n2M6IDzL4hqEZpnX20BAdb3zTy3yqXpZe4m41in7gpL1ovCTO19uAqST2
	 g/73t+gEP+8U71ItVx5u6pUj8NH4KsBRYkA+tzaF0LrlPg0wWQuJVD/sgbewExT7YdIKF
	 cStrVHOBSkheiX2WqWaLeB3/2INdbXsqAF2OtBAMiqEyQeCFwMHXJfUNty9jETvmZCUQx
	 V8/F5m2+NOsh4COE7z/wRmGqdofioIrd5bv+eRpO3uEXnwLqS9dPMUPUxpSMj+bTJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845751;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Tt39+fcu3F8Jcjuh1CRF+uXXNlyhQwWYyVIAL2DQ+T0=;
	b=o0hBEXtMzgshmhvn8DbXzKulvBb2vfUhmuYCRkqEi5fiWP5/druTX2X3mNXyGPWVzdXZ
	 /2Fd3XzTvermobzC+7G1brCurfkbEoisffByl9BUigHsnIxzPoHLITf88zdDQb4GUbLGx
	 YrNZF9kbTjj8QrGOMCcP43UYMrQWx/11ssKeJrtJ6Q+cIQZOtvzgR/1NqWVfH3HnuaKZv
	 jcIXLt4G50gRubCa7oxTAVBstIBD367b5tcA5TpxjRFTYnYuDuAfVUGaySUMCjAZakioH
	 hxDAcJ0wuLrXGcMQqr3ACog6Q2zk78ppVU4ucsqhun5313l+Y7lNK8845G0AE35AhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LljdcSDB;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65BB606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65BB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=LljdcSDB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 769F74E405A2
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:22:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 45D15608D0;
	Fri,  1 Jan 2027 23:22:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F265C11550051;
	Sat, 02 Jan 2027 00:22:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798845748; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Tt39+fcu3F8Jcjuh1CRF+uXXNlyhQwWYyVIAL2DQ+T0=;
	b=LljdcSDBjvB9J/lkwLl+ACjaUAYRTnpyRTCG62wEnTU5+6or4jdW7czgF862EzDq2hWw9n
	ZHKdd6FU0r0hTF1Rgxdb8ng2FioWUJ8s4sTC5Dm875anq51EypUgxLi7vaZoaXzZab5VtG
	qhWGdH9Ziy3uy6X2wtbEulXhKl5qQf5aSYBLtOtcyr/ex47SICt33s6J6EGCHuC8rm+2lP
	N03oOZM4MgxZ++TpOgcbtsfSPbSyO51EiBT+EOk6ikeAUqqimHtmoSlevGXEzxrLxCp1zI
	9blrLDAW6F7ptkjFlBvQzCG5PsZkL1wPPIG7PM6owoaLCKZZYPS/PDuTOtB1/Q==
Date: Sat, 2 Jan 2027 00:22:25 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: test: avoid adding a pending alarm timer
Message-ID: <179884571395.3054512.10218606974044781678.b4-ty@b4>
References: <20261210082458.34924-1-zhaogongyi@bytedance.com>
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
In-Reply-To: <20261210082458.34924-1-zhaogongyi@bytedance.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 10 Dec 2026 16:24:58 +0800, Zhao Gongyi wrote:
> test_rtc_set_alarm() arms the alarm timer when RTC_WKALM_SET enables
> an alarm. A subsequent RTC_AIE_ON calls test_rtc_alarm_irq_enable(),
> which adds the pending timer again and triggers a warning in
> add_timer():
> 
>   add_timer
>   test_rtc_alarm_irq_enable
>   rtc_alarm_irq_enable
>   rtc_dev_ioctl
> 
> [...]

Applied, thanks!

[1/1] rtc: test: avoid adding a pending alarm timer
      https://git.kernel.org/abelloni/c/84856983b9ec

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
