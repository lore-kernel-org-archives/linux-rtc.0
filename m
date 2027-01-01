Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792564;
	b=CygOpVuQquGI6fpbLKAx4emb33LS1OzoemO3GKVgu5QZayuKw+pQYNo+nFTqNfEKvvJE
	 dl3wdqwKWPDFsZf8XPnZmULPE57YTB3cPZRNI+c1vghIoB2dx1sMj2UUanlbqbPqeHdXJ
	 MsSPcU1dl0I/KUq1uYF+fghVjJ9Y9I8iHgfASzJVNpFDS6jZyOcezIYqu8dG6QQi9gDS1
	 4k1xlre7FVyLAItrE2xQPR7+GEo9sovAHGWLqjQ3oGap4QFEZbexFuKKlq9h7CvPGa5vU
	 PBeJVv0qIdX+z6rxoeH9UHHMbK5EksLCPtw4GOkC40zQbK6modexDIVodOw93fYlT0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IRZkl2SIims0n8hPGB1yJpCpcCXVImdUcTcDw+brjsI=;
	b=KjU4FQT7y7yaALvAmi8hIklmYRpqQ4StsO2af2kAERrJRUOPm97tMFAMrqKc+82jkdxs
	 hPv2DbiG3A337cxAQVQ5ac65lLU6iqryVOtbZ5Dd/R3u+ONPso/IzgKhmapDVJ+QfTaly
	 5H1PK/dhL/UG/ih9hVBjMHYQi/6z1xijIZkSyyNllORJiPy/Z6IauFxmdm+X7AI2MFk/N
	 E+wDPqZ1q1ZzkQYR0BRX6TkAFHK9pL1GJkHtrLpOWVhsFNYhLBs93r0d6cEMoG2Zzg4c5
	 tQ2gquPp+wGo0k/Ed9rVUlixzWeYSDyYPFIWtvTJISbrbcfMuooX4/yS8az3EN85ojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qph9MXFT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F19F606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qph9MXFT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91BE61F000C4;
	Fri,  1 Jan 2027 08:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792563;
	bh=IRZkl2SIims0n8hPGB1yJpCpcCXVImdUcTcDw+brjsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qph9MXFTCGDjxisqK+JJkztg9HDe4RLaYbRfTyvcBZ5djYzgqL0I1htP79b7HMyK7
	 lPO4MKgy2kwS6l+9OTgnnf/AX/MtSYX+gMsMb30ZE5Te1sDy3ZdltMBXCDDRWs6HWX
	 EEsNiPM4Y2hypy7sb2/bHyDbrtUXTfHtWas1Tp4I7UMrWuA5n4ukL3yIfwnhcRi3wB
	 KzY0/l/GfIuUBDJcDiZI0pSJCupvotM8q6LZvplz5/sjWh+drbz7TkZ+l2VdRGUa2c
	 vZjf75bKWxvPSdNsbNzIedb5bLhrTVgaDeSi7PPqkF3uxNkZzSqRe4awuEe+D3b0t1
	 obiPi3DrkizBg==
Message-ID: <sashiko-outbox-294584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] rtc: tps65910: restore prior running state after
 failed time write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.7-5-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
 <20270101074555.7-5-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:36:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: tps65910: tps65910_rtc_set_time() restarts RTC with torn
  calendar
--

commit ea06348d6321f5d894a07139efbcc472b8c0a8bf
Author: Jiawen Liu <liu1298662399@gmail.com>

rtc: tps65910: restore prior running state after failed time write

This commit records TPS65910_RTC_CTRL_STOP_RTC before stopping the RTC in
tps65910_rtc_set_time() and, when regmap_bulk_write() fails, restarts the
counter if it was previously running while preserving the write error.

> diff --git a/drivers/rtc/rtc-tps65910.c b/drivers/rtc/rtc-tps65910.c
> index 8b2f04dbaa45e..534c2925dc7e8 100644
> --- a/drivers/rtc/rtc-tps65910.c
> +++ b/drivers/rtc/rtc-tps65910.c

[ ... ]

> @@ -118,11 +123,12 @@ static int tps65910_rtc_set_time(struct device *dev=
, struct rtc_time *tm)
>  	}
> =20
>  	/* update all the time registers in one shot */
> -	ret =3D regmap_bulk_write(tps->regmap, TPS65910_SECONDS, rtc_data,
> -		NUM_TIME_REGS);
> -	if (ret < 0) {
> -		dev_err(dev, "rtc_set_time error %d\n", ret);
> -		return ret;
> +	write_ret =3D regmap_bulk_write(tps->regmap, TPS65910_SECONDS, rtc_data,
> +				      NUM_TIME_REGS);
> +	if (write_ret < 0) {
> +		dev_err(dev, "rtc_set_time error %d\n", write_ret);
> +		if (!was_running)
> +			return write_ret;
>  	}
> =20
>  	/* Start back RTC */

[Severity: Medium]
Can falling through to restart the RTC after a failed regmap_bulk_write()
resume timekeeping on a torn calendar?

regmap_bulk_write() is not atomic across the six calendar registers: on
SMBus byte-data adapters it issues individual register writes, so a
mid-sequence error leaves lower fields updated while upper fields keep the
old values.

Because tps65910_rtc_probe() starts the RTC, was_running is 1 in normal
operation.  Setting TPS65910_RTC_CTRL_STOP_RTC back to 1 restarts the
counter on corrupted registers and erases the stopped state, so later
tps65910_rtc_read_time() calls silently return an advancing torn time.

Leaving TPS65910_RTC_CTRL_STOP_RTC cleared on write failure and having
tps65910_rtc_read_time() check it and return -EINVAL when stopped (as in
rtc-tps6594.c and rtc-rx8111.c) would avoid restarting a torn calendar.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.7-1-=
liu1298662399@gmail.com?part=3D4
