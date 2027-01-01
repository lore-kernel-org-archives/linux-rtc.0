Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794425;
	b=NPPlWDCU3jeyLoTimGfDN1gA3HE8PbfNGigibe/bbT5WkY0HwE1LOl70O6gxJDE3GPH4
	 h6RUcNirKu2Tli+qpFXTrXOfezxb2dw6Wadj1ciAyh8x/eeL/TJMo1r0e0yWH8j8wqIy4
	 M0uRtNjpPb6L2Q0WrH6txTj9FtKtT9kJLvmbCsMR/Nr/Qr+v559WIS+SiR/6yh6d8CPWy
	 o0P/dD5umaYcDEmfVE3aJjkDzWT+r3d//hqMHUXtazqEu5g4tWJb+FRA9/eFPNq9GvzNK
	 OjrcYLZb1TWaqne43ioi472ji/YJ5TF2N/OZBo+PCEORFERoprGpU3JwQ8WhTcegUXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M4pWh+j4zgUx1iLj4gOe3WsrTS+BkoWt2B7n+dFEeU0=;
	b=WG622DeEb+3nNGmlyUMD8ygRpaxQSFDNsHIKEMJwn8t507jg4SbPk5TSXGPnKE6uIl+e
	 IIkF0tkp8pqZeA21geMhNVq36OV4ocjiMQYuQnyCPJ5fX50ON/7pyln0OfUVad5LdUe1L
	 ivIro6K6V0meZmteIxIpZ/4I6KNS1qzYAsY/2cRnhA/v241a946fuRUc4fTNAn4BmjRbh
	 hBV5t1ffwD2MPJR6OKV3dVlJEDT1/RTHyCu29p1xtfGmS2ebBYg4GEfHZMSKDpgj6jLLT
	 YygI7lOQUtJytmm80X4yjivf5NHoh+MPc3SgeUyti5DhUICSQxb7TGHReRsXnWnrgsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhmYtjuS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACEE606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 09:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhmYtjuS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7361F000C4;
	Fri,  1 Jan 2027 09:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798794424;
	bh=M4pWh+j4zgUx1iLj4gOe3WsrTS+BkoWt2B7n+dFEeU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhmYtjuSKJ6HBAkxOOQJTl1D+tINlcLhMiNuC+FtjOpy82NfaGZcMkIBOsOsHoUBA
	 82PFj00DDNaSptsJEUgndy+bzihdSiOOuRm6HDhTsVHzqSeQlcC4a+TWD103pn1Shg
	 A8JoUD6F2jngCb3LWANzdBzoAR3U21rgxM2QuwJaqj0kNgPlQ/2KOYgEtYE8vRsfqe
	 NUx7zS4S3hTT6sVsuD4CN2bziOxc65J04L2D6v0dAqkT3+y7tCpS8XL2FaiQmcpjfl
	 Gz1vHtJiwgkqHTyWKgUIYrToMR0o9Vj6SIqA5atvj4CgYK8BoieGelq+CmPmkxlD4n
	 El4otan9Xj84g==
Message-ID: <sashiko-outbox-294607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ds1307: report M41Txx frequency test I2C errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074556.310-1-liu1298662399@gmail.com>
References: <20270101074556.310-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 09:07:03 +0000

> The M41Txx frequency_test sysfs callbacks ignore I2C errors: show uses
> an uninitialized control value after a failed read, and store reports
> success after a failed update. Return both errors. The store-side check
> existed in the 2018 v3 proposal but was lost before merge.
>=20
> AI helped review and draft the changes. QEMU/KUnit mocked regmap
> failures in the callbacks; no M41Txx device was tested.
>=20
> Fixes: b41c23e152f2 ("rtc: ds1307: add frequency_test_enable  attribute o=
n m41txx")
> Link: https://lkml.rescloud.iu.edu/hypermail/linux/kernel/1805.1/01969.ht=
ml
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.310-=
1-liu1298662399@gmail.com?part=3D1
