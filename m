Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985589;
	b=1R6YMWfFJW7jfiutHRp2dfIMIrxsMvj2+u/bcAyL3T5ac8F3yfyHC/oMIcaxRNMKG1xu
	 +Wdf/k5KIygFP041PUOBH+v6DIrX1mJeIzVMHEDIvneG5plziy3h5iTIwh5//7bTrFgeJ
	 aT3kuV8cHPeUyzK9rxZYdEl+t0jgebWzCoK9Keihm+x3EdJnQBmCOh44AqO0l3tFcvGjr
	 eHYx0VA/vqnG8Sk03e7kV8jpWUeddGrvA3BIJEE+hXVDU6MgHuO7Cf3LY//EjYjDFDC8G
	 rc+ROeSJIQsvwoq4F/G9x8gZW5HTiVF0hOSN5YBZ1WOJ0+fM7rAZ1gxMXksmQ29IL+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Kk2ADieIM3FOgnKbyqFng+1oQJ1q04pvgKRYgynbnD8=;
	b=r6MNtDJxLxPNDKK9aGqk65Btuv1gFH0Q49jXEOVt43C5R+9zkv6XAXifNFhYlW/RVQ9Y
	 cBuSYPOtlofUJAm+t3tnW02gROC21oxoDaTbxKLa4tfXuuf4cZfNV6ugg9oNgDn/yjUvh
	 3tmYYBTPAjhS93uwVr26hjYU92hi3WH5yYQJHuShjnnBKRAt9YE6xJY09f+8VHl35HKuv
	 gYATmUhfVwakPcuu4boQs6Mu9nJY/VUu+Kr/LIlQDNdfNuLp0D1IwFTMiCJOgDHluGUlf
	 MbnvW/ebugGMYQq0Dg1z78QZuLS+Seyi3HS9bGTEeVU+1ZKcGN+NsjPyHEUGoQeKj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnawzNho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6195A606A31A
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 10:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnawzNho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47A01F0092B;
	Fri, 11 Dec 2026 10:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985589;
	bh=Kk2ADieIM3FOgnKbyqFng+1oQJ1q04pvgKRYgynbnD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZnawzNhoSpFp3mTWiUhRu2dvxSywX1/t+xbj68bTqOCMaRbFvJIqYfyuqxSraIbzR
	 VdXobEXXMuOhnXWU86JJwQS4vD78JGVPjbUP66cVTcHXnjjbAJWglg0obns6WEqb6P
	 V1jBDgAnotajmWx5+t4im9pVvvpS0nLTQng+V64OWZgLmbONi2/eyvtZ/4L3hBbgPs
	 sNyoQVYiqh2/gAkWQt+OebPalU+v+i4bouyOKsRkbAo0/ZeCJgw1B+kcpGmXA4qKuo
	 tWaNM4A76hSFzmFKOv5DERd0XAFGO+KFLXwlj6D9Uf4UKP5s2sLWhTRxEa/r6yPgrZ
	 Bv5ttwoUCvCTQ==
Message-ID: <sashiko-outbox-263123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211101227.687542-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-262948@kernel.org>
 <20261211101227.687542-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 10:39:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: sunplus: sp_rtc_probe() tears down HW before RTC
  unregister on IRQ error
--

commit 5473433ea37fbca23098c860317db97c3651fbaf
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe

This commit moves devm_request_irq() in sp_rtc_probe() to run after
devm_rtc_register_device() so the interrupt handler cannot fire before the
clock, reset, wakeup, and RTC device are initialized.

> diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
> index aeff6f1d259f2..0a02bb169aa00 100644
> --- a/drivers/rtc/rtc-sunplus.c
> +++ b/drivers/rtc/rtc-sunplus.c

[ ... ]

> @@ -286,6 +281,11 @@ static int sp_rtc_probe(struct platform_device *plat=
_dev)
>  	if (ret)
>  		goto free_reset_assert;
> =20
> +	ret =3D devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handle=
r,
> +			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
> +	if (ret)
> +		goto free_reset_assert;

[Severity: Medium]
If devm_request_irq() fails here, does jumping to free_reset_assert tear
down the reset and clock while the registered RTC device is still live?

devm_rtc_register_device() exposes /dev/rtcN immediately and defers
devm_rtc_unregister_device() to devres cleanup.  On error, sp_rtc_probe()
asserts reset and disables the clock before returning, while
devres_release_all() only runs afterward in really_probe():

CPU0                              CPU1
really_probe()
  sp_rtc_probe()
    devm_rtc_register_device()
    devm_request_irq() -> err
    reset_control_assert()
    clk_disable_unprepare()
                                  sp_rtc_read_time()
                                    readl(...)  <-- clock off, in reset
  device_unbind_cleanup()
    devm_rtc_unregister_device()

A concurrent caller such as udev or hwclock reacting to the device add
uevent can invoke sp_rtc_ops callbacks and access sp_rtc->reg_base while
the RTC is held in reset and clock-gated, risking bus hangs or external
aborts.

Because device_init_wakeup() already ran earlier in sp_rtc_probe(), this
error path also leaves the wakeup source enabled on the unbound platform
device.

Managing the clock, reset, and wakeup with devres (devm_clk_get_enabled(),
devm_reset_control_get_exclusive_deasserted(), and
devm_device_init_wakeup()) before devm_rtc_register_device() ensures
teardown runs in reverse order after the RTC device is unregistered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101227.6875=
42-1-yuanfuxie@stu.pku.edu.cn?part=3D1
