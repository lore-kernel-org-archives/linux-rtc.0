Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995874;
	b=eW5iLsFCoXnVR+Jfh98V/ghjmbA+hXZyyrk8j8uQmL2WO6eALvsBpo3RHdiqAIN50DXp
	 Z8hQnTLKQNnq2U7bEVzlOlZMOrrFGix+XdF2tV17pNOr9x/3qFeh6GTWMwS3Mf6wGB08i
	 sASs/gvfaiSyahR9NrwvVIcIC8rW+qDxPqAg4N5EgCirIEA8jNjWugQhtFrTbdHQHg4hY
	 /k6/GLG5fILm7SXomPgus1LljC56tLerPg0jISJ1HxJjHXMiFP/H0BvQgAMWIGXf7zDj7
	 u5M9Dyk5vhLVq8zy0z+jmzuaY+q50hF0U4CKEX4saVZZUpvlYMetT2e59fUaJTkvfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/p6H5eP1ongQxVoO5bFrfgf6vsUTes7mXI4DuVdSxh4=;
	b=fWSePeybUmzjEXw70nZA45XN5ZMVlPfpMVpTdAHxKEorco5nogQmua4vzrx7J90y8cug
	 E1jFe+hNbu7yvOSU6JFrVTEWXoTXWlQymWHpRfXTnrXPA3GWMiOQboXJr/DggJTPp8mWe
	 fb3w9XnOEBsLzkkmJH5PpEBr1+s05bSVPxqR+326gO38gMm2oeizl3yOatfDrkME2llL7
	 HwTdL1Z4xDh0Mfto/EAHGTLoRS6onI6C/2G4K+/BZk8GNZE5pbkUTS3lg7HdK9PO8Sj/V
	 88F1Io5jN8uDlm+iYHHG0qjYnOPcUTgBdBzJ3uOdwh8wafKT859Sby2v12Vb+Xz2kbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mcb/W6ne";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AE8606A327
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 13:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcb/W6ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 836C51F0092B;
	Fri, 11 Dec 2026 13:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995873;
	bh=/p6H5eP1ongQxVoO5bFrfgf6vsUTes7mXI4DuVdSxh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mcb/W6nehBkt9zM1M/XAYFBKYSSwQv2uFoLqDJtp0tU7uG/E791Dp0O0nANwkQ18l
	 1DkCeUatErxQGDmeU98W/N/pZqLjdzzryujQlLjuIg8yXXlvNe6kzJRpVbu5Hgp7PR
	 zs6/7WbJdkoEfQ2vye36p14VOhwhS7+VTlZSKN1vObmSuG56jcZhMYT9xHVbyiu81q
	 HFMyftceSFZXRNAmNWnkVJVeHNSPV/S3pAE7zAM+7kzH5lYguSBt0AS9RoprkqJa1x
	 1aDIcO0LlyyJLFUczG2IO4/Ub77TmAYdh5dlCmDEX1Wkv3QP2+pZfxbsjpYJpHPvTr
	 XqJ9tbvlSvXmw==
Message-ID: <sashiko-outbox-263517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211132054.1354835-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-263123@kernel.org>
 <20261211132054.1354835-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 13:31:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: sunplus: registering RTC before devm_request_irq()
  breaks alarmtimer
--

commit fa3bf06dd8f71ceb495250b92d44f9fa0c2e7cfa
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe

This commit moves devm_request_irq() after devm_rtc_register_device() in
sp_rtc_probe() and converts the clock, reset, and wakeup handling to
devres, removing sp_rtc_remove().

Link: https://lore.kernel.org/r/20261211101227.687542-1-yuanfuxie@stu.pku.e=
du.cn

> diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
> index aeff6f1d259f2..0c81edc831996 100644
> --- a/drivers/rtc/rtc-sunplus.c
> +++ b/drivers/rtc/rtc-sunplus.c

[ ... ]

> @@ -284,7 +272,12 @@ static int sp_rtc_probe(struct platform_device *plat=
_dev)
> =20
>  	ret =3D devm_rtc_register_device(sp_rtc->rtc);
>  	if (ret)
> -		goto free_reset_assert;
> +		return ret;
> +
> +	ret =3D devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handle=
r,
> +			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
> +	if (ret)
> +		return dev_err_probe(&plat_dev->dev, ret, "devm_request_irq failed:\n"=
);

[Severity: Medium]
Can calling devm_rtc_register_device() before devm_request_irq() leave
alarmtimer permanently bound to a dead rtc_device if devm_request_irq()
fails?

During devm_rtc_register_device(), alarmtimer_rtc_add_device() binds
wakeup_ctl.rtc to sp_rtc->rtc and takes a module and device reference.
alarmtimer_rtc_interface has no .remove_dev callback, so devres cannot
detach it if devm_request_irq() fails (e.g. with -EPROBE_DEFER).

Unwinding then clears rtc->ops while wakeup_ctl.rtc stays latched, which
breaks alarmtimer_suspend(), blocks later RTCs with -EBUSY, and leaks
both references.

Exposing /dev/rtcN and enqueueing any existing alarm before
devm_request_irq() also leaves a window where a rising-edge alarm
interrupt can be missed.

Requesting the IRQ after setting sp_rtc->rtc->ops and finishing the
hardware setup, with devm_rtc_register_device() last, avoids both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211132054.1354=
835-1-yuanfuxie@stu.pku.edu.cn?part=3D1
