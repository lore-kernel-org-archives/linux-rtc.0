Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979670;
	b=vGUj9zRgobM/5MDRwgDslxN+7gg3+NH4jJjulMzz/imS/JaKa/QwEY6QR350ogHQd3zC
	 ahJzpxyH2mjxHbD82TVIky2RgvlxJw9yr90P41YkHsuLKbtBkT1AcqppViO+8jNhMAskK
	 KbTezYgo3D4de6igCyLhWH1ufzXgGINCrSwyBPNnZUY+g0818s/xqUkb/YhIFM8av97UF
	 tzseaWfbxGngWUMo+mIlUnFtiOl94gDvH+wC1c5FN0mB79UD+F+p6jnHZrSqXEBcYCpKI
	 ACERHWT+CAdHxOA54xOMMwrAx3pyiQqcFJtIoDxKb/+7IsSXiJBS/hOZqBzFtLmjqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BkxPTVcaB5+4LvjtdpkBB1k5MCwsIExNJGMeWEGAkmw=;
	b=XyL7ZEyUj/cYh+rOJWFQsCojBO0Acjn9nM7mIwgh8MmyznfUHsXDi6RWolVJdBBGh5tB
	 QAHob1MFYlhfpr3cwEhy06bb1bUWRv0mpLqIjerWAhPlXbSA2eAnUrEB4uiIdwOLgfHBr
	 7rQhhaE3Nfv6MA+yT5eGfjDm5FrlDQeNwhsUNlLK6p99FHaRGAbvkMJc+j1T6k+BV8r5G
	 hDs7a/r40GLVHmxQDYSbYnTFbSVQRNdV8JToHfQt5Y5Wqw6pqtPAfDoT/vpFIR6fkcduO
	 em8CONAE19VEDGxYbkMBfZO4klGgrljYYemG7YLhg/Udt6iO56XnuUSJaE3SFfy8PCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E1aQlnr/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3068A606A687
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 09:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1aQlnr/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3081F00A10;
	Fri, 11 Dec 2026 09:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979669;
	bh=BkxPTVcaB5+4LvjtdpkBB1k5MCwsIExNJGMeWEGAkmw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E1aQlnr/noT6C6SyeAG+XKkgk/1LwbrB7Mllz8Ava6cqeUcPnCm8egGDcNfqmBOTD
	 9U9M2Lr4nnI8wXG0nK9xGxVLv2EvKR2uXYE8yYdbQt/erN7Lk5ByYtRFFcMHWVBxI3
	 F8PcgLaNGR9ng4UxzQ+HnROVoJ4YxYD2naKI5O2PYQTnwTQYY3JkcO5+K9gCu6hwyW
	 /Qt+LeVNOenZ9IC0PMQG5pSes0g2qZ0wTjwRjaOzFb1J2cFPrkmWz74huMV478/wZ6
	 Vi9jSOnqVWxhvNFvuYPd1wR3r/ZKv5gD6TwcWL3fztF4SKus9lfSNBGbt0aVEq4zac
	 HniWlxCcm+GEg==
Message-ID: <sashiko-outbox-262945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: atcrtc100: initialize the alarm work before
 requesting the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211085006.452223-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211085006.452223-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 09:01:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rtc: atcrtc100: uncancelled rtc_work causes UAF in
  atcrtc_alarm_clear()
- [Medium] rtc: atcrtc100: late rtc_dev->ops assignment races with alarm
  IRQ in probe
--

commit b76e7015b6d536de225531da5537a04b9867eb60
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

rtc: atcrtc100: initialize the alarm work before requesting the IRQ

This commit moves RTC device allocation and rtc_work initialization in
atcrtc_probe() ahead of devm_request_irq() so that an early alarm
interrupt does not schedule uninitialized work.

> diff --git a/drivers/rtc/rtc-atcrtc100.c b/drivers/rtc/rtc-atcrtc100.c
> index 25183331a158d..2b77a945253cb 100644
> --- a/drivers/rtc/rtc-atcrtc100.c
> +++ b/drivers/rtc/rtc-atcrtc100.c
> @@ -301,6 +301,14 @@ static int atcrtc_probe(struct platform_device *pdev)
>  				     "Failed to get IRQ for alarm\n");
>  	atcrtc_dev->alarm_irq =3D ret;
> =20
> +	atcrtc_dev->rtc_dev =3D devm_rtc_allocate_device(&pdev->dev);
> +	if (IS_ERR(atcrtc_dev->rtc_dev))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(atcrtc_dev->rtc_dev),
> +				     "Failed to allocate RTC device\n");
> +
> +	set_bit(RTC_FEATURE_ALARM, atcrtc_dev->rtc_dev->features);
> +	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
> +
>  	ret =3D devm_request_irq(&pdev->dev,
>  			       atcrtc_dev->alarm_irq,
>  			       atcrtc_alarm_isr,

[Severity: High]
Can an early alarm interrupt cause a use-after-free in atcrtc_alarm_clear()
when a later probe step fails or the driver is unbound?

Once devm_request_irq() succeeds, a pending alarm IRQ triggers
atcrtc_alarm_isr() and schedules rtc_work.  If device_init_wakeup(),
dev_pm_set_wake_irq(), or devm_rtc_register_device() then fails (or the
device is later unbound, since atcrtc_platform_driver has no remove
callback), devres teardown calls free_irq() without cancelling rtc_work:

CPU0 (probe)                        CPU1 (kworker)
devm_request_irq()
  <hardirq> atcrtc_alarm_isr()
    schedule_work(&rtc->rtc_work)
device_init_wakeup() fails
devres_release_all()
  free_irq()
  rtc_device_release()
  devm_regmap_release()
  devm_kfree(atcrtc_dev)
                                    atcrtc_alarm_clear()
                                      guard(rtc_ops)(rtc->rtc_dev)
                                        <-- use-after-free

atcrtc_alarm_clear() then locks the freed rtc_dev->ops_lock and accesses
the freed regmap and unmapped MMIO space.  Using devm_work_autocancel()
between devm_rtc_allocate_device() and devm_request_irq() would ensure
LIFO devres unwind calls free_irq() first and cancel_work_sync() before
freeing rtc_dev, regmap, and atcrtc_dev.

[ ... ]

> @@ -332,7 +334,6 @@ static int atcrtc_probe(struct platform_device *pdev)
> =20
>  	atcrtc_dev->rtc_dev->ops =3D &rtc_ops;
> =20
> -	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
>  	return devm_rtc_register_device(atcrtc_dev->rtc_dev);
>  }

[Severity: Medium]
Does leaving rtc_dev->ops assigned here race with an alarm IRQ firing
after devm_request_irq()?

Because rtc_dev is now non-NULL when the IRQ goes live, an early alarm
interrupt calls rtc_update_irq(), which schedules rtc_timer_do_work().
rtc_timer_do_work() reads rtc->ops under ops_lock in __rtc_read_time()
while atcrtc_probe() writes rtc_dev->ops without holding ops_lock:

CPU0 (probe)                        CPU1 (kworker)
devm_request_irq()
  <hardirq> atcrtc_alarm_isr()
    rtc_update_irq()
      pm_stay_awake()
      schedule_work(&rtc->irqwork)
                                    rtc_timer_do_work()
                                      mutex_lock(&rtc->ops_lock)
                                      __rtc_read_time()
atcrtc_dev->rtc_dev->ops =3D &rtc_ops     if (!rtc->ops)  <-- data race

In addition, if the IRQ fires after device_init_wakeup() and
rtc_timer_do_work() observes rtc->ops =3D=3D NULL, __rtc_read_time() returns
-ENODEV and rtc_timer_do_work() returns early without calling pm_relax(),
leaving the wakeup source active and blocking system suspend.  Assigning
atcrtc_dev->rtc_dev->ops =3D &rtc_ops before devm_request_irq() avoids both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211085006.4522=
23-1-yuanfuxie@stu.pku.edu.cn?part=3D1
