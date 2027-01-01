Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795264;
	b=iAy1iFvHUI6QOZhwJ4AoXliW5ovNzBjyHQBk8swu+vSVR79BbocqOY8Ja8wiUfRiJZEP
	 uirn9mp6/adRpIpnuJwDSSfH/saydFk1IsXe3EY5J3XUIuF+Dkwdx6O7LHLZeVawDWA8c
	 sj59IFvELXu+ovYH+kJ03W8UG/GIV7i1/3jiR71kRz+7GixXwEPL+ZVzh3vXUIdN10zCG
	 JyKUFDJh8Wu5n2IqVi/Yx/c/F9fMXz37GTsjHtfCk5AqpDajGXOzP0mQez51u26NYhl4B
	 N1HwDyHkeRV4vSTAGEShU0+kf71AHL6d8Lae4FWZwxOjzXTOmMsfWaxgHte/cWtv9Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oiosqs/OETUNAK3bPsI9f0Z/p7Y3X3ic71Y8Hj2VBVM=;
	b=OvBcgIVyXuIjRMTqkO0DrAxZ8jZLMcktZhKIrpbFgeoGYTO59ehsZjcedHnDN/ziCwem
	 uwTN0iBwIYuIlH1kyZdNFv0y1VSpY1/hQVXom3HyR4swrg+2Dmuwmk3zLLW6kkUVvV6y4
	 o0ZyX2o4G2wjyj8XSqDNUFZHLRpnFynzOZvLQpVlGyEV3Ey4LxeMOMyeEo/x6Y0s/7UjC
	 M6fI7E8MXF1ghNL/Y7HK35ETfL8EMiQj7Q5GYTVteiBRsD5kUss/SZ6XyWQ8Qvxq6f3B6
	 yQPQX7Cw90k/qzstktEY2pShoZicSoo7kzenla7fnAf9Il2PSsRV7NFbJ4Th1aDynBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dwI811F/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA9A606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 09:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dwI811F/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ECE11F000C4;
	Fri,  1 Jan 2027 09:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795263;
	bh=Oiosqs/OETUNAK3bPsI9f0Z/p7Y3X3ic71Y8Hj2VBVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dwI811F/TgmpV6HjpQ7OYGbsJPyQQlE+PaOtZMCFHbHDUbv2U81HfaB8B2v3gv2TR
	 VxcVOEMoy5RMoSGrxLfLA9ciSJSAxTVkkdjxB1QYCc3eTqSIu1KmOXbObd2Rp3Qgiz
	 4/k1LWP7OLVc2euYgsc8uqgFwLv9MtvHATto8W1UakiXw9nzikdYcSOU7AGambgrSL
	 1Vx0/Je4NJpLIAuLOmaQGxyzuokDzEkrvz15E+QPsBQ1a5XEdLHcLYJRoeCKzL5WsX
	 XVNH5ABY2YPNIHILBBto7IJtH2Cqx3E+EoIGpNgapKuFMnHuIT+7KlmSrNRut2as4M
	 zSynziKiX/CvA==
Message-ID: <sashiko-outbox-294621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ac100: propagate RTC initialization write failures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074557.506-1-liu1298662399@gmail.com>
References: <20270101074557.506-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 09:21:03 +0000

> Probe sets 24-hour mode, disables the alarm interrupt and clears any
> pending alarm through the AC100 RSB regmap. It ignores all three write
> errors and can register an RTC before those settings take effect.
>=20
> Return the first write error so probe stops before registration and
> device-managed resources unwind.
>=20
> AI helped review and draft the changes. QEMU/KUnit injected regmap
> failures into the production probe; no AC100 hardware was tested.
>=20
> Fixes: d00a18a42c14 ("rtc: ac100: Add RTC driver for X-Powers AC100")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.506-=
1-liu1298662399@gmail.com?part=3D1
