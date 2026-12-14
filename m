Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237073;
	b=MgI3oxAttf7ySwQ9UYGjTcxtSanYq+XXG5OZ8D5XOiWNBFXiYktfVWkuBcmfqFV3nLS7
	 fcSWKneiE1ChZroxSBdV/kBLiAm/prK7LKBWRzJIM+16xjECpNA0BdkEpUHlyal/gEegm
	 I2zrxv5nO0MRd7E0rUkap01+tqYvWtfgdTjS9uBvTei0mBgWjuiCMikb7ZfTZB4NK5MdN
	 MdmfE+7ML8URxbO/+v+ZJkNlRkgUj+vuEFfbl9fRjxlCuNpag6+hD0V6gZQmr7G8Uc2yj
	 o8g9jdGlwiHdvrRnDncV0bb7mS8BPCRVXKCfo/O87opLw7r5BcR3fSrMYsVdLjzzbQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x1uFSgP7N69uesEXB+Q8ouwNfGQEKkpese68IIjznHA=;
	b=KXYhM3EvUXf8RDe1Yz+zm3qH8Cc581eoHJP2fOHNJc60akmMGAMIaZIhKxJ0GZVFYBUs
	 nCs8nBy5YR/KsJ7yz/U2QzO6tZV/AmBCnmQjdvd4SZhbMkfpn0sSwFvUiFeMTpZca5l7c
	 F0M/KZEaNyQDeo70cZWm+PujB/4l4ihQKdpr2qmbyreiJdldNHbozbvcR2A5fCmNL/Lfn
	 gtp7EwSeSuTIldb8wmBBC63deUAPze79xrsyzp0UGtYkx96MXbYJXoCSwAL7AOq2XKncp
	 hDLJF3TAIyOfKOMihQ8BzCuz1qNuz5qtLbiQ7Z71X3CZEpkCfEOyBxG45ToJyHtOwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8In2Jky;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7489606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 08:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8In2Jky
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390BD1F01563;
	Mon, 14 Dec 2026 08:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237073;
	bh=x1uFSgP7N69uesEXB+Q8ouwNfGQEKkpese68IIjznHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L8In2JkyF5kbGJUmhi56622VCdqEzTe7cJi4bnc/+rGX9/gSRJqZl6WEZAVqESuvc
	 QZGuX4sGiFVfqJsk8NJMZugvNJjBPp+8HBVS+0LIXL+nOfFxoQOoUTRSPIaVSSTw/0
	 c7YqvAwf20NXivY2Mn8OMldG4RhMVij2zkwyXCeyPzzDCES+5syOJGmnDZLBTXNN1i
	 HS9DCb7XyqWGkgvIIgJPFXY1mVKWLAb8PzDpTkfuiFXKrZjFcSIEGrvaDf1uiJjxZS
	 lRLsg5gxq3nrUmDgWjljpHSgm70SWhcpS/xBPUe9qFe6Mr3XAorf1UoKFWjS9ti/sa
	 tpkP0zjhwYb8w==
Message-ID: <sashiko-outbox-268111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: ds1307: take the day of the week from the date
 for rx8130
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214082232.52708-1-zhugl3@xiaopeng.com>
References: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
 <20261214082232.52708-1-zhugl3@xiaopeng.com>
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
Date: Mon, 14 Dec 2026 08:31:12 +0000

> The rx8130 stores the day of the week as a bit position rather than as
> a BCD value:
>=20
>         /* rx8130 is bit position, not BCD */
>         if (ds1307->type =3D=3D rx_8130)
>                 regs[DS1307_REG_WDAY] =3D 1 << t->tm_wday;
>=20
> rtc_valid_tm() does not check tm_wday, so the value that userspace
> passes through RTC_SET_TIME reaches the shift unchanged.  The shift is
> performed on the int constant 1, so a negative value, or one of 32 or
> more, shifts by at least the width of the operand, which is undefined
> behaviour.
>=20
> The RTC core leaves tm_wday unchecked on purpose: userspace is not
> required to populate it, and ds1307_get_time() itself returns -1 when
> the weekday register of an rx8130 reads 0.  Refusing such a value breaks
> a tool that reads the time and writes it back unchanged.
>=20
> Take the day of the week from the validated date instead, as pl031 does,
> whenever the value names no bit of the register.  The other chips take
> the day of the week as a BCD value and are not affected.
>=20
> Fixes: 204756f01672 ("rtc: ds1307: Fix wday settings for rx8130")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082232.5270=
8-1-zhugl3@xiaopeng.com?part=3D1
