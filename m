Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128416;
	b=jKxMzRZdVNTuEMnKWgxiReSsPzHe8KErCRLwWniRytgOPJvBHUWmSyrvYTMdGqdRF3CX
	 Cvlqt9Z//OgQKV1qElo+uaGcpRCwoMT1JbcUoft11yxRBQGHlDEQN8anwup4C1DzwFoeZ
	 zDxF1FswnABXxCcu32khBhBkHcLCvige/HsonQt9+trOBoLRuM74LatEz0Akt/tylwZyZ
	 6Icdu1kkNnsrux12YHnGsX8+1rmdwBsB1s3iMVBb9LXqqnn/m2cZ7uJrluWE8zewW9XaS
	 w8Ep61AG/xfulcyV66IoJKketYg4RjNSBzEtP8F2H3UYMoG2p4nN5UuM/N2lypQ77OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jQw/HJZw/L3Az97OD+UgOOugwR5YmpZNdlFJmBxzUqI=;
	b=hTOpuEzdBORma3sZUbsq4qirMpu9mMQcXSbzO3amCkdnpYx63g9cjY7iXfGkA9HbUSFa
	 dFuDQc2fTak2A8sCowj7bBmzawVaPULMBo2/c9TvmtN5IQIYtwjJOUGFVXd+Q17dijwlw
	 CTO1OHfHF16vCEgAAeeTMgAMH7YGQYubFU/rVbFy01hxh/Zr0UcoB0ZAmjqARdLS/DItV
	 h3LUNtpfx0l1pUNqcbpjf0u29aXP2Xb5RpKctAwybQ1UTjfTS7P7Cogxyu1qB0BNElpC4
	 smSBKiA7sd814vi7CmM+GU38CDM6tJOGuFKwQq5jhgfaRfiCR3DKGKhwHFzvoecKPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ct/C/SmY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186FB606A31A
	for <linux-rtc@vger.kernel.org>; Tue,  1 Dec 2026 12:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ct/C/SmY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812F11F00897;
	Tue,  1 Dec 2026 12:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128415;
	bh=jQw/HJZw/L3Az97OD+UgOOugwR5YmpZNdlFJmBxzUqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ct/C/SmYgP1dkqfP0z+Ox8EfXcEOi/7lDyJ66Az3XC77qwbbqaxy+ZzpIqx7cVHJz
	 Rsf+qiuVMb8shJh6WRIATxn1Afxy5HAXen3AeFYe2WUTgGCvurXH9ywIbPmC0LMlak
	 zOXESzpcQ91JnPonX69tHhY0vC8v9srSZ73tdlkEgRcarbyrnDK49pnc0O2oqqmIZ6
	 gTa7d3aMvoy84oT3YaA6cpddw7O3VlmN2cw6Phw7jD3J+hg7NmDGSoVq9tZXzvILVv
	 aEif+sAKZZGNjpjgfvPL7FWfQgMB61Jxs+BTrbVlXatl/tTfXRiKW/2LcX1OESRdZ8
	 oz+yZanv34juQ==
Message-ID: <sashiko-outbox-243270@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: m41t80: Fix potential stale square-wave clock on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261201-52610d65e6-rtc-m41t80@mail.sdu.edu.cn>
References: <20261201-52610d65e6-rtc-m41t80@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:33:35 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

> The square-wave clock and its OF provider remain registered after probe
> failure or device removal releases the managed clock data. Subsequent
> clock operations can access that freed storage.
>=20
> Manage both registrations so the provider and clock are removed before
> their backing data is released.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 1373e77b4f10 ("rtc: m41t80: add clock provider support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-52610d65e6=
-rtc-m41t80@mail.sdu.edu.cn?part=3D1
