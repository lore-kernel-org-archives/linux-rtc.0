Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339191;
	b=FIfmDNeQkx9cX/9oU9BVFJtJD4Rrn0klyVFB3ekz9c6Fylv2KY0uwGZOCcS8xnth1XBB
	 OmtMDHTaR8eUacSY4Omsi3MRlLZ/yUfoRKy5rm3563Sk55xLIiTyo/MW3qsCqY4j7uL5M
	 u/uIGywpcsbtICb7F4uUUPUCZlRtnxl9FrQCGG2Ltyp9+e1RYJoOGClo8MZf7INuF/gVN
	 06p2F+XwsnFLwctlf9YT2yG27zAYNtivLdP9LiH++/ZxRL3e4hko7G3dZ3MoviMiYzXIe
	 GtCDe+07aEwxh2XX32o4YUnVmaPPslyxOOWTUdNGVkPIcf9hn07ILiMJIYyvkE4qfwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5Y/GuZJeG9bze2GXkJTxUas7axU9R5LJ/Z2C1DgiZxQ=;
	b=q5kqNAxMFRS8Xv10NjjTvyAg1+ctiX3hfrct9CBVG+UnykuXSZNsWfAClS6ttKwH0s9W
	 UOVF/TiwK159+DZ2VM4r5aKJNejFfTl9kmg07KrsoXBlqNijYlCBHNRrNss9ju2FQsV77
	 ApMYbJWN7bI3Lm0jAHs83VipS62czZI7XNe3wXJB+nQbaNpgnD7NjDtUFr54EjmbbRsYP
	 NtzDtPIjJ6CbDQahUT/sDlHNmwFRCNyMmpbMilU3SZBxDsNNCTxgWQfP2ZXGpAqOGpMuu
	 p33YFNrNwrW/exPOJewaFJ60p7W+SEvKrXCdXaVc7x4abhzrGWp54ES1twsJfKsv4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrkkCVbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD59606A32E
	for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 12:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrkkCVbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8701F01566;
	Tue, 15 Dec 2026 12:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339191;
	bh=5Y/GuZJeG9bze2GXkJTxUas7axU9R5LJ/Z2C1DgiZxQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VrkkCVbx8ih9LcMIRAft3so0G2qg1JWzKUb9nQuUMJx06YfqjtEycFLwezuE0SFZN
	 H8MmP6QPH44CxUqWcPIJqzondERcKWZgwdhpvhhWRwn54dkXJ114qtjJcIcufERg0m
	 vPjVzoFKunFVq7Ce6kz1KFvtfcrnR+QgOQqWCmJpFDRw1szFraa3xvFG8FzLF5YCje
	 71lIn5VXPvV3tdjxFX1LBDMsp/XTLuA8M8Kw6WfBJ71DbXl7w5jUG3ua2oXUjf9YVc
	 XI7awe8XgNt5+gOCdXg1soQ7iAk84T8oJXSoeNoJs+t6h8bVkU83qFTFNtVVmS0xLa
	 G5vuIO9IYPL+g==
Message-ID: <sashiko-outbox-270616@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: mt2712: Fix year read back from 2028 onwards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261215-rtc-mt2712-year-v1-1-358af570a67d@gmail.com>
References: <20261215-rtc-mt2712-year-v1-1-358af570a67d@gmail.com>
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
Date: Tue, 15 Dec 2026 12:53:10 +0000

> From: Minase Ray <nemu1.2500.o.o@gmail.com>
>=20
> The year registers hold the number of years since 2000 in 7 bits. Both
> readers add 100 before applying the mask instead of after it, so the sum
> wraps once the register value reaches 28.
>=20
> For 2028 to 2097, tm_year ends up between 0 and 69. rtc_valid_tm()
> rejects that, so the time cannot be read. For 2098 to 2127, tm_year ends
> up between 70 and 99, and a wrong date from 1970 to 1999 is returned as
> valid.
>=20
> Mask the register value first and add the offset afterwards.
>=20
> Found by code inspection with the help of Claude Code, which also
> drafted the fix and this message.
>=20
> Fixes: 64823360a829 ("rtc: add support for the MediaTek MT2712 RTC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rtc-mt2712=
-year-v1-1-358af570a67d@gmail.com?part=3D1
