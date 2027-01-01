Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792737;
	b=a9xsIS2/pAtqPgS9LGHyRxAtqt+WEeBYcjOrWPEKHid0LYx2wJ3D925s8nkcvxoVXPFm
	 AHykyOPoRrhQRylvi7GaPA8mJz6T19munpnz+hZQCuKwRD1k0cDwkigEVyamhH+bWOS+Q
	 0DLr/5T3gbiWYsQ93a9GLBGLmv+RMiE1113OzSikinMZXmF2lc6lAPRfDtExFivcGc5tf
	 HxxAg2/162aksMd6vEoCSJq0uAmk6b0D4OgtHt/1LmvfPTQlruXk4vTeJ31xKdRvIUo5/
	 7HCLHV5L5fZWQOygQuUz2REFpBuxujrOdx2sV/RGoSdE0xHFsZVExMpolEOotS9yXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WWkL1lCux2uFliYbVQbZeSwSA4mMztbPDFhJf+i3QDw=;
	b=0dlibTDMDLlOhS08P/wSAOdqPKSkn9TCaZUuqnPdc0sY2eJXH6TlYAOJagQWSP3a1CzK
	 POQYPdu5Pc6qFixbV56uYAbcCCluE5qto/tRrWFjccgEldSrcEuKhxbBYBSQoc5eS2WUb
	 sfb7Lg6GAk5nxBIKI+/Fodp08QH31l7Q4w/arx/Geez5pVgGHaf4RCkjtg334OIRhj5Df
	 REyXAk265tfodkoA9MQ7Wh70UToo2LCJiLqczHK33+RefJnxMaBvww3I0OEL+HBWcKXNQ
	 RbwRMQB4VMiWRjjQK+aILnu73dpRGPYj4aRuWbIl3AbKa0kfUZwQ9Tmhfn4x/PD01yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsBw+kja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7EE606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsBw+kja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF531F000C4;
	Fri,  1 Jan 2027 08:38:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792736;
	bh=WWkL1lCux2uFliYbVQbZeSwSA4mMztbPDFhJf+i3QDw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AsBw+kjaEb+OZQo/DSBM2AeQ2wRnYkBYMge9zxtcqdu4Dx5z8wkFtUWM5xiXts5DC
	 CIHQX+eyT53NmXW9dqmGEBDUGhyN03Z0NYj1hQ8aLqYVyXQ2wJ7PB/rFnts7PwsdZ1
	 lJtvq7+EuceQJB1oJ8RRl+v5V8T3oIwNDjEMnOTS2RMEI2XbysTdktw7dS+LKpp6DE
	 UT7w/YkXIIuiiYliiE/RAK2Dsgb+wSCEROiyCsQM/FHjPYZAKL3sGwGdxPrB+YPjFf
	 WdC3Y9DngL0+/KlX5OBJX9ubBY8iIYa0XjrKmwpsxvmIY+g1urcJ5fNw9xJ8t+SPXV
	 dRfhnDnme3FSg==
Message-ID: <sashiko-outbox-294590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] rtc: rk808: restore prior running state after
 failed time write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.7-3-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
 <20270101074555.7-3-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:38:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: rk808: regmap_test_bits() reads stale cache after failed
  ctrl_reg write
--

commit 679ba895edfc1c87305dc86e2bdeef18ac225ea2
Author: Jiawen Liu <liu1298662399@gmail.com>

rtc: rk808: restore prior running state after failed time write

This commit reads BIT_RTC_CTRL_REG_STOP_RTC_M before stopping the RK808 RTC
in rk808_rtc_set_time() and, if the subsequent calendar write fails, clears
the stop bit only when the RTC was previously running.

> diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
> index 43ee263ee1756..6f2b1a7cf5b64 100644
> --- a/drivers/rtc/rtc-rk808.c
> +++ b/drivers/rtc/rtc-rk808.c

[ ... ]

> @@ -159,6 +159,12 @@ static int rk808_rtc_set_time(struct device *dev, st=
ruct rtc_time *tm)
>  	rtc_data[5] =3D bin2bcd(tm->tm_year - 100);
>  	rtc_data[6] =3D bin2bcd(tm->tm_wday);
> =20
> +	was_stopped =3D regmap_test_bits(rk808_rtc->regmap,
> +				       rk808_rtc->creg->ctrl_reg,
> +				       BIT_RTC_CTRL_REG_STOP_RTC_M);
> +	if (was_stopped < 0)
> +		return was_stopped;
> +
>  	/* Stop RTC while updating the RTC registers */
>  	ret =3D regmap_update_bits(rk808_rtc->regmap, rk808_rtc->creg->ctrl_reg,
>  				 BIT_RTC_CTRL_REG_STOP_RTC_M,
> @@ -172,6 +178,14 @@ static int rk808_rtc_set_time(struct device *dev, st=
ruct rtc_time *tm)
>  				rtc_data, NUM_TIME_REGS);
>  	if (ret) {
>  		dev_err(dev, "Failed to bull write rtc_data: %d\n", ret);
> +		if (!was_stopped) {
> +			restart_ret =3D regmap_update_bits(rk808_rtc->regmap,
> +							 rk808_rtc->creg->ctrl_reg,
> +							 BIT_RTC_CTRL_REG_STOP_RTC_M, 0);
> +			if (restart_ret)
> +				dev_err(dev, "Failed to restart RTC: %d\n",
> +					restart_ret);
> +		}
>  		return ret;
>  	}
>  	/* Start RTC again */

[Severity: Medium]
Can regmap_test_bits() return a stale cached value for was_stopped after a
failed ctrl_reg write?

On RK805, RK808, RK816, and RK818, drivers/mfd/rk8xx-i2c.c uses REGCACHE_MA=
PLE
and treats RK808_RTC_CTRL_REG as non-volatile.  _regmap_write() updates the
cache before map->reg_write() and leaves it poisoned on bus failure, and
_regmap_read() serves regmap_test_bits() directly from that cache.

If the recovery regmap_update_bits() fails on I2C, the hardware stays stopp=
ed
while the cache records BIT_RTC_CTRL_REG_STOP_RTC_M as clear.  The next
rk808_rtc_set_time() call then reads was_stopped as 0 from cache and clears
BIT_RTC_CTRL_REG_STOP_RTC_M on a later write failure, starting a stopped RT=
C.

Dropping the ctrl_reg cache entry on write failure (or marking
RK808_RTC_CTRL_REG volatile) would ensure was_stopped reflects the hardware
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.7-1-=
liu1298662399@gmail.com?part=3D2
