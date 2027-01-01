Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795279;
	b=mAczhvDTTn51Oy2/F+8f+lplYPx37juqj8llWKz/U0j3Azg7whZJLdUae92HwdZKt13B
	 4cwW0Z4Ykvc4851N59aCgDfOzK4hfjx+kuY0vdUJyTdlHxxfUDbETx8LVg87sixsiM2z0
	 y8c29sXvk2O0bFhKGr1bbAZOe5DpkwFxOKc+UTa//k8Cs2A2JWX33SpAR0lnNUlHxkXiZ
	 kd2jy8+/vOd/sAvb45QLlUoHZj2OiLOut4x09oE1CiUL6k9fkb4xAcfAU3SN8VqzfKN03
	 e5mNHnkG+ZXhLAJ3uO9VFp+Dgq7iph4RS1XHjSSbKu0mxN0g/omnCCmUvEWS8zRHgZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vztIX5gTo194Lm7z8RDPdgoLjn0vNa99dT8Q00ALbm4=;
	b=hYxqMbPB5a+CtRxBsLQJWHOGjzffxlTcsuC9E3AiqHCTY029ARTW4qbfRQJhnM4GwJgY
	 wOXOfW8Z8LvFUXAIIpQGcIexZQ+1ws4S/H8Di0+jnvg4r9cXN5U3KLNea8siNDdxc9YZh
	 FTZ3t8j6PTSsshMuSATtT5LWHo+b5S99prrL1JLpvaarWWZ+r1Vbrj3ObmG5D/VgV3Ma0
	 mTEgJZd2SbnlemweOvDqJTjMctvVBk3xLrmbngzDXfpQyqKgwnhHL30JT1tEyMOc0YCc8
	 0Grz36wWaKLjtJQyxf7swJHqFpo2/DCSdc8SCUeUNdNvRIpSDwSCSVrW1wVj4wnupFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7DXbXYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E4C606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 09:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7DXbXYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A091F000C4;
	Fri,  1 Jan 2027 09:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795279;
	bh=vztIX5gTo194Lm7z8RDPdgoLjn0vNa99dT8Q00ALbm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7DXbXYyCzvNjR+gNegyJIJZ7F/mi063fUH0hZx+zjD4azBxl8FONY0IC0Lb+K3O3
	 j0Uqnlip+VfGGW3eXpApNihJoJbRWW490NgBnABRwliwqgSEatMQTKwzy77REFoL7Q
	 plruRwvU0mBaHlmdbyULijNB/YO4Z3GEDL89z7CtMCFXtfbc9Ie8433ck+fVHqQ8lE
	 R+ehYOoJxU8MzFOQ/1NLwzSKPRE3N8Aa7GM5QiGaXJ5dW+iHouLQQnCZwZoGale83P
	 Ttz26E2cXr5J/sw1ShHpiFyX5f1AoGo2FVNirT1Qpx/jh4TTCFFb9acwIe6dF5LSJY
	 XaWH54o4t9SzA==
Message-ID: <sashiko-outbox-294622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: sd3078: check write-unlock errors before setting
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074557.450-1-liu1298662399@gmail.com>
References: <20270101074557.450-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 09:21:18 +0000

> SD3078 time registers remain protected until all three WRTC bits are
> set. Probe ignores errors from its unlock writes, so a later set_time()
> can report success without changing the clock.
>=20
> Unlock during set_time() and stop before writing the calendar if an
> unlock step fails. Probe can still register the RTC for reads, and a
> later set_time() can retry.
>=20
> AI helped review and draft the changes. A targeted QEMU/KUnit test used
> a synthetic I2C adapter; no SD3078 hardware was tested.
>=20
> Fixes: 1d67a232105b ("rtc: sd3078: new driver.")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.450-=
1-liu1298662399@gmail.com?part=3D1
