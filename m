Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051346;
	b=I+B92I3eAq80X4hgFBWJqSuJ+6iLz7f8D6xuOU47SFzgEwcIF4bFs6c0fvgMZdGTnzja
	 C+s415fUJX8HdCdWpMBgbqeW80x6hGEIPal159ZY80V7ChDeX9C1pC1aTpTWn//Tdzz+Y
	 nJ+CFGl5+LvxKU/oDyK1LUX3OMz1jJHGDtrICKU7KxkC31+0cVNFCZ+hLnrpMgpKlzRSZ
	 dXqwFcpESX9z/ktWg1v6xpONYBSKkBrbiiHOZoFAkLOOEDz2FxIf45uneO0YyYGGqE/9y
	 8fOl2e8DEYQ4yal6mGIuUGuzudfcu6Lt9VBipfOL6CNz0J+HsoP8MzYFGm9XQ0weyUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zetKYAwb1qgu0hSF7K3DObwOQKgaEHcyKCWTGZM7W7Q=;
	b=M/WpdbU0qDcoi2coxPAK6ihXUU55z5OZXnqKY3a+ngmFbKuboDVy807fAGbc0f5pCDB/
	 iK72GhMWDbGI7cnnUgshVwaycT8rw3/s0mHBiEBOemA7rgEw0Di+b9Ro1vgLe53tFmDdQ
	 heBiEc0RNh9Emrx7JWxqIBs75vI7+0J0r7YX58ruQIu+VkBU3wSjc8T8JjHH8LaNVsuLv
	 yBlpATWB/D4StEEdFB80Vagsh1+kwrxLXhDAq6wo+A1Abw1u/ZSm2FgddmW2EmB4Pe9NN
	 e/wDrp3EpM+n4dDqMKgfFoBwLGzBr117e0qVED1tfmnl5hgx2NVSC2LXRVjaCd3cxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM4pOfAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA98860A260D
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 04:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM4pOfAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312D41F0156D;
	Sat, 12 Dec 2026 04:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797051346;
	bh=zetKYAwb1qgu0hSF7K3DObwOQKgaEHcyKCWTGZM7W7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SM4pOfAPjxnClTWhVe0F5Uzqwuv8sc7HC5zb7vYE7a7a4XYaBjAVxw/e5rdv4f/W8
	 CrUwTjyYOcmZipYRzf4TFsZwRIUOq1fFsK/VB/QQdihEriTPzynkk9iakVSMKj07TA
	 PVUsj9dOQe8sQDX9kzIuXThM1BwFHuRijx/x0liw1Ss0URVVP5x8QcELtbPoLOp8kR
	 csKoGwm3iRVDpolMJ1FCRRS7lJf9Ys94hbf4Wkr6OLLCn7NVzuofdNqaf898x6nO3s
	 K7EzJHTrD3ds9Vkjd/SpjTQ+A9nDqO6uN8GM8ki6oI2PtqlMmu4YbMycwgG1IGD7yJ
	 +kIerWd4+PAww==
Message-ID: <sashiko-outbox-265035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: m48t59: request shared IRQ after drvdata and lock
 init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 04:55:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: m48t59: devm_request_irq() precedes rtc->ops init and
  registration
--

commit 52286322d0c8d49c79e1134426a47f014f820fbd
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

rtc: m48t59: request shared IRQ after drvdata and lock init

This commit moves devm_request_irq() in m48t59_rtc_probe() after
devm_rtc_allocate_device(), the pdata->offset switch, spin_lock_init(),
and platform_set_drvdata() so the shared IRQ handler does not run before
drvdata and lock initialization.

> diff --git a/drivers/rtc/rtc-m48t59.c b/drivers/rtc/rtc-m48t59.c
> index 1208ebfc7a7f0..355b40e5e5a1d 100644
> --- a/drivers/rtc/rtc-m48t59.c
> +++ b/drivers/rtc/rtc-m48t59.c

[ ... ]

> @@ -438,6 +430,14 @@ static int m48t59_rtc_probe(struct platform_device *=
pdev)
>  	spin_lock_init(&m48t59->lock);
>  	platform_set_drvdata(pdev, m48t59);
> =20
> +	if (m48t59->irq !=3D NO_IRQ) {
> +		ret =3D devm_request_irq(&pdev->dev, m48t59->irq,
> +				       m48t59_rtc_interrupt, IRQF_SHARED,
> +				       "rtc-m48t59", &pdev->dev);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	m48t59->rtc->ops =3D &m48t59_rtc_ops;
>  	m48t59->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_1900;
>  	m48t59->rtc->range_max =3D RTC_TIMESTAMP_END_2099;

[Severity: Medium]
Can m48t59_rtc_interrupt() still race with the rest of m48t59->rtc
initialization here?

If M48T59_FLAGS_AF is already set in the battery-backed RTC when the
shared IRQ fires after devm_request_irq(), m48t59_rtc_interrupt() calls
rtc_update_irq(), which calls pm_stay_awake() and schedules
rtc_timer_do_work():

CPU0                              CPU1
m48t59_rtc_probe()
  devm_request_irq()
                                  <hardirq> m48t59_rtc_interrupt()
                                    rtc_update_irq()
                                      pm_stay_awake()
                                      schedule_work(&rtc->irqwork)
                                  rtc_timer_do_work()
                                    __rtc_read_time()
                                      if (!rtc->ops)  <-- returns -ENODEV
  m48t59->rtc->ops =3D ...
  m48t59->rtc->range_min =3D ...

__rtc_read_time() reads rtc->ops (and range_min, range_max, and
offset_secs via rtc_add_offset()) concurrently with the unlocked writes
in m48t59_rtc_probe() and rtc_device_get_offset() inside
devm_rtc_register_device().

If __rtc_read_time() sees rtc->ops =3D=3D NULL, rtc_timer_do_work() returns
early on -ENODEV without calling rtc_alarm_disable() or pm_relax(),
leaving the alarm armed in hardware and the wakeup count imbalanced.

Moving devm_request_irq() after devm_rtc_register_device() and
quiescing any stale alarm interrupt first would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212044306.2938=
291-1-yuanfuxie@stu.pku.edu.cn?part=3D1
