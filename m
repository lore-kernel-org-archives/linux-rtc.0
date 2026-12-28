Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450462;
	b=jciiR8W/ATn5psoPynEMsqULAjXSnMkgJJqHB05cP1qgbzGg/+l+OZgpQk8opdBihdBd
	 JkR9ZndcJz2QxLXqkB4sPqyjbLQwgcSk5VbNXnqtu90pUP+agVZV5xZC9tHd5UBTtLIy2
	 IuTsQVZx0rx0yxAAonrgaq0OIXBRm5Oo1/OGiSI4zBxOXIUpCAsQfIKLzVespgeAUWxh3
	 9Bl4oJfsaynXwmNC6up4rzpakPWUxQFVkpvVmc8u17VjAKOD11Zb++AgIIUvDUglkjuES
	 bxdUGKQxwq5vgQhIs0dKQq0itUeomDey8/6WZzUdOShfQ2eExLS0rZzbQY54eD5Pe8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HFCUajNa5L5Ekg7ChOWnQV+hdfJgQNPMnL7A9UA04Hw=;
	b=u6ZhbA7GodbwcwFTMIVxKmVyEQWINhHaXhMCJrGT0TN5JYMfdr/PVaWEAbdBZbqjx8In
	 nWl2RnEbIYUIWtbXE4FEdcHJmtIB5hQxGRHVU1uJt2gvN2FPhXFOLCWIPcfvC10WRggBz
	 WP4dFsaEpm2DJX6+6F0zAjvLvjKsYqNpnn1nyD9EGaNeLlyE1jYPqvxxzKLR1OIYeI5SW
	 QLK81PtK5856Wk8NTQhd6Wx4dEho4CX7FkmCDXM4IMWjHIQNYi3ZGnqPMofa6xhwSBaLi
	 i/zvEGILgeydfKrVZOorX2yU8TtsubBLsnJV2KMr0lJ2PFr/DFej7Pft8YcTajy2QKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b2/H+CGx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323E8606A31F;
	Mon, 28 Dec 2026 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2/H+CGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A1F41F000D9;
	Mon, 28 Dec 2026 09:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798450461;
	bh=HFCUajNa5L5Ekg7ChOWnQV+hdfJgQNPMnL7A9UA04Hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b2/H+CGxaQfEwNHSs5ie5gu+TPLWlz5f0y1ZZul9cLs6whV5Q17KZ8sCn6lSdt7PX
	 zbd4HMI5FiU5BK2dLOmBfwSF/RO5IPBTcmCVcaQUU4BujP6fhKk7+qQmmsHwNJhVbR
	 HOaUOuZGUMcRzJW1XxVWdesV7NstX60fL8U18mgyEwBbF6KzAWH1IwcyG8E5mk/J6x
	 Aswv9LSkZRICBIJhCQmrYNkJHD0Lf0MWKGRDKqR5bUlmmsndJJSMEc8zXhtqbCfT1W
	 5P77d/jHJcXiFIAWsAA+8l2BbORsAGv3DBjRcMXCT+XZzktKPNzLej0uOgDKZIuy+L
	 ywfqH16tIsU5w==
Message-ID: <sashiko-outbox-290187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: mt6397: Count the years from 1968 again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Menzel" <pmenzel@molgen.mpg.de>
Cc: linux-rtc@vger.kernel.org, mfd@lists.linux.dev, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261228092327.410425-1-pmenzel@molgen.mpg.de>
References: <20261228092327.410425-1-pmenzel@molgen.mpg.de>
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
Date: Mon, 28 Dec 2026 09:34:21 +0000

> Since Linux 6.13, the date is wrong on the Acer Chromebook R13 (MT8173 wi=
th
> MT6397) after switching between kernels. Linux 7.4 reads the date set by
> Linux 6.12 as 2086:
>=20
>     mt6397-rtc mt6397-rtc: setting system clock to 2086-12-27T08:17:30 UT=
C (3691815450)
>=20
> After Linux 7.4 has set the clock, Linux 6.12 reads the year 2094.
>=20
> The year register has seven bits. Before the commit below, the driver sto=
red
> the year minus 1968, so 2026 is 58. Now it stores the year minus 1900, so
> 2026 is 126. The commit wants to keep the reading, and sets start_secs to
> 1968-01-02 for that, but this only selects the window of 128 years. The
> content of the register still differs: 58 is read as 1958, and moved by 1=
28
> years to 2086. The day is missing, as 1900 is not a leap year.
>=20
> The firmware (coreboot, src/soc/mediatek/common/rtc.c) counts from 1968, =
too.
>=20
> Counting from 1900 also breaks after February 2028. The register value is=
 0
> then, so Linux treats the year as 1900, which has no February 29th. With =
1968
> as the base, the leap years match until the end of the range in 2095.
>=20
> So, subtract 1968 again, and set the range to what the register can hold.=
 The
> offset by the RTC core is then not needed, and the devicetree property
> start-year still works.
>=20
> The date is wrong once after updating from a kernel with the commit below,
> until the clock is set again.
>=20
> Fixes: 34bbdc12d04e ("rtc: mt6359: Add RTC hardware range and add support=
 for start-year")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228092327.4104=
25-1-pmenzel@molgen.mpg.de?part=3D1
