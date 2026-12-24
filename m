Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099679;
	b=466RFSYBWkHycZO03TVnGBg/aAeLiAN29iuDkoU8yP82dYisyfJrbHJNUcf+oPHebCYS
	 1nAMUSAy68VvYGX4olCJ9JsL0VaMBFiHF4ziSZF8XivZgSHiTgK8Y5DEMl32j9nEWE0zP
	 abX19O03nwkrQ17WtDEUOTC3qp4nW8x9GCLOZqIsUEeeYeJIcd/oSWsoquOioaTlyLHMx
	 ZaHldCybO3y9Hzj4fP3rgeZn7OgpcfCxW4NRjMF5nxccSZ3vE0H88CU+tTMtmoBg7L2R3
	 vBoziPtkvnOnQIbSxpeRj7YIzWOoAG11zvTTRpdECv5CL7RZpWVK6uqHHXzfTN+dt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TSLLQbP8U+iS2ehmm9tXtKV0jd+J9GN6UA9cbAQRDZo=;
	b=mTSd3BA8oGip7kMS3UoQ7VeAl5tp/APxbe7/2yKlxHrro4zMzPXnWlRlwgTm4xv5AsR5
	 CijaDfQ9bMbyhhZ5hu4aci8fum7wExejg8eopf50p94JkteGqrYwm6pmjXz+Rp90TFdLc
	 OVhuVGicbb7GXG1QsKTnfYxLV3EwUSjx6zxu73LEyi66KvSP3amIKEy05716gboVUto8Q
	 Bclwqex736f4LWGLvZCcrjwNPBxSJTjWBx1e0KreFaEVq4oQA+AwDp2SVAXstTgKdcyMf
	 /gfoiKUAhlCzEygvX1s7b38xLUz8SrdobLS6UUsw/zskQdfbj0Q8ZN/GG9EexDSYxig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObbGQf0Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04213606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 08:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ObbGQf0Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27EEC1F000D9;
	Thu, 24 Dec 2026 08:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099678;
	bh=TSLLQbP8U+iS2ehmm9tXtKV0jd+J9GN6UA9cbAQRDZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ObbGQf0Y3wn+JKylT01dtPhq5k1jB8A/mzYA6Ci/yj8CJNYJ0gCZHR1pJ8EiD0tSo
	 cfvINNyG6MTjn9kzm81h/+vJC8eyCPybW+Px3pkqHwGWzHTAF7+e5QTgGqGQjT1CNP
	 FpUB9mnaJd174EV7n9jAsu2k3ZTcktW+nEPkOv3IsYK+rE6KeZRvRTLtla2DfED4bh
	 PjDIEkhWpA3NZvsq0vRd/4O/5fzFWyDm/jM6jQmnHFB2eJZ/6atJWIBv/Kz2ZDvviF
	 lg96NxOUU1OazdHjbIi1ZKIGLpAGO/cb4NSe8NQ0FYKgMR2bhmcxdzqH7ZhA3BGCgy
	 VCxaU0npVvhGw==
Message-ID: <sashiko-outbox-287050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: max77686: Remove redundant zero error check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xingbang Liu" <liu.airalert@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261224080504.3533283-1-liu.airalert@gmail.com>
References: <20261224080504.3533283-1-liu.airalert@gmail.com>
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
Date: Thu, 24 Dec 2026 08:07:57 +0000

> When IS_ERR(info->rtc_dev) is true, PTR_ERR(info->rtc_dev)
> returns a negative error code. Therefore, the subsequent
> check for ret =3D=3D 0 is unreachable.
>=20
> Remove the redundant check.
>=20
> Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224080504.3533=
283-1-liu.airalert@gmail.com?part=3D1
