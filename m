Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222336;
	b=b4U4rzU6+ssXMAj1uXuq8ikN/ZAcl8GZMW33ICKUswZzdCyZJ8OEAAUvkgJkGnpj/jC2
	 dmXrddmgCnkc51axVfcup1evYw7H9QXCy1IQ+ZZw8oOF/QgojZnX5lQi3RZ7ha/xZaPBq
	 MwkYLQT1/Ci3VNvItUR1DTVkEw534N7f4W2M5m1AhaCevjPheEHKRKgFTGYil+SFUPUdv
	 ScDhjj54XKQEiijeiDt8ITPjl5UDry/SzEyYxcx89l9JJwBp82n+jn7AK8HtfKOTGCCwO
	 OWO6fymKoeWx/c4w4ejn5f7bRZMkbDmYC9J/rHLks1GalgmABXWLMNh++ZXgslMX7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222336;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0wNzwrGzRA4KiuJF7eqMXUbe4JygeDxSnTPBo6GUIL0=;
	b=hDoflvl3V5FqyZ1ktwcN3j63VAsSBuP9FCdv3XwcYMulF2bJo87BbWC8nD0qWzHjxEJu
	 XrYsudzPa+bKQQoWhtY9wJs4lO3a7/TY6L6OgvsHSvs66QUmPSETZuJqPPUZPFp3+Ty17
	 85lgqFeIgrfcwIeIQRrearL2V+WodNHum/JA6tzlqooMbX/DIjItZHzlQHONfD6N202lE
	 TjzS8h+nxwE5zmrOUVsdzPtrlEURXpgH9CEiWzx80WSlnxuLcz1iJ0x563CL5TFD2Y/fx
	 Yu9lml07JXYHQdYKAV5fU9oP8AVwBKRlB+Qj305cfs92RTSHWTslPtziO+pUXgajDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uo7iou0O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810D2606A330
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 04:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uo7iou0O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8501F01566;
	Mon, 14 Dec 2026 04:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222336;
	bh=0wNzwrGzRA4KiuJF7eqMXUbe4JygeDxSnTPBo6GUIL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uo7iou0OCkxK7wrPyX6BqKoutFA7Zw1/MoRX3zcMUwot3QGXCmy+1YcswmXzOEkkE
	 v84S8l68CFjmB1ouKuiZc9G0iGQUJmaLQW8YakWA0ju2tfPx16CU0Cq6ypTdpgFGgh
	 cU8HHs5+A2jh9FdSXIrdKARdlb1tPTlV8CQ0rPMK3XY4iF/MTmCZhlOFAy+yCYxBSM
	 sla6tHSNKK7CbbpnpX3Y7YJtiF9nosQ/20ss8CPKROaTsn3ANVtn+Srjm+Iqbrm2C4
	 vot4Xyy9AmSxItprukUih++gHO5imwlIRvIkowrM7vje3zDeTILPxDOk4ukUl619Bz
	 UPmTqOE06s+KQ==
Message-ID: <sashiko-outbox-267792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] soc: qcom: Add pmic-gio GIO framework driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-1-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-1-0de36b8ff895@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 04:25:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: linear scan in pmic_gio_find_reg_block() stalls
  regmap debugfs reads
--

commit 0d764dad0027c4787a8503f13e05a8c98fb4d9b2
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: Add pmic-gio GIO framework driver

This commit adds a transport-agnostic PMIC GIO framework driver that
exposes Qualcomm SoCCP firmware register blocks through regmap and routes
async alerts through a virtual IRQ domain.

> diff --git a/drivers/soc/qcom/pmic_gio.c b/drivers/soc/qcom/pmic_gio.c
> new file mode 100644
> index 0000000000000..b224fd281e6dc
> --- /dev/null
> +++ b/drivers/soc/qcom/pmic_gio.c
> @@ -0,0 +1,685 @@

[ ... ]

> +static const struct pmic_gio_reg_block *pmic_gio_find_reg_block(unsigned=
 int reg)
> +{
> +	const struct pmic_gio_reg_block *block;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(pmic_gio_reg_blocks); i++) {
> +		block =3D &pmic_gio_reg_blocks[i];
> +		if (reg =3D=3D block->base)
> +			return block;
> +	}
> +
> +	return NULL;
> +}

[Severity: Low]
Can the linear scan in pmic_gio_find_reg_block() stall regmap debugfs
reads?

With max_register set to GIO_MAX_REG_ADDR (0xcffff) and a stride of 4,
the regmap spans 212,992 slots.  Reading the regmap debugfs access file
walks all of them without cond_resched(), calling pmic_gio_find_reg_block()
twice per unmapped address (~45.6 million loop iterations).

Since pmic_gio_reg_blocks[] is already sorted by base address, using
bsearch() here and tightening GIO_MAX_REG_ADDR to the highest defined
register address would avoid the stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-gio-framew=
ork-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com?part=3D1
