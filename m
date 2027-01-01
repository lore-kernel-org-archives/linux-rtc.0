Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792637;
	b=OnGpSRP2Jg+EyXpCzifP8O5P9bRx03Lj8151eMtHhtSHsm7SAbO8vMuhu6CxkDtkkBUf
	 N+nIr/ZZfx15KFacYhQaBtTtcEbeTX1uknZivLlBghGhQffqqvd7/iHpH5qz2Du7R8pjZ
	 u7kvtSPa9uxUxeSLokt1Edcgvr6PbbmxM9Ifq85VxDyb/Xv/agn9QVR2UOaGm1Q0A5OLE
	 p/o0zrrQAf8ypd0iruQfEsl4DDmfrav2ewIRnQ39xX2AvKubPZBHoSyKD83TMks5kBbzy
	 tp5OmyS6tJ4BwA6tQTrOO1oN9HaFIA/R+y4vZqkct+e/csQP+4k7vBVfSbjX2gz6ctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lLVWXOrudl0rthdH7MLY7ShsA3Txr4ygKF6Dh2kG10A=;
	b=5M7E7aNN9eo9TM9eGZJdxZNFFf3T8r494dOqe3r0tszN0PgcpTf7EhRBaM4PQh6MBJGN
	 1kcCsGv/xlHhhBn29A1rrYmnas1A2IpZ6zCCo12Smv75Y75P+rOFk32HSFekS5N48gsRe
	 nPpH5r5Mr7nA/aJRfKTfdP9XulfCWty8GWuXEiA3swdAumKoH9CrZqZv2rX5GSy1DdLb4
	 L5speEhEp7qfxsGJOEysfAY41sGXOeAqL+0PgaDmUF49t395+VHpQEcBb3LcyfzIop6Rz
	 LnMp1H5TkM0d6KRnpbF4vaG6jaRwIa00w7LCcFj1JJbqfMlmOH8o1MPmuyK2+xqD7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hd5NxA1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82105606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hd5NxA1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAAF1F000CA;
	Fri,  1 Jan 2027 08:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792637;
	bh=lLVWXOrudl0rthdH7MLY7ShsA3Txr4ygKF6Dh2kG10A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hd5NxA1mx9ku+fqZJJS05GlMkNYkGb+lxbxrFQ341EfBjF1ptw8v8I8oTp/U3SFf7
	 BoeKyDEoqDVFLdO3Ivdv3YdoFxS0ZGjDCYSHoA6UUW7ufEIAXMdEhGFoDB8AKUiPfK
	 /dI3dzGHwEB0Q+RualLwplhccHRBhR1Noi5gsHQ8RHdTZkDmgqVQdbpELyCa2GxgoR
	 WSiiN7Vow4iPGROPdIL48ir5hEEJIhC9p6/2nJgGVmGC7wN7WT6cWmYd8pdNBN653/
	 aMfeYOcibd+Tmn+8tMh/gAuhvmjn9frPUnaJdqSECTx7HEsU7S3sHmgo5baEkYI88v
	 UOlewUuVavoQg==
Message-ID: <sashiko-outbox-294588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] rtc: pcf2123: restore prior running state after
 failed time write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.7-2-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
 <20270101074555.7-2-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:37:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: pcf2123: pcf2123_rtc_set_time() restarts counter on
  partial write
--

commit 584bb62151e671ff4fb54e91c1cf6109a3719abe
Author: Jiawen Liu <liu1298662399@gmail.com>

rtc: pcf2123: restore prior running state after failed time write

This commit reads CTRL1 before stopping the PCF2123 counter in
pcf2123_rtc_set_time() and restarts the counter on a failed calendar write
if CTRL1_STOP was previously clear.

> diff --git a/drivers/rtc/rtc-pcf2123.c b/drivers/rtc/rtc-pcf2123.c
> index 95654be6f7254..f16af00a23b0e 100644
> --- a/drivers/rtc/rtc-pcf2123.c
> +++ b/drivers/rtc/rtc-pcf2123.c
> @@ -205,10 +205,17 @@ static int pcf2123_rtc_set_time(struct device *dev,=
 struct rtc_time *tm)
>  {
>  	struct pcf2123_data *pcf2123 =3D dev_get_drvdata(dev);
>  	u8 txbuf[7];
> -	int ret;
> +	unsigned int ctrl1;
> +	bool was_running;
> +	int ret, restart_ret;
> =20
>  	dev_dbg(dev, "%s: tm is %ptR\n", __func__, tm);
> =20
> +	ret =3D regmap_read(pcf2123->map, PCF2123_REG_CTRL1, &ctrl1);
> +	if (ret)
> +		return ret;
> +	was_running =3D !(ctrl1 & CTRL1_STOP);
> +
>  	/* Stop the counter first */
>  	ret =3D regmap_write(pcf2123->map, PCF2123_REG_CTRL1, CTRL1_STOP);
>  	if (ret)
> @@ -225,8 +232,16 @@ static int pcf2123_rtc_set_time(struct device *dev, =
struct rtc_time *tm)
> =20
>  	ret =3D regmap_bulk_write(pcf2123->map, PCF2123_REG_SC, txbuf,
>  				sizeof(txbuf));
> -	if (ret)
> +	if (ret) {
> +		if (was_running) {
> +			restart_ret =3D regmap_write(pcf2123->map,
> +						   PCF2123_REG_CTRL1, CTRL1_CLEAR);
> +			if (restart_ret)
> +				dev_warn(dev, "Failed to restart RTC: %d\n",
> +					 restart_ret);
> +		}
>  		return ret;
> +	}

[Severity: Medium]
Can restarting the counter here resume the RTC on a torn calendar with
OSC_HAS_STOPPED cleared?

regmap_bulk_write() can split the 7-byte write across multiple SPI
transfers (when max_raw_write is below 7) and fail after earlier bytes
were committed, without reporting how many succeeded.  Even a single SPI
transfer latches PCF2123 registers byte by byte.

Because txbuf[0] writes PCF2123_REG_SC with OSC_HAS_STOPPED cleared, a
partial write followed by CTRL1_CLEAR leaves new low-order fields mixed
with stale high-order fields.  Subsequent pcf2123_rtc_read_time() calls
then silently report a running corrupted timestamp as valid.

was_running also checks only CTRL1_STOP and ignores OSC_HAS_STOPPED.
Since pcf2123_reset() writes CTRL1_CLEAR during probe after power loss,
was_running is true even on an uninitialized calendar, allowing a partial
write to clear OSC_HAS_STOPPED and start counting from an invalid time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.7-1-=
liu1298662399@gmail.com?part=3D1
