Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479810;
	b=cjIMKneQ7HNMNFyZi3wZkxYWLjk9ZJyLN+u+2lY5w7kYNYtBXvivVOQdSzmyxr3A+aBD
	 OAvrJE2M8n7NSp3xgqn2aEFbTdjD5u5meRZgXPS6MkRPXI3zaFgrDicPghpTvzqUivLlj
	 RAJlF+ZlbidLuZiD+lmDLWIBz3Rj4zGo9QZTeCcfs42Ic9Ukp985uGsoO0VTfPmYWzO4B
	 HkXvsyG0UaPjQ5PhiF7duI56v5d0IdWJju1+CRR+Klo9WY0CLXW6l7Ar49wQKq98B4OSn
	 gCz4aVBRmPbPcOx6bi7Wp1LM5Re3TF0ksroFKdkDhk53S3B+z+WuqPJ2bQpaIX/5Iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p/DzPhgCFgYzHtCpGmjBYIHPOmoD903LaIM5VEz4p8o=;
	b=I/2OyE1AHCc70MAyPTLAdr4nGPsvKPU/MdIeAIgJvefmoU1OCnV6GHPJkapuG/0+e6qA
	 JWJJy+6/i8DIBFi2lJkHFWYNS/Y5P9770UriKTJBIOdEOawB+4htrwaKWQjILW080sSfs
	 yYOYlNF7zNCn961vTbsQKIGs6/rJUK5gb/VFPADR/VQeOFlzFlb75TLO5t8FBfJaG1UED
	 kQh32pg+H6D9IJSvL4m9my2w8Um8KDfNnm3+pSY0DhDz9EMVzxVazik6irmBOORMTsJgK
	 6TgNgQdf9xAW8Gk+upwUGxArC2+PRHWDkIqWL5yESHuQO5y0PLdi7cCltlchIFyV3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntn1esjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B669D606A31F
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 17:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntn1esjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F9A1F000D9;
	Mon, 28 Dec 2026 17:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479810;
	bh=p/DzPhgCFgYzHtCpGmjBYIHPOmoD903LaIM5VEz4p8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ntn1esjEmOMf3UKiNrSDBr8TM7gwVGf3+JJBU7EyDAG4wZPdSOEq5O9pxXOGZ3P/w
	 IEAA4h3/JZcmhj931qnisX/nwlquz+O2YduqyOMq5bhvKfHw5E5jEfeOAh4JeWeVbK
	 cMJZ39ZxkhT4udSN6YoocOMHpL4o+NsdUl/aw/gV/gxglxtO3iJHre63105UF031wq
	 TB9vWGXXUGE0e7D6bhSrZ95ju+0V0W9thkS8H58CKMyQlmuD9qJgBum+ClNMdwepCC
	 /1CnsZsVnkOzZg7F1J2ZVjtorUAqyAsEPMb+s81THY1z+C/lX/6yfAYr4t6UVYBHuk
	 LUaTYSmWDbGcg==
Message-ID: <sashiko-outbox-290686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] rtc: isl1208: Use standard alarm mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: linux-rtc@vger.kernel.org, wsa+renesas@sang-engineering.com, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-3-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
 <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-3-6fe48ae248db@bp.renesas.com>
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
Date: Mon, 28 Dec 2026 17:43:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rtc: isl1208: stale SR.ALM not cleared can latch INT# low in
  IM=3D0 mode
- [Low] rtc: isl1208: missing Fixes trailer for
  isl1208_rtc_toggle_alarm()
--

commit fd66ad5300d177bb87ef7fd101bb1096caa83c20
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

> rtc: isl1208: Use standard alarm mode
>
> The alarm is enabled in periodic interrupt mode (IM =3D 1), meant for
> repetitive alarms, while the RTC core only programs one-shot alarms.
>
> On RAA215300, re-arming it every second (UIE) keeps INT# low across
> alarms, so no falling edge is generated and UIE stalls.
>
> Use single-event mode (IM =3D 0), where INT# stays low until ALM is
> cleared. With this all tests of 'rtctest' are successfully passed.
>
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

[Severity: Low]
This looks like a bug fix for alarm mode handling.  Should this include:

  Fixes: cf044f0ed526 ("drivers/rtc/rtc-isl1208.c: add alarm support")

> diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
> index f928b664ba0e9..c81b135b5b393 100644
> --- a/drivers/rtc/rtc-isl1208.c
> +++ b/drivers/rtc/rtc-isl1208.c
> @@ -281,10 +281,9 @@ isl1208_rtc_toggle_alarm(struct i2c_client *client, =
int enable)
>  		return icr;
>  	}
> =20
> +	icr &=3D ~(ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM);
>  	if (enable)
> -		icr |=3D ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM;
> -	else
> -		icr &=3D ~(ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM);
> +		icr |=3D ISL1208_REG_INT_ALME;
> =20
>  	icr =3D i2c_smbus_write_byte_data(client, ISL1208_REG_INT, icr);
>  	if (icr < 0) {

[Severity: High]
Can a stale ISL1208_REG_SR_ALM bit leave INT# permanently latched low in
single-event mode (IM =3D 0)?

isl1208_rtc_interrupt() is the only place in the driver that clears
ISL1208_REG_SR_ALM; neither isl1208_probe() nor isl1208_i2c_set_alarm()
clears it.  Previously, IM =3D 1 pulsed INT# low and let it return high
automatically.

With IM =3D 0, if an alarm expires before isl1208_probe() runs (for
example, during an RTC power-off wakeup), INT# is already low when
isl1208_setup_irq() registers the falling-edge IRQ on boards like
rzg3e-smarc-som.

Because no falling edge is generated, isl1208_rtc_interrupt() never runs
and all subsequent alarms and 1Hz UIE interrupts stall until RTC backup
power is lost.

Clearing any pending ISL1208_REG_SR_ALM (with ALME cleared and the
required 250us+ delay) in isl1208_probe() before isl1208_setup_irq() and
before arming an alarm would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-tm-ssgrlpc=
src-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com?part=3D3
