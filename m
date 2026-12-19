Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691690;
	b=JPMtGTo7zA3ZjdjEYQOjvga2Pobe0xnNma4rgrE6hZXRLZiz7zWfeA40lQxjEnbJUps7
	 NkYWxPDtl+n+bpNJJ0WlBMemTm64isYhRYBIhCL7VUfPWHeDmO4YNQfcwaVKlQbpGaweR
	 MzZNfwfNs+DRHXXSeyWqU8oTNykmb96svFE1VrCpVKjAZRo7AWoD4h82oTVR0up9l81aO
	 IHy0TMiy6KeRDwVrAz/qGda2BYMNxROYYdMOPUXq3TE+Vhb873XsG+66IEPkaG5hk8Npm
	 Nq+aGdOxk2gGHKmS360dt08qwxMVEGcmCrpjYxjixWP3/A+lMcIXSa+QyYSswwOKihg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nraGcfwghvLvUrQGIddPvYllm7d12OSPojI+zhiLMBY=;
	b=wiRCeqxQ4zD9Lxyeixu/ajkr3Y4pDXgInKbnkeRjK0tXEZbJfo3WSePSPrbj+n4KSGav
	 V8l5EFrBsGo+z+2Tox4/NwLqEf9kP6nSnot8giuL++FhpLTy1cLvRuHWorTjxX57qC0sT
	 XCCOg5+/xCFlxPORVte8mjnhABxYqyfcqFWyZAf3sPONlWjJGqXw+szRDuFi/qdPnca9J
	 cDDCzgVltCxZXF4wn0WZOnrDbo+NdbRioaYTzJe3hR+GwWxdO5AAW6+Gvuvu6ZaAONG/v
	 LnNvmbfXpk6gn0+I4suEUqXoA5cKnLbU1H9ngGRKOenqwiZEk2GTWWd+I185JWiBR5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2t+Ibl6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADC0606A32F
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2t+Ibl6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE281F000D9;
	Sat, 19 Dec 2026 14:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691690;
	bh=nraGcfwghvLvUrQGIddPvYllm7d12OSPojI+zhiLMBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I2t+Ibl6L+ReISmwlzTCUx7BUNM3+cBX+bIZNyGuwEs6BvpNJ+xnZopSk47hexE9A
	 l0kED2c8Iu2bpHROwY+TPj1dSufZ6eSbeclAJs/cZpwoD3OHliEvDzaUnOiHw0o3ha
	 SjFs7e38MbBcr+GHmURxbls+Ru2fwRIwO5MsLtGYG0Wev544mACP0HIh+p0x3gEZld
	 nxIB8egV//LtJrrT3P/Os4iDm6TxrzfRjydiqvxSzMCzdRTv0otrqgui4m/EkMQYdV
	 Iowz+e+UYY2nmHm5+gAZOZLd8WvMmg+PYEyE+dXo90jQcakpRM0GPDXXAfDdkf8jYH
	 RUmdqyQtqRZBw==
Message-ID: <sashiko-outbox-279541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: moxart: Decode midnight and noon correctly in
 12-hour mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219143902.1921-1-carsonwhite060@gmail.com>
References: <20261219143902.1921-1-carsonwhite060@gmail.com>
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
Date: Sat, 19 Dec 2026 14:48:09 +0000

> When the RTC is already in 12-hour mode, moxart_rtc_read_time()
> leaves 12 AM as hour 12. For 12 PM it adds 12 and then wraps 24 back
> to zero. This swaps midnight and noon.
>=20
> Map 12 to zero before adding 12 for PM. Leave the 24-hour read path
> and the 24-hour writes in moxart_rtc_set_time() unchanged.
>=20
> Fixes: 453b4c6db59f ("rtc: add MOXA ART RTC driver")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219143902.1921=
-1-carsonwhite060@gmail.com?part=3D1
