Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641627;
	b=QZ0AGqpgipSV6Ta4BLXujvZxWvLgfI6J3/KxYw7+NT0RK9T5SZmAPGfXzHFYQvR961Ia
	 p6UTntPgNoXuvHotrt/H28m+bfM/vC/tgQDQPf3omMx+DEf5KHQ3UlHt/bei8BjlSksQ3
	 jOIbogtGM08tQvQ79X0UN/7MrAC/FT3RTfJ8y9k+/mwH0sxNdzT9IXlVPlR+TP/4Uuf4v
	 4jkdZr0GFVv0WAmcJCCoQwcPHyQHmP6/W5D74Hj3p+slwz9UcZWkrDtWk6PsDpuox3U92
	 psSpSJJqjRmmu7V5qjk+RrSZdstfuEHksyYGE6SxCYGjJiPnOyetS5ov4439j0tATUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MRJGyinh3OPay4n9DCfNeDPqKnzzKbSNgCtDopfRMOQ=;
	b=Eb6MpoWQpoHPqL+H0dnUiNA3OmWyiJQzjbe5NhXmtaz+dbYDPqaIpcOgK9Z/FSOP4B11
	 4BVhhqNm/TcHUjeRmN+kvTfLJ84q7mWY8IXkslA2DUKHVnDwQLcToiHyfuu7Q6mUh/+qJ
	 GRpxVRV+HCe/BeuenVS5l0BluR/R90CIMl6Xq0auCG1cNjcV1IuqC5kjfNE0KcLBVGz9G
	 iGAQtD4oe9JDMv/m1BW7+OqJnVXfjdAQUpOsn0tXp2E91GU5zqlzbUeBMx18NAQEQPErw
	 4rLxvxmKbvIvWLlKb5Cmafz/HlgNYIx4gqZ+Nnk9xe0ppl4uYVQc4oHlvi51uXIosPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K05BeFCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A0D606A31D;
	Mon,  7 Dec 2026 11:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K05BeFCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 712231F0093B;
	Mon,  7 Dec 2026 11:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641626;
	bh=MRJGyinh3OPay4n9DCfNeDPqKnzzKbSNgCtDopfRMOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K05BeFCe/BNlhmBUOAJqUgxhzubSuTdZOBOhkrym0O/QD5aHYRxTuZ0j+UZIbWhUI
	 rs6u4+V2xyn903/7mC+A3L/vCDjPO6bQEDNNv9mNy6XiU7hH46NRD+DefywYP8qzxo
	 6jE35xwIrSvrqThPm9v0S4Dm50rsQzrHahCBpby514WEXnDQaZ6geyZTt7PVMOvVnZ
	 wPC6yktDyHUGwc9WVODoIL5OxKuVNZmaEYVTjNSrhdajHUBt3iwr398OaMG5wsP33G
	 9JA9UcE03+0tLeKEvv6sjrO1I6HW7CY3+quTPDTbL+PMZ+56nhRxPYYWa6bFUKGFms
	 BK8dGT0lpEySA==
Message-ID: <sashiko-outbox-253852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/2] rtc: Add NXP PCF85053 driver support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207104101.3113844-2-lakshay.piplani@nxp.com>
References: <20261207104101.3113844-1-lakshay.piplani@nxp.com>
 <20261207104101.3113844-2-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:07:05 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] rtc: pcf85053_rtc_set_alarm() ignores offset_secs and livelocks
  irqwork
- [Medium] rtc: pcf85053_irq_enable() clears AF and drops pending alarm
  interrupts
- [Medium] rtc: pcf85053_rtc_set_time() uses unvalidated tm_wday
- [Medium] rtc: pcf85053_clkout_determine_rate() ignores min_rate and
  max_rate
--

commit 6e14b095d089b780824b2af6563bd0974da77efe
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

rtc: Add NXP PCF85053 driver support

This commit adds an I2C RTC driver for the NXP PCF85053, supporting
timekeeping, alarms, wakeup, clock output, and primary/secondary I2C bus
access.

> diff --git a/drivers/rtc/rtc-pcf85053.c b/drivers/rtc/rtc-pcf85053.c
> new file mode 100644
> index 0000000000000..eea4c56c9d559
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf85053.c

[ ... ]

> +static int pcf85053_rtc_set_time(struct device *dev, struct rtc_time *tm)
> +{

[ ... ]

> +	/* Hardware weekday is 1-7 (Sunday=3D1); Linux tm_wday is 0-6. */
> +	buf[6] =3D (tm->tm_wday + 1) & 0x07;

[Severity: Medium]
Can pcf85053_rtc_set_time() write an invalid weekday or overflow on an
unvalidated tm->tm_wday?

rtc_valid_tm() does not validate tm_wday, and when rtc->offset_secs is 0
rtc_subtract_offset() leaves the userspace value untouched.  Calling
RTC_SET_TIME with tm_wday =3D -1 or 7 writes 0 to PCF85053_REG_DW (which
expects 1-7), causing pcf85053_rtc_read_time() to return tm_wday =3D -1;
tm_wday =3D INT_MAX also overflows tm->tm_wday + 1.

Validating tm_wday or deriving it from the validated date would keep
PCF85053_REG_DW in 1-7.

[ ... ]

> +static int pcf85053_rtc_set_alarm(struct device *dev, struct rtc_wkalrm =
*tm)
> +{

[ ... ]

> +	/* The alarm matches only HH:MM:SS, so reject requests beyond 24 hours.=
 */
> +	later =3D rtc_tm_to_time64(&tm->time);
> +
> +	err =3D pcf85053_rtc_read_time(dev, &now_tm);
> +	if (err)
> +		return err;
> +
> +	now =3D rtc_tm_to_time64(&now_tm);
> +
> +	if (later <=3D now)
> +		return -ETIME;
> +
> +	if (later - now > pcf85053->rtc->alarm_offset_max)
> +		return -ERANGE;

[Severity: High]
Can this comparison return -ETIME for a future alarm when rtc->offset_secs
is non-zero and livelock rtc_timer_do_work()?

When DT sets start-year !=3D 2000, __rtc_set_alarm() wraps tm->time into raw
years 2000..2099 via rtc_subtract_offset().  For an alarm in the wrapped
range (e.g. start-year =3D 2025 in 2026, alarm in 2105 wrapped to 2005),
later <=3D now holds in raw time and this returns -ETIME instead of -ERANGE.

rtc_timer_enqueue() treats -ETIME as already expired, keeps the timer
queued with pm_stay_awake(), and schedules rtc->irqwork.  In logical time
next->expires is still in the future, so rtc_timer_do_work() loops forever
on goto again while holding rtc->ops_lock, stalling RTC ops and suspend.

Applying rtc_add_offset() to tm->time and now_tm before comparing would
avoid the wraparound mismatch.

[ ... ]

> +static int pcf85053_irq_enable(struct device *dev, unsigned int enabled)
> +{

[ ... ]

> +	if (!enabled)
> +		return pcf85053_set_aie(pcf85053->regmap, false);
> +
> +	err =3D pcf85053_clear_status(pcf85053->regmap, PCF85053_BIT_AF);
> +	if (err)
> +		return err;
> +
> +	return pcf85053_set_aie(pcf85053->regmap, true);
> +}

[Severity: Medium]
Can clearing PCF85053_BIT_AF in pcf85053_irq_enable() drop a pending alarm
interrupt?

rtc_alarm_irq_enable(rtc, 1) holds rtc->ops_lock across rtc_timer_enqueue()
and ops->alarm_irq_enable(), and still invokes ops->alarm_irq_enable() when
an earlier timer is already armed or RTC_AIE_ON is called again:

CPU0                                 CPU1 (IRQ thread)
rtc_alarm_irq_enable(rtc, 1)
  mutex_lock(&rtc->ops_lock)
  [alarm matches in HW, AF=3D1]
                                     pcf85053_irq()
                                       guard(rtc_ops)(rtc)  (blocks)
  pcf85053_irq_enable(dev, 1)
    pcf85053_clear_status(..., AF)
  mutex_unlock(&rtc->ops_lock)
                                       regmap_read(..., ST)  (AF =3D=3D 0)
                                       return IRQ_NONE  <-- lost alarm

The expired timer stays unserviced at the head of rtc->timerqueue, stalling
later queued RTC timers.  Since pcf85053_rtc_set_alarm() already clears AF
when programming an alarm, pcf85053_irq_enable() only needs to toggle
PCF85053_BIT_AIE.

[ ... ]

> +static int pcf85053_clkout_determine_rate(struct clk_hw *hw,
> +					  struct clk_rate_request *req)
> +{
> +	int i;
> +	unsigned long best =3D 0;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(clkout_rates); i++) {
> +		if (clkout_rates[i] <=3D req->rate) {
> +			best =3D clkout_rates[i];
> +			break;
> +		}
> +	}
> +	if (!best)
> +		best =3D clkout_rates[ARRAY_SIZE(clkout_rates) - 1];
> +
> +	req->rate =3D best;
> +	return 0;
> +}

[Severity: Medium]
Should pcf85053_clkout_determine_rate() honor req->min_rate and
req->max_rate?

For clk_set_rate_range(clk, 500, 2000), the core clamps the target to
500 Hz and this rounds down to 32 Hz, below req->min_rate.
clk_calc_new_rates() then returns -EINVAL even though 1024 Hz fits, or if
already at 32 Hz, clk_core_set_rate_nolock() returns 0 out of range.

Selecting a supported rate in [req->min_rate, req->max_rate] (or returning
-EINVAL if none fits) would satisfy the rate-range contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104101.3113=
844-1-lakshay.piplani@nxp.com?part=3D2
