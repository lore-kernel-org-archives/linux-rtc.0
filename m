Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594872;
	b=yB0q4/UO5XDLhmQe9i8erAqJmqOxdZvqPIt7yQQVcqgOFdmW5wJSqWWcg2gpuVr1J7bX
	 kQrNkIa+HBsRrGRjTjLYXGsG5RxYY33IwzgLMpk1fjJRlzLU4GT2WnQ9N0oVyEav9wuSn
	 101jY/YqYmb1cZODcWFbg2YMEy3CN79NP/UUVwqLeXxc4d36rAFx/JpbwF5Yh4X6Unk5z
	 b866sOjXK3E5zCjTmrumCeBXpl98vKrXwwVWO5E2votgpie74T+a7oXEjT7hHS3A9UNL2
	 S6Ajb0ucISj+I8CoRoNCr3dBrot0CbNcRpls2VNlu+aPN1ts8oRXT75OPM0OwQoMitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5xS09XNSULhvfolGzzunIMssuZxc6wXSNBxrUhBzOaQ=;
	b=DK12Kt01CABGMitU3t5bkVeva42ZCAqUmyJCzJVnNVjqFimdSnwD6lt+F5MO/LuO/M5I
	 lX62aXD2i0/wowt8/U4OM8ZSt7YPykCC5Dl5/e/HTYugZUcard1Bd94RSMiZSE6Aw3tjz
	 82FyK/vp+u6dlSpsoEZr3NHyG3BSdeoz6IXfDO1pGu9v3mrNohUnWuGqIDQE8R+Ib8vdD
	 47cG5eAdF7qUwiOCnYP+DksdUnLeRcbhHBdxziUOIHr+d9IMo1CYHHQXTOwSd4B0HcICb
	 hW4zm0JPcXtlJFnKIGwcJNC/xDI0ygL9OrFeAUU7YSpL6JxFX+aDdv/ZiMXfFSinKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAv9qIW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E01606A32D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrAv9qIW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A042A1F000D9;
	Fri, 18 Dec 2026 11:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594871;
	bh=5xS09XNSULhvfolGzzunIMssuZxc6wXSNBxrUhBzOaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrAv9qIWBvw5mDBc6MGDJUntjnleV0f2S4kC6wvNh5pwTtsvj9GUv4tYct4P6d2BX
	 8HR5wchnXFJ5HfxVOfHTOZWmGwJXLbgQd40Y6elhYWzDdvFQdbGT4dZ1paCGnEZo0h
	 ju3geQw24/b+YSkQGVpHFELLSiE09HSNsvcWCEprAGtDY2sAxcr2Lupupjjn3e4G9n
	 feoZE4j8p79glBucVsJHCRnQXSdNLmZB8mWYHQnJcj/8Pk3vDGeg8nZs17AHfIRT7+
	 AggpdygZs5lfoPqi3TlYKuzXiLlogmzKj2mpPRW67LRcDPCLfRtOvrvroetaeW+9aB
	 bv5pRNnP0xSaQ==
Message-ID: <sashiko-outbox-277520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer
 once the service is up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-4-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
 <20261218-gio-framework-rtc-driver-2026-10-12-v6-4-b1cb790c2d66@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:54:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] soc: qcom: pmic_glink_gio: unused variable ret in
  pmic_glink_gio_probe()
- [Low] soc: qcom: pmic_glink_gio: non-freezable wq creates consumer
  during suspend
--

commit 69bb9b8df6ec987d73fe56db85fd1a7490dad51a
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up

This commit creates the "rtc" auxiliary consumer device from
pmic_glink_gio_init_work() once the PDR service comes up, and adds
consumer_lock to serialize consumer creation against
pmic_glink_gio_remove().

> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_gl=
ink_gio.c
> index 7cbdc1f5c8c4f..312f2242538a1 100644
> --- a/drivers/soc/qcom/pmic_glink_gio.c
> +++ b/drivers/soc/qcom/pmic_glink_gio.c

[ ... ]

> @@ -329,12 +333,61 @@ static void pmic_glink_gio_init_work(struct work_st=
ruct *work)
[ ... ]
> +	guard(mutex)(&pgio->consumer_lock);
> =20
> -	if (pgio->removing || !pgio->service_up)
> +	if (pgio->removing || pgio->rtc_aux)
>  		return;
> =20
> -	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
> +	pgio->rtc_aux =3D devm_pmic_gio_add_consumer(pgio->gio, "rtc");
> +	if (!pgio->rtc_aux)
> +		dev_err(pgio->dev, "failed to add RTC consumer\n");
>  }

[Severity: Low]
Can devm_pmic_gio_add_consumer() run during system suspend after
dpm_prepare() has already prepared pgio->dev?

pmic_glink_gio_probe() allocates pgio->wq without WQ_FREEZABLE, so
suspend_freeze_processes() does not drain or freeze init_work.  If suspend
starts while init_work is still pending before pgio->rtc_aux is created,
device_add() can run beneath a prepared parent:

CPU0                                CPU1 (kworker)
suspend_freeze_processes()
  (pgio->wq not frozen)
dpm_prepare()
  pgio->dev->power.is_prepared =3D true
                                    pmic_glink_gio_init_work()
                                      devm_pmic_gio_add_consumer()
                                        device_add()
                                          device_pm_add()  <-- warns

device_pm_add() then logs "parent %s should not be sleeping" and adds the
new child to dpm_list mid-suspend.  Passing WQ_FREEZABLE to
devm_alloc_ordered_workqueue() avoids this by draining init_work before
dpm_prepare() and deferring new work until thaw_processes().

[ ... ]

> @@ -470,6 +523,7 @@ static int pmic_glink_gio_probe(struct auxiliary_devi=
ce *adev,
>  		return -ENOMEM;
> =20
>  	pgio->dev =3D dev;
> +	mutex_init(&pgio->consumer_lock);
>  	spin_lock_init(&pgio->lock);
>  	init_completion(&pgio->ack);
>  	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);

[Severity: Low]
Can the unused local variable ret in pmic_glink_gio_probe() be removed?
It is never assigned or read, which triggers a -Wunused-variable warning
and breaks builds with CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gio-framew=
ork-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com?part=3D4
