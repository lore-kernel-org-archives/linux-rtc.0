Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540193;
	b=T9ZXQa9SwBt5w7PDNqAvSLz83j+q8PpNOPdQGKFN9uTG2Kcd0/N8sU8gfCJefsuT9vjA
	 pOqqfmWhD/FgXBq7jWK6AoEURg/61uVfqXIafDKLlle/UtT1sHDCH8IvN8Cqei/lqWyiP
	 ds0/lmcReGIOHvDZ0g5iuUiaUAuAulccmSiLT0Ir8SLOwPjfQDqLDLYSgeRzEo41u/UyK
	 eWKd/5nLfLC0Ppq3AIKd2im6rzhgM1ioyXT5F0kjRaFMdgLpG7KZ+x72GXy/WRHCOOrmq
	 LUXgivJrDQHKSs3vo9M4qzbQgw9St4OulZYGIMkHiWk+5eLE8/RNROUMCl+e8yKpULQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540193;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FuSfUUCvQJUfqbkVStneqiiaJvusLXaoBlou9v5Zrk0=;
	b=4uR/RMsQoyRJIN8O9CT/9jvvnccjjggAKEpCG/Xte0fvRnxngH6dxN0z+Ii3rsmnwQgz
	 Cgvo790ew0eV1sSMXm/e/qak4zwPZAS3VTngreRXK80X2XAMaS4n8UStWhfd2qhVfiylo
	 geneYWw0xrYnJ3zhwMdjY8gLzOhWugThSsQ6zhL9enr1lUeeeMVVoW5akX7OI6BfgQekc
	 BjVP3pApNDpGOWDMxCMzNTzu5n2Kkd/ZpQ0fsxnlwi/9jUjJX0GnQ6lv7ACSKgqKb7DIb
	 dvsorWmJ+U4+Fx3XbSpBIkEVIe9cepR8pGoQWfmHGrfBwM7BGoT6vCeVfsgcLZz35CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="odgi5xf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD25606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odgi5xf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A31F1F000D9;
	Thu, 17 Dec 2026 20:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540193;
	bh=FuSfUUCvQJUfqbkVStneqiiaJvusLXaoBlou9v5Zrk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=odgi5xf/r+BjRdjuUckX1zKMr4hfLW62SgQhYFwFCV0wMWSOwxOLirF3fAynwse1O
	 8mv3y5ZO+MYyRJD5rTqWXYZT/vb1YZ7nEqwFJiN0mWnN27mf5xnJxffz2iqd9z7x3d
	 sqGjFgNaOi9a6Cf5JkZ+t1wb1EXgBhEmxXlyD6hN94Yh8d6varhtzjcE2TZi8wIYg3
	 IKLopXm39esZwHpBzmTl0z95cyJFPJA31BPNouBgKDhrutNu97w2hRbALzyOCFt3KX
	 ho8zT4mqCU4dAQYhumT8YaueOSpfcPMO17GaSyLL4FR8OWeYGAASLDKFGG/d4/XTNw
	 vACuM9+FHRW1g==
Message-ID: <sashiko-outbox-276195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 09/10] rtc: omap: prevent NULL and dangling pointer
 dereferences in power-off path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-10-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-10-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 20:43:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: ti: pm33xx: unchecked omap_rtc_power_off_program() error
  on suspend
- [Medium] rtc: omap: unchecked error and NULL dereference in
  omap_rtc_power_off()
--

commit 6dffa4e409b1aaf32145927253486fa7157cecb9
Author: Lee Jones <lee@kernel.org>

rtc: omap: prevent NULL and dangling pointer dereferences in power-off path

This commit makes omap_rtc_power_off_program() return -ENODEV when
omap_rtc_power_off_rtc is NULL, and updates omap_rtc_remove() to always
clear omap_rtc_power_off_rtc for the matching RTC instance.

> diff --git a/drivers/rtc/rtc-omap.c b/drivers/rtc/rtc-omap.c
> index 3c978edd6c2cb..f82bf47c27891 100644
> --- a/drivers/rtc/rtc-omap.c
> +++ b/drivers/rtc/rtc-omap.c
> @@ -416,6 +416,9 @@ int omap_rtc_power_off_program(void)
>  	int seconds;
>  	u32 val;
> =20
> +	if (!rtc)
> +		return -ENODEV;
> +
>  	rtc->type->unlock(rtc);
>  	/* enable pmic_power_en control */
>  	val =3D rtc_readl(rtc, OMAP_RTC_PMIC_REG);

[Severity: Medium]
Does am33xx_rtc_only_idle() handle the -ENODEV return from
omap_rtc_power_off_program()?

In drivers/soc/ti/pm33xx.c, am33xx_rtc_only_idle() ignores the return value
and still enters SRAM suspend:

drivers/soc/ti/pm33xx.c:am33xx_rtc_only_idle() {
	omap_rtc_power_off_program();
	am33xx_do_wfi_sram(wfi_flags);
	return 0;
}

When omap_rtc_power_off_rtc is NULL (for example after unbinding the RTC
device), ALARM2 is never armed.  am43xx_do_wfi in
arch/arm/mach-omap2/sleep43xx.S then puts DDR into self-refresh, disables
EMIF, and loops on RTC_SECONDS_REG waiting for power-off.

If the RTC counter is stopped, that loop hangs indefinitely in SRAM with
EMIF disabled.  If it is ticking, suspend stalls for two seconds and
returns 0, which cpu_suspend_abort converts to +1 so state_store() reports
a 1-byte short write to userspace instead of -ENODEV.

Checking the return value in am33xx_rtc_only_idle() and returning the error
before calling am33xx_do_wfi_sram() avoids both outcomes.

> @@ -913,9 +916,9 @@ static void omap_rtc_remove(struct platform_device *p=
dev)
>  	struct omap_rtc *rtc =3D platform_get_drvdata(pdev);
>  	u8 reg;
> =20
> -	if (pm_power_off =3D=3D omap_rtc_power_off &&
> -			omap_rtc_power_off_rtc =3D=3D rtc) {
> -		pm_power_off =3D NULL;
> +	if (omap_rtc_power_off_rtc =3D=3D rtc) {
> +		if (pm_power_off =3D=3D omap_rtc_power_off)
> +			pm_power_off =3D NULL;
>  		omap_rtc_power_off_rtc =3D NULL;
>  	}

[Severity: Medium]
Can omap_rtc_power_off() now hit a NULL pointer dereference on
omap_rtc_power_off_rtc?

If another driver saves and overrides pm_power_off (for example
ipmi_po_new_smi()), unbinding the RTC clears omap_rtc_power_off_rtc while
leaving pm_power_off intact.  When ipmi_po_smi_gone() later restores
pm_power_off, power-off runs with omap_rtc_power_off_rtc set to NULL.

omap_rtc_power_off() ignores the -ENODEV return from
omap_rtc_power_off_program() and immediately dereferences
omap_rtc_power_off_rtc:

drivers/rtc/rtc-omap.c:omap_rtc_power_off() {
	...
	omap_rtc_power_off_program();

	/* Set PMIC power enable and EXT_WAKEUP in case PB power on is used */
	omap_rtc_power_off_rtc->type->unlock(omap_rtc_power_off_rtc);
	...
}

That dereference causes a kernel oops during system power-off.  Returning
early in omap_rtc_power_off() when omap_rtc_power_off_program() fails
avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org?part=3D9
