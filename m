Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152542;
	b=KqsPRVhCCNNMTMQSrZ/TByqxdJ30V/YviehTtTE5TAwNd9NBFTsjhluLNi6cdvymPMQD
	 9Kg2eI2sW8eLveQGwGfmbYLWDlWZjb8mcqqAj9biwRYbV4dvlMelVcaqrktlUq5JM9zp4
	 ms2EO91lsc5xQVdcd4E/8S8i4ZfUaNGhBrftUkKuxXyY7BsmrNKNMF8Mou9kkfD32CELF
	 9PYiFGbKSwoE7U310cFnrqATwS5uGMk3hNnUVYti0kLFeSn/TJaKfXHH49Q2tiVpSJGhe
	 bZRTarOg1L/JOBrB8mOC89v6YSKF4FeuXMHg3O2DUQ2/NeZUiowNddKXsKSVLfq8jHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OQwGG6F331ldgbjD7ft/QN1V1B/lbz1A1oF/YaQgVuM=;
	b=pUxLUddfVwen7WfqIEBRakJDXToka1a6hhzTbFLDNmdS1L/ELbu8mqjsQHrOUQ/Fxc4i
	 CxOWF0avsGjvSLMt03oGITwKewdgjgqXocHh/JfoX5zWCAJZFzZic9ZJgXGRaTSIIjNoA
	 sLdZCh+SVG0f6E6LkgGw6EFhyLX1f4ffBRdebTuYFVW3T/GSLn0k+0df400kcaQWsiW66
	 GnSTnI5PLI7/yp7mYeLaA0pT6OQrZJ6VtjBpPra8s12GA3h1VaHNmnMyP+GPSwIc+dRGl
	 whfYxVQ/ydUG43BbsSwii3+eYFX779b0+ko+jhrc2SFT+288iibd6sCW8UTDsb3E5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdRjwz8Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83413606A31D;
	Sun, 13 Dec 2026 09:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdRjwz8Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1FE1F00936;
	Sun, 13 Dec 2026 09:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152542;
	bh=OQwGG6F331ldgbjD7ft/QN1V1B/lbz1A1oF/YaQgVuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hdRjwz8ZToVfdQo0gmQkpwFSM4y/raozTz6DlGH5sup52XAGkjtqbS++aeQJ2klYX
	 TCY8NBIFX0RfOOGmX8cP43R6HYzs4NJTppANm4TfK7QxWGYehPqI4Y7nmYHkqUIe7e
	 9311IX7ExBSbgEw9vlCODehv9xzGSwSH9tYSROpgKANyVJ0dKp2TJJz+9tmY/8+TRY
	 GBvLjlY+MiSftOGwqW3CiAhXFzytpdsiTi8B7yoxe+G/wEwJhoaScZB8MSZIa2+O9o
	 BDb7gXs9HTpyzaDpxOhu9Jg1yB+VWpXgzbQGy0nbCVN6V2Qk7vIfS3VrHihz/nj4mJ
	 uSaXekLYRu+LA==
Message-ID: <sashiko-outbox-266515@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] rtc: mt6397: Add a year offset and alarm quirks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261213-aries-rtc-v1-3-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
 <20261213-aries-rtc-v1-3-f47b95696e4f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:02:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: mt6397: NULL dereference in mtk_rtc_write_trigger()
  during probe
- [Medium] rtc: mt6397: race in mtk_rtc_irq_handler_thread() clobbers
  next alarm
--

commit 6c457f81fdf880bd7abc6311f84c988f798730c2
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

rtc: mt6397: Add a year offset and alarm quirks

This commit adds SoC data fields to support a configurable year offset,
BBPU alarm status resets, and non-oneshot alarm mode in the MT6397 RTC
driver.

> diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
> index 5bac0836f4fe7..840617635640f 100644
> --- a/drivers/rtc/rtc-mt6397.c
> +++ b/drivers/rtc/rtc-mt6397.c

[ ... ]

> @@ -52,6 +67,7 @@ static irqreturn_t mtk_rtc_irq_handler_thread(int irq, =
void *data)
>  		if (regmap_write(rtc->regmap, rtc->addr_base + RTC_IRQ_EN,
>  				 irqen) =3D=3D 0)
>  			mtk_rtc_write_trigger(rtc);
> +		mtk_rtc_reset_alarm_status(rtc);
>  		mutex_unlock(&rtc->lock);
> =20
>  		return IRQ_HANDLED;

[Severity: Medium]
Can calling rtc_update_irq() before disabling the alarm and calling
mtk_rtc_reset_alarm_status() race with reprogramming the next alarm?

mtk_rtc_irq_handler_thread() reads RTC_IRQ_STA unlocked and calls
rtc_update_irq() before acquiring rtc->lock.  When another timer is queued,
the work scheduled by rtc_update_irq() can run mtk_rtc_set_alarm() before
the IRQ thread acquires rtc->lock:

CPU0                                CPU1
mtk_rtc_irq_handler_thread()
  regmap_read(..., RTC_IRQ_STA)
  rtc_update_irq(rtc->rtc_dev, ...)
                                    rtc_timer_do_work()
                                      ...
                                        mtk_rtc_set_alarm()
                                          mutex_lock(&rtc->lock)
                                          regmap_update_bits(..., RTC_IRQ_E=
N)
                                          mtk_rtc_write_trigger(rtc)
                                          mutex_unlock(&rtc->lock)
  mutex_lock(&rtc->lock)
  regmap_write(..., RTC_IRQ_EN)       <-- disables newly armed alarm
  mtk_rtc_write_trigger(rtc)
  mtk_rtc_reset_alarm_status(rtc)     <-- resets BBPU after arming
  mutex_unlock(&rtc->lock)

This silently disables the newly armed alarm and resets the BBPU alarm
status out of order, causing missed alarms or wakeups.  Acquiring
rtc->lock before reading RTC_IRQ_STA and moving rtc_update_irq() after
mutex_unlock() would avoid the race.

[ ... ]

> @@ -385,6 +404,10 @@ static int mtk_rtc_probe(struct platform_device *pde=
v)
>  	rtc->regmap =3D mt6397_chip->regmap;
>  	mutex_init(&rtc->lock);
> =20
> +	ret =3D mtk_rtc_reset_alarm_status(rtc);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "Failed to reset the alarm statu=
s\n");
> +
>  	platform_set_drvdata(pdev, rtc);
> =20
>  	rtc->rtc_dev =3D devm_rtc_allocate_device(&pdev->dev);

[Severity: Medium]
Can mtk_rtc_reset_alarm_status() trigger a NULL pointer dereference if
mtk_rtc_write_trigger() fails during probe?

At this point rtc->rtc_dev is still NULL because devm_rtc_allocate_device()
has not run yet.  When reset_alarm_status is set,
mtk_rtc_reset_alarm_status() calls mtk_rtc_write_trigger(), whose error
path dereferences rtc->rtc_dev:

drivers/rtc/rtc-mt6397.c:mtk_rtc_write_trigger() {
	...
	if (ret < 0)
		dev_err(rtc->rtc_dev->dev.parent,
			"failed to write WRTGR: %d\n", ret);
	...
}

If the poll times out or the regmap read fails during probe, this crashes
the kernel instead of returning a probe error.  Moving
mtk_rtc_reset_alarm_status() after devm_rtc_allocate_device() (before
requesting the IRQ) avoids the dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-rtc-=
v1-0-f47b95696e4f@yahoo.com?part=3D3
