Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104128;
	b=BV9t+gHIOgg0SeWb4husx8pc/VWANXEV1NPFtrOByPXGnXM6pJcitAxE69wBUoBBH3h7
	 geGrGdZe2U+lp3cqXDAqPx2iEYmcQg/yGcdlu5qaUUoDevBpAEp1qkFDeyFMb0Cg+yqAR
	 AROtOIKNFVV6/eYAgsNB700UXj7p3pDtkwd53Y+B/Xr4FlsRiyBnM+k7B/I/ypdE66l6X
	 Kwgx7rLgQaJ/j1rf7mn/XakoVU48o6ib9ARVNmky1kIuSoCXjKzGmz+tpJsHPvzWo0/As
	 3VHN6dOQwe5xasQm5WMU/R988d8rDjyudunCGKSwDXX2Ylb5omqbnBjkS07APSqiKIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104128;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qc5fblYHIhfFOJ2qOKOJcIz1LhUKPaCyUoerT91X3Ck=;
	b=DnqjflM1XUOiBX7G5WmMc8OrID3/B7fEQr0hjBDJdK1KHAsJ10av056vQD8wuXFD6d8T
	 mX3WQnF1hPN60C86GcjEWsZ5sr1UboUh/NxXHYJyB6+8TIOZTe7VQW+5U0SxdG1uD4c+7
	 lUhSiggcJJKivzOBK3Wpip6C7w7upC22HrEBM24HZSxxqk0umYD0Bu6NYtARaVjfoTwka
	 DUBx8UxFDiyyU7xO7fYoRsZCnWJBX6W6RD1hIsWOrTq3417kakq8rczbrT9oJvkVM0PuO
	 wOuAjCANqpMBoJkDwvv5k7b0u8nFm41NZ2oQT4Wj/pN/y3wCB3d3bwFUQWX1X6Gv36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7tyUmf5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA0D606A31A;
	Tue,  1 Dec 2026 05:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7tyUmf5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E02D1F000C1;
	Tue,  1 Dec 2026 05:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104127;
	bh=qc5fblYHIhfFOJ2qOKOJcIz1LhUKPaCyUoerT91X3Ck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y7tyUmf5OLHnv8K2KjlgxIY/2j1qC7GGmJPDDEgkZglV76oYchQoX80Nj2OMcvG01
	 Hzmr4Z3k+1PRNU/qnruno51Pd328+TRvu4lBsvfpHtvSN2cvJrSaLHopdrokgIwWHc
	 AEBjsKThK1e05hd6B5hltv3f6YESZLvREgoUd5k7B+ld3VcIcfSB/e2Ln/iihRHFr1
	 4Ra+7kJ6R/mUNxvytd3lHu5Wxxs9IPc0oNrQiC4kjs6F02OFKnazFZSbh/15Ra9iYX
	 +J0IAXYgvXD9pd6P3pIX6bwXWvPolcijJdFnBRJ4O6K9AnjbT400zmbrbDLZr/DvH6
	 EPSJbutWgcfVw==
Message-ID: <sashiko-outbox-242634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] rtc: Add Cortina Systems CS7542 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v5-2-4a86460e1fb5@gmail.com>
References: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
 <20261201-b4-cs7542-rtc-v5-2-4a86460e1fb5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:48:44 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: cs75xx: g2_rtc_probe() omits range_min =3D
  RTC_TIMESTAMP_BEGIN_0000
- [Medium] rtc: cs75xx: g2_rtc_gettime() calls rtc_valid_tm() before
  core validation
--

commit a8e8adc4666286ba8c3135f712792dd1734294d1
Author: Fil Dunsky <filipp.dunsky@gmail.com>

rtc: Add Cortina Systems CS7542 RTC driver

This commit adds an RTC driver for the Cortina Systems CS7542 SoC with
four-digit BCD year decoding and read/set calendar callbacks.

> diff --git a/drivers/rtc/rtc-cs75xx.c b/drivers/rtc/rtc-cs75xx.c
> new file mode 100644
> index 0000000000000..7746fa689a7b3
> --- /dev/null
> +++ b/drivers/rtc/rtc-cs75xx.c

[ ... ]

> +static int g2_rtc_gettime(struct device *dev, struct rtc_time *tm)
> +{
> +	struct g2_rtc *p =3D dev_get_drvdata(dev);
> +	u32 year, ctrl;
> +	u8 sec, min, hour, day, mon;
> +	int ret, retry;
> +
> +	ctrl =3D g2_rtc_readb(p, G2_RTC_RTCCON);
> +	if (!(ctrl & G2_RTC_RTCCON_RTCEN) || (ctrl & G2_RTC_RTCCON_CLKRST))
> +		return -EINVAL;
> +
> +	for (retry =3D 0; retry < 3; retry++) {
> +		sec =3D g2_rtc_readb(p, G2_RTC_RTCSEC);
> +		min =3D g2_rtc_readb(p, G2_RTC_RTCMIN);
> +		hour =3D g2_rtc_readb(p, G2_RTC_RTCHOUR);
> +		day =3D g2_rtc_readb(p, G2_RTC_RTCDATE);
> +		mon =3D g2_rtc_readb(p, G2_RTC_RTCMON);
> +		year =3D g2_rtc_readl(p, G2_RTC_RTCYEAR) & 0xffff;
> +		if (sec =3D=3D g2_rtc_readb(p, G2_RTC_RTCSEC)) {
> +			if (!bcd_is_valid(sec) || !bcd_is_valid(min) ||
> +			    !bcd_is_valid(hour) || !bcd_is_valid(day) ||
> +			    !bcd_is_valid(mon) || !bcd_is_valid(year & 0xff) ||
> +			    !bcd_is_valid(year >> 8))
> +				return -EINVAL;
> +
> +			tm->tm_sec =3D bcd2bin(sec);
> +			tm->tm_min =3D bcd2bin(min);
> +			tm->tm_hour =3D bcd2bin(hour);
> +			tm->tm_mday =3D bcd2bin(day);
> +			tm->tm_mon =3D bcd2bin(mon) - 1;
> +			tm->tm_year =3D bcd2bin(year & 0xff) +
> +				      bcd2bin(year >> 8) * 100 - 1900;
> +			ret =3D rtc_valid_tm(tm);
> +			if (ret)
> +				return ret;
> +			rtc_time64_to_tm(rtc_tm_to_time64(tm), tm);
> +			return 0;

[Severity: Medium]
As reported by Alexandre Belloni on v2 [1], should g2_rtc_gettime() leave
rtc_valid_tm() validation to the RTC core instead of calling it and doing a
rtc_time64_to_tm(rtc_tm_to_time64(tm), tm) round-trip here?

__rtc_read_time() applies rtc_add_offset() after .read_time() returns and
then calls rtc_valid_tm(tm) itself, and the core does not require .read_time
callbacks to populate tm_wday or tm_yday.  Validating tm inside
g2_rtc_gettime() rejects pre-1970 raw hardware dates with -EINVAL before
__rtc_read_time() can apply rtc_add_offset(), and also contradicts the comm=
it
message ("Let the RTC core validate calendar fields").

[ ... ]

> +static int g2_rtc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct g2_rtc *p;
> +
> +	p =3D devm_kzalloc(dev, sizeof(*p), GFP_KERNEL);
> +	if (!p)
> +		return -ENOMEM;
> +
> +	p->base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(p->base))
> +		return PTR_ERR(p->base);
> +
> +	platform_set_drvdata(pdev, p);
> +
> +	p->rtc =3D devm_rtc_allocate_device(dev);
> +	if (IS_ERR(p->rtc))
> +		return PTR_ERR(p->rtc);
> +	p->rtc->ops =3D &g2_rtcops;
> +	p->rtc->range_max =3D RTC_TIMESTAMP_END_9999;
> +
> +	return devm_rtc_register_device(p->rtc);
> +}

[Severity: Medium]
As reported by Alexandre Belloni on v2 [2], should g2_rtc_probe() also set
p->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_0000?

Leaving range_min at 0 causes /sys/class/rtc/rtcN/range and
rtc_device_get_offset() to treat 1970-01-01 rather than 0000-01-01 as the
hardware lower bound, and contradicts the third paragraph of the commit
message ("Describe the physical 0000-9999 calendar with
RTC_TIMESTAMP_BEGIN_0000 and RTC_TIMESTAMP_END_9999").

[1] https://lore.kernel.org/r/202611232056209fabb078@mail.local
[2] https://lore.kernel.org/r/202611232056209fabb078@mail.local

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-cs7542-=
rtc-v5-0-4a86460e1fb5@gmail.com?part=3D2
