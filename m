Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979808;
	b=O6Cxkpje6HdLMABoMmgNbNPzgwMLtdwqCY5B/lccsA2pjiHjkf48hmqP4tR06FwIJgwT
	 ONTrW8lpJ7DmFMhVm20AxUMSu6xUWUXBWabVeCDrbhYkBbisDJDM/N9QcqR+xJOdR/U5c
	 uVy86WOCS1kVTJOH5g4EZ+58eounW4w//yl9GTcNWm84OlDOLpily/55g2hR1OjoNUJYx
	 EyMSNatVrbOZ0fPv/BQWO9eVTSssusOey3MYq/NeBiUeCBSyZ+7M6teNjGrwuCBAORJg2
	 F4UzlAUe4atcDds02WB5tluNylplwktE4936fC+o73LrFeCb1YChOxESH2InfixbVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979808;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o3QTBnBZkptW9/ttoh2gn4gimzxTlvfkumCbEMy7ENM=;
	b=lMlEkY6UNexrCE/HREObafqZ3oyICk/DZznqiVYopmTBt76TzKaqDb8I//Swo7qjxGQ5
	 dZ4Rthsz6CqoF+S8fp3i03Zj4Y2pCW03r83t2NY1XBdz8Ft/kjRpawgD1r48wbpXVCPMm
	 9ljVb7vpPaKbt1e/P8o/qP9wkZvfzJo3Y15lsbTsVG3RDIg2BYlxfnMT7S2g+ZDU87bhd
	 HDUHfCZprvezTXemytQsHPGm0qmrygHEMf5B7jIwmPq7JqVui22699CeHmREPNZK4N2FF
	 ia6uMe/XNvf8Ng6RB+6nuFwzYm2pPR04ek83B2C/15Z/pDR6BRPPlsY9vUcxB3wbpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMTYGDrE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5952A606A68E
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 09:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMTYGDrE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59AE1F0092B;
	Fri, 11 Dec 2026 09:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979808;
	bh=o3QTBnBZkptW9/ttoh2gn4gimzxTlvfkumCbEMy7ENM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AMTYGDrEFW1D6xoZSHnocOjx8UfAP1SSMReMe8Gufy8A39Wp8H4NVzTcuPaHyqlDg
	 29ug0WTnIqUZQ43a8ze+qlQV8NeXhNDaqFSZEvZqgFX4tivg8LnRjfX6omNqW0DUcO
	 jsviibHeC5dZNzRGN9PvsmlYRVYShi5RFbphGpSDLeIDMQyNHNmNoOpI85lhlApqa9
	 O9vfYR3Kh7jWXoHbvnX3yw83zFl8Gf3sZR9xYRn+tO1rvbooOK0y6yfCEBDfkIaT34
	 DaFusRtIph3wZoYhLuo1BXFgnUz3Xs6O2UyfKNBngWQz+GRBwPaiV3LYVkCbbN5ILT
	 k6FzILYj4lFJQ==
Message-ID: <sashiko-outbox-262948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211085046.453621-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211085046.453621-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 09:03:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: sunplus: devm_request_irq() remains too early in
  sp_rtc_probe()
--

commit 0473876b1aa520ef57aa9c40a5bfbe2e2a836942
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe

This commit moves devm_rtc_allocate_device() and dev_set_drvdata() ahead of
devm_request_irq() in sp_rtc_probe() so the interrupt handler sees valid
driver data and an allocated RTC device.

> diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
> index aeff6f1d259f2..3444a37c9206a 100644
> --- a/drivers/rtc/rtc-sunplus.c
> +++ b/drivers/rtc/rtc-sunplus.c
> @@ -246,6 +246,14 @@ static int sp_rtc_probe(struct platform_device *plat=
_dev)
>  	if (sp_rtc->irq < 0)
>  		return sp_rtc->irq;
> =20
> +	sp_rtc->rtc =3D devm_rtc_allocate_device(&plat_dev->dev);
> +	if (IS_ERR(sp_rtc->rtc)) {
> +		ret =3D PTR_ERR(sp_rtc->rtc);
> +		goto free_reset_assert;
> +	}
> +
> +	dev_set_drvdata(&plat_dev->dev, sp_rtc);
> +
>  	ret =3D devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handle=
r,
>  			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
>  	if (ret)
> @@ -270,13 +278,6 @@ static int sp_rtc_probe(struct platform_device *plat=
_dev)
>  		goto free_reset_assert;
> =20
>  	device_init_wakeup(&plat_dev->dev, true);
> -	dev_set_drvdata(&plat_dev->dev, sp_rtc);
> -
> -	sp_rtc->rtc =3D devm_rtc_allocate_device(&plat_dev->dev);
> -	if (IS_ERR(sp_rtc->rtc)) {
> -		ret =3D PTR_ERR(sp_rtc->rtc);
> -		goto free_reset_assert;
> -	}
> =20
>  	sp_rtc->rtc->range_max =3D U32_MAX;
>  	sp_rtc->rtc->range_min =3D 0;

[Severity: Medium]
Is devm_request_irq() still called too early in sp_rtc_probe()?

With devm_request_irq() still ahead of clock/reset setup,
device_init_wakeup(), rtc->ops initialization, and devm_rtc_register_device=
(),
a pending or spurious interrupt in that window can leak an active wakeup
source:

CPU0                              CPU1
sp_rtc_probe()
  devm_request_irq(...)
  ...
  device_init_wakeup(..., true)
                                  sp_rtc_irq_handler()
                                    rtc_update_irq()
                                      pm_stay_awake(rtc->dev.parent)
                                      schedule_work(&rtc->irqwork)
                                  rtc_timer_do_work()
                                    __rtc_read_time() -> -ENODEV
                                    return;  <-- skips pm_relax()
  sp_rtc->rtc->ops =3D &sp_rtc_ops

Because sp_rtc->rtc->ops is still NULL when rtc_timer_do_work() runs,
__rtc_read_time() returns -ENODEV and rtc_timer_do_work() returns early
without calling pm_relax(rtc->dev.parent), blocking system suspend until
another RTC interrupt completes rtc_timer_do_work() or the driver unbinds.

Running rtc_timer_do_work() concurrently with the rest of probe also creates
data races on sp_rtc->rtc->range_max, range_min, ops, and the offset fields
set by rtc_device_get_offset() in __devm_rtc_register_device(), and can
spuriously call rtc_alarm_disable() while __devm_rtc_register_device() prob=
es
pre-existing hardware alarms.  Additionally, requesting the IRQ here activa=
tes
it and allocates the RTC device before -EPROBE_DEFER checks on clocks and
resets.

Moving devm_request_irq() after clock/reset setup, device_init_wakeup(),
rtc->ops/range initialization, and devm_rtc_register_device() closes these
windows while keeping devres teardown order safe (free_irq() before RTC
unregistration).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085046.4536=
21-1-yuanfuxie@stu.pku.edu.cn?part=3D1
