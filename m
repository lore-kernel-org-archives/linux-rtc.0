Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568223;
	b=Tj7MBLHDUo/90I+Qj7enhco9e9izirkzt2GvvZWIi1qHdGPbzofvZRuk2SOZC7iy3QTS
	 O6OaY9McrKLi0JEZ5rA+sG31VJiMrWI8OReq3ORazYYEUTPFNdWN+L/edaXi776qgMYMr
	 ckfl8fVASYVZTYi2QdjmSXkBRts99J/s7jlGCsQD5ZlVRNGtGu8D3zqBJ1w2OWntJFnK8
	 XgKQMR8KcOs7v9TfpOfpPpmQC3mJfjOaD8Plp6XExgEogaUASYmBiMjJWOUnNlUPkDvVK
	 sYOWkMsI+S4SZ+ClBSbYkDITQtdk+eFyDFK0P9bNuNL8TIBVeuqnC2kQtXplntgI6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9aLc7PUdPZtpJWTlLujCJbeGNix9DN5vLaOe2cquZ/g=;
	b=viOrPCBgmQJGMq9SrsmLV3HUWFN4qgtFU842ezcN1oWchL14lxSBh+DRwDdrlD2mY1Pg
	 EARSomR+rjgoC0wrfMPaRp+v0LuDdfaUbs2bICVxAoiHpj0IQKkT6Dkt2yYE7u4AZKb3u
	 ZWPxkKpoGt33qu59OkY1LGaiXvsfz7WQbhXx6755EmyfMMi6UrOdM3juk/iulAHtCRMkw
	 WUVffNnC/+AxR8e/YiHfrLuk9E+uvqgk2wL2XY/FcDksFoVT5bXmQVGiCVMiE0+d/1x4U
	 rU+1cONnIfFmdSKsQcAtYpK9deSfXyo/SN2Ql0yw9ASmUPRlZuOSsgIZZJgBhsShu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1K6t6ue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7049D606A31D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1K6t6ue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1B5F1F000D9;
	Fri, 18 Dec 2026 04:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568223;
	bh=9aLc7PUdPZtpJWTlLujCJbeGNix9DN5vLaOe2cquZ/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d1K6t6ue5QR3rcepLbJYNk9E65fF2qu8dzZU51tMQFUzHUbicbXtgVg2iIqiyqpOX
	 0/1UE4pNUOBNjQQkqujPUmvd6QLlizdv+Di8DJCW/BhgMZ95yqtgDCuEbL2o4u76Je
	 9abzR0v2fuJekeJtM9IiNSVNWFoOzRJ8p4lZhhVxLKKCVRlEYRVebaZP/VRl60Pnk7
	 0mZ5KOogOBLzsrqLleef81fLbODUm2ex7S/AQX6zuqlEWxcmU/AULBWuYC7/yJ6olT
	 z2uadi1u9iDOlfvwBifMC0n5eyE7SG84QCaj8x6YlN9B6Ok6HK5qQ126eg3l9xjID9
	 h25kzrOEZ7qiw==
Message-ID: <sashiko-outbox-276696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/4] soc: qcom: Add pmic-gio GIO framework driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-1-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
 <20261217-gio-framework-rtc-driver-2026-10-12-v5-1-28d08690b655@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 04:30:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: pmic_gio: missing sync and barrier in
  pmic_gio_set_state()
--

commit 62b43d89b3183d65dc29cc5ae0c55091de56264c
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: Add pmic-gio GIO framework driver

This commit adds the Qualcomm PMIC GIO framework driver, providing a
regmap abstraction over transport-supplied read/write ops, a virtual
irqchip for firmware alerts, and state tracking with atomic notifiers for
auxiliary consumer drivers.

> diff --git a/drivers/soc/qcom/pmic_gio.c b/drivers/soc/qcom/pmic_gio.c
> new file mode 100644
> index 0000000000000..15f18191d2421
> --- /dev/null
> +++ b/drivers/soc/qcom/pmic_gio.c

[ ... ]

> +void pmic_gio_set_state(struct pmic_gio_device *gio, enum pmic_gio_state=
 state)
> +{
> +	bool online;
> +
> +	if (!gio)
> +		return;
> +
> +	online =3D state =3D=3D PMIC_GIO_STATE_UP;
> +	if (READ_ONCE(gio->online) =3D=3D online)
> +		return;
> +
> +	WRITE_ONCE(gio->online, online);
> +	atomic_notifier_call_chain(&gio->state_notifiers, state, gio);
> +}
> +EXPORT_SYMBOL_GPL(pmic_gio_set_state);

[Severity: Medium]
Can a consumer miss a PMIC_GIO_STATE_UP or PMIC_GIO_STATE_DOWN transition
when racing with pmic_gio_set_state()?

On arm64, pmic_gio_set_state() writes gio->online and then walks
state_notifiers locklessly under rcu_read_lock() with no smp_mb().  A
consumer calling devm_pmic_gio_register_notifier() (release-only unlock)
and pmic_gio_is_online() (unordered READ_ONCE()) has no paired smp_mb().

CPU0 (transport)                   CPU1 (consumer)
pmic_gio_set_state(...)
  WRITE_ONCE(gio->online, true)
                                   devm_pmic_gio_register_notifier()
                                     atomic_notifier_chain_register()
  /* no smp_mb() */                  /* unlock is release-only */
  atomic_notifier_call_chain()     pmic_gio_is_online()
    sees empty state_notifiers       READ_ONCE(gio->online) -> false
                                       <-- transition missed

With store-load reordering on both sides, the notifier walk can miss the
newly registered block while pmic_gio_is_online() reads stale
gio->online.  The consumer is then permanently stuck thinking the
transport is offline, or online while transfers fail with -ENOTCONN.

pmic_gio_set_state() also lacks internal locking or a documented
caller-locking contract.  Two concurrent callers can interleave between
WRITE_ONCE(gio->online, online) and atomic_notifier_call_chain(),
delivering out-of-order notifications that disagree with gio->online.

Serializing state updates and coordinating them with notifier
registration (or pairing smp_mb() barriers with serialized state
transitions) would close both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-gio-framew=
ork-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com?part=3D1
