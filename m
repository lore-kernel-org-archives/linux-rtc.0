Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539870;
	b=zEHx3+4jZmd4dFa0mK9xLCdhtKKh+Dd3pLHP20fQXATaMo7n5UvglRCMaLpPCKVEZW/d
	 XyRQ1hLi1VrtFaLpRsYeEF0PMy/yaY4KR+q54+Mhdb6C8VRgNAOhskYThRUhJq0POewz1
	 CXUM+LNoPrIvWlznAv/Dz4JHeFtUmNv2nRmcI8U7VNQRyMSYIT+q0JmgNiEKQtz8QYpjp
	 k1sJxK8EcaxxO+r8blKWpB5kZxxfgZnYOuZNCQGzwobrDeOnffzRPEUgVnF8OYt97whwI
	 gwKTjhM6cT0cvAg5uKns75gtPaU/T2hqd8quSvx1KZG1bvtAlni+FeGu25Y4MHNukYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZRjzUrpjAKimLNVLkzZnait/pDvkBuxYJuZu0Qvob0Q=;
	b=qLA1hXDAD+Y6oDT4jWW+hklOjwDVK05AQYwvGureoKl48SGd2htyFvQTC+7k97/AOFeQ
	 K1VmGmGbxGSJv04RLg0QljrfiSmvGAF2MW18oyinEqh9lUHiB/Jgl78XkJ0T3xlu87bGE
	 h/JLxy96N4wm9UIYrlmDqL1zwyint9pqHPzQwcWN6ULSqj0lCYNSqW8iccKw7w2p3bD4l
	 KJvlWu1/jT2FBgay8cTfUAIoFXoS8NdD3mwHjgJZA7/vbAaA9i4V+abZMg/cZUFtE6qjW
	 kLYm0XbSOuQXr1GuIePPGQTQ3xtyPoGs82p6jMpZAYk473h167L2qZ8MR7RTuygHqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4imy+Ix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6312606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4imy+Ix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5F21F000D9;
	Thu, 17 Dec 2026 20:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539870;
	bh=ZRjzUrpjAKimLNVLkzZnait/pDvkBuxYJuZu0Qvob0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J4imy+IxgWn9yKemOYWYfhq2rGb+t4XxYm4q1tTfuKVu+3c2qf0xoBQlmnwAnoUBE
	 8ta7qvbaFtwjxjKlrNvjvLPmA4d0EYi1hDjJkxkXL/ncGFnxrzU2m/EW7V42pO06ao
	 3/wLWM9Tcuz75jvtszC/w1x98YBjeK/FBrhG+pIajqhQ6mmkkWW/Kb2QtPFjhrRJrR
	 9emCsIpiJtLZbCJib44sAGg9w2r0RpByYlNrBf13zJaKo8RdCA8+YE3lKBz3EydWtu
	 22pVHx0XgCLADEjMQa9sZTEke5lH8sn/BpTq6rEWIzUF60ae7Ib1yJIyLPixOd9309
	 h9e7mztP0oTfw==
Message-ID: <sashiko-outbox-276188@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 03/10] rtc: ma35d1: allocate RTC device before
 requesting interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-4-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-4-lee@kernel.org>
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
- [Medium] rtc: ma35d1: leak wakeup_source when devm_request_irq() fails
  in probe
--

commit 14cd508b82b7ef8c1439553be11033fe0f76df21
Author: Lee Jones <lee@kernel.org>

rtc: ma35d1: allocate RTC device before requesting interrupt

This commit moves platform_get_irq() and devm_request_irq() in
ma35d1_rtc_probe() after devm_rtc_allocate_device() and rtc->rtcdev
initialization so devres releases the interrupt handler before freeing
the RTC device.

> diff --git a/drivers/rtc/rtc-ma35d1.c b/drivers/rtc/rtc-ma35d1.c
> index eb0da8b091dc9..beeef6db92d9e 100644
> --- a/drivers/rtc/rtc-ma35d1.c
> +++ b/drivers/rtc/rtc-ma35d1.c
> @@ -235,13 +235,6 @@ static int ma35d1_rtc_probe(struct platform_device *=
pdev)
>  			return dev_err_probe(&pdev->dev, ret, "rtc init failed\n");
>  	}
> =20
> -	rtc->irq_num =3D platform_get_irq(pdev, 0);
> -
> -	ret =3D devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
> -			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
> -	if (ret)
> -		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");
> -
>  	platform_set_drvdata(pdev, rtc);
> =20
>  	device_init_wakeup(&pdev->dev, true);
> @@ -254,6 +247,13 @@ static int ma35d1_rtc_probe(struct platform_device *=
pdev)
>  	rtc->rtcdev->range_min =3D RTC_TIMESTAMP_BEGIN_2000;
>  	rtc->rtcdev->range_max =3D RTC_TIMESTAMP_END_2099;
> =20
> +	rtc->irq_num =3D platform_get_irq(pdev, 0);
> +
> +	ret =3D devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
> +			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");

[Severity: Medium]
Does this leak the wakeup_source when devm_request_irq() fails?

device_init_wakeup(&pdev->dev, true) is not devm-managed and now runs
before devm_request_irq().  On IRQ request failure,
device_unbind_cleanup() does not undo device_init_wakeup(), leaving wakeup
enabled and a wakeup_source attached to the unbound device.

Using devm_device_init_wakeup(&pdev->dev) would clean this up
automatically on probe failure and unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org?part=3D3
