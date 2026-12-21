Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878806;
	b=b9X3ZrCCmZSvzzkgHF1ShkkYq2KyGv+4F93LQAuha0A/6cQ07kN5lKaKyaCmmg9zwg/6
	 uCUg+4Y5zHlP3zRDg1An3V2PGiKNnSsDAG6yZWxi13E2+JdZ3v5H6cyu7uUN24YAVOu7M
	 xxsdkYlLEuvoHK3dnpUqcuuKlOAObnvoJCW4znTAFN4kku3vrHWsc/rdEDVlLH9kNeFgB
	 st0HHThqXwzX7kih0Y5Bbimt2oKQqoN3/+RZxhtb/Q/TOtDNom5ZFS7vQfLjXn9wF/Ixx
	 1tZZmb1xFFKakyrINVAmC5Qe/i2P+QwQ2Erzsea3mnAvMjE05hpHrq/eQfdgdeB4LkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878806;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QMTpzqPMyjn6T/yqUn9bGLF2s42sMjLAFXwx9EG3jdw=;
	b=FbdrBlW6QVezG9BpUGUh/mF5VDAlfvpolsNK7nkqVX3AP7uyZkfMoYVAz3aEQLT0ql0Y
	 BJjlwocbRurgj5WZ+R5WrFOjNomVmXGPbfH2y0OnUrl4+LxvlNyH9YiJnJ+E4Ekivh83z
	 jDBATPYqvGzUxrQozjXRp+CT+DphEhDI/RVp4DV89H8lxq7JPW0i0V2nLwnUyNpaoX1uz
	 k5Qka6ZeZPVDpxF19GJ9JoxIYaHvBIEJP+uuO5C/97P6D3gViNsiNWlCPOqUozmLFmyPz
	 fAfEWnP1ZMJbtG7Z4pEhFQi7arrFOfh4E2OOlbldwfgOHqPoxy6MLDaddVeaLMSHe5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuflEcsC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8677606F679
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 18:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuflEcsC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F971F000D9;
	Mon, 21 Dec 2026 18:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878806;
	bh=QMTpzqPMyjn6T/yqUn9bGLF2s42sMjLAFXwx9EG3jdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuflEcsC/tRH15BwFUXTEfim80i9xjpXBumHjTYW5tQAqjFVPgIjsurlsJhAhTHSc
	 9ueHZjdHMWw7vUi0MFB0rvUFKOgKdewV14ex3OtjXUd7MX3MY0fjmPOBX8oorknfSG
	 FknexTPp/JEKepoy3CV82n8dsDAzvC9+5TTt3ZsNkbJGaXOGAOojxpWgKvHHLp/kPv
	 KuKNFFXn8x2ghUsPw1qR5wam9rUhDCmBzTU2Cfy6OjIi0yxyqkUqu/WM2NNGvx7juv
	 CLg5FSq03pw8VaoFJ9X28FKn/nP9AmKo7xw5WUmpBuvzb9IN7FxEm1iKobNeizF5B/
	 rBTMfBe+p7Tbw==
Message-ID: <sashiko-outbox-282554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] selftest: rtc: rtctest: make missing
 UIEs really skip
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221171316.1184659-590-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-590-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:46:45 +0000

> From: Wolfram Sang <wsa+renesas@sang-engineering.com>
>=20
> [ Upstream commit 7980352c78f5aac7160941569826a260c6232589 ]
>=20
> Use the proper framework call to mark a test as skipped. Currently, the
> test is considered good, only the printout mentions the skip.
>=20
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Link: https://patch.msgid.link/20260916213108.9234-7-wsa+renesas@sang-eng=
ineering.com
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-590-sashal@kernel.org?part=3D1
