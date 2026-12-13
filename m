Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153834;
	b=o4uqQwt6S/p1dw51ReEEahlIHHxqIrKcjKbA/7xmjWJrXabJ6mIRGCP/MVEOH20LYWRu
	 tIJhSAfOKAANommll4FZpxzYQnIsQgbccum1pO5buN95F35lZZXXb2zH4ttlOZLYClzJg
	 nDvEnx6Htfdu8qVriqmNyyOD7YaOaX6ArqavZSKDqvF649qQbGK/HUCIPufaoD2SV21ls
	 XoDcVcjty2Ns8RDw8dDnxw/ODnsz5BvAz2NdGIZzFFNhHOlCTuuNjULkuOKmqovlGkcUI
	 TJgXj0HNl4gvLNZqK3qYwMKwE/avZSnl76i4cHqogzeMCQp/G8SMHloPx3gCiM69mTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153834;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=773a0SMmjURN+fVnAgDNxOCYmw3Bgc8zvacg2EFddtA=;
	b=ayz+0IEF2G/LC/AZa162qz9DCyWtBDSeDVTl/gqeCQ9qeKC+/n+dYI87w+BTQJqfn5fE
	 BOV6JcYof98nofRtAIAskx0hFw8MVXVcWnhV7HVcLoIPxUP+H42WWa+OK6fhtUyvJTw+d
	 UsvYFdgRjbUXz0xMZPsyPYJUFltbMiqGabqe/vsZCsWp/psjbte+7fxxLuGBdHO8PVC4i
	 chbrHYlKbPcvsRjLFpss4YHjom7NTb2oYo6SoiTqp9zNTLMLlgjQy/mCSojh2f2ZZ/ccb
	 XDgR6mZR8X1srw9cnLRBLc4lDDBvt0oylBEBGVuS8BZFjt0wmGSCSagdSM4YS6d3lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZFHKNK5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35976606A31D;
	Sun, 13 Dec 2026 09:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZFHKNK5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4B081F01562;
	Sun, 13 Dec 2026 09:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153834;
	bh=773a0SMmjURN+fVnAgDNxOCYmw3Bgc8zvacg2EFddtA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZFHKNK5sG7YW0PZrZRrkOjAPE8InzP1NjaGiVb34S1w2r/PF60u96yv0X48W0ytv
	 Rn6TL5f4ddOkDvFYZndOUNVghMrIPHbF7AWb40Cjeo+svcUkgdmPwMVFLEoTDS5Y3s
	 q8cvkaZakaxLBTkRPS8KjAigDYVrde5dqittYxaP+swfF4+A7l+O2hEVXYO1i21hg0
	 QLmv5dozL1rLq8pwNdgy1BKf3j9uMIP+0GNJ7fkQ7TMfgKa71f59Zfn3Zxb2Eq9F31
	 wqZKDVz0uV2UGrTz/l6JE0oWhQ0dlhQHwWFPeCiTR5TwTUKRCPoAb3cMo2vI6GWrBT
	 XMyeKVlYEeClw==
Message-ID: <sashiko-outbox-266551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] rtc: mt6397: Add MT6685
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261213-aries-rtc-v1-4-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
 <20261213-aries-rtc-v1-4-f47b95696e4f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:23:53 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] rtc: mt6397: NULL deref of rtc->rtc_dev in
  mtk_rtc_write_trigger() on probe
- [High] rtc: mt6397: regmap_update_bits() breaks MT6685 key-unlocked
  nvram writes
- [High] rtc: mt6397: unchecked NULL rtc->data dereference in
  mtk_rtc_probe()
- [Medium] rtc: mt6397: missing select REGMAP breaks build when
  CONFIG_REGMAP=3Dn
- [Medium] rtc: mt6397: Kconfig depends on undefined symbol
  MFD_MTK_SPMI_PMIC
- [Medium] rtc: mt6397: mtk_rtc_spmi_init() leaves PMIC TOP_DIG_WPK
  unlocked
- [Medium] rtc: mt6397: alarm race between rtc_update_irq() and cleanup
  in IRQ handler
- [Low] rtc: mt6397: optional MT6685 IRQ contradicts DT binding required
  list
--

commit 19f765d1a2c1924fdc0857eeb9846b23dd0fd7fc
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

rtc: mt6397: Add MT6685

This commit adds support for the RTC block in the MediaTek MT6685 SPMI PMIC,
using a 16-bit regmap layered over the 8-bit PMIC regmap, key-unlocked fuel
gauge spare bytes, and an optional alarm interrupt.

> diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
> index 4e5faa3a0a035..9d4e9c21fbf2a 100644
> --- a/drivers/rtc/Kconfig
> +++ b/drivers/rtc/Kconfig
> @@ -1970,7 +1970,7 @@ config RTC_DRV_MT2712
> =20
>  config RTC_DRV_MT6397
>  	tristate "MediaTek PMIC based RTC"
> -	depends on MFD_MT6397 || COMPILE_TEST
> +	depends on MFD_MT6397 || MFD_MTK_SPMI_PMIC || COMPILE_TEST

[Severity: Medium]
Is MFD_MTK_SPMI_PMIC defined anywhere in the tree?  Because it does not
exist in any Kconfig file, it always evaluates to n, so MT6685 platforms
cannot enable RTC_DRV_MT6397 without MFD_MT6397 or COMPILE_TEST, and
scripts/checkkconfigsymbols.py fails.

>  	select IRQ_DOMAIN

[Severity: Medium]
Does RTC_DRV_MT6397 now need "select REGMAP"?  With mtk_rtc_spmi_regmap_con=
fig
and devm_regmap_init() added to drivers/rtc/rtc-mt6397.c, builds with
CONFIG_RTC_DRV_MT6397 enabled and CONFIG_REGMAP=3Dn fail to compile because
neither struct regmap_config nor devm_regmap_init() has a stub when
CONFIG_REGMAP is disabled.

> diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
> index 840617635640f..ddebfdd7e64e8 100644
> --- a/drivers/rtc/rtc-mt6397.c
> +++ b/drivers/rtc/rtc-mt6397.c

[ ... ]

> @@ -275,6 +281,14 @@ static const struct mtk_rtc_spare mtk_rtc_alarm_spar=
es[] =3D {
>  	{ .reg =3D RTC_AL_MTH, .mask =3D RTC_SPARE_MASK },
>  };
> =20
> +/* Fuel gauge bytes of the MT6685, each unlocked by its own key sequence=
 */
> +static const struct mtk_rtc_spare mt6685_rtc_spares[] =3D {
> +	{ .reg =3D RTC_RG_FG2_MT6685, .mask =3D GENMASK(7, 0),
> +	  .key =3D { 0xaf, 0xaf, 0x5e } },
> +	{ .reg =3D RTC_RG_FG3_MT6685, .mask =3D GENMASK(7, 0),
> +	  .key =3D { 0x66, 0x66, 0xf1 } },
> +};

[Severity: High]
Can regmap_update_bits() in mtk_rtc_nvram_write() corrupt the MT6685 fuel
gauge bytes?

drivers/rtc/rtc-mt6397.c:mtk_rtc_nvram_write() {
	...
		if (sp->key[0] || sp->key[1] || sp->key[2]) {
			for (i =3D 0; i < ARRAY_SIZE(sp->key); i++) {
				ret =3D regmap_write(rtc->regmap,
						   rtc->addr_base + sp->reg,
						   sp->key[i]);
				if (ret)
					goto out;
			}
		} else {
			trigger =3D true;
		}

		ret =3D regmap_update_bits(rtc->regmap, rtc->addr_base + sp->reg,
					 sp->mask,
					 (u32)*buf++ << __ffs(sp->mask));
	...
}

regmap_update_bits() reads the register after the three unlock key writes
and skips the final write whenever the new byte matches the existing value.
That leaves the register unlocked so the next write latches the first key
byte (0xaf or 0x66) as payload data and drops the real byte.

In addition, each 16-bit regmap_write() of sp->key[i] zeroes bits 15:8
before regmap_update_bits() reads the register, defeating the GENMASK(7, 0)
mask.  Key-unlocked spares should issue an unconditional write (such as
regmap_write() or a read before unlocking followed by regmap_write_bits()).

[ ... ]

> @@ -370,10 +384,103 @@ static int mtk_rtc_nvram_write(void *priv, unsigne=
d int offset, void *val,

[ ... ]

> +	/* The RTC needs its main clock to be accessed */
> +	ret =3D regmap_write(pmic, MT6685_TOP_DIG_WPK, 0x15);
> +	if (!ret)
> +		ret =3D regmap_write(pmic, MT6685_TOP_DIG_WPK_H, 0x63);
> +	if (!ret)
> +		ret =3D regmap_write(pmic, MT6685_SCK_TOP_CKPDN_CON0_CLR,
> +				   MT6685_RTC_MCLK_PDN);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does this leave the parent PMIC's global digital write protection
(MT6685_TOP_DIG_WPK / MT6685_TOP_DIG_WPK_H) permanently unlocked on both
normal and error paths?  Sibling MediaTek SPMI PMIC drivers such as
mt6363-regulator serialize key-protected sequences under a mutex and always
write 0 back to re-lock the key.

Without a shared lock across the unlock and write, a sibling PMIC driver
re-locking TOP_DIG_WPK before MT6685_SCK_TOP_CKPDN_CON0_CLR is written also
causes hardware to silently ignore the clock ungate.  These top-level PMIC
registers sit outside the RTC child reg range and belong in the parent MFD =
or
clock provider rather than hardcoded in generic SPMI RTC init.

[ ... ]

> +	rtc->irq =3D platform_get_irq_optional(pdev, 0);
> +	if (rtc->irq < 0 && rtc->irq !=3D -ENXIO)
> +		return rtc->irq;

[Severity: Low]
Does treating the alarm interrupt as optional here contradict the DT bindin=
g?
Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml (added in
commit "dt-bindings: rtc: Add MediaTek MT6685 RTC") lists interrupts under
required, so any devicetree omitting it will fail dtbs_check.

[ ... ]

> @@ -390,18 +497,28 @@ static int mtk_rtc_probe(struct platform_device *pd=
ev)

[ ... ]

>  	rtc->data =3D of_device_get_match_data(&pdev->dev);
> =20
> -	rtc->irq =3D platform_get_irq(pdev, 0);
> -	if (rtc->irq < 0)
> -		return rtc->irq;
> +	if (rtc->data->spmi) {

[Severity: High]
Can rtc->data be NULL here?  mfd_add_device() still registers the
"mt6397-rtc" platform device with of_node =3D=3D NULL when a PMIC DT node o=
mits
the optional RTC child node (for example in
arch/arm64/boot/dts/mediatek/mt8173-evb.dts), and platform_match() binds it
by driver name.

Because of_device_get_match_data() returns NULL in that case, dereferencing
rtc->data->spmi is a regression that causes a boot-time NULL pointer
dereference.  Checking for !rtc->data and returning -ENODEV avoids the oops.

[ ... ]

>  	mutex_init(&rtc->lock);
> =20
>  	ret =3D mtk_rtc_reset_alarm_status(rtc);

[Severity: High]
Does mtk_rtc_reset_alarm_status() dereference a NULL rtc->rtc_dev if
mtk_rtc_write_trigger() fails during probe?

MT6685 is the first variant to set .reset_alarm_status =3D true, and
devm_rtc_allocate_device() is not called until later in mtk_rtc_probe().
If the CBUSY poll in mtk_rtc_write_trigger() times out or hits an SPMI
error, dev_err(rtc->rtc_dev->dev.parent, ...) causes a NULL dereference.

Allocating rtc->rtc_dev before mtk_rtc_reset_alarm_status() avoids this.

[ ... ]

> @@ -481,6 +601,17 @@ static const struct mtk_rtc_data mt6358_rtc_data =3D=
 {
>  	.wrtgr =3D RTC_WRTGR_MT6358,
>  };
> =20
> +static const struct mtk_rtc_data mt6685_rtc_data =3D {
> +	.wrtgr =3D RTC_WRTGR_MT6358,
> +	.spmi =3D true,
> +	/* Same year 0 as the vendor kernel, which may share the RTC */
> +	.year_offset =3D 68,
> +	.reset_alarm_status =3D true,
> +	.alarm_no_oneshot =3D true,
> +	.spares =3D mt6685_rtc_spares,
> +	.num_spares =3D ARRAY_SIZE(mt6685_rtc_spares),
> +};

[Severity: Medium]
Can enabling reset_alarm_status and alarm_no_oneshot here cause missed alar=
ms
because mtk_rtc_irq_handler_thread() calls rtc_update_irq() before cleaning
up the alarm registers?

CPU0                              CPU1
mtk_rtc_irq_handler_thread()
  regmap_read(..., RTC_IRQ_STA)
  rtc_update_irq()
                                  rtc_timer_do_work()
                                    ...
                                      mtk_rtc_set_alarm()
                                        mutex_lock(&rtc->lock)
                                        write alarm & RTC_IRQ_EN_AL
                                        mtk_rtc_write_trigger()
                                        mutex_unlock(&rtc->lock)
  mutex_lock(&rtc->lock)
  regmap_write(..., RTC_IRQ_EN,
               irqen)             <-- disables newly armed alarm
  mtk_rtc_write_trigger()
  mtk_rtc_reset_alarm_status()    <-- resets BBPU after next alarm set
  mutex_unlock(&rtc->lock)

When another rtc_timer is queued, rtc_update_irq() schedules
rtc_timer_do_work(), which can arm the next alarm before the IRQ thread
clears RTC_IRQ_EN_AL and resets BBPU.  Calling rtc_update_irq() after
clearing RTC_IRQ_EN, resetting BBPU, and unlocking rtc->lock avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-rtc-=
v1-0-f47b95696e4f@yahoo.com?part=3D4
