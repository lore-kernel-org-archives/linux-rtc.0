Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493285;
	b=sPag808Q/B6zqn08cgPxvgAW525lj/JTC7fFefEydqGfWOHLUD4DgzDSlH/ACWN6T1xN
	 /7qq8s5lUdbnYxn8BtruGJqQgqvursEui3IKQQx3O+fAIVagQeE765yk0fwDAQlBWkDMV
	 Wwgw8KZTNbvq2e92LJ0/YeYIL57eTtAbClIoR41RPirGuHrXjcWvR3iC39n6JbQHoM62y
	 xdQ30tigOuSRX5IZCyGO370IFpnMV83pKq42GhCTnJUnHsapihessglnpjOqXWWt0sG2B
	 FdgHJ+9nR7hwO5KKG+dfxuBntXZMriGmGyg2lshW1rZ4fAPYC/w9yQCSy7dsSOyZqjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8c3xUFbRrDNNP4OUiWoFAjwSJ/HtFEQ6tC10vLH9hRY=;
	b=eC3mGzc3I53HevgIG1x61U5Yjf8MG6aWhNCZ54+qsI5MnufPhlINLiGlQAT7dccw84/I
	 xbEYpMkf7Zj1/UDC5fhqmUZcccXrSo08dnh+aLqrDWfmw3zLVqdV8dvAIooxdoLuoF+XU
	 Md15/MFnSZlS/O33vf6O5TQNyNvg9gnURgM2pSZvbg/DnM9OShdFJr9SfQhjRQIYe/j9R
	 gDWvBrD77HYtG0jINAPC6lR+VIZRHhoSXvyBDNpt+euKfwegDpsGN1hyHJp7gtDHwZZ+i
	 bzEYGqbv04Lat/+6wCvtBIq3WLLTWPYHLXYiTJcm7NQKdESes1HDkj3edpWdGGYz1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMmztjuL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5FC606A31F
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 21:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMmztjuL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4561C1F000D9;
	Mon, 28 Dec 2026 21:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798493285;
	bh=8c3xUFbRrDNNP4OUiWoFAjwSJ/HtFEQ6tC10vLH9hRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NMmztjuLkxnqWZ0K8KgaGkeorlfZO4zlNlbfHFNDE4ujDa0e3a7sEFVo+1ZkL0g7H
	 ldH4y5MU5Bl/yhuLo33JEG0Exqb7VS3nipNMBeyUvWscxqDnXbt90O8WAZ5yZCSzsy
	 oBwgS/wrmUbt/OgOaz0FnAw3VPWJngkHQNufUE8huT8uVu8uWcRhLRpAC8JtZjj6NR
	 QS1J+rKNO+IJfboOPMNna/AVBSzzu4B/060J1X8u6230ZtoEi9WC0raaDkoHlHKOwa
	 yJp9i05n7e7LkNcLOl+d9IQUchfF9HRkn0y5XPcsiKowBH2jpNGh/eS78AffvTZYFx
	 TUB6NaLEpKMdQ==
Message-ID: <sashiko-outbox-290896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: hym8563: report the alarm to the RTC core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261228211838.468045-1-alex092lap@gmail.com>
References: <20261228211838.468045-1-alex092lap@gmail.com>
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
Date: Mon, 28 Dec 2026 21:28:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: hym8563_irq() unconditionally clears AF and returns
  IRQ_HANDLED
--

commit 4306387f2a6966eefbee59cb217e78d54317bd1f
Author: Alexander Grec <alex092lap@gmail.com>

rtc: hym8563: report the alarm to the RTC core

This commit updates hym8563_irq() to call rtc_update_irq() when
HYM8563_CTL2_AF is set in HYM8563_CTL2.

> diff --git a/drivers/rtc/rtc-hym8563.c b/drivers/rtc/rtc-hym8563.c
> index 62726eaf57c1b..485206f1d6f83 100644
> --- a/drivers/rtc/rtc-hym8563.c
> +++ b/drivers/rtc/rtc-hym8563.c
> @@ -428,6 +428,9 @@ static irqreturn_t hym8563_irq(int irq, void *dev_id)
>  		return IRQ_HANDLED;
>  	}
> =20
> +	if (data & HYM8563_CTL2_AF)
> +		rtc_update_irq(hym8563->rtc, 1, RTC_IRQF | RTC_AF);
> +
>  	data &=3D ~HYM8563_CTL2_AF;
> =20
>  	ret =3D i2c_smbus_write_byte_data(client, HYM8563_CTL2, data);

[Severity: Medium]
Can this silently lose an alarm when HYM8563_CTL2_AF is not set?

On a spurious or non-alarm interrupt, hym8563_irq() skips rtc_update_irq()
but still writes 0 to HYM8563_CTL2_AF.  Because HYM8563_CTL2_AF is
write-0-to-clear, an alarm that latches between the I2C read and write is
cleared without ever being reported to the RTC core.

Falling through also performs an unnecessary I2C write and returns
IRQ_HANDLED for an unhandled interrupt.  Returning IRQ_NONE early when
!(data & HYM8563_CTL2_AF), as pcf8563_irq() does, avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228211838.4680=
45-1-alex092lap@gmail.com?part=3D1
