Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873712;
	b=2maZxaHc22x73Tdu169F22L8t9Sy6jiIdgLmWQm/nD0bs4u7HajQk0M0eUr6LdyFCRbB
	 iM0uhtcW4W0KeXubkViGY5IMfl/Y2IRI5kg8sujqEQCNEcE/Ltqj83bqoUhxNa8Eh25XN
	 Q3qhtus/+ky6sw0Wo9iMXIX0l8yfdRm1s1n7mPBhlKaXm5El8hNx9DCTbJ+Kk+X9BzuJL
	 poeTUs4mKSBGP1fZ6y+VSHlNaoBbK5hFjxZyks8pmrmWRwdLYNFEcwAvwO9DJxek38x3G
	 J2Z8xCpcvP8MevONI5WmbcUVdo7N1YTklRCOTksywOP7z8XQllShfmgd7LHZe8T2+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n6CUdYi+7PgfSDRId0w4I/1oZMamItsniCJ0XpGjowQ=;
	b=cdDlcPgR/2Qb1sImIK+ahBBTzMU5Q8Dll4HhUnupSDL+sWEt+iWVTgcwGWl9BgK13jFE
	 mUK4IUhH2GA7oB8KbKYIE29RZENJk+mYuxaxXUU53ZnCCiaPecuEriM7zkQdM4cshLqJ9
	 t66pWhivdJZRQ0EmeRA/vGPfo9SObHuD2KKTdQuaquaNWEXDfzukNU3tvmb1yRas0KuZw
	 N3N5DWbFqPvu74YZcSu4YPw0Qfb02g/EHX9gpO5zdoaMM2sEaR2NXvhbCQB/JKcKsekYh
	 7Bc15JoFauAZNXHeiW8Jx0VfCLiXqW4+U/UZIr9k//MreFHCXjqii0iFer5ugxwfyIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aLBFzFP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF93A60AB5C4
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 17:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLBFzFP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4469A1F000DE;
	Mon, 21 Dec 2026 17:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873712;
	bh=n6CUdYi+7PgfSDRId0w4I/1oZMamItsniCJ0XpGjowQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLBFzFP/gAt/UXnRoWVHGTQEZObNlMq7cSJQXyLDA82MPcgsffm/1RwR7CyyxfjV6
	 P3NUES/UyLfB0KJTdTIpAvdmJO0w2PUXAVmGOkq/V8go4dDu4fVFD+AdtHTY2qeyIg
	 IrjvZn7iskWReI+0GEt0jIE1WNoUPHQBCH70q30aWO+++fLkCV52gi3ojSvaJ5o9CH
	 8dzJBEJvrx0XaC2PKEoBVAT1Kytqz+g1okOTvlStfGlmydsFqbldInTwaNwe7JDudd
	 wzSOIL1ln5sEwv8G0GidZ1tKDv9zdiqpQkv221nD9TGJ0/nHtFK947Jkwt66SUaOnu
	 ack6iOWYCY2Aw==
Message-ID: <sashiko-outbox-282022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] rtc: pcf85063: use
 devm_of_clk_add_hw_provider() for clkout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221171316.1184659-12-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-12-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 17:21:51 +0000

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>=20
> [ Upstream commit a451b6bb922ede877b141beb09c3d2eb3cc9edfe ]
>=20
> pcf85063_clkout_register_clk() registered the OF clock provider with the
> deprecated of_clk_add_provider() and never removed it, so the provider
> kept pointing at freed data after unbind, leading to a use-after-free the
> next time the device-tree clock was resolved.
>=20
> Switch to devm_clk_hw_register() and devm_of_clk_add_hw_provider(): both
> the clock and its OF provider are managed resources now, and the provider
> is torn down before the clock on unbind.
>=20
> Register the clock on the parent i2c device instead of the rtc device.
> devm_of_clk_add_hw_provider() must use the parent, which owns the
> of_node, and the clkout_hw it points at lives in the driver data
> allocated on the parent. Tying both to the parent releases them together
> on unbind, before the driver data is freed, and keeps their teardown
> ordering guaranteed by a single devres list. Registering the clock on the
> rtc device instead could defer its unregistration past unbind (e.g. while
> a /dev/rtcN fd is open), after clkout_hw has already been freed.
>=20
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> Link: https://patch.msgid.link/20260828164445.3907839-2-alexander.sverdli=
n@siemens.com
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-12-sashal@kernel.org?part=3D1
