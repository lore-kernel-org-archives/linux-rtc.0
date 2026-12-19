Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691571;
	b=C5BMlwPgV3IQVqmth2u6iGRpoez/lXyMtvaXLxsUZrplvBcwRDKXFttFZpz6dL3juTFH
	 alGYd8Xi98jgoqRr1hguvWoiNPbr79l3VKQojXFqjJ1TF5qbO00kgcyWaCXaNl8W4SWFA
	 eZ/Qezl78vdBf/q02/j/hthZbGT0XifnbZeTK3QotOpWLkQbHseYmsRPrnSs/fnULaJ+D
	 vOfRXn917CVEZmVQU+Uwr4h6cY+1e0g2xEfKlN9x24CyfXK4/g8BpZUNdNSzDm4S1w6ov
	 u4e9lJAkfDUVOyTyhUVuUuK6F/Kah+hG5i9ZIxZi7d9yaAR7RjZoEdZu8A8DhD+7sbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kzAlUiAcvyIDgBiMhHtwuSWQc98e5NynfnGv0qfDZiY=;
	b=IzZYKZy6nI7mWOoZqL2SfoOYr9156NYJx3H3UH05yHiSMTR8ZhYPXChYi20Uo1RCv/mK
	 O4FSOCrmTs4bPBLq0zpfaTehVWg2ObcJdoCSvTE7St2KQxdJtJFG6Riq9QnSr7iVADCmZ
	 330JVYGSr1pPM4ey2nSJdKefBQY9KzMj38u2E608WLRUWv4JsLAOtgv8Jf5CwFOBUP6Tc
	 pKFfZk2DeAdVY8H6YU0JT7f+1eKZq2e5xGvMNIsUNKXVDKWv9do/dm8mYG5a0Fqtpl1HN
	 TaIYL0Jm2Jptx07KaVyzggTZFV1tinEemOKXDOCN2V9tB7oNtQZijUsru1vHZ+ydkPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A66Zm/r1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B297606A32F
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A66Zm/r1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E96A91F000DA;
	Sat, 19 Dec 2026 14:46:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691571;
	bh=kzAlUiAcvyIDgBiMhHtwuSWQc98e5NynfnGv0qfDZiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A66Zm/r1fAnnIkDF3xYmw7yWZCNhB4b1X0fWTQnQa1PbpFdowWHNd+3dYN7jH2f7C
	 JA+vU90WEfwLkkL8XIv8+Xc26TRAGFvoIbjpYLL//TbO4ztBZ4i0NHXwQXxkDNdeAO
	 rhcQAKdEI9QHqN7iJPPG0ipWNfyyCkvWSpxA/uv3UekX0puFPXv+R8OnKEIj3+ot/E
	 ecytaQ5Jl0YMuAaxhxETIX2dOgxKGmV5tgEJ7dIt7QRGFbpwoW1jIU+XO5v3/gcbg6
	 rJ3+qkHdWBMNNE6hK3FWdUDJzEN8eknZU1UWc7R0cCyTAtGO1efRyCePH33MLnp+8j
	 SFb1XDzavcVew==
Message-ID: <sashiko-outbox-279536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: optee: Sign-extend the 32-bit calibration
 offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219143851.1907-1-carsonwhite060@gmail.com>
References: <20261219143851.1907-1-carsonwhite060@gmail.com>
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
Date: Sat, 19 Dec 2026 14:46:10 +0000

> The RTC PTA defines the get-offset result as a signed 32-bit value.
> The TEE value parameter is wider, and a normal 32-bit response such
> as 0xfffffe0c for -500 is read as 4294966796 on a 64-bit kernel.
>=20
> Decode the response as s32 before assigning it to the long result.
> Leave the set-offset operation and the call's error handling unchanged.
>=20
> Fixes: 81c2f059ab90 ("rtc: optee: add RTC driver for OP-TEE RTC PTA")
> Signed-off-by: Carson White <carsonwhite060@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219143851.1907=
-1-carsonwhite060@gmail.com?part=3D1
