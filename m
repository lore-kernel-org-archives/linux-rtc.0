Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237000;
	b=D6KxvrwOD9Z3RXbNma+jWhEqh5/Vsg5654yIphXaapgAA5DBXYcNdoZESTZek02XcbbD
	 oIcnktguFT0BmTlq3KjnjnzM3pLDzx9uSvkCPg2flnKSS4Zm2dv+iEdGkLBQ0PFfpPgl3
	 HnSrtGmgN0/ixEDXUyyVJTNhj3w9uXMZ8GwPgZ0BRe8JeQUMllVHgNnjOFGWMcJSoIbC/
	 daiG2OqdoIxG6a1gvHUaX6QFD0eli0tknEzJnGHON1zHpjrHcB0xWEvTM7NYdN//pW7zz
	 w64ay/HMp5bRFNdOP1MhIV5urd8WTk65JkHLiDriojUqHfwz08zsG0lRcF4cVfoM6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=msmTF76MsVEecM56Tc+BjQ/d/jzOgsLZfLDzaQTbJhU=;
	b=HeVtH7XLH3eQ/8XjuyWK/hqimo1uzvWbRKcm3UmbCJhl5oFJJglBBDupsemmLu9hDKZW
	 HXcIZMpguUibc2kCxNmsk6VVABOTWGEgyq8IgAP5lcVBbrRNq4m0zpJM6IpshtQntidKe
	 aUHEw3+nhFUknOMwq5Hg25EBbmyDxRJ0AtZN52EaphoT1sxGqNQhAPHbzJCTWL79tbIyn
	 NZtdBqDaYJgfpc5OBOnKffvyXB1HsanZXBSNGshGeHQQocxFzFn41JEnSFkomNbbX/sX6
	 KtlA2GzZnmZGYeczr0ohB+SwKuVDhS58U/8xuQDagMkD6Rk+3woRvbCM1+xxDTbROqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T51XryEZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96463606A68A
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 08:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T51XryEZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EC2D1F00936;
	Mon, 14 Dec 2026 08:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237000;
	bh=msmTF76MsVEecM56Tc+BjQ/d/jzOgsLZfLDzaQTbJhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T51XryEZOtffhGinyEbL3bmaeZ1LVs04c9Yp4CizmlFDQJJwWZEWXPnJbEVglA3OW
	 WgOl3EGM/zVTGeq9M9yvzM8I1GR89qXzC983JKQc95qafwLyj0sUONT/0niiI7+Vim
	 T50qUOW83Piy7vcE1M04h8lxuuA8YHk1y2pxMnlo2chFb7P7lXE2F/USJvbTpMQd81
	 jNujdx5k0XI08OtIwYXIBNLdo4dzKIB4FTguipx5FbHVayIB7J1vpi2TDLbMaH5VLW
	 bAhuyQGhP4eM5LxjPE+QiOZ7i3vS0yV95ixyBF3A4c9EJVyb5pg7n7WjGddZPM75d5
	 nmJTEPkZlB/Zw==
Message-ID: <sashiko-outbox-268104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: rx8581: take the day of the week from the date
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214082233.52729-1-zhugl3@xiaopeng.com>
References: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
 <20261214082233.52729-1-zhugl3@xiaopeng.com>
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
Date: Mon, 14 Dec 2026 08:29:59 +0000

> From: Liu Chao <liuc63@xiaopeng.com>
>=20
> The day of the week is stored as a bit position:
>=20
>     buf[RX8581_REG_DW] =3D (0x1 << tm->tm_wday);
>=20
> The RTC core validates the seconds, minutes, hours, day, month and year of
> a struct rtc_time, but not the day of the week, so the value that
> userspace passes to RTC_SET_TIME reaches the shift unchanged and a day
> above 31 shifts by more than the width of the operand.
>=20
> The RTC core leaves tm_wday unchecked on purpose: userspace is not
> required to populate it, and rx8581_rtc_read_time() returns -1 when the
> day of the week register reads 0.  Refusing such a value breaks a tool
> that reads the time and writes it back unchanged.
>=20
> Take the day of the week from the validated date instead, as pl031 does,
> whenever the value names no bit of the register.
>=20
> Fixes: a7fa9851b6dd ("rtc: basic implementation of Epson RX-8581 I2C Real=
 Time Clock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082233.5272=
9-1-zhugl3@xiaopeng.com?part=3D1
