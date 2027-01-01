Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795340;
	b=ckEnKcb3U1DId6JsvrP5TxPGmiiPOUiO95vb9qBJjPxH1XvG9Tqpk//wWFPAxt4pC72m
	 AfTZIAXk5ggw6CH3FNc3mSWhvWE+lsIJMSVNotCf+y9E0OPCbs7wNX7fUhlhrl/jxEr2k
	 GdgAjhmbJ8O65oQflazxZhJyhmz4V+PVtwUlY0slnNC25+CdBDmVEy+brz1p4nIgSPVrz
	 SQJ4DGEVa55br7KUdNgBrIjXNP/jbF/Xrv8XR7GsKYdLLhftGesEDXYIOgNcUjR2Ji6GB
	 V7orQkOmULAyBaamRh3nUzIESsSp/ddjgO+V0UctwQNLa9mW/saLJr5l2UP8P7ayzRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9F9gZqfHufnDEm8cDIZhYU6wDYYmaw0iBf5A9P1rTCc=;
	b=iNNUftKX6dRonZmxoA+471VrxYiMcch5uQONYPGzHKQJ6FhZ8PM9RFWQpZhV/IrHliGb
	 u2I+IQzvROlHTmtdl8o2PMXc+Gck+BCFd+pfORRWMcfrNxTSbsODnauBAP1LeLQZJ2EiI
	 egkp3JVc7rP8qMDzktcE9GKUoC+d+O1J7RTgy6o5GphZRfn2mAwCS0A8hV3Ren6udHCJ8
	 TpPx6Lwr7u0i8N4aNU3u3bb/By/JC2P0D/4q6PcgTCSNnk+ed+HjUA71ku9Rng4aWCR0p
	 hklE1B83gEIBQYXDeRHqZMx65C41JMokQHMm7v6DkrRRc9IZW9g3CKwgoX1m+Y8aJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDWJkYpM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB48606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 09:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDWJkYpM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0141F000CA;
	Fri,  1 Jan 2027 09:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795339;
	bh=9F9gZqfHufnDEm8cDIZhYU6wDYYmaw0iBf5A9P1rTCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDWJkYpMcPgN94B0erbJtLA80sQVJUbU3PFVV9rhwijbjGPc0xg4I+asxnOI/B5u2
	 OuXkd7EV/D77HJH3AnofwRRH5aBDr/rBMMilx+K+aWa+59GmVvwQ4XDNX6tsDRR7wm
	 jYtOrkxNToXnn4XF3g60rGB/ZpBfXPWSGk34lkBSIOzX8VwdF78Vf0D1iGLj+19Xlq
	 bN/gbXHJ1DZj9w3QjhLZdyMCWbHfbKHRPvnM2zUh1VX10MuGDKAg+ZycPR76JGDD7l
	 satGywDzLhU2jDsQK705p6dXBfioLwe1uYoZtZNpPbOcCD13ltLBBkZZfVO73mr9rL
	 UEtJI8qRBLk9Q==
Message-ID: <sashiko-outbox-294625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: preserve set-time errors when restoring update
 interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074558.548-1-liu1298662399@gmail.com>
References: <20270101074558.548-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 09:22:19 +0000

> rtc_set_time() disables UIE around the driver's set_time() callback. If
> the callback fails but UIE re-enable succeeds, the latter overwrites the
> error and RTC_SET_TIME reports success. RK808 provides one in-tree path
> with UIE and a fallible I2C set_time().
>=20
> Preserve the set-time error. If setting time succeeded, still report a
> UIE restoration failure.
>=20
> AI helped review and draft the changes. QEMU/KUnit used fake RTC
> operations to exercise the core function; neither the userspace ioctl
> nor hardware was tested.
>=20
> Fixes: 7e7c005b4b1f ("rtc: disable uie before setting time and enable aft=
er")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074558.548-=
1-liu1298662399@gmail.com?part=3D1
