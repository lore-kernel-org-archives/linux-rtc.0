Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151987;
	b=L4bXxjK4jUaN2IQWj40+0sMBi+yR3L2t3Qf8qFWm1o69pEapverThOOXha5+Y6cDuglo
	 BpuCEWzGlcu98C/HY1R8hJtuYrWidlMc8g8+6IcgU1Xcc8HQtldIZO+SWKZKlW6ttOyqe
	 nmYk13n5bXGF2zClpzp+FNJCjLIDhMUP0Nv4dO6zXJlmdEj2a47ImVaZZMVQK6To5jqXw
	 ulVfS2/sGBkrw5xVuAOZtwPITlOZPmKvERn7N59UVSHfFJ6zdx64GGvbZEhsCeLdqzRS4
	 rdxNjkpX9FEp2LOzIfHcfr8YHaY6h1UxJwRw9G2r0I3vi6LrwdQYALyaoJMnezN90rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HubDJmQDF9Ic4C7troHaiBlIkRvPbT0PaJrjtvlElmM=;
	b=RE0gmyCGAO9K34JzvnGs95I1l/tFpBwmDEMDpGekj3jZcqmcuxt7rEEjJILSi20+7+ng
	 gaNspnRLnoXqf2LhuTgOHMu74Cd0vt5SorG6CwG0y8zUz1J2CFugtipdqevcunjGOMDzb
	 /Q/R+BmW6UTcOdA0/0sm2T94aH78baJlZOVp71Mn1Lrr7YndCeGu9Ya1N1XripfMuaKhy
	 9Gk3zYjiajLNrqWjVd3+jFa4idt9ZAqIjghexJTYRrOaWLRg75JODfN43nIX5S6VrfK3e
	 vciYm0bgmSuwBbyogPdDuhnfx9OAEIGqFr6qcFN5wL7bGnXlz8t6ziQYsVa5RXsra0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsZCW8qe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB054606A31D;
	Sun, 13 Dec 2026 08:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsZCW8qe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A101F01569;
	Sun, 13 Dec 2026 08:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151987;
	bh=HubDJmQDF9Ic4C7troHaiBlIkRvPbT0PaJrjtvlElmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsZCW8qei0n/wJEA03ZtGkM3MPSf6nzyfFaKZxB1dVh8rPMb96knWXvhfoNQyOcFK
	 pUBC6ZNkOxz40U99X+xX4B7wXTM9jcMEeK0dLQCKEZqAQo5ihO/UHax6UOeXo3axUr
	 /jyHiJMZske6fJYNdt3M2jAfyc/Vz0OKRQMXXwbpMTZC/tH/ERDChoDzBD3eh8H6jX
	 RM+Wuq5LpWPd45B3v7wHmaUu3PN6mJMmI1E7puHmxvmjyC9bRsYPgQlBEQltgjFae0
	 gdQbrPfK90fRlKjhM4LRGLiAqstQq6y6MO3J6lT0SdayZct3dKIJ6+hdaKa87foa7W
	 VxN1mvlpgEHpg==
Message-ID: <sashiko-outbox-266491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] rtc: mt6397: Allow other spare bytes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261213-aries-rtc-v1-2-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
 <20261213-aries-rtc-v1-2-f47b95696e4f@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:53:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] rtc: mt6397: NULL pointer dereference of rtc->data in
  mtk_rtc_spares()
- [High] rtc: mt6397: regmap_update_bits() breaks keyed spare writes
- [Low] rtc: mt6397: mtk_rtc_nvram_write() conflates empty key with
  write trigger
- [Low] rtc: mt6397: open-coded __ffs() shifts instead of
  field_get()/field_prep()
--

commit 8a006c11408e4cb9d648e41cc07f331c590880ad
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

rtc: mt6397: Allow other spare bytes

This commit generalizes the MT6397 RTC nvmem spare bytes into a table of
register, mask, and optional unlock key entries so SoC data can describe
dedicated spare registers in addition to the default alarm register spares.

> diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
> index ab402f9f85c3c..5bac0836f4fe7 100644
> --- a/drivers/rtc/rtc-mt6397.c
> +++ b/drivers/rtc/rtc-mt6397.c
> @@ -249,32 +249,49 @@ static const struct rtc_class_ops mtk_rtc_ops =3D {

[ ... ]

> +static const struct mtk_rtc_spare *mtk_rtc_spares(struct mt6397_rtc *rtc,
> +						  unsigned int *num)
> +{
> +	if (rtc->data->spares) {
> +		*num =3D rtc->data->num_spares;
> +		return rtc->data->spares;
> +	}
> +
> +	*num =3D ARRAY_SIZE(mtk_rtc_alarm_spares);
> +	return mtk_rtc_alarm_spares;
> +}

[Severity: High]
Can rtc->data be NULL here and cause a NULL pointer dereference during prob=
e?

In drivers/mfd/mt6397-core.c, the mt6397-rtc cell is registered with
MFD_CELL_OF().  When a board DT omits a mediatek,mt6397-rtc child node (for
example arch/arm64/boot/dts/mediatek/mt8173-evb.dts), mfd_add_device() still
registers the platform device with pdev->dev.of_node set to NULL, and
mtk_rtc_driver binds by name.  of_device_get_match_data() in mtk_rtc_probe()
then returns NULL.

Before this patch, mtk_rtc_probe() did not dereference rtc->data, so probing
succeeded.  Now mtk_rtc_probe() calls mtk_rtc_spares() unconditionally, whi=
ch
would oops at boot on those boards.  Validating rtc->data in mtk_rtc_probe()
or providing fallback match data would avoid this regression.

[ ... ]

>  	while (bytes--) {
> -		ret =3D regmap_read(rtc->regmap,
> -				  rtc->addr_base + mtk_rtc_spare_reg[offset++],
> -				  &data);
> +		const struct mtk_rtc_spare *sp =3D &spares[offset++];
> +
> +		ret =3D regmap_read(rtc->regmap, rtc->addr_base + sp->reg, &data);
>  		if (ret)
>  			break;
> =20
> -		*buf++ =3D FIELD_GET(RTC_SPARE_MASK, data);
> +		*buf++ =3D (data & sp->mask) >> __ffs(sp->mask);
>  	}

[Severity: Low]
Can this and mtk_rtc_nvram_write() use field_get() and field_prep() from
linux/bitfield.h instead of open-coding shifts with __ffs(sp->mask)?

This file already includes linux/bitfield.h, which provides field_get() and
field_prep() for non-constant masks, whereas __ffs() relies on an indirect
include of linux/bitops.h and leaves linux/bitfield.h unused.

[ ... ]

> @@ -286,31 +303,48 @@ static int mtk_rtc_nvram_write(void *priv, unsigned=
 int offset, void *val,
>  			       size_t bytes)
>  {

[ ... ]

>  	while (bytes--) {
> -		ret =3D regmap_update_bits(rtc->regmap,
> -					 rtc->addr_base + mtk_rtc_spare_reg[offset++],
> -					 RTC_SPARE_MASK,
> -					 FIELD_PREP(RTC_SPARE_MASK, *buf++));
> +		const struct mtk_rtc_spare *sp =3D &spares[offset++];
> +
> +		if (sp->key[0] || sp->key[1] || sp->key[2]) {
> +			for (i =3D 0; i < ARRAY_SIZE(sp->key); i++) {
> +				ret =3D regmap_write(rtc->regmap,
> +						   rtc->addr_base + sp->reg,
> +						   sp->key[i]);
> +				if (ret)
> +					goto out;
> +			}
> +		} else {
> +			trigger =3D true;
> +		}
> +
> +		ret =3D regmap_update_bits(rtc->regmap, rtc->addr_base + sp->reg,
> +					 sp->mask,
> +					 (u32)*buf++ << __ffs(sp->mask));
>  		if (ret)
>  			goto out;
>  	}

[Severity: High]
Does regmap_update_bits() break the unlock key sequence for keyed spare
registers?

regmap_update_bits() calls _regmap_update_bits() with force_write set to
false.  Because the regmap does not set reg_update_bits or force_write_fiel=
d,
_regmap_update_bits() reads sp->reg after the key writes and skips the final
_regmap_write() whenever the masked value is unchanged.

When a caller writes the same byte back (or updates a range where one byte =
is
unchanged), sp->key[0..2] are sent without a following data write, leaving
the register unlock sequence armed so the next write latches sp->key[0] as
data.  Even when the value changes, the intervening read of sp->reg sits
between sp->key[2] and the data write.

Reading sp->reg before writing sp->key[0..2], computing the new value, and
either skipping unchanged bytes or writing the keys followed by
regmap_write() would keep the sequence intact.

>  	/*
> -	 * None of it reaches the always-on domain until the write trigger,
> -	 * which commits every pending alarm register at once -- so this runs
> -	 * under the same lock the alarm paths take, rather than landing in
> -	 * the middle of one of them.
> +	 * The alarm register bytes do not reach the always-on domain until
> +	 * the write trigger, which commits every pending alarm register at
> +	 * once -- so this runs under the same lock the alarm paths take,
> +	 * rather than landing in the middle of one of them.
>  	 */
> -	ret =3D mtk_rtc_write_trigger(rtc);
> +	if (trigger)
> +		ret =3D mtk_rtc_write_trigger(rtc);

[Severity: Low]
Does setting trigger only when sp->key is all zero match the commit message?

The commit message says dedicated spare registers "may need a key sequence"
and that alarm registers are only committed when a spare byte lives in one =
of
them.  However, mtk_rtc_nvram_write() sets trigger whenever sp->key is all
zero, so a dedicated spare register without a key would still invoke
mtk_rtc_write_trigger(), while a keyed spare that needs WRTGR cannot be
described.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-rtc-=
v1-0-f47b95696e4f@yahoo.com?part=3D2
