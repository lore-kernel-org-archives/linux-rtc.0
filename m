Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980988;
	b=qLEqMakvDGO2D9qj/ME8aee66OB6StrLhSEbUSbS6d+tv0XAZbiePX9ODjjUMj7uud/s
	 0IFj719MwAQreVXnXT6BEPGeKZnivPBO9NY293l33DhyqOfDPprQA6qPBm4vSnVBboJHx
	 7yFIfHVCsLzvqH137PS9NksU78MUUnQ+bRIcQ0OFcyWf998Eo5kl1JH/qhX5DecwYs521
	 xYkIc819TL3mHg4C7rFnAYlUyfFXlePnqVtBSHSItMws+iUTGRE+yYK7Dh2AMQaPqRD3k
	 L1A306JK3w2lRECZ5nL0s0EzPd2XBf/PerPkohX2BVxrTVJiNgluZz0GLlNf/yY0fNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SINjZp0xdcJvYewB3tRX/lPLuUV8O6c8vqyWRlvp8z4=;
	b=DDIIlljk6AJzX+MDef0YrmBbspnZR6G6bQBVVwIDnU6JiWOHWk4sn42zYKIGcehKeDzS
	 tziS1aRPnsZCNojvaFt+n2ztcONLwvGO4LbsN5+QsRTe9ew2aeK8svgUsXUuv7c0wARAX
	 0a0sCq1eTAoAwjnXvoelo0MUkipfTeM67/F9IGSXuOLis3gAzsIhrexDgs08oWyzBxFOR
	 T0brpjIP9B9PZqbrCJEKeD2qneMj6XVWOLq4GO9/BlEwQTfxBKz7SXARmpc6PMBmILzBC
	 3KjBQIMFDS6TGCI71ahw1vEPZ+1eysTNE2WG1Nyb94QrT76RgDeRwX1uVAt8bmZWMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iU3/Cp7F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB70606A325
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 09:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iU3/Cp7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED51D1F00A06;
	Fri, 11 Dec 2026 09:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980988;
	bh=SINjZp0xdcJvYewB3tRX/lPLuUV8O6c8vqyWRlvp8z4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iU3/Cp7FbNm7DQPOMlMDtvUOy3id8TzuxTwWkWV05t0Sdwp+gItJ1mj3mXnJcwke5
	 +Se6gTiW1kH1Xr59Jz+b+Ihb6xE25fiIqAmQU8kN3x4mxhh/gI3FH9tvxxKiMsIig+
	 +NanwktGlYBb21Vi7DuQlC2yQVm+XZ5gkVpmZx3il9ZssJKOPdNolplNlG6N1bGh7D
	 2kvVkKCgzoQtusOLdZzKevauCdzghZphtNTSpcs3ujExz28koyv/Cm4kZOxpdOIRO4
	 M7pbgjP3WA2FDtvhRnNPa1Ch5iuh+/oSx+SRWlMgnZA7GauzShZbDHR1GuJfqQGfVf
	 VQlU9YbVJYAlw==
Message-ID: <sashiko-outbox-262995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ds1307: reject an invalid day of the week for
 rx8130
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
References: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 09:23:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] rtc: ds1307_set_time() breaks RTC_SET_TIME UAPI on unset or
  invalid tm_wday
--

commit 8744d7537b172d6cb4f229066b093102917125bd
Author: Liu Chao <liuc63@xiaopeng.com>

rtc: ds1307: reject an invalid day of the week for rx8130

This commit adds a range check in ds1307_set_time() that returns -EINVAL on
rx8130 devices when tm_wday is outside 0..6, avoiding an out-of-range shift
when encoding the weekday bit.

> diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
> index 8ab28cc2f1815..03efe96e72349 100644
> --- a/drivers/rtc/rtc-ds1307.c
> +++ b/drivers/rtc/rtc-ds1307.c
> @@ -356,6 +356,16 @@ static int ds1307_set_time(struct device *dev, struc=
t rtc_time *t)
>  		return -EINVAL;
>  #endif
> =20
> +	/*
> +	 * The rx8130 takes the day of the week as a bit position, and the RTC
> +	 * core does not check tm_wday.  A value above 6 names no day of the
> +	 * week, and a negative value or one of 32 or more shifts by at least
> +	 * the width of the operand.
> +	 */
> +	if (ds1307->type =3D=3D rx_8130 &&
> +	    (t->tm_wday < 0 || t->tm_wday > 6))
> +		return -EINVAL;

[Severity: High]
Does rejecting tm_wday outside 0..6 break RTC_SET_TIME backwards
compatibility on rx8130?

rtc_valid_tm() intentionally does not require userspace to populate tm_wday,
and ds1307_get_time() returns tm_wday =3D -1 when the rx8130 weekday regist=
er
reads 0.  Callers that leave tm_wday unset or write back a time from
RTC_RD_TIME now fail with -EINVAL instead of setting the clock.

Since rtc_valid_tm() has already verified the Gregorian date before
ds1307_set_time() runs, could it derive tm_wday from rtc_tm_to_time64(t) via
rtc_time64_to_tm() when tm_wday is out of range, as pl031_stv2_tm_to_time()
does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211090607.1807=
148-1-zhugl3@xiaopeng.com?part=3D1
