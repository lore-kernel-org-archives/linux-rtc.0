Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404075;
	b=ymT3qpJQy2MlTvvw/UzbMPhztsGstl4MR1/FaPGgxdKCOCDKP9KVI86neA/XX6/FftBZ
	 9qbAHwl0N1BWnWVSnxJAPvqaEoOXqbQJB4FG4s5qI5pRmQahMrcUh+13PcUVTyqoU4DpY
	 wSmo0pq81h0m5DN0tIb1vikTfFAw+VfnpTwB/od8yg7hW3REY7Dc17qS56h1VNGzbCC10
	 em/KeELklv1mIa9bL8M1ovtf1nxpgUSfcmTKk/A0Lw47uvaZ2PQwhNa2jJ9E7B/uYB3vz
	 PmTd49/cnXyPlU1ArF3DB9GpXkPmfyJ3drVztr8N5U3Se3PC6Zn2GgyPmrH5P2DSnYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VhI5OUFuQGjuj5YPuTziEq3tKj/hZcDRzrKHlQf0N20=;
	b=uHNSEqb0RWKpqs6M2nISITFCHATGksMA323eHJ7giyL8ASdBQMbZJzl6+UULyhYp1qr5
	 HDgj6AGc6F5562TQuI2TD9GbWe0OoQ9/zwAnR3lormkEezuOA+By+Pa4flBSDCBkjAL1U
	 KZUV/KGjPY7kDipASeb/F8V3I2CB/31MZmtbRuJpqR/HlguvL30PJyGAMPJziSxkQ/rWH
	 5jDNijJrjBp3jYAhPlIN2Q3F/0zkZv9lmeJI+w9hdLrOa3/UBnqRZR/hJloldAmmlgnkW
	 JVmaXDGTsAT5iR1qRUfZOkptVMYn2C9R2VH0dfINZzvAs4w1XdaMGcG81OjzzZcil5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYBusIrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91AE606A31F
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 06:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hYBusIrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ECAF1F00936;
	Wed, 16 Dec 2026 06:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797404075;
	bh=VhI5OUFuQGjuj5YPuTziEq3tKj/hZcDRzrKHlQf0N20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hYBusIrQzcNaByvT6Y3vjqPmHLBCh+lYZhUc15RnpS01JxSaIy3vq1DrAyjOrElv3
	 taI5dHVir419HCDS+Pv9g5yMNN7haVF6G/OJUIn9JLdJkoR72rafbAIbHP50oksrVS
	 nYpMVKx860b7yx5ex23ky5ZN8YEjEq+Rvtdx6D1V0mY86skzLpHXsEA26HdseFfWID
	 RQdHHn7OY45/bm2NMLMgeiN4Zj2saA6kw3CPE3Ko568zHkB0TVBqijoJhEZWFzWYjI
	 dzV+IRkb7ZDlBLDqoogmBqi13BjuXHiRod0s/M2WSLBvgCVaSqQ8r6Y1XzmyYvhBmj
	 ydvW7mJKBUreA==
Message-ID: <sashiko-outbox-272341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwei Zou" <changwei.zou@canonical.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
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
Date: Wed, 16 Dec 2026 06:54:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: m41t80_rtc_set_time() holds stale WDAY SQW bits across
  4s sleep
- [Medium] rtc: m41t80_rtc_set_time() clears OF before fallible date
  block write
--

commit 6fe37fbbdd9c4a937a88abda21d58e234fbb86ac
Author: Changwei Zou <changwei.zou@canonical.com>

rtc: m41t80: Write the time after kickstarting the oscillator

This commit moves the date and time register block write in
m41t80_rtc_set_time() to after the oscillator failure (OF) kickstart and
clearing sequence.

> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa5189..ba023fdfb0d64 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -259,12 +259,6 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		buf[M41T80_REG_WDAY] |=3D (val & 0xf0);
>  	}
> =20
> -	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> -					     sizeof(buf), buf);
> -	if (err < 0) {
> -		dev_dbg(&client->dev, "Unable to write to date registers\n");
> -		return err;
> -	}
>  	if (flags & M41T80_FLAGS_OF) {
>  		/* OF cannot be immediately reset: oscillator has to be restarted. */
>  		dev_warn(&client->dev, "OF bit is still set, kickstarting clock.\n");

[Severity: Medium]
Can moving the block write after msleep(4000) overwrite concurrent square-w=
ave
frequency changes on M41T80_FEATURE_SQ_ALT chips?

On m41t62 and rv4162, M41T80_REG_WDAY shares its upper nibble with the
square-wave divider.  m41t80_rtc_set_time() holds rtc->ops_lock, while
m41t80_sqw_set_rate() holds the clock framework prepare_lock with no shared
lock, so leaving the read before the OF path widens the race across 4s:

CPU0                                CPU1
rtc_set_time()
  m41t80_rtc_set_time()
    read M41T80_REG_WDAY
    msleep(4000)
                                    clk_set_rate()
                                      m41t80_sqw_set_rate()
                                        write M41T80_REG_WDAY[7:4]
                                        m41t80->freq =3D ...
    write buf[] to M41T80_REG_SSEC  <-- overwrites M41T80_REG_WDAY[7:4]

The stale pre-sleep upper nibble restores the old hardware divider, leaving
the actual output frequency out of sync with m41t80->freq.  Reading
M41T80_REG_WDAY right before the block write and serializing it with
m41t80_sqw_set_rate() would avoid this.

> @@ -295,6 +289,11 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		}
>  	}
> =20
> +	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> +					     sizeof(buf), buf);
> +	if (err < 0)
> +		dev_dbg(&client->dev, "Unable to write to date registers\n");
> +
>  	return err;
>  }

[Severity: Medium]
If i2c_smbus_write_i2c_block_data() fails here, does the RTC get left with
M41T80_FLAGS_OF cleared while the date registers were never updated?

Because M41T80_FLAGS_OF was already cleared in M41T80_REG_FLAGS, an I2C err=
or
leaves OF at 0 with the date registers unwritten.  m41t80_rtc_read_time()
only checks M41T80_FLAGS_OF to return -EINVAL, so later reads will silently
treat those stale registers as valid time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216064220.1777=
049-1-changwei.zou@canonical.com?part=3D1
