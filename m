Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714757;
	b=UhjiPCeP+dASd2VwDXq7Y6MYos1rRyL97pk78eQWun6SuwpEnh2Sr2NSQ2+jEXNdB41p
	 NfgDkgS8xsDMRYEMAhVzL4/QwcNc4yzRjw6tbeM/ef28Aeb1u1t3JETngOIc2sIyT6ngt
	 H274pHAz0SDTCARsAAjC4upbwlJqFZdH1+hYEMdB6aMmJYokWkouI21nvv88sGRoJy4dA
	 xuhrnWQw9IxOxbQtJSvLTuQ5hSe/gb86AQTusfba1wycAeD7qKOEkB1ImFAqrX51awqVJ
	 WyvxxfCKQiJFPe8bOB65+tbQv+HSZkCk3/ffaiyYqn81dpmueFNqAPKgVynD5R2K4WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lv3rqg2YrPtxZjnuQuqShoM8+NnNbpxxSkgjswiIHQk=;
	b=wXup8K+vD8LKhXzoT9Bn2IeC3hu+nu3D0XmAZfRU9Vsg9z68oJZid93T8xdXOWxAn3/O
	 Ek+BMMmxmMw5jxy4Buhatn2mwOB5oLLwyGZfKyRdj92846g2cbkw+CGZp8pJ8Pc0LGrGn
	 ma3Xdq1prfyTK5qqbCfX2wfHbQs52AF8sENRZTSD7uzIyC4MjK+RN3RKtDgt59ofbvolA
	 H6QrR1IEzcMznmcYpUwdsnpWuDanmjxkvybIGlaPBSjSssXS6NIzYjKIUHnWMvBtGpIm1
	 Sq/POmGoSObKDt05WzJh/waBDW6yDXYmLqntpeU6c1srI1mF+zzlcv0rxJzzsSaw4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUVHbngH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0D4606A685
	for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 10:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUVHbngH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551DE1F000DA;
	Thu, 31 Dec 2026 10:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798714757;
	bh=Lv3rqg2YrPtxZjnuQuqShoM8+NnNbpxxSkgjswiIHQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FUVHbngHHmh8uTs9yMX0iboLxGU+lYFm4L4yfa5FkUNVuF4zKeeq3AfgD2Fp9e+NP
	 Sydv+uRLgBnXgZUQp4r0kJuHZp3/2sRG805yyFSKtI9p5hRmpspo0cvfEj+ZlAcjfD
	 bUOZHS4OoChNlYYSUMR7rLTm8xkbv347vuOaYqgLb6bz70kL718dGXIY16PPQMaGAV
	 3OHzfuAWWRErhNzquv3j17yam/FJKgGLSuwGi0HNOEus/rqbEEz1TO+FqsIuyqSyhg
	 GEZFytc+5/Yi/Ytd5zgFilHnsBRNNUN9FPF03mpUdDeeg0pJ94/BV2iN/ecySEtFjh
	 0NMXkNzI84FtQ==
Message-ID: <sashiko-outbox-293879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: rk808: Only correct for Nov 31 bug on affected
 variants
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kanishka Purohit" <git@1nfr4.red>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261231104856.2345078-1-git@1nfr4.red>
References: <20261231104856.2345078-1-git@1nfr4.red>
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
Date: Thu, 31 Dec 2026 10:59:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] rtc: rk808: disabling Nov 31 workaround jumps RTC clock
  backward on upgrade
- [Medium] rtc: rk808: unvalidated tm_wday passed to bin2bcd() when
  !nov31_bug
- [Low] rtc: rk808: Fixes trailer omits earlier RK805 commit
  990f05f6a521
--

commit d4e2de6d7c4299fa2d1bf4a08e14b7a495026bf6
Author: Elaine Zhang <zhangqing@rock-chips.com>

> rtc: rk808: Only correct for Nov 31 bug on affected variants
>
> The Rockchip RTCs in the RK808 and RK818 have a hardware bug where Novemb=
er
> has 31 days. This driver previously erronously applied the fix for those
> to all Rockchip RTCs. Per a commit in the vendor tree, this bug has been
> fixed in other variants.
>
> Gate the compensation of the bug behind a per-device `nov31_bug` flag,
> enabled only for the RK808 and RK818 variants. Also explicitly handle
> all variants during probe, returning -ENODEV for unrecognised variants.
>
> Fixes: dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support.")
> Link: https://github.com/rockchip-linux/kernel/commit/c44e5e04a470d8aae3d=
24cf29e83afd02cd42aba
> Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
> [Kanishka: use bool instead of flag, handle variants explicitly]
> Signed-off-by: Kanishka Purohit <git@1nfr4.red>

[Severity: Low]
Should this also include Fixes: 990f05f6a521 ("mfd: rk808: Add RK805
support")?  RK805 was attached to rk808-rtc in that commit, two years
before dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support."), and
this patch disables the Nov 31 workaround for RK805 as well.

> diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
> index 718f19b5911f4..37cc3133d4fba 100644
> --- a/drivers/rtc/rtc-rk808.c
> +++ b/drivers/rtc/rtc-rk808.c

[ ... ]

> @@ -150,7 +154,10 @@ static int rk808_rtc_set_time(struct device *dev, st=
ruct rtc_time *tm)
>  	int ret;
> =20
>  	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm=
);
> -	gregorian_to_rockchip(tm);
> +
> +	if (rk808_rtc->nov31_bug)
> +		gregorian_to_rockchip(tm);
> +
>  	rtc_data[0] =3D bin2bcd(tm->tm_sec);
>  	rtc_data[1] =3D bin2bcd(tm->tm_min);
>  	rtc_data[2] =3D bin2bcd(tm->tm_hour);

[Severity: Medium]
Can skipping gregorian_to_rockchip() cause rk808_rtc_set_time() to pass
an unvalidated tm->tm_wday into bin2bcd()?

rtc_valid_tm() does not check tm_wday.  Previously
gregorian_to_rockchip() always recomputed tm->tm_wday into [0, 6] via
rtc_time64_to_tm(), whereas with nov31_bug false, rtc_data[6] =3D
bin2bcd(tm->tm_wday) runs directly on the userspace value.

If an RTC_SET_TIME caller leaves tm_wday at -1, _bin2bcd() turns it into
0xf9, setting reserved bits outside WEEKS_REG_MSK and writing an invalid
weekday to the RTC.  Recomputing or validating tm->tm_wday before writing
WEEKS_REG would avoid this.

[ ... ]

> @@ -386,13 +397,24 @@ static int rk808_rtc_probe(struct platform_device *=
pdev)
>  		return -ENOMEM;
> =20
>  	switch (rk808->variant) {
> +	case RK805_ID:
> +	case RK816_ID:
> +		rk808_rtc->creg =3D &rk808_creg;
> +		rk808_rtc->nov31_bug =3D false;
> +		break;
> +	case RK808_ID:
> +	case RK818_ID:
> +		rk808_rtc->creg =3D &rk808_creg;
> +		rk808_rtc->nov31_bug =3D true;
> +		break;
>  	case RK809_ID:
>  	case RK817_ID:
>  		rk808_rtc->creg =3D &rk817_creg;
> +		rk808_rtc->nov31_bug =3D false;
>  		break;
>  	default:
> -		rk808_rtc->creg =3D &rk808_creg;
> -		break;
> +		dev_err(&pdev->dev, "Unsupported RK8xx ID %lx\n", rk808->variant);
> +		return -ENODEV;
>  	}

[Severity: Medium]
Won't setting nov31_bug to false for RK805, RK809, RK816, and RK817 jump
the RTC clock backward by 10 to 11 days on upgrade?

Older mainline kernels unconditionally ran gregorian_to_rockchip() on
every RTC write, subtracting nov2dec_transitions() days since Jan 1,
2016.  Once rk808_rtc_readtime() skips rockchip_to_gregorian(), those
stored timestamps read back in the past until userspace resets the RTC.

Before NTP syncs or on offline devices, this breaks early-boot wall time
and can fail certificate or filesystem timestamp checks, and rolling back
to an older kernel shifts the clock again.  The commit message does not
note this regression, even though the Fixes: tag invites stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231104856.2345=
078-1-git@1nfr4.red?part=3D1
