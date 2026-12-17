Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540055;
	b=Cz0gGxlK9c/rwkh11M7Igi6kg48hInsKFxu8/DS21VGBmEl2R55QZ+9O2J5rrGvjEUZQ
	 x6jSNIqxve8q2KWeTwcxaJcAHOCVNtb/O4nl9+X0J+kukJTo6R9wPOwi2oJfXelpdFxvJ
	 wCPwRjO1tak9Rsd0JkprGEgVN7vGDURSLEd24W3aakMRocEKo/BV9JPluAztZcKiG+RPa
	 hQ5Mih5ADI2uKtjjAUfZtHn/ZPtvPi/CcFYa4jy2hb8isIFuJtkjrfMaYR//OR4jYAszG
	 Bncz4wqgTUOV+p76ms84MOs0wqdR1VTUSwxnSJqwI0eVMk7DXbw/fZt66rrbdx1VgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ILORJagZyScfVW+4QZVOQiUZoeU/lgTvmi0bMdg/5Y4=;
	b=boJqhJtAexQp+UEQe3FbT9j3JtI2n/2MzO0IJ3KHNxTKlkOTLDJWPrimgSAjkpzYI11I
	 lp9ppGiAmrzK9yngragMj3ZXEHYYfTEdtG2bZS5tQWY6LvQLcaEmGCDDc+2ePHdCTEx9o
	 ja+pXkiekrCeVfQEXl3z9mYJvE1Ca+eMBdo3hzjF67pEoJEEhPM1BGMCxj2wqTVvJp1vB
	 S5DjKHb2sVK3hO0Cl/9F8KRF8hpXIMO2EUXrYljBuJ5SjMm52GVu+2gIJYaiY9+co1eiD
	 CsAMei8K/DjwPuRy43CgD1N0/JN8xLKdp6j96l5Hy7d7l428H6jOpkD0TzNMdh1rpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF8f5KKq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CEA606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lF8f5KKq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E40C1F000D9;
	Thu, 17 Dec 2026 20:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540055;
	bh=ILORJagZyScfVW+4QZVOQiUZoeU/lgTvmi0bMdg/5Y4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lF8f5KKqXHUquadx4fdmizbFXC21RHhqkj0Qv9EIkBbDXMlclPZv56qw41F7M2VIs
	 g37xqjV5P/89uhRrxeJ6URyw2YgQDjwmKtRQ+BEiDLdUsF0jLZfajwl/tGOOEmY5H0
	 hHBF482+X3iuCjDf+i/1Sq1AZGD24bFINOqWPVPEKr+nGV56EopGXRiIp7+uPCcOHf
	 2qqxU5G/MIBOZMS240/xx6q/ZBhjECYX+pdVlKSPR3bF/6M23HpY7rma+RvaSgp7tv
	 y51BN0NeUomWOAThzoOI9BVoHSZt382pGwYARAGlVeXA8HFWNK3LBkf19l+y3WxzI3
	 vvYMBFhRO3Wvg==
Message-ID: <sashiko-outbox-276193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device
 matching in probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-3-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-3-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 20:40:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: mt6397: stale id_entry and unchecked rtc->data in
  mtk_rtc_probe()
--

commit dcc016ee027b63634ad522adeb3d271410752022
Author: Lee Jones <lee@kernel.org>

rtc: mt6397: handle non-DT platform device matching in probe

This commit adds a platform_device_id table to the MT6397 RTC driver and
falls back to platform_get_device_id() in mtk_rtc_probe() when
of_device_get_match_data() returns NULL.

> diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
> index ab402f9f85c3c..c40644ae509ae 100644
> --- a/drivers/rtc/rtc-mt6397.c
> +++ b/drivers/rtc/rtc-mt6397.c
> @@ -343,6 +343,14 @@ static int mtk_rtc_probe(struct platform_device *pde=
v)
>  	rtc->addr_base =3D res->start;
> =20
>  	rtc->data =3D of_device_get_match_data(&pdev->dev);
> +	if (!rtc->data) {
> +		const struct platform_device_id *id =3D platform_get_device_id(pdev);
> +
> +		if (!id)
> +			return -ENODEV;
> +
> +		rtc->data =3D (const struct mtk_rtc_data *)id->driver_data;
> +	}

[Severity: Medium]
Can platform_get_device_id() return a stale foreign id_entry here?

platform_remove() does not clear pdev->id_entry on unbind, and
platform_match() returns early on driver_override without updating it.  If a
device previously matched via another driver's id_table is unbound and
rebound with driver_override, id still points to that earlier driver's entr=
y.

If the prior driver module was unloaded, reading id->driver_data is a
use-after-free.  Otherwise, casting a foreign driver_data to const struct
mtk_rtc_data * either leaves rtc->data NULL (unchecked) or causes type
confusion, crashing mtk_rtc_write_trigger() on rtc->data->wrtgr.

Checking that id lies within mt6397_rtc_id[] and verifying rtc->data is
non-NULL would avoid trusting a stale id_entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org?part=3D2
