Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792649;
	b=CwJ5aUY0GQZaa9koabg1t+lkldTIYpHuKQMb+eMs2Yxar7eOSII/8L/dQmedZwSh7l0T
	 HdxESMeJYic1JlQU1JOoooFZE4V6MwOYb7FWLLKSSxewnjWyQmLyR7Y8zg+w89Cw23X73
	 caacXMDb3aweSd1S9r4CtEOOaXQzr8mVe6e2SxZ7XVzPeJmmb4hBVUFyOLpD5E5PLJ08J
	 0QzqHGNqY5zhQiMomEii0pwJwU8DASa5HibMHy+OoQn5PIE5DunEoc1ivoDE1Kg5niOVF
	 FX28nfK6o8rkBTAVKcjcF/JQnLNbpYDiFbDtLjrUK14rOMWBwSj9s9GqQaa2qilx22Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LB2ii/njOTL7g3GIheuOiKnUEd4Bx9656c2LCeynDko=;
	b=kdoxvhktIAKFJdrr8+RRqCLR1Q96pz54a8hISlgc4ZqgDf+t3E+5uF/SOObUgDdZRiH4
	 CeDdNYUhAaTOS/aEVKVI70Qx5NIX2RRj9jLgtJxTJE5fYA6/cZ9jbhvqjZEV4SXEZ5GJn
	 8ImvGjxUy9LgR4B6umfkhxlTEHb00nZS/uJLxI1NFB9Hj0Y4bve6JQ1C7cMZ3KcFMW37+
	 bxgBhmVSGZkhSwRSU3NNTNbriHHvzsMAgXg2B8mUgEQY6JSVjUWRGZzMnpgnufU1n15B9
	 S4ZRSKkD+2PVNNjG+MjXdxmzTGxk8lspR9Sa07kptIdjU54mJiiFu1LqTx7UKH+AceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbqTuvHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4851C606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbqTuvHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D771F000C4;
	Fri,  1 Jan 2027 08:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792648;
	bh=LB2ii/njOTL7g3GIheuOiKnUEd4Bx9656c2LCeynDko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PbqTuvHpMEPUjtSpaWrHU9utkOAo2+uEZ+YrTHGtFn1x9eZNOSMFT+/mJtSX/Mxbs
	 GpsHnkwTdZ1C2npuP0R3Svtz5+fR+lSbezb/lJ4iRfUM/G8iv/X3BtrMjLBioLQRpp
	 PNtWyBDhPVKaOicN12W9qW5383gOTqsj/aV53pjKQot2JwLor7CHBVfiqzqqLBwu54
	 FmRSd3PwBtjXe3dnVeNnosXN6o+maI0lW0EOLgCLYyjG9ciVHy89csUvZhV87hZyL7
	 fo3nttPhHihm2wGSZaEgdhelKbEPJ7Xo3zZg5Nwnt5EQpG3ryBFWc2gJ136wARojMb
	 MIjP1Y+yTbyaQ==
Message-ID: <sashiko-outbox-294589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] rtc: twl: restore prior running state after failed
 time write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.7-6-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
 <20270101074555.7-6-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:37:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: twl: twl_rtc_set_time() restarts RTC after failed bulk
  write
--

commit fca30cd59019e857df900c1a89c91ff99eb524db
Author: Jiawen Liu <liu1298662399@gmail.com>

rtc: twl: restore prior running state after failed time write

This commit records whether the TWL RTC was running before stopping it in
twl_rtc_set_time() and restarts the counter if the I2C bulk time write
fails, while preserving the bulk write error.

> diff --git a/drivers/rtc/rtc-twl.c b/drivers/rtc/rtc-twl.c
> index e6f12071c4b63..3b9a1cb7d782e 100644
> --- a/drivers/rtc/rtc-twl.c
> +++ b/drivers/rtc/rtc-twl.c

[ ... ]

> @@ -342,22 +343,33 @@ static int twl_rtc_set_time(struct device *dev, str=
uct rtc_time *tm)
>  	if (ret < 0)
>  		goto out;
> =20
> +	was_running =3D !!(save_control & BIT_RTC_CTRL_REG_STOP_RTC_M);
>  	save_control &=3D ~BIT_RTC_CTRL_REG_STOP_RTC_M;
>  	ret =3D twl_rtc_write_u8(twl_rtc, save_control, REG_RTC_CTRL_REG);
>  	if (ret < 0)
>  		goto out;
> =20
>  	/* update all the time registers in one shot */
> -	ret =3D twl_i2c_write(TWL_MODULE_RTC, rtc_data,
> -		(twl_rtc->reg_map[REG_SECONDS_REG]), ALL_TIME_REGS);
> -	if (ret < 0) {
> -		dev_err(dev, "rtc_set_time error %d\n", ret);
> -		goto out;
> +	write_ret =3D twl_i2c_write(TWL_MODULE_RTC, rtc_data,
> +				  twl_rtc->reg_map[REG_SECONDS_REG],
> +				  ALL_TIME_REGS);
> +	if (write_ret < 0) {
> +		dev_err(dev, "rtc_set_time error %d\n", write_ret);
> +		if (!was_running) {
> +			ret =3D write_ret;
> +			goto out;
> +		}
>  	}
> =20
>  	/* Start back RTC */
>  	save_control |=3D BIT_RTC_CTRL_REG_STOP_RTC_M;
>  	ret =3D twl_rtc_write_u8(twl_rtc, save_control, REG_RTC_CTRL_REG);

[Severity: Medium]
Should twl_rtc_set_time() restart the RTC after twl_i2c_write() fails?

twl_i2c_write() calls regmap_bulk_write() for all six calendar registers,
and on error it only returns a negative errno without reporting how many
bytes were written.  Because twl_rtc_probe() starts the counter
unconditionally, was_running is normally true during runtime.

If an I2C error happens mid-transfer, restarting the counter resumes
counting on torn registers that mix new lower-order fields with old
months or years, and erases the stopped-state indicator so subsequent
reads cannot detect the corruption.

Leaving the RTC stopped on bulk-write failure and returning -EINVAL from
twl_rtc_read_time() when the counter is stopped matches other RTC drivers
such as rtc-tps6594.c and rtc-rx8111.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.7-1-=
liu1298662399@gmail.com?part=3D5
