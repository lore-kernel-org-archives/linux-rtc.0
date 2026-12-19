Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696453;
	b=0uo16SA0bV40v6QKVSV7izSZj8IofficwaNRX6P3zrf/kWAW8faMQVXXsxwymp1rgXfD
	 rZWDYwcQHbsT4sciIhwXMXw9dKEZYAFYkUpiSqrWs0YTjoFeXynTiPLhXOKWckkrCj5II
	 c0xxaST5xEXyX1DPFAtkZQyJNBN7p0xT3nfIhza8uD5Jc30R5jD0jnpXbKCcR9Vhem17x
	 jm1K8NPkENSI27W36mf/55P/xovaU6sO/GLrEG3lLv55lORKso8Ob3dit7bPAAqYiTsLR
	 T0IGEAJY3yTy/jGT909abSse0ByzKXzRmCijHRDuZ9dfGGXXsla3C7DstWb+z6Zdj5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2g8G+5SUPMoCv/5TgLJd3jaJ42+Ip6TBaQouOuhPCAA=;
	b=fc2wNv4aH2udQ5H0meP+jIUFyy0L76HWMAqLr/MRYsqe8Wn1dY3zxIIz3NhdJb5bgdhf
	 j8SmGUXZ+p+kBFc+gaFz6ekrnGL2chlN/NiToeu9tzUO1s5BcCmYmPysfJ12mW6olfhYF
	 0YYjhPZv2U/RSXW4c4QgAJrLLf0TcOWgFU8GZ9vn4RVlUw404z7fpBp99Q4CWQZWiA0Xp
	 l2tFWEYX2NyZpvG9krki0Io1hvqyr2YFRZKdHYCQUuf1nmFyK6tvT+KM/mUwjW6Nl/WOR
	 6+MAfkkMW+tC2QYUL+woB1/M8FpL0gWP/Kak2Zn6bz+DM09beHrSKYbNalz20ltt9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrpV8Tsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB8B606A32F;
	Sat, 19 Dec 2026 16:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrpV8Tsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586D21F000D9;
	Sat, 19 Dec 2026 16:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696452;
	bh=2g8G+5SUPMoCv/5TgLJd3jaJ42+Ip6TBaQouOuhPCAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrpV8TswzKwd9X/xql0s+Rb4hPs6O29tnWXaOJdTt50GM/s3Cq3QhhRxGIbCuqu+H
	 mXv/t8w4GTv5l3GXB1g2f5Ku+/4VYslodqaAQeVXJxNU0HYoNV5Dgw9fktkHDqsKjI
	 U1rJuM0kgpmm14Ep+lGcm33bl+CvcWJ0jb+uSLoM4GPETD8LDJkSLzO2JsXEeI7Y0s
	 ODHNERbWgCZPgRGt1xDLc51WYAPi4dNQCoxJfRjy/H4UteKAnsb+Rhd1+FulMOu8Md
	 5pPXr+aea2B1i7PGvJc5b4kOGIHpY7n29nwFsVpTdmoYp9QQIhScK49NCXXDrc9FKu
	 BrRPM84J9k7DA==
Message-ID: <sashiko-outbox-279656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] rtc: Add StarFive JH7110 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3dlbiBPJ0hlaGly?= <oo.hehir@gmail.com>, linux-rtc@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219155654.97927-3-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
 <20261219155654.97927-3-oo.hehir@gmail.com>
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
Date: Sat, 19 Dec 2026 16:07:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: jh7110: zero delay_us atomic poll in hardirq
  jh7110_rtc_clear_events()
--

commit 797198f5eba3a23c969c8fad7220a2bda6163a78
Author: Owen O'Hehir <oo.hehir@gmail.com>

rtc: Add StarFive JH7110 RTC driver

This commit adds an RTC driver for the StarFive JH7110 SoC with support
for time, alarm with wakeup, and frequency offset calibration.

> diff --git a/drivers/rtc/rtc-jh7110.c b/drivers/rtc/rtc-jh7110.c
> new file mode 100644
> index 0000000000000..1dafdfcd7dc09
> --- /dev/null
> +++ b/drivers/rtc/rtc-jh7110.c

[ ... ]

> +/* An event bit can take several cycles to clear after the write */
> +static int jh7110_rtc_clear_events(struct jh7110_rtc *jrtc, u32 events)
> +{
> +	u32 val;
> +
> +	writel(events, jrtc->base + JH7110_RTC_IRQ_EVENT);
> +
> +	return readl_poll_timeout_atomic(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
> +					 !(val & events), 0, JH7110_RTC_SYNC_TIMEOUT_US);
> +}
> +
> +static irqreturn_t jh7110_rtc_irq(int irq, void *data)
> +{
> +	struct jh7110_rtc *jrtc =3D data;
> +	u32 events;
> +
> +	events =3D readl(jrtc->base + JH7110_RTC_IRQ_EVENT) &
> +		 readl(jrtc->base + JH7110_RTC_IRQ_EN) & JH7110_RTC_IRQ_ALL;
> +	if (!events)
> +		return IRQ_NONE;
> +
> +	if (jh7110_rtc_clear_events(jrtc, events))
> +		dev_warn_ratelimited(&jrtc->rtc->dev, "interrupt events 0x%x not clear=
ed\n",
> +				     events);
> +
> +	if (events & JH7110_RTC_IRQ_ALARM)
> +		rtc_update_irq(jrtc->rtc, 1, RTC_AF | RTC_IRQF);
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can passing delay_us =3D 0 to readl_poll_timeout_atomic() turn the 1 ms
timeout in jh7110_rtc_clear_events() into a long hardirq stall?

poll_timeout_us_atomic() does not measure wall time; it initializes
__left_ns to timeout_us * NSEC_PER_USEC and only decrements it by 1 per
iteration when delay_us is 0:

include/linux/iopoll.h:poll_timeout_us_atomic() {
    ...
		if (__delay_us) {
			udelay(__delay_us);
			if (__timeout_us)
				__left_ns -=3D __delay_ns;
		}
		cpu_relax();
		if (__timeout_us)
			__left_ns--;
    ...
}

With JH7110_RTC_SYNC_TIMEOUT_US set to 1000, a stuck event bit or stopped
32.768 kHz clock runs over a million fenced MMIO reads instead of 1 ms,
stalling the CPU for tens to hundreds of milliseconds with interrupts
disabled.  Even on normal alarms, it tight-loops MMIO reads in hardirq.

Since rtc_update_irq() only schedules work, switching jh7110_rtc_irq() to
devm_request_threaded_irq() with IRQF_ONESHOT and using
readl_poll_timeout() with a non-zero sleep (such as 10 us, matching
jh7110_rtc_set_time()) would avoid both the broken timeout and the busy-wai=
t.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219155654.9792=
7-1-oo.hehir@gmail.com?part=3D2
