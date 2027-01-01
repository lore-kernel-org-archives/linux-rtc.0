Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794013;
	b=UdZLy9amNY7d27DJjWurp0nDVze1KIu4M9SU0qZf7iUhWfVDEJvBmRdm89POoQO0tnrC
	 hAXpcJsSNoJ+gtpvdeLcKjhFebw0RDSvzeVZfZGZyxuWtEWGdzGkenPzKI2aseeC4uW9A
	 7CP09XwVRziVi1lvUHpWiWnZG/UZ5e/PClQpHIO+JJyORi+gRYFFI2CO6dPA16d9ChY88
	 1MHiOwHz27lUi5TnyyXTAPn3dU+79IGX7URyLKi3CtPpvnLi7Qa8F0R0J+yH6Y2Vr77aA
	 ECS40Zsuy8LDR+c2FC3mAW7rX4RMYdYa/2CmLFH/MPVSS8lztCXozFfTTlNx/+HrhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c9kHW59NQBKFl/v4DSsQwVH6IUZgrt9jqf0madIIDYk=;
	b=eUqopOb0k0fwXU2CXnKTwKd/ugWF1wkgG1BbEwOPgvsLCvlWLDKyyvx026QCyi0oMub+
	 +UBG7XxIDu09L1nkMeq53qmZHB9cll2wkn+lEEorn9xFPm80/sao6Ck8aHS/V37NpS0gh
	 ox92YoLw8t6iW02mOkSj2KFIpEOQ92iTpr7F7ouSvSmkqwdUBjKhUY37xPczm/JFGRLRd
	 nWKltPsgaFLWbKclc9ot6mh7V8+nAkoEoVpwVRxx0eBz1kvI/gvieoc7luoquhG9DOf6x
	 rwrmSDfzLc/LS3vyo0gSUmOMp0hPbyLpsiROKq3hxJUCSEEgPLM/BoPgsiNVVBnt4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hm9YfYDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EC9606A684
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 09:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hm9YfYDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983AD1F000CA;
	Fri,  1 Jan 2027 09:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798794012;
	bh=c9kHW59NQBKFl/v4DSsQwVH6IUZgrt9jqf0madIIDYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hm9YfYDPl4YUe2TE3tCs/SZxTdnLG4sa2lNmslEjS/GVbnn6pljdTrQUQYxrS1qBC
	 ZOmpBA8ZdlmDwZcBivzlDNN1lyOscTfxH8Kh7QMNrLDhXuG4mcSVQ7wNoW+YFfIQss
	 vsWkIIfjtHccSQMp/rWyvwNRSUpuZUbRy6YsF/Gaj2/8hMQONzVCbs7KU7EUQkmHNr
	 QZgYjhZ8JIL11ZDRtP4Ku5jsO7tyLBoeie7KaQTZcEKuXifRhdSk1XlIW9Th91wvvV
	 lRPnZ25MpTEUR5x3yvswuNDGKbARjlg5Qj3JJmi+wkmJuW4wokYDvLAY5afFNAs6os
	 l1+p+41jYF9UQ==
Message-ID: <sashiko-outbox-294605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: tps6594: restore a running RTC after failed time
 write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074556.212-1-liu1298662399@gmail.com>
References: <20270101074556.212-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 09:00:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: tps6594_rtc_set_time() restarts clock on torn calendar
  write error
--

commit 0da8ad6daa49a21fc89098d6dab2d478e52efff2
Author: Jiawen Liu <liu1298662399@gmail.com>

rtc: tps6594: restore a running RTC after failed time write

This commit checks TPS6594_BIT_STOP_RTC before stopping the RTC in
tps6594_rtc_set_time() and restarts the counter if regmap_bulk_write() fails
on a previously running RTC.

> diff --git a/drivers/rtc/rtc-tps6594.c b/drivers/rtc/rtc-tps6594.c
> index f89fc3e59be04..cb1e2b4bd665a 100644
> --- a/drivers/rtc/rtc-tps6594.c
> +++ b/drivers/rtc/rtc-tps6594.c

[ ... ]

> @@ -138,12 +144,17 @@ static int tps6594_rtc_set_time(struct device *dev,=
 struct rtc_time *tm)
>  	// Update all the time registers in one shot.
>  	ret =3D regmap_bulk_write(tps->regmap, TPS6594_REG_RTC_SECONDS, rtc_dat=
a,
>  				NUM_TIME_REGS);
> -	if (ret < 0)
> +	if (ret < 0 && !was_running)
>  		return ret;
> =20
> -	// Start back RTC.
> -	return regmap_set_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
> -			       TPS6594_BIT_STOP_RTC);
> +	/* A failed write must not leave a previously running RTC stopped. */
> +	restart_ret =3D regmap_set_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
> +				      TPS6594_BIT_STOP_RTC);

[Severity: Medium]
Can restarting the RTC here expose a torn timestamp as valid time after a
partial regmap_bulk_write()?

regmap_bulk_write() is not atomic on TPS6594: SPI uses single-register
writes (.use_single_write in tps6594_spi_regmap_config) and I2C with CRC
loops per byte in tps6594_i2c_write().  A mid-transfer error leaves the
lower calendar registers overwritten while the upper ones keep old values.

Because tps6594_rtc_read_time() relies on TPS6594_BIT_RUN as its only
validity check, setting TPS6594_BIT_STOP_RTC back to 1 makes later reads
succeed with a corrupted hybrid date that still passes rtc_valid_tm(),
instead of failing closed with -EINVAL until a full set_time() succeeds.

Leaving the RTC stopped on bulk-write failure (as rx8111_set_time() does),
or saving and restoring the prior calendar registers before restarting,
would avoid publishing torn time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074556.212-=
1-liu1298662399@gmail.com?part=3D1
