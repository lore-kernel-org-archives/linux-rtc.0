Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899265;
	b=4ISM1YCThsvPaE1EyQhHgtF1LsdBCo9QXkPyUP2koUnFv+M1pZdyQdRr4FtWUmY79WmH
	 xn+b0/VOBEeeZPFiLDZg93YZzRGgUsH+JmoLm9imzAIeM20/OJkEwVtxGspZW64VHELyl
	 tz1BozNcYR1KiY3+iLNEdVo0aNdSVDAkz+qxK2G7vvFQ3KfbNAI8HS35uS8RKzRPtcpJv
	 cfcfYFpnkKOk3+59aX51K7N6YrJSlycDTeOJLYsT9SwWnxNdVd5kP3bKOvg+BTRJmecFs
	 W/DC8A54LIoktzO+rvp3t0nY/BchKPFeSDXCb71Otx9LLv4MTQReq+C4eucOYvfSrQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gS1f9LYzEaiFprrBFwlML1RHe6q393BfxSHWfddtDmE=;
	b=qmkpeKuOEqsnxsNfi7gcahvfEj64KjmOkwiSHi4sCmvruCTbZUB5GiSnJ3E8iSfth+sx
	 hhHoTgnEd2IKH+BhPfQAKi9pAMvZ0LwZr10YkeU/k0Wj34llXFXeqvRL1HYQhVkkbFdXb
	 FaqmCWBn9PuwlqFx4F/o2vULcU6KjdtF5+r9DKGfAKWVSgwOVFqMInp0d+4QLRR9NXttj
	 i8yHdGyrINVcwj88l5JhIEnSVVeG/sPQUDEMooLfItjn1caahTD9orpfr84JBB/0E8uCy
	 hSWbKapD2KNQkmcDLhXVyYCG/g34nUZhEwo8TXt0kmWlyRC0G85tCdZqKEuOXCnBFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzw68YPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951C9606A339;
	Thu, 10 Dec 2026 10:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzw68YPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355B41F00A04;
	Thu, 10 Dec 2026 10:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899265;
	bh=gS1f9LYzEaiFprrBFwlML1RHe6q393BfxSHWfddtDmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hzw68YPJP3N/ezKwTyItV2le/bBk9yBb28YfLLAp/tYnkimD/uICkBoJ/dOyR9fzE
	 NNez7PGCq3oPuJhFsuEhsy8eR3iGj5CSIJLMud/dyhXgUN4fht9QptCJQsi8M9+SOn
	 etAGI9uBtv2xFEHLaELVkDrkav0RS7FMuyYPW1ZCF+XbiAEf0oRITb4b3R/uMnYxRg
	 aEBcdy7MK2jkowAcksSD/Q709RtZNBNACPNVG+XoWY6F7EwwelRXXsN6aPRO23xDV3
	 3PAlZsbXr8wtsiJrj1GurrD+fjLtO2c/MmcB0pKirUZg8i2TlZvlpV5dBZy7FdqxWE
	 /driYBA0M+1tw==
Message-ID: <sashiko-outbox-260828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ciprian Costea" <ciprianmarian.costea@oss.nxp.com>
Cc: linux-rtc@vger.kernel.org, imx@lists.linux.dev, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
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
Date: Thu, 10 Dec 2026 10:41:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: s32g: missing Fixes trailer for wakeup leak fix
--

commit 20056d1df7828806186489327c64f449f2ad335e
Author: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

> rtc: s32g: switch to devm_device_init_wakeup
>
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.
>
> Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

[Severity: Low]
This fixes a wakeup_source leak on probe failure or driver unbind.  Should
this include:

  Fixes: 818b6709e1cb ("rtc: s32g: add NXP S32G2/S32G3 SoC support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210103006.2030=
397-1-ciprianmarian.costea@oss.nxp.com?part=3D1
