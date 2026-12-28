Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479667;
	b=HlEI0sQOfigW1JcIfpom+/dKme825e9WxkIvkL4RP/XTOp2bMHh3uLgzLlTMuOykxcHW
	 Ocw8rkY+zYQpZHOSyWr9MC8Vm3uZQ9bDfyHRVSCD7l7ZbAxOEieHuqWI6tEDX5tizwz8+
	 7UY+WQ4S7zuKeUVxqy1F4RjsNhuUHRM9gany0wkaWJM+gfbTtHliGSVN4ZCnc2flIkHtM
	 sw2fkzPYXpGmmT77xrM6FM/qvCuV78iGBp83yD7by69muSCQ8P/m0xbFg9KsG2X6VllJ9
	 IjEii1leYrgitYpOSVYsQWwivF7RU6ICagyr4Azvd3DupZwgkjrs+vbNTgupFMOM8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ntnQiq+727uafgGOrvnFUo1k3k6dQZGcTbAaaxc3Xy4=;
	b=qNzcUCDQMd9I5kFd+AqWM1m6pDg3jquCrqxIeIzmimBdaa05i1aXtnFNfOoAsLvYtRjp
	 YrVMVMW/Kzm0LF24wlfdK6fh/xxn/FN0xTOw9CjOqiWjQhzwVMGXDwNIoPOi6ZJdORwHv
	 e5WqzIyGZrYbRr/wsu6ko+XYOSD9pe50vYQuyJVEiYzWqb0UCsItOtJB+wFMvcp9O3wOJ
	 81wLIevuM2zpIU2jYtbFLBKLqzHFvL+f+om9i4VMMLAtlkFJp0oOH6EDwc5zDLpbrm2Yk
	 GBnDG8ERlN+RaJoGlavv0YT5NISEuMbD/RCRR/GDgw2VYwLiofzF9B+mjOXgVXSuA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cF6uGeKN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3834C606A695
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 17:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cF6uGeKN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4C31F000DD;
	Mon, 28 Dec 2026 17:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479666;
	bh=ntnQiq+727uafgGOrvnFUo1k3k6dQZGcTbAaaxc3Xy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cF6uGeKNuhfcuC1W+h+7WhEW+mtEj56E7CQg98tiqw4f6PmKqYTgbi7sK6nz8A0HF
	 gJL40aZoxwNojJb/43u0c2bF/cyPaBT+Pl4qyFT/z481wW/kPhpGa8+eaQD5vw3agg
	 nYi77tmUg/4t6rvTV4y0SHHPQELYZi041WQuMQXmK3+a7dyTxZF7BeeEoeXZqbgdQj
	 f1snykOZZagMtJsYK6qmF2TSyHVCqCWS/vT0VvQg5k5n0pBZeZ7BiZtS6SDwVY19cM
	 2mj4jCBghxOXmmUxnkdS98Ez9dlE8G6PC7oybEmUEdf9ll8R5+czfbYhiC1iSIcM/B
	 TVfZO0rfRkcbw==
Message-ID: <sashiko-outbox-290683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] rtc: isl1208: Do not advertise alarm feature if no
 interrupt specified
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: linux-rtc@vger.kernel.org, wsa+renesas@sang-engineering.com, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-1-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
 <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-1-6fe48ae248db@bp.renesas.com>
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
Date: Mon, 28 Dec 2026 17:41:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: isl1208: isl1208_probe() breaks wakeup-source without
  IRQ
- [Low] rtc: isl1208: missing Fixes trailer for commit cf044f0ed526
--

commit fe3b3c16dedb0ac33d134eb25a9fb9d3017e99e4
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

> rtc: isl1208: Do not advertise alarm feature if no interrupt specified
>
> Without an interrupt, the RTC core never gets notified of alarm events,
> but RTC_FEATURE_ALARM is still advertised, so userspace (e.g. rtctest)
> waits for alarms that never arrive.
>
> Clear RTC_FEATURE_ALARM when no interrupt is specified.
>
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

[Severity: Low]
This looks like a bug fix for advertising alarm support when no interrupt
is configured.  Should this include:

  Fixes: cf044f0ed526 ("drivers/rtc/rtc-isl1208.c: add alarm support")

> diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
> index 5150a1051e01c..c017c8c78d150 100644
> --- a/drivers/rtc/rtc-isl1208.c
> +++ b/drivers/rtc/rtc-isl1208.c
> @@ -971,6 +971,7 @@ isl1208_probe(struct i2c_client *client)
>  			return rc;
>  	} else {
>  		clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, isl1208->rtc->features);
> +		clear_bit(RTC_FEATURE_ALARM, isl1208->rtc->features);
>  	}

[Severity: Medium]
Does clearing RTC_FEATURE_ALARM unconditionally when client->irq <=3D 0
break boards that configure wakeup-source in DT without an interrupts
property?

When wakeup-source is set without an interrupt, i2c_device_probe()
enables wakeup on the device before isl1208_probe() runs, leaving
client->irq =3D=3D 0 while device_can_wakeup(&client->dev) is true.

Because rtc_does_wakealarm() checks RTC_FEATURE_ALARM, clearing it hides
the wakealarm sysfs attribute and makes alarm ioctls fail with -EINVAL,
even though the hardware alarm path does not depend on client->irq.

Keeping RTC_FEATURE_ALARM set when device_can_wakeup(&client->dev) is
true would preserve wakeup-only configurations, matching other I2C RTC
drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-tm-ssgrlpc=
src-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com?part=3D1
