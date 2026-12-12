Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084260;
	b=x98ZVNUmrxAVjBINKormgSUp/vRMCWYrgVyY4osb0Nj3bidB/oaaan1QS7TuyPpt/BXM
	 wqAcXZvsu0E6me5vvHDnTzlbOsFsQYf6UtWyA+nnO2nP/4byov4PHT1W1AY+dMwZhRNvR
	 I+PeO3G9Ko0gbHJOm2lRkm4poByOim9UK8T1McqMDcsLI5cR+J/BoEVoOTsXiYH4eq5UY
	 9E7JuAsckZgL2lya6awliw5r4I7z/UxNZATkKPf0hsXyjM6ELsSSDuEIkHvf044T8QxF9
	 zkh5i+LHzB9STwA9gFP6RRTCS1tlEEw27stAeKSPt/0lqKHyGqYr6yLHWNWB7p92w+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9k/yZoGyv1CNr3+A3PUfQJwzcNkyrTkr+Hv7Usb3Kss=;
	b=NEOO5jApXpuWONjW+58ecOR1lrj+4zvgW3IjZdMvdlLbBIZeV2lNVom88zJiamBXUG7w
	 qA8y/Ma1ErjiS7V3sgxZA5udpdyGKJIA4eocdBG3IAZAxDoWgHmWglZf0TIE7kIJiScr7
	 F3qgzS1ZjsaPIOPSJsyiIGUv5/1HOzldUZ5gNfr96fjiCC0v6pd+M5cFtzr6EDtrhyiBD
	 xoRrZuc28U6yXg10lWhZPhiev5tTZO6IHmtzt2n3E21pnqdUZqlZjaGYwGSo+rU5ky/ao
	 lu4veLNaVglrFwb4ICk1zacc1XI/5M3s5KWFw7j1WTpMSZ85AmKNSbwALNXcHeqKPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGhNfuNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64873606A31D
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IGhNfuNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FA51F00936;
	Sat, 12 Dec 2026 14:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084260;
	bh=9k/yZoGyv1CNr3+A3PUfQJwzcNkyrTkr+Hv7Usb3Kss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IGhNfuNtg3F9HsZJSpKfqleoUw51w9YVbeeZBvBTQod6xmQLYawU4V7BdJnwtYtKM
	 rU/12qQbDphv5vJnnsHmfUudi5uUPX+VE3L2iIQm6xPbzGxOh/aeMrZZ6EUt0Ctrr5
	 2DnRKkvJYbbgmt80Yo11KLkO9s+00Kbgi7/+4rNAYg14bEGAf0wG5iRt1W8WVpv4JT
	 t/CWtbR1f/Z7qdcj4fgz30Y+1xzQUR/Qke7u2+vdaZS9Wa1GuYSoqLMguT40q7mHI2
	 aEFajzStMlGUBrCgW9JFZyRGSMZGb9u6ClhIqdkF27hYCWC1IurBnMPLlfSfTS0ekT
	 4oyPQPBUz8z8g==
Message-ID: <sashiko-outbox-265627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: m48t59: request shared IRQ after rtc setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261212-b145-v2-v2-1-e9a85d92e44b@stu.pku.edu.cn>
References: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b145-v2-v2-1-e9a85d92e44b@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 14:04:19 +0000

> m48t59_rtc_probe() registers the shared interrupt handler
> m48t59_rtc_interrupt() with devm_request_irq() before spin_lock_init()
> and platform_set_drvdata() have run. The handler unconditionally calls
> dev_get_drvdata() and spin_lock(&m48t59->lock), so any interrupt on the
> shared line between devm_request_irq() returning and
> platform_set_drvdata() completing runs the handler with
> m48t59 =3D=3D NULL in hard interrupt context. pdata->offset, which the
> handler's M48T59_READ() uses, is likewise only set after that point.
>=20
> Observed on a v7.3 kernel with KASAN and lockdep, with an unmodified
> rtc_m48t59 module bound to a platform device that provides MMIO and a
> shared IRQ (shared with the serial console, whose traffic triggered
> it); a test module widened the probe window for 1.5 s:
>=20
>  BUG: KASAN: null-ptr-deref in range [0x0000000000000030-0x00000000000000=
37]
> [ ... ]
> on probe failure.
>=20
> Fixes: 2e774c7caf84 ("rtc: add support for the ST M48T59 RTC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b145-v2-v2=
-1-e9a85d92e44b@stu.pku.edu.cn?part=3D1
