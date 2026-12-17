Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539871;
	b=Jjckszx9wxdmJ5f2ch68CTDn2wFNZ/2l4n68dV04aeo+s4ENI9Q5fmEovmP5hLkFWuUg
	 1yMSzLdFXCx0QD2Ko++bkArfPn6oKsAgx8SY5Hj6TYwryy5aY4uSlQI094ffCo5z7EYQ0
	 36wCsNhk56dJPvVoqLS9Apw/enx9MMDYuVxOLyMABUTwxA1czc0PvvYmfpi3HUVTyF+Ei
	 3p0Bpw8vh9K5Ylyix4RAs2THygXjwyW/X++nzsjrKs9CHKhPxu1hbVbEMjfPB8kBfKqBq
	 Jng7/TZAtEgPHrPtZp4MIx16ZiBaYHayrjBYOa+uSnlRFGghFQJTAHJ5EXmbyg9YAZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jikTmUilNxy+LeKmN/soJpWvCN06KAifgofqjfWd9yc=;
	b=CNGkkTlC898drABdjH8YqRMRB2sXzcbbcwoqQKZH7ol+p2VcKMlcGJ+u75qPqwsTJQsX
	 gmWoJ4RqlIQEYKO5BGH50Z11BvWOaEuvdIkRPSKO9fGHENkVLg/hI+ZUw4YvJ1HIK91lo
	 W9Yv0hbhPMolNn4cj+qtmbb06NeSrboRYqrUY12z6PjPqZl1rPBJOjpFDT9MWwfHLt0K8
	 5cWBLUnJD2apcHWbxoI28KkdaAjMm3zJznQeX/hDe2FDRtr2X0JvXBfoUhKWZOKM84uxP
	 +137Z4tcMG83iq8TOJm1hmy60Mck4fACSApjNdG+kIH3Hj1gs/qabRLQdFd6uzmYiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvTtSZr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1C9606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvTtSZr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB0C1F000D9;
	Thu, 17 Dec 2026 20:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539871;
	bh=jikTmUilNxy+LeKmN/soJpWvCN06KAifgofqjfWd9yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GvTtSZr1xnR1z/Ymu5WHVU0VBYpMNaTZH/nJhd2hPTmYhqWO6g6r+8uCXhoyFIyHl
	 e+jbhYVRYaBxi+dn4Yvg0Fm8tlyGvExB4QqtLqZJZzhLoqIve+GAiFh2996qBW865s
	 dR9YIa0UJ9GttMXDm0vqXUgmfRT+6neanzc21jrzV/CyWwTQftMY1nSMnC4zYtzwmd
	 oTCjuv5sISNWj2V4MMpm9Xj/Bn92LCjtDk7RTAVtSR8aTRLFPQUyOet1hHr+ciLJey
	 /fxoun0uoK+MivQtyPiLD7CsK9gfSkNzVDwn8+WbXJZ6ChENqFYRwm11ESewonV+aZ
	 /X4iuOajZGEkg==
Message-ID: <sashiko-outbox-276189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 04/10] rtc: mpc5121: get interrupts via
 platform_get_irq()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-5-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-5-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 20:37:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: mpc5121: use-after-free of rtc->rtc during devres
  teardown
--

commit ec96ed80e31339d524683b181d10a14b01f7a121
Author: Lee Jones <lee@kernel.org>

rtc: mpc5121: get interrupts via platform_get_irq()

This commit obtains both interrupts via platform_get_irq() instead of
irq_of_parse_and_map(), propagates negative error codes, and removes the
manual irq_dispose_mapping() calls from probe error paths and
mpc5121_rtc_remove().

> diff --git a/drivers/rtc/rtc-mpc5121.c b/drivers/rtc/rtc-mpc5121.c
> index e1cef77c1a0eb..331851378e8a9 100644
> --- a/drivers/rtc/rtc-mpc5121.c
> +++ b/drivers/rtc/rtc-mpc5121.c

[ ... ]

> @@ -307,30 +306,34 @@ static int mpc5121_rtc_probe(struct platform_device=
 *op)
> =20
>  	platform_set_drvdata(op, rtc);
> =20
> -	rtc->irq =3D irq_of_parse_and_map(op->dev.of_node, 1);
> +	rtc->irq =3D platform_get_irq(op, 1);
> +	if (rtc->irq < 0)
> +		return rtc->irq;
> +
>  	err =3D devm_request_irq(&op->dev, rtc->irq, mpc5121_rtc_handler, 0,
>  			       "mpc5121-rtc", &op->dev);
>  	if (err) {
>  		dev_err(&op->dev, "%s: could not request irq: %i\n",
>  							__func__, rtc->irq);
> -		goto out_dispose;
> +		return err;
>  	}
> =20
> -	rtc->irq_periodic =3D irq_of_parse_and_map(op->dev.of_node, 0);
> +	rtc->irq_periodic =3D platform_get_irq(op, 0);
> +	if (rtc->irq_periodic < 0)
> +		return rtc->irq_periodic;
> +
>  	err =3D devm_request_irq(&op->dev, rtc->irq_periodic,
>  			       mpc5121_rtc_handler_upd, 0, "mpc5121-rtc_upd",
>  			       &op->dev);
>  	if (err) {
>  		dev_err(&op->dev, "%s: could not request irq: %i\n",
>  						__func__, rtc->irq_periodic);
> -		goto out_dispose2;
> +		return err;
>  	}
> =20
>  	rtc->rtc =3D devm_rtc_allocate_device(&op->dev);
> -	if (IS_ERR(rtc->rtc)) {
> -		err =3D PTR_ERR(rtc->rtc);
> -		goto out_dispose2;
> -	}
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> =20
>  	rtc->rtc->ops =3D &mpc5200_rtc_ops;
>  	set_bit(RTC_FEATURE_ALARM_RES_MINUTE, rtc->rtc->features);
> @@ -356,18 +359,7 @@ static int mpc5121_rtc_probe(struct platform_device =
*op)
>  		rtc->rtc->range_max =3D U32_MAX;
>  	}
> =20
> -	err =3D devm_rtc_register_device(rtc->rtc);
> -	if (err)
> -		goto out_dispose2;
> -
> -	return 0;
> -
> -out_dispose2:
> -	irq_dispose_mapping(rtc->irq_periodic);
> -out_dispose:
> -	irq_dispose_mapping(rtc->irq);
> -
> -	return err;
> +	return devm_rtc_register_device(rtc->rtc);
>  }
> =20
>  static void mpc5121_rtc_remove(struct platform_device *op)
> @@ -378,9 +370,6 @@ static void mpc5121_rtc_remove(struct platform_device=
 *op)
>  	/* disable interrupt, so there are no nasty surprises */
>  	out_8(&regs->alm_enable, 0);
>  	out_8(&regs->int_enable, in_8(&regs->int_enable) & ~0x1);
> -
> -	irq_dispose_mapping(rtc->irq);
> -	irq_dispose_mapping(rtc->irq_periodic);
>  }
> =20
>  #ifdef CONFIG_OF

[Severity: Medium]
Can removing irq_dispose_mapping() without reordering devm_request_irq()
cause a use-after-free of rtc->rtc during teardown?

In mpc5121_rtc_probe(), both interrupts are requested via devm_request_irq()
before rtc->rtc is allocated via devm_rtc_allocate_device().  Previously,
irq_dispose_mapping() cleared the handler and ran synchronize_irq() via
irq_domain_disassociate() before devres teardown started.

With irq_dispose_mapping() removed, devres runs in LIFO order and frees
rtc->rtc while both IRQ handlers are still registered:

CPU0                                  CPU1 (<hardirq>)
mpc5121_rtc_remove()
  ...
devres_release_all()
  devm_rtc_unregister_device()
  devm_rtc_release_device()
    rtc_device_release()
      cancel_work_sync(&rtc->irqwork)
      kfree(rtc)
                                      mpc5121_rtc_handler()
                                        rtc_update_irq(rtc->rtc, ...)
                                          pm_stay_awake(rtc->dev.parent)
                                            <-- use-after-free
                                          schedule_work(&rtc->irqwork)
  devm_irq_release()
    free_irq(...)

This window is reachable on driver removal because mpc5121_rtc_remove() does
not clear a latched regs->int_alm or synchronize IRQs, and clears
regs->alm_enable before devm_rtc_unregister_device() prevents concurrent
alarm ioctls.  It is also reachable if devm_rtc_register_device() fails,
where mpc5121_rtc_remove() does not run at all.

Because rtc->rtc stays non-NULL, rtc_update_irq() dereferences freed
rtc->dev.parent and enqueues freed rtc->irqwork.  Allocating rtc->rtc with
devm_rtc_allocate_device() before calling devm_request_irq() ensures devres
runs free_irq() before freeing rtc->rtc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org?part=3D4
