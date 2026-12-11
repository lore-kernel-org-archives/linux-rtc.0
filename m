Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980530;
	b=bY42hzLZGI/PHu3AWVHX8MJu5ErT+Y6nX2naXHnjPLAPaYar92uNkLQKnvGti0h0qFNl
	 w4vjzXhuAt+LsVoF4CeOL9tsQaxDGwK+lb0OHquryh8CkRD+Rjr9+vu2AI9bzOaP4DiLJ
	 zW6UcDg8Jbqyplmf7dVBUky2s7F7IPbLoSzyF98VUtOFSCv9vD7cFIW1eUSKNsakngfMR
	 hPUZX/qu8wvL3zNVgLVDDrCFJZTCDLa7FY5+3EQ7NvIv1J3KcFscJJOwkv0XxDbu7M5f2
	 Aoo0aH9GJmjLkNigtXPrK04sROgcCEax4qTVdpmIPiz3pdjiuggJHueeTijUKpCFaoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yljwf03po4CgSMxIbG1ENmNBqCh6iSB+IP2T+AuEMRI=;
	b=p1IJEbmHq7cC2Tjb4ZPsRz+5EzkC88QBEALw/S1NIzPPvTEcjIH/Ayuni1t4n7QeuP/W
	 /sjWiAMiGySmQ97ijmeKeqMInHX4/tTumkIeYTIciksQDbDekULWPrR1enuZB+CBXpRg7
	 ueaGSHS/HNvBV0w9XfWvTh3Uh3mtf2WgNqApyIccpj/dInawQsT9AiF/nX3vFrJ9bR7wl
	 jFGtdxn0UDvLq5tvL7zSig3xFJSXQCndbe1hen8tU9Ay8JGTOuTFdlCTfoUbrpwF9/5fb
	 trIpAttNK7oIvCjFhvMrn8czoMJiWYWk1u8bjWAE6jQei01qAT0Ws0Qdv7XhowrkRIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N08f61Ea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C38606A31A
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 09:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N08f61Ea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17C21F00A04;
	Fri, 11 Dec 2026 09:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980530;
	bh=Yljwf03po4CgSMxIbG1ENmNBqCh6iSB+IP2T+AuEMRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N08f61EaVOicmAB+CtdYcJ6SZxAv+YDw2az7l5gJvkq0YrQLWzFhLCPAysJYeAkIx
	 nCV7tE2QY9i20JKGbWhQdoqxTlYP4Q+0D99PnGqraa9p17sH8HxaAMycVgPMHLE8eQ
	 yJpG6ENE3DWdVfArY+5GNEuUc4573VqRAw024Mf8qRqSRua177LwCoOj066HbcOJh9
	 TB1QyBN//OBI1VX/L4yX5/d7ldi+ATL2ANpbOye4h55LEd8yJuw9Kufx9qEwSuTUGa
	 V+MzpZGsgOwvEVnOr0TcCvqITvVSc+hykK3FzmHbcQeddSP50JYvYtlKhkyMSBTzGl
	 SbYMBD2j9Z3ZA==
Message-ID: <sashiko-outbox-262974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: rv3028: fix an out of bounds read of
 clkout_rates[]
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211090609.1807182-1-zhugl3@xiaopeng.com>
References: <20261211090609.1807182-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 09:15:29 +0000

> From: Liu Chao <liuc63@xiaopeng.com>
>=20
> rv3028_clkout_recalc_rate() indexes the table of the clock output
> frequencies with the divider field read back from the chip:
>=20
> 	clkout &=3D RV3028_CLKOUT_FD_MASK;
> 	return clkout_rates[clkout];
>=20
> FD is three bits wide while the table only holds the six frequencies of
> FD =3D 000 to 101, so FD =3D 110 and FD =3D 111 read past the end of the
> array.
>=20
> Both are valid settings of the chip, not reserved values: FD =3D 110
> selects the periodic countdown timer as the source of the output
> instead of a frequency, and FD =3D 111 holds CLKOUT low.  The CLKOUT
> register is one of the settings kept in the EEPROM and restored at
> power-on, so a board that disables the clock output that way reaches
> the out of bounds read each time the driver probes, because the rate of
> the clock is recomputed when the clock is registered.
>=20
> Report no rate for these two settings.
>=20
> Fixes: f583c341a515 ("rtc: rv3028: add clkout support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211090609.1807=
182-1-zhugl3@xiaopeng.com?part=3D1
