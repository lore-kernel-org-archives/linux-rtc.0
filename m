Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479816;
	b=waqQCZL0rfC17vVK/D3EooEIUnXoPdswSP8XEIc6I1TRy2tb7EyVpLZ1pAmLd7/5QPMq
	 9/ECav5qBq5esByVzSmcvljdm/gvUZ10Q0UZINi1xRu8insmvUz7TBiPecTNOc/SR6dnX
	 J74P9yYfFmq117VRUv1l1hZ25RDek5ITQJsk9GNQ5fmqFq9YkDUyiVn3gU4j88c6iS/yM
	 Ox4aCKKgOJDpiRuEKDsVf2S0ZklKhVZRt1x4XKGKP2jcaqfGjN6pmkmqpDJq/x/dkz6zn
	 nD/K2RPwNJsl523WNXgZn0A1v8QRgvvtiozvuT62IzBoDSK3SbcAgahJOkUbfSDu5WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=48LKuaZ1oAfCAoiwEFYfPHAGZQ2kvOfx/HtZJPN0qyk=;
	b=zHmUuUNZbjlEPJtQGVyydvohIlld+z8rrjcyZPs1Xgp8AOzG7jhOrzqmSG5pAGXT1MZ/
	 Tw9ZKMQQa2Aqe3xmg96AYIydVolABfv3g2gMVCHjp5+ngdENQjS4JoWd+VU0O8spKJG/c
	 6yVBofLGPLMm6VFF3qsjfynzBT6tXpbstVu/5RuWewuL4QEwPo28ecLkogBJtU/K2BUfL
	 m/MWZSrzn1d63Zd5qj/MNmxZ/eklWESO2lI2NcYSqT+8ptbWbqz+42maLmx9FPxRQGDVy
	 zIxUweP/TKnteCWwvo3BXXjDPaBt0fIjbUGhyJcrrIBX8+8HPKz4UfDcvQ7Twv6irWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY3a5s4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776F606A335
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 17:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nY3a5s4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39481F000D9;
	Mon, 28 Dec 2026 17:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479816;
	bh=48LKuaZ1oAfCAoiwEFYfPHAGZQ2kvOfx/HtZJPN0qyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nY3a5s4U0/b5os+HM2LFeNaeD5/YyIlSnfEnaozA2YYLz+TCab0H3Znl3eu+iTktK
	 vE5qs91Z5VmyjyVYLGVLcJ3E1bOBUEha8Skhr9CNHw/rzRo2/0XPaMJvVWkR6VnFyu
	 yV4OhRqwAvk1jerPwjZCEJrfXV/FvJWyXhfFQ6vMmaIPUReLaK6w/jyslP+xY44zxQ
	 8ZtDZcr7Tdp22E0cV8jGVGd/v+rkaDBhXQGCYpskNuye8td/SDLJFIjp6OQYrZ8qw8
	 QEr7Fn6dif75lZj+EeNzfJFbs6OSxL17dtles3hWxIFzF9My5t40z7fbqnp0FmX/N8
	 8NmyI1Ia3LCxQ==
Message-ID: <sashiko-outbox-290687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] rtc: isl1208: Implement .alarm_irq_enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: linux-rtc@vger.kernel.org, wsa+renesas@sang-engineering.com, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-2-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
 <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-2-6fe48ae248db@bp.renesas.com>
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
Date: Mon, 28 Dec 2026 17:43:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: isl1208: alarm_irq_enable arms bogus HRA wildcard alarm
  after rollover
- [Low] rtc: isl1208: missing Fixes trailer for alarm_irq_enable fix
--

commit 3cf98c23f1a1580d2964ffdab596c5e74e781a28
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

> rtc: isl1208: Implement .alarm_irq_enable
>
> Without .alarm_irq_enable, RTC_AIE_ON/RTC_AIE_OFF fail with -EINVAL and
> the RTC core cannot disable the alarm.
>
> Implement it using isl1208_rtc_toggle_alarm().
>
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

[Severity: Low]
This fixes missing alarm IRQ control since alarm support was added.
Should this include:

  Fixes: cf044f0ed526 ("drivers/rtc/rtc-isl1208.c: add alarm support")

> diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
> index c017c8c78d150..f928b664ba0e9 100644
> --- a/drivers/rtc/rtc-isl1208.c
> +++ b/drivers/rtc/rtc-isl1208.c
> @@ -554,6 +554,12 @@ isl1208_rtc_set_alarm(struct device *dev, struct rtc=
_wkalrm *alarm)
>  	return isl1208_i2c_set_alarm(to_i2c_client(dev), alarm);
>  }
> =20
> +static int
> +isl1208_rtc_alarm_irq_enable(struct device *dev, unsigned int enabled)
> +{
> +	return isl1208_rtc_toggle_alarm(to_i2c_client(dev), enabled);
> +}

[Severity: Medium]
Can enabling ALME here arm a bogus hour-only wildcard alarm after a
second rollover?

During RTC_UIE_ON, rtc_update_irq_enable() schedules an alarm one second
ahead via rtc_timer_enqueue() -> __rtc_set_alarm().  If the second rolls
over before isl1208_i2c_read_time() runs, isl1208_i2c_set_alarm() clears
enable to 0 but still sets ISL1208_REG_HR_MIL (0x80) in ISL1208_REG_HRA:

drivers/rtc/rtc-isl1208.c:isl1208_i2c_set_alarm() {
    ...
	if (!alarm->enabled || rtc_tm_sub(alarm_tm, &rtc_tm) <=3D 0)
		enable =3D 0x00;
	else
		enable =3D 0x80;

	/* Program the alarm and enable it for each setting */
	regs[ISL1208_REG_SCA - offs] =3D bin2bcd(alarm_tm->tm_sec) | enable;
	regs[ISL1208_REG_MNA - offs] =3D bin2bcd(alarm_tm->tm_min) | enable;
	regs[ISL1208_REG_HRA - offs] =3D bin2bcd(alarm_tm->tm_hour) |
		ISL1208_REG_HR_MIL | enable;
    ...
}

In ISL1208_REG_HRA, bit 7 is the hour match-enable bit (EHRA), not a
12/24-hour mode bit.  When __rtc_set_alarm() sees the rollover and
returns -ETIME, rtc_timer_enqueue() queues rtc->irqwork and returns 0,
so rtc_update_irq_enable() calls ops->alarm_irq_enable(1) under ops_lock.

With ALME set, EHRA matching the current hour, and the other fields
wildcarded, the alarm matches immediately, latching ISL1208_REG_SR_ALM
and firing a spurious interrupt before irqwork runs.

Dropping ISL1208_REG_HR_MIL from ISL1208_REG_HRA and returning -ETIME
when the target time has passed avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-tm-ssgrlpc=
src-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com?part=3D2
