Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632746;
	b=SD678ew0uZ1IE6bI7WJoGkVvjv6yi16nVZaZCf2z3SAaccxyrDNbEQpCwON0yFSVIBQf
	 qhxs+NdicdTKFkQziAWVFzRH5zL8ve0cNWtfUrb38eNguTKm4OM0jPSV0FlCssI9I8R6V
	 X1pSh2DT4e8b9Pic/PsxIGwLpeqS0Z4KsFzpHh0ZRI3Kjte5BrQpni4f8i7K5PSxTiE7h
	 DG5iQRIZucUhua+e4H3vu2khyuipsdtqf8BWjoiSRdKzdH3eyOyW4HrfjBqrXo7v5DKMk
	 L8LyyEhPrwOZ/srDRB0durFtUFIX48gRkqghskZMJ+JIxUHE6TBU1xfL/VjwJL1LN+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oxz240eROrad+dbZbVHwjB2CkwEiv7TE7p6qc/nrJuM=;
	b=uLr9KdSTClAbdm3mzb0QFqcr0IJKAxqh6eyTmzecHXZ9QpoupMG/iEtSXhrr6Aavn1ms
	 YUubzakezJQj6RiJP7GtH50uSZxou7eodIivjz1BBaIom0p4OffTFt2RXSLUQnKISyvi4
	 +mWzFknGmHKMczB8IpUy+bqup15HtwsdQdxJyiTr8Hs5BQTAYT22nwuSDGbGHIaIEiAho
	 CfSzwL2pElbzF7KkVNkw/akKkpMGTR6WmLWQHmyIpW0zw+BEKPp3T4Peyx5wVJ+PG1Tb+
	 JfEWBa2QK5BHyt7wzelwoo3jMeiJQYyZtXIqFfDHcOK+r0QCSP0PeRdRXbvqXzle5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fynU6Aah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890FA606A33D;
	Mon,  7 Dec 2026 08:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fynU6Aah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E711F00A1C;
	Mon,  7 Dec 2026 08:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632746;
	bh=oxz240eROrad+dbZbVHwjB2CkwEiv7TE7p6qc/nrJuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fynU6AahNTsBeQU427UC5t8XurbAQZRBqMjTc3GXq/ngreSfupRhBL/xykGnftxlC
	 IMmDcClmnM0pT9BcHO5b2LCEXIt2tbIWv99MgzhYD9PH6DPstqmXNzZjjuJkAt2pnc
	 WEeihKimRgPBDw0kXm7xT0qXCS5xjbnbXONJEPkDVTGQC6dW/WKrQnhK9eXqvRb4/o
	 YD8IXU9jmfhedAbghgnzswHXW5wF+KLFpBgWgrakE0Xeb6GTYv7F8oTYd8Lz7pzCZF
	 behvKS2KPqYIxnvfjA33VeUz60Au3Bd69Fm0emH3AD7T64Y2EvnIRDdyV3HN2j97XS
	 FSl8KUQLu93gg==
Message-ID: <sashiko-outbox-253589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/2] rtc: Add NXP PCF85053 driver support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207081003.2902219-2-lakshay.piplani@nxp.com>
References: <20261207081003.2902219-1-lakshay.piplani@nxp.com>
 <20261207081003.2902219-2-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:39:05 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] rtc: pcf85053_probe() wake IRQ registration conflicts with I2C
  core
- [Medium] rtc: pcf85053: pcf85053_rtc_set_alarm() returns -EINVAL
  instead of -ETIME
- [Medium] rtc: pcf85053: pcf85053_clkout_is_prepared() returns negative
  errno as true
- [Medium] rtc: pcf85053: RTC_VL_CLR clears data-invalid flags without
  CAP_SYS_TIME
- [Medium] rtc: pcf85053: IRQ enabled in pcf85053_probe() races with RTC
  registration
- [Medium] rtc: pcf85053: unlocked pcf85053_irq() races with alarm
  programming
- [Low] rtc: misplaced PCF85053 Kconfig/Makefile entries and OF
  dependency
- [Low] rtc: pcf85053: positional name initializer in pcf85053_id[]
--

commit 927f194763092e0cb8af03e85a8bace90b4eacea
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

rtc: Add NXP PCF85053 driver support

This commit adds an I2C RTC driver for the NXP PCF85053, supporting time
and alarm operations, wakeup interrupts, a 32.768 kHz clock output, and
primary/secondary bus ownership.

> diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
> index 73ec9230edfd0..0c952a764c365 100644
> --- a/drivers/rtc/Kconfig
> +++ b/drivers/rtc/Kconfig
> @@ -1031,6 +1031,17 @@ config RTC_DRV_PCF85063
>  	  This driver can also be built as a module. If so, the module
>  	  will be called rtc-pcf85063.
> =20
> +config RTC_DRV_PCF85053
> +	tristate "NXP PCF85053"
> +	depends on OF && I2C
> +	select REGMAP_I2C
> +	help
> +	  If you say yes here you get support for the NXP PCF85053 I2C Bootable=
 CPU RTC
> +	  chip.
> +
> +	  This driver can also be built as a module. If so, the module
> +	  will be called rtc-pcf85053.
> +
>  config RTC_DRV_RV3029C2
>  	tristate "Micro Crystal RV3029/3049"
>  	depends on RTC_I2C_AND_SPI
> diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
> index 46f1a0fc24165..bd5f5534caaac 100644
> --- a/drivers/rtc/Makefile
> +++ b/drivers/rtc/Makefile
> @@ -131,6 +131,7 @@ obj-$(CONFIG_RTC_DRV_PALMAS)	+=3D rtc-palmas.o
>  obj-$(CONFIG_RTC_DRV_PCF2123)	+=3D rtc-pcf2123.o
>  obj-$(CONFIG_RTC_DRV_PCF2127)	+=3D rtc-pcf2127.o
>  obj-$(CONFIG_RTC_DRV_PCF85063)	+=3D rtc-pcf85063.o
> +obj-$(CONFIG_RTC_DRV_PCF85053)	+=3D rtc-pcf85053.o
>  obj-$(CONFIG_RTC_DRV_PCF8523)	+=3D rtc-pcf8523.o
>  obj-$(CONFIG_RTC_DRV_PCF85363)	+=3D rtc-pcf85363.o
>  obj-$(CONFIG_RTC_DRV_PCF8563)	+=3D rtc-pcf8563.o

[Severity: Low]
Should RTC_DRV_PCF85053 be moved into the "I2C RTC drivers" (if I2C)
section of drivers/rtc/Kconfig and drop "depends on OF"?  It is an
I2C-only driver, and pcf85053_probe() already handles instantiation
without a firmware node, so requiring OF blocks non-OF platforms
unnecessarily.

Removing "depends on OF" also means dropping the of_match_ptr() wrapper
on pcf85053_of_match in pcf85053_driver so !CONFIG_OF builds do not warn
about an unused variable.  In drivers/rtc/Makefile, rtc-pcf85053.o should
also be placed alphabetically before rtc-pcf85063.o.

> diff --git a/drivers/rtc/rtc-pcf85053.c b/drivers/rtc/rtc-pcf85053.c
> new file mode 100644
> index 0000000000000..fa1d97fc2f32e
> --- /dev/null
> +++ b/drivers/rtc/rtc-pcf85053.c

[ ... ]

> +static irqreturn_t pcf85053_irq(int irq, void *dev_id)
> +{
> +	struct device *dev =3D dev_id;
> +	struct pcf85053 *pcf85053 =3D dev_get_drvdata(dev);
> +	unsigned int st;
> +	int err;
> +
> +	err =3D regmap_read(pcf85053->regmap, PCF85053_REG_ST, &st);
> +	if (err || !(st & PCF85053_BIT_AF))
> +		return IRQ_NONE;
> +
> +	/*
> +	 * The alarm matches every day; disable AIE to make it one-shot. Mask
> +	 * the interrupt before clearing AF so there is no window where AF is
> +	 * cleared but AIE is still able to re-assert the line.
> +	 */
> +	err =3D pcf85053_set_aie(pcf85053->regmap, false);
> +	if (err)
> +		dev_err_ratelimited(dev, "failed to disable alarm interrupt\n");
> +
> +	/* Clear AF to release the interrupt line. */
> +	err =3D pcf85053_clear_status(pcf85053->regmap, PCF85053_BIT_AF);
> +	if (err) {
> +		dev_err_ratelimited(dev, "failed to clear alarm flag\n");
> +		return IRQ_HANDLED;
> +	}
> +
> +	rtc_update_irq(pcf85053->rtc, 1, RTC_IRQF | RTC_AF);
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can pcf85053_irq() clobber a newly armed alarm because it runs without
rtc->ops_lock?

CPU0                              CPU1
pcf85053_irq()
  regmap_read(ST) -> AF=3D1
                                  alarmtimer_suspend()
                                    ...
                                    mutex_lock(&rtc->ops_lock)
                                    pcf85053_rtc_set_alarm()
                                      clear AF, set AIE=3D1
                                    mutex_unlock(&rtc->ops_lock)
  pcf85053_set_aie(false)  <-- clears newly armed AIE=3D1
  clear AF
  rtc_update_irq()

Because rtc->irqwork runs asynchronously on system_wq and pm_stay_awake()
does not abort normal suspend when events_check_enabled is false, the
system can enter suspend with AIE=3D0 and miss the wakeup alarm.

Also, if pcf85053_clear_status() fails after pcf85053_set_aie(false) has
already succeeded, returning early skips rtc_update_irq(), leaving AIE=3D0
without scheduling rtc_timer_do_work() to reprogram queued timers.

Holding guard(rtc_ops)(pcf85053->rtc) in pcf85053_irq() serializes it
with alarm programming, and calling rtc_update_irq() even if clearing AF
fails avoids stranding queued timers.

[ ... ]

> +static int pcf85053_rtc_set_alarm(struct device *dev, struct rtc_wkalrm =
*tm)
> +{
> +	struct pcf85053 *pcf85053 =3D dev_get_drvdata(dev);
> +	bool is_24h, is_bin;
> +	struct rtc_time now_tm;
> +	time64_t now, later;
> +	unsigned int ctrl;
> +	u8 sec, min, hr;
> +	int err;
> +
> +	/* Secondary has read-only access to the alarm registers. */
> +	if (!pcf85053->is_primary)
> +		return -EACCES;
> +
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
> +		return -EINVAL;

[Severity: Medium]
Should this return -ETIME instead of -EINVAL when later <=3D now?

If the hardware seconds counter rolls over between __rtc_set_alarm() and
pcf85053_rtc_read_time(), the RTC core relies on -ETIME to schedule
rtc->irqwork and expire the alarm.  Returning -EINVAL instead causes
rtc_timer_enqueue() to fail and dequeue the timer, and causes
rtc_timer_do_work() to drop it without invoking its callback.

[ ... ]

> +	case RTC_VL_CLR:
> +		/* Only the primary interface may write the status register. */
> +		if (!pcf85053->is_primary)
> +			return -EACCES;
> +
> +		return pcf85053_clear_status(pcf85053->regmap,
> +					     PCF85053_BIT_OF | PCF85053_BIT_RTCF);

[Severity: Medium]
Should RTC_VL_CLR be removed here?  Clearing PCF85053_BIT_OF and
PCF85053_BIT_RTCF clears the RTC_VL_DATA_INVALID condition without
programming a valid time, defeating the validity check in
pcf85053_rtc_read_time() so later readers trust corrupted clock values.

In addition, rtc_dev_ioctl() only checks CAP_SYS_TIME for core
time-setting ioctls and dispatches RTC_VL_CLR directly to ops->ioctl(),
allowing any user who can open the RTC device to bypass CAP_SYS_TIME.
Data-invalid flags should only be cleared by set_time().

[ ... ]

> +static int pcf85053_clkout_is_prepared(struct clk_hw *hw)
> +{
> +	struct pcf85053 *pcf85053 =3D clkout_hw_to_pcf85053(hw);
> +	unsigned int val =3D 0;
> +	int err;
> +
> +	err =3D regmap_read(pcf85053->regmap, PCF85053_REG_CLKO, &val);
> +	if (err)
> +		return err;
> +
> +	return !!(val & PCF85053_REG_CLKO_CKE);
> +}

[Severity: Medium]
Does returning a negative errno here get treated as true by the clock
framework?

clk_core_is_prepared() assigns the return value of ops->is_prepared() to
a bool, so an I2C read failure like -EIO evaluates to true.  During
clk_unprepare_unused_subtree(), that causes the clock framework to call
pcf85053_clkout_unprepare() and claim XCLK and disable CLKOUT even though
reading the register failed.  Returning 0 on error avoids this.

[ ... ]

> +		err =3D devm_request_threaded_irq(dev, client->irq,
> +						NULL, pcf85053_irq,
> +						IRQF_ONESHOT,
> +						"pcf85053", dev);
> +		if (err)
> +			return dev_err_probe(dev, err,
> +					     "unable to request IRQ %d\n",
> +					     client->irq);

[Severity: Medium]
Can requesting client->irq without IRQF_NO_AUTOEN race with
devm_rtc_register_device() if an alarm is already pending in hardware?

CPU0                              CPU1
__devm_rtc_register_device()
  __rtc_read_alarm() -> AIE=3D1
                                  pcf85053_irq()
                                    pcf85053_set_aie(false)
                                    clear AF
                                    rtc_update_irq()
                                  rtc_timer_do_work()
                                    timerqueue empty, AIE stays 0
  rtc_initialize_alarm()
    enqueues aie_timer  <-- AIE is 0 in hardware

Because probe leaves AIE and AF untouched, a pending alarm can fire
immediately and clear AIE while __devm_rtc_register_device() is still
initializing, leaving an enabled timer queued in software with AIE=3D0 in
hardware.  Concurrently, rtc_device_get_offset() writes rtc->start_secs
and rtc->offset_secs without ops_lock while rtc_timer_do_work() reads
them.

Requesting the IRQ with IRQF_ONESHOT | IRQF_NO_AUTOEN and calling
enable_irq() after devm_rtc_register_device() closes this window.

> +		set_bit(RTC_FEATURE_ALARM, pcf85053->rtc->features);
> +		err =3D devm_device_init_wakeup(dev);
> +		if (err)
> +			return dev_err_probe(dev, err,
> +					     "failed to initialize wakeup\n");
> +		err =3D devm_pm_set_wake_irq(dev, client->irq);
> +		if (err)
> +			return dev_err_probe(dev, err,
> +					     "failed to set wake IRQ\n");

[Severity: High]
Does unconditionally calling devm_pm_set_wake_irq() break probe whenever
wakeup-source is set in device tree?

When wakeup-source is present, of_i2c_get_board_info() sets
I2C_CLIENT_WAKE, and i2c_device_probe() already calls
device_init_wakeup() and dev_pm_set_wake_irq() before invoking
pcf85053_probe().  Calling devm_pm_set_wake_irq() again hits the
dev_WARN_ONCE() check in dev_pm_attach_wake_irq() and returns -EEXIST,
causing probe to fail.

The driver can rely on the I2C core's wakeup-source handling, or skip
setting up wakeup and the wake IRQ when device_can_wakeup(dev) is already
true.

[ ... ]

> +static const struct i2c_device_id pcf85053_id[] =3D {
> +	{ "pcf85053", .driver_data =3D (kernel_ulong_t)&config_pcf85053 },
> +	{ }
> +};

[Severity: Low]
This isn't a bug, but new struct i2c_device_id entries should use named
initializers for all fields (i.e. .name =3D "pcf85053").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207081003.2902=
219-1-lakshay.piplani@nxp.com?part=3D2
