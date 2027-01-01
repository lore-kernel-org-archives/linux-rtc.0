Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793865;
	b=rti6+51Ou7medPwF98L/kWvsRAOjOK+5I3ci5/aYqpbRYFLgZE5SM9PtYUQIcXrCmVjn
	 HUZyxEdwv09vMKlqXtXlsxZp3r5Ns/Xw3ffea60ZBYi3EKouQtZXMCMy5NjtHFzwMqFrl
	 uS00u8vuSDwUypA6SDxk6tkIbUBch400FpCr5W3jYRt+8MyMq73e5XOAHDx8glwLoMb/J
	 RD8Wg2nXtfjpratVDmRx6oVrtDegsRQmX7k1TisD/fkA7NxjDBwKjQCFXNfoErSdiNyee
	 rVN37g726KQMO9drSyHWRW3Dy6PXJu7KvyU7Y4Ui0RcGZ8f4zjeVOOSVo+7bLT6EX5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kW7JVLTqmFAfsi+ntlcxXMRjeaVin42YZKbw/So/JTQ=;
	b=Jd0+ggIeV8X8cnDWeY7oO5jxgeOXONw8Z2Jv5fLwp0TXgsDo9BaomOuxz1fjLhR9LMtm
	 Smtem0Igll2qDd9UhYzsRLKMivexSCc2nEP+cKoaE9RqFcL32rSnhQid0DtZXYcLfdkZQ
	 OMmbqXPKyGMFqwGHI7xok7rydSHU2C9LU/iBw8V/m79NmObksLEor7reZhV+EVly1fIkD
	 gxjCYq65V58M7TE6HI7plvLkiVVaKJ7H2NPrM4H/tjFzyc2OREDLROeGxNVG5xjXfxdt6
	 euvb3y8azdBMwu99Il3RuzP552iT2r8YJelTreB7/8rv24hBd2j62dgUvI9z3p99NKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2fDfKQj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300F1606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2fDfKQj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E391F000C4;
	Fri,  1 Jan 2027 08:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798793865;
	bh=kW7JVLTqmFAfsi+ntlcxXMRjeaVin42YZKbw/So/JTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k2fDfKQjGWuCes6wJk4Bq9A9AIuW1drQJdlMPLzi+W9bguKL5aV9Snj/7xhcebWBs
	 ya70aDx2oTZ0cuP5RCj5mVsUBY5IUcnj0tyP8VIP17NiPX6lnLLDdx4oI/ID/e0HOn
	 d96yNqj5i16CMfSDmdmvZvxbIGHH6rnUXzkp65qos7xAMKKNfmvmN19EtuusgaLWZG
	 IbJrIVVsnWREmeH1eh6lS7bIsMjkbvYeADqdMT3DP5cPhtVaCn6dWi/fM257V6Cdd+
	 1yekSv2hbZYY6xqGJoZhxQBMrqOX2T3wH3TFJKnYRfrm7eHOjsGdfx8m9YzMX3eAX8
	 z9Xm+ditPtyqw==
Message-ID: <sashiko-outbox-294604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: da9063: fail probe if the alarm IRQ cannot be
 requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074556.282-1-liu1298662399@gmail.com>
References: <20270101074556.282-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:57:44 +0000

> When DA9063 exposes an ALARM IRQ but its request fails, probe still
> registers the RTC and enables wakeup without an alarm handler. The 2019
> range conversion dropped the earlier error return.
>=20
> Return the IRQ request error before wakeup setup. A platform without an
> ALARM IRQ can still register an RTC without alarm support.
>=20
> AI helped review and draft the changes. A targeted QEMU/KUnit test
> injected a failing IRQ request into the probe callback; no DA9063
> hardware was tested.
>=20
> Fixes: 5ff404d1496e ("rtc: da9063: set range")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.282-=
1-liu1298662399@gmail.com?part=3D1
