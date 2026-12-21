Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882175;
	b=K2fzEh/zw4t+Z9ZlZhcQ1ExtXgsm5CcePbWXKH2/ZMV5CBGU1iAhV2x9FOMtbbZYjZR0
	 Hdk/eFKEpiR6ku2iXvxYr9cbDj6iTw9yeU+ug5X2u+TzAFywv7wk8ggDFFlAEHJzU9mQX
	 yywYz0iOgp2hDbnbqNl0vLwubuMqTMczcLDo4O61P7KcTsIHgxn0CjbYXvNwDeqVBTMpm
	 nNrqGyiRffGxwWAqHksk0OJJKY/EfZscfyisam0Uco6JBK04scTIfcsbtm53HgR2rxOhs
	 xXTwHioeOaVmk9W24CL+nt1V2s1XAYIWNmfH7JKZu9B0FNyckDNc5pyMjC/GfkpJ9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=emDBvLdHbyeri/iJjgV6YVrT3j1J/7q8bAsLyNpj0Yc=;
	b=kivf9gRDOxpsnri6eTi1w+jaiLM0TMGjGDD14FVuyYX3iBQCbyA1B9f4cgT/mwU6MEBI
	 sWbFTQB5wrAGyQAMi4XtL/i8IsP9kn15B7pK6vLNqm8IvC8lFBnoiMbP1UiLX3UAdjFAi
	 paZSdX4rcMa6YnTwueSSSRElynviyOVx/kKp68bXAdaIxgdT13kvkSI2ytAbd7+v+Kd7m
	 rKgRdFFWfrXWzaVHG6x8SApsTtvigGNHEdHyHbM5Dm0fZ+sR4vRV/3kuwUe4l2+kET2Qp
	 MUi3VYdxdP2dx0q4xm3AfiaQJ0ILaPELSnsMBtgWWYNqW83sowWgwLTuN0i5foVCG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J136DsJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C857C606A333
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 19:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J136DsJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F02D1F000DA;
	Mon, 21 Dec 2026 19:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882175;
	bh=emDBvLdHbyeri/iJjgV6YVrT3j1J/7q8bAsLyNpj0Yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J136DsJoMzwkYgpdKLkTAuwckbjFjy4E5OcTIFSBGuDZ/sJX/bcx/yuv5xq2+HrTj
	 AVSlyy+/Ut8/VoQG/53fdSpsxXN3o4USMY5+NRTp/LlHzzMxZe0OLIxhrjk/mYPS1T
	 1jjXDcFnYrsYsy1lGYU1sE07pCq0sv1BLHM1ZfR7/OXZOlSHpF+YsosNESLHm9gHi4
	 WqAStuuAZ6ElNc2EZjNHxM2/aRqqh3oitDop8WR8j7EeenbdtolfFn1eru0iyUzPXA
	 2hN37P4lBFpniDUlT5e3pyFKTHq/jegaWM3pYlnxHNInBMnb1HstZ5uyFtZkN8xaVk
	 3BdIQdNdsJ47w==
Message-ID: <sashiko-outbox-282985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] rtc: pcf85063: do not clear AIE in the
 interrupt handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221171316.1184659-984-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-984-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:42:54 +0000

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>=20
> [ Upstream commit 75ba9f3a6a0bb2153a97e5d9c3d186b6c6e517af ]
>=20
> The interrupt handler cleared the alarm interrupt enable (AIE) bit while
> acknowledging the alarm flag (AF). This races with process-context updates
> of AIE in pcf85063_rtc_alarm_irq_enable() and pcf85063_rtc_set_alarm():
> a handler running concurrently can clobber an AIE change.
>=20
> The RTC core already disables the alarm interrupt after a one-shot alarm
> via the .alarm_irq_enable callback, so the handler does not need to touch
> AIE at all. Acknowledge AF only and leave AIE management to the core.
>=20
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> Link: https://patch.msgid.link/20260828164445.3907839-3-alexander.sverdli=
n@siemens.com
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-984-sashal@kernel.org?part=3D1
