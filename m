Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435406;
	b=m3ihX82rwbNbKPRsQstX0redFyQVzWD93ovte75t89Cvbm6SWv3uZTCn0MpGWGHRKAZQ
	 2w6RiiEg+iuz+18a9B/pW4KRvU0Y7GMqCXZipQWgi7aQHZLQ2l/R5ckP2DIB90/S/w5zw
	 YEneeMqjX2pHJrN7cXtU/kIYC/aVY2EDFKhYxbVUNHSEz10AXMYt+IiUu6BtW0SXGuWWg
	 kPlP9I3K3E8csBulGpoiQMQoAkNvJpe6Avi++W+CQYcExLDTO53O028hQT//QaWTo6akW
	 4e54Oa+0EGn8khSvVtp08QOwe/m7dv/9/QGi8lSYm1+zvNQQwgzV1EfyxKl6+B5uvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435406;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mcgcjT/lyu6aRsARdRWgY2CdWldTLO3DgG5rFoUdGoA=;
	b=3LJZUT0fF9g/U5C2jvmzHmWqXXaZDNd4I6QGooOxZjMLHDpuUIn/TXCA7lS5mQp3b/a+
	 QiCTTlCNny+mTfB29xhlmORXpA7vtxQHUX3kLakmJbIwflRd+aDUWEMhZaopnxs2qOCcM
	 giUsMYFjAO9j1V3z8+cO1qiKq1KID/zBt0pDpojyW4mEC9te3JxL1rIoQqtTrKDO7CwBC
	 R4lpuuduVLYSa3OBxKE8Ag8lvjZybLEj1CgxZ3ydZjLHnyfQTtvrieto4kua93xJMhR1R
	 ryq4lM2iuNJZPi+cijXGvBL8s0d0qkagqcnMVXH5SRDyKjrdoHJBgXVnrOih6UmNQ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu6eglZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2DC606A321
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 15:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nu6eglZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126941F01562;
	Wed, 16 Dec 2026 15:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797435406;
	bh=mcgcjT/lyu6aRsARdRWgY2CdWldTLO3DgG5rFoUdGoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nu6eglZ17aPpqeeg8QEK24Ob1PLZSgcbZlOabzwFOs8CSeVpO/wVhcY3D4/hN0yAf
	 Jgq55S2DO4RL1KG3GgGYcjSsgupVLCbm05xZmbtirzo8kPeWjtHsmPx6vgCPnvCf7R
	 jaGBiA13dvUbSP5Y9MHKvjO81RITf4HUAR4zoiB4iWZ/DbgzcXV5YamV7PSxwDjdwv
	 Toa2sg+eG5offXACh/cHcH2OiV659eC0uoMXmlqZBwBs7i653WRLCqgbYiyUHxEroq
	 DaNfYDo4zsYbz41zieKB8SFl+Ps2CqU+BTxUkdosLdMCpQiDqMgYzpa81l1lXsp0Qe
	 H5rvcQkl3Vvag==
Message-ID: <sashiko-outbox-273346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] alarmtimer: Do not abort suspend when pm_trace has
 overwritten the RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateus Seiboth" <mateusseiboth@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261216152628.3413013-1-mateusseiboth@gmail.com>
References: <20261216152628.3413013-1-mateusseiboth@gmail.com>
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
Date: Wed, 16 Dec 2026 15:36:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] alarmtimer: missing Fixes trailer for commit ba58d1020a54
- [Low] alarmtimer: non-CMOS RTC -EIO misclassified as pm_trace abuse
--

commit 2c2f265868a7fa7a90066f9109c9e139af96b1f9
Author: Mateus Seiboth <mateusseiboth@gmail.com>

> alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC
>
> With /sys/power/pm_trace enabled, device_suspend() writes a hash of the
> device into the CMOS RTC before each suspend callback and sets
> pm_trace_rtc_abused. Until PM_POST_SUSPEND, cmos_read_time() then
> returns -EIO.
>
> alarmtimer_suspend() ignores the failed rtc_read_time(), but
> rtc_timer_start() reads the time again in rtc_timer_enqueue() and
> alarmtimer_suspend() returns that -EIO:
>
>   alarmtimer alarmtimer.0.auto: PM: failed to suspend: error -5
>
> So while an alarm is pending, which is always the case on Android, no
> suspend can complete with pm_trace enabled, and a resume hang cannot be
> traced on such a system.
>
> When the RTC read fails with -EIO and pm_trace_rtc_valid() is false,
> suspend without the RTC wakeup alarm and say so once. Other RTC errors
> still abort the suspend. Nothing changes with pm_trace disabled or
> without CONFIG_PM_TRACE.
>
> Seen on a MacBookAir7,2 and a MacBookPro11,1, where every suspend
> failed while pm_trace was enabled. Tested with S3 on QEMU q35 with
> rtc-cmos and on the MacBookPro11,1.
>
> Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/326
> Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>

[Severity: Low]
This fixes the suspend failure introduced when cmos_read_time() started
returning -EIO while pm_trace is active.  Should this include:

  Fixes: ba58d1020a54 ("timekeeping: Ignore the bogus sleep time if pm_trac=
e is enabled")

> diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
> index 82f5dd62b3c1a..94946d4222e7b 100644
> --- a/kernel/time/alarmtimer.c
> +++ b/kernel/time/alarmtimer.c

[ ... ]

> @@ -296,7 +297,17 @@ static int alarmtimer_suspend(struct device *dev)
> =20
>  	/* Setup an rtc timer to fire that far in the future */
>  	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
> -	rtc_read_time(rtc, &tm);
> +	ret =3D rtc_read_time(rtc, &tm);
> +	/*
> +	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
> +	 * the time and rtc-cmos refuses to read it. No alarm can be set
> +	 * against it, so suspend without the wakeup alarm rather than
> +	 * failing every suspend.
> +	 */
> +	if (ret =3D=3D -EIO && !pm_trace_rtc_valid()) {
> +		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wak=
e the system\n");
> +		return 0;
> +	}

[Severity: Low]
Can this misclassify a genuine -EIO from a non-CMOS RTC when pm_trace is
enabled?

pm_trace only clobbers the legacy MC146818 CMOS RTC in set_magic_time()
and exposes a single global pm_trace_rtc_abused flag.  Meanwhile,
alarmtimer_rtc_add_device() binds wakeup_ctl.rtc to whichever
wakeup-capable alarm RTC registers first, such as rtc-efi.

If a non-CMOS RTC returns a real -EIO during suspend while pm_trace is
active, this logs a misleading pm_trace warning and returns 0 instead of
aborting suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216152628.3413=
013-1-mateusseiboth@gmail.com?part=3D1
