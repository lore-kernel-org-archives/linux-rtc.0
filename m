Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883690;
	b=c4yqaT7IGyNuufB4HRlIOYUh/N7AyhtsQ4XD4GrTpjDfrU9tYbjU4TdCE1DSJzhDV6sK
	 5iY5m9M00WKh63QPiHdYb1NcZfXsocEga1X76909szkSssL70qh5JSk+fF8UcRxK/24wt
	 g2tCZ5D4xiS8YKH8pzz6LOFsiX0ROYhpJdnfJ3A1oanMTAp4KPG8zaWuiJgM1R28OTohT
	 U8TyvB5CVdVMCT6jaGgsjJWEAvtP77fwhtetJiusXB578i6RAqL9j7GiAIGUBMpJIXan4
	 5QaZRR45vBnbmnO4kmqOiflea0iPln6qzJ6JhOWeYOWb2I424MyE2vBAvhicu31AMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HpOINhiZ+cBdsf2dk8aaqs5z9FeEWsGLUB5cBl0vjkc=;
	b=I3IwltEM9FdICWrkBYQ5eIg3LbfkCWRz8gOmrSttjWgOo8crZjYaN9HwAJdQDDRg8bBp
	 YVq+So6MLG9h9aIKyEGIh2N1XMRHh2RZbZqskGFtFNDwrZa3Vqo0LVe9ZsigclsbDgnYm
	 F3JxPIH00rP+vFmaeQ0YPr2RTPHE77VW5+JPx47NXOJufc943iCblWkVMEX6NOfq+WJkZ
	 gqFVz9VuuUAggABO2V6eWPmECCowP+TUfXC01nxU9GgiXzEco0WpQ7payALZ+/Hsjs2P5
	 PGmtKlubcGosKszzYs2BkZb1p/NU6Abt2gYVSs+CHrA/9mRLm3SoDJm7dzTZhR0Nbjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox+7ERg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117D8606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 20:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ox+7ERg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8293D1F000D9;
	Mon, 21 Dec 2026 20:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883689;
	bh=HpOINhiZ+cBdsf2dk8aaqs5z9FeEWsGLUB5cBl0vjkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ox+7ERg5S79O6SmrNvI4yfWSla4LZ0PG9MNkqZ5WH7fF+hMOxIpsBVoJgvNfLixUu
	 hiYwOZK6Jutr2xkWANwkkUyl4H7wqfmBgDj8etjQs06gbyd75FQEoJ5mSf05TZACwV
	 txxNQyF914JKKMn3Y2vy00kejWUwsKtMjQ780JuAItRetN0ScA1j7OjpJW3ycTzaTI
	 JQ2ZG/Jve3urt9kVEQm44ryqEyhUym8+kWsxVniSK4sWzdsWJtwIZb75wvPNSS6Wyg
	 gex27MwVQTiV9HdEdI2PeANuiVWaVtnxt/kR5NLdah6lrv/6ZRJUh+l3zCimspPAGu
	 POIbRkX6q3arw==
Message-ID: <sashiko-outbox-283187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] rtc: pcf85063: preserve the alarm flag
 in clkout register updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221171316.1184659-1204-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-1204-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 20:08:09 +0000

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>=20
> [ Upstream commit 09f5d9b8caafdfed36fb8115348e2cf1f1c31793 ]
>=20
> The clkout rate and enable/disable helpers update CTRL2 with
> regmap_update_bits() but leave the alarm flag (AF) out of the mask. AF is
> write-0-to-clear, so an AF that gets asserted between the read and the
> write of the read-modify-write is written back as 0 and the pending alarm
> interrupt is lost.
>=20
> Add AF to the mask and write it back as 1 (write-1-to-preserve) so a
> concurrently asserted alarm flag survives a clkout reconfiguration.
>=20
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> Link: https://patch.msgid.link/20260828164445.3907839-4-alexander.sverdli=
n@siemens.com
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-1204-sashal@kernel.org?part=3D1
