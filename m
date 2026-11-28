Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888436;
	b=wwUreIopKNrBSUl23bS6CGQ2oSc+4ISF0HKcXCos/53l5fRmE5ghEygl5piTx1rI0ERX
	 CcuTVKeB2XZaxPsjmiVVb+SpD4Z9jxH57g13DcfBzdRUTDM8PLwaPz6gCkTCxZBf2Jz4C
	 sEutTc2sRdV0n9S34FJJEjkMbgQyqSuVtGHuZCHuuGjY1K9Mx6+gPFWLaw3RLaaDRaiPw
	 WMRS6Wu2h1nrut5Hdow7s/zp4NbozSXceRTvNniTg3qrGcUhF5LNwE39XvjgkZXVMGEhM
	 nkcFGzRRgpbf5hrzC8q8Wzem7gnDUafvD/4n0aKpyZQjmj04cZrH54BfIHMllPasJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ArZSuS6ZqDkToPKKVhseTKhKfbdzdFHOM0n1SQjmPLQ=;
	b=2jBAx9usdm90YBQXHD/yNrVqiE/0B0u/o6wVrhOtqezG75QkTBYfe02jkVyigjcbr18u
	 7S+d3OGOa9arffvssdaxCH3xFkKvjpy8BF7czHw8O2N16z/IcSaKK4SF+4tVrYrjm4cXD
	 9BMPLWVhTgwNfMAjVdrumypeoD1ZvykPGmjvaHvBrt4Y7sGkTYpO9QQxe7FEacZBRg5sK
	 RkV4v18C+5ykLywi10g1Gqt7s2ybC1QpS0it9EjM2c2n7kHQecvrjU8WKLKRwDdelYkmd
	 LFSf/6PJ8yzXjFHrfkjrb/zka7cW7C1rFdYpfGyDmskO/AGlz01DnFSj02SR3htWxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhZ0XWJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA696606A31C
	for <linux-rtc@vger.kernel.org>; Sat, 28 Nov 2026 17:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhZ0XWJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A691F000C1;
	Sat, 28 Nov 2026 17:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795888435;
	bh=ArZSuS6ZqDkToPKKVhseTKhKfbdzdFHOM0n1SQjmPLQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OhZ0XWJO2hsvFp9Blz5FqbKtb2KZTykdpXKCWPVbpgsFiaIMKxoxhVFaPZ9SoX6YO
	 2D1Zz/qF0YUiniWruEgKslUC39eMUXlh72ruq6SaPL/7ta2tTcBNF0fTCmALaDuUa1
	 f0AfESGdzYo0SlEbkikuNS8DU9xouiBOTX1kzdy8n6Wof/zndh84AegAH456FLwzI5
	 VF2oFiCma1PVEuHxYF8XHV7b4giQ4Y65q2WEsPdQIKaKYniPPiyAn7CTGJPHIHun7n
	 AS5i0FPyGQQfP32Ny/P8s1lxGI+doCRJ1Vj8oaw0rAINTu9OVVcI831L0pjG/sZdpn
	 7Lq3kisrMLIUg==
Message-ID: <sashiko-outbox-238930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: mt7622: Use devm_clk_get_enabled() in
 mtk_rtc_probe()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Elfring" <Markus.Elfring@web.de>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <33c4b369-0b92-4c77-9bb5-43895f80aecb@web.de>
References: <33c4b369-0b92-4c77-9bb5-43895f80aecb@web.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 17:53:53 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sat, 28 Nov 2026 18:30:07 +0100
>=20
> * Reuse existing functionality from devm_clk_get_enabled() instead of
>   keeping duplicate source code.
>=20
> * Delete a clk_disable_unprepare() call on an error handling path
>   and in the implementation of the function =E2=80=9Cmtk_rtc_remove=E2=80=
=9D.
>=20
> * Omit the label =E2=80=9Cerr=E2=80=9D.
>=20
> This issue was detected by using the Coccinelle software.
>=20
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/33c4b369-0b92-4c77-=
9bb5-43895f80aecb@web.de?part=3D1
