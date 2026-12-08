Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729843;
	b=jtPSKGd8WuwptAbGj2QBruJt40uUJNgtTlaVX4sKj52tlNAC0Ug31bhF/FNug45c2j7z
	 usW1yTYSRHXem/vT/zLEUDB3vH/REzahTAegiJFeYH4Sg3nbGnKfkKsTYboh50UkRPj1P
	 5beqPj85bEubSA44Da5pwbNDJgKuswb2MqnI0ut66PzzxTRPRtYeL3EfQ+fgSFXg1ALoj
	 4LUFMvI6XUeUQoOqURYmgxAtk8uJl/X6r0u+VOiqzv2GOPWJOiHZnmqjvBeqN2y+CSXZc
	 9XIuUWgTGaXUIwKm3Iy4kaO4nejW29Q8WPzbqJSznk3BktqydCy+pe9RNQKCLI1tObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cfi3nL0zYG5URYseRud4dZAHd4G4j+9S91Pub5qudkw=;
	b=v5c1f0I04V+r1U2o1P84/rRnVXqR1APco0ZZCK9d2ENtNLF+Kighw/QeD4J/SXYlAosZ
	 VlN6wiG7fRPgp2bIhD3p6PiBkO19FASnQcpihld20H1SReUgLt5FwwOFnSpjPp8al1jpa
	 5FrjEHrHDjLGV3+4bT556LWR1+MOlDhRPlBgMIm8iFdWGnfV1ehu/UZ+OneOit1AGPw5j
	 PwJzFAzm1VOzptfTiKvru5kKwXwz+x15jr1lt620S72QgXPC6mJuu5Fm/SALzOt8r8nGl
	 ztRO4yklZltn5TkAxkDqYTROdSFL3wF+Nj2WlyQ8Zzco7tlK2DYDh6f1DT8BhL8HSgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwwlCpS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9EA606A31D;
	Tue,  8 Dec 2026 11:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwwlCpS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258611F0092B;
	Tue,  8 Dec 2026 11:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729843;
	bh=cfi3nL0zYG5URYseRud4dZAHd4G4j+9S91Pub5qudkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwwlCpS+jQ4hKVFHGbLZHTnPwUQktRUcMX5/HvMWejuGDMM66Gyp8CT4YEgHA+UF+
	 k//MuEc9ky/hMShh8bLQrMDKpW5xBkjFlDcCzMaeOb1WSZYWs3XkbK5+Z+kGVNMVYy
	 +7GqORfqzuOGa8Fdv2MNt5UpyzH0lVKDaX0J9sekbz0jcOjTCeLm7OZvcNae4dlwaB
	 7TYg/tuMe4xupuChEVIIIkBsnKwjVaNoMAi8KpFbwY1rOmkkrDf0ta4520Y0Szt00A
	 s7Q1THi/r8sha+nBQQt0akLLkeoOibAYyrFC3BhQgx9owTqs4h2FmYx6IJqHZn8qq5
	 iR9oiOca0+5Nw==
Message-ID: <sashiko-outbox-256299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 2/2] rtc: Add NXP PCF85053 driver support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208111209.681606-2-lakshay.piplani@nxp.com>
References: <20261208111209.681606-1-lakshay.piplani@nxp.com>
 <20261208111209.681606-2-lakshay.piplani@nxp.com>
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
Date: Tue, 08 Dec 2026 11:37:22 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] rtc: missing 1..12 check in pcf85053_rtc_read_time() and
  read_alarm()
- [Low] rtc: pcf85053_hw_to_logical() duplicates private RTC core offset
  logic
- [Low] rtc: pcf85053_probe() comment misstates alarm_offset_max core
  behavior
- [Low] rtc: hardcoded default clock name in
  pcf85053_clkout_register_clk()
--

commit 214d57718432254d2bab1958ac798835dc1862b5
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

rtc: Add NXP PCF85053 driver support

This commit adds an I2C RTC driver for the NXP PCF85053, supporting time and
alarm read/write, wakeup interrupts, CLKOUT clock output, and
primary/secondary bus handling.

> diff --git a/drivers/rtc/rtc-pcf85053.c b/drivers/rtc/rtc-pcf85053.c
> new file mode 100644
> index 0000000000000..233ba7068c21c
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf85053.c
> @@ -0,0 +1,952 @@

[ ... ]

> +	if (is_24h) {
> +		tm->tm_hour =3D is_bin
> +		? (hr & PCF85053_HR_24H_MASK)
> +		: bcd2bin(hr & PCF85053_HR_24H_MASK);
> +	} else {
> +		h12 =3D is_bin ? (hr & PCF85053_HR_24H_MASK)
> +			     : bcd2bin(hr & PCF85053_HR_24H_MASK);
> +
> +		tm->tm_hour =3D (h12 =3D=3D 12) ? ((hr & PCF85053_HR_PM) ? 12 : 0) :
> +			       ((hr & PCF85053_HR_PM) ? h12 + 12 : h12);
> +	}
> +
> +	/* Validate the hardware calendar before deriving the weekday. */
> +	if (tm->tm_year > 199)
> +		return -EINVAL;
> +
> +	err =3D rtc_valid_tm(tm);
> +	if (err)
> +		return err;

[Severity: Medium]
Should 12-hour mode validate that h12 is in the 1..12 range before converti=
ng
it to tm_hour?

Without that check, an invalid hardware value like h12 =3D=3D 0 or 13..23 (=
with
PM clear) maps into 0..23 and passes rtc_valid_tm(), returning a bogus time
instead of -EINVAL.  pcf85053_rtc_read_alarm() has the same unchecked 12-ho=
ur
conversion, so an unprogrammed 0x00 alarm register decodes as midnight
instead of failing validation.

[ ... ]

> +static time64_t pcf85053_hw_to_logical(struct rtc_device *rtc, time64_t =
secs)
> +{
> +	if (!rtc->offset_secs)
> +		return secs;
> +
> +	if ((rtc->start_secs > rtc->range_min && secs >=3D rtc->start_secs) ||
> +	    (rtc->start_secs < rtc->range_min &&
> +	     secs <=3D (rtc->start_secs + rtc->range_max - rtc->range_min)))
> +		return secs;
> +
> +	return secs + rtc->offset_secs;
> +}

[Severity: Low]
Should this driver avoid reaching into rtc->offset_secs and duplicating
rtc_add_offset() from drivers/rtc/interface.c?

No other RTC driver accesses offset_secs directly, so if the RTC core's
range-expansion logic changes, alarm validation here will silently diverge.
Exposing a core helper or enforcing alarm_offset_max in __rtc_set_alarm()
would avoid duplicating private core state.

[ ... ]

> +	init.name =3D "pcf85053-clkout";
> +	init.ops =3D &pcf85053_clkout_ops;
> +	init.flags =3D 0;
> +	init.parent_names =3D NULL;
> +	init.num_parents =3D 0;
> +	pcf85053->clkout_hw.init =3D &init;
> +
> +	/* optional override of the clockname */
> +	of_property_read_string(node, "clock-output-names", &init.name);
> +
> +	err =3D devm_clk_hw_register(dev, &pcf85053->clkout_hw);
> +	if (err)
> +		return err;

[Severity: Low]
Can the hardcoded fallback name "pcf85053-clkout" break probe when a board
has more than one PCF85053 exposing CLKOUT?

clock-output-names is optional in the DT binding, and the clock framework
rejects duplicate global names in __clk_core_init() with -EEXIST.  Since
pcf85053_probe() propagates the error from pcf85053_clkout_register_clk(),
a second instance fails to probe entirely.  Deriving the fallback name from
dev_name(dev) with devm_kasprintf() would avoid the collision.

[ ... ]

> +	/*
> +	 * The alarm has second, minute and hour fields but no date, so it can
> +	 * only match within a 24-hour window. Bound the offset so the core
> +	 * rejects requests further out instead of silently arming an alarm
> +	 * within the next day.
> +	 */
> +	pcf85053->rtc->alarm_offset_max =3D 24 * 60 * 60;

[Severity: Low]
Is this comment accurate about what setting alarm_offset_max does in the RTC
core?

The RTC core does not reject out-of-range alarms based on alarm_offset_max;
its only use is rtc_bound_alarmtime() in alarmtimer_suspend(), which clamps
suspend alarms to alarm_offset_max for an early wakeup.  The -ERANGE
rejection actually happens in pcf85053_rtc_set_alarm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111209.6816=
06-1-lakshay.piplani@nxp.com?part=3D2
