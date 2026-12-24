Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112798;
	b=aSMpqfyUU+S0urGT9U4GsiaHs4oueluJawpKJBSgAK0/I+VSvdMU78/xCVN9IJpLMbDW
	 alEr+MfSaLo2JMRo3bPKucXc9BsVynHnT/ZAvOH2wLMmSpfCejak7sG02B7awShiY59qa
	 ncpXjbSErr7s5xIVgylYX9/nmhwxm2ifaausM338N+yazO881OlRbUf02smFCPlBxGIpy
	 sphM7dnINhBMDlvrLS2m8aR8k3OIeiWk9ae6z+ABHnhvnzIQvn8mU09vPYFOtToIXGz4M
	 9yoT26sL+4R3ex8FUkeMQIop7CYD7wHZ6n0zYznnw57Gze3oNYTk6V8BdNA400ImKkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/r4omHkbDYgWUvLIyLxZsnyRBgXiW/8+nTaMRrZ+meU=;
	b=qzNitb8jXAnNCkEMJgjrIlHJK54DxTe9cLByYTpBUUqlFZN7jWYivOc7NHERoMpyP1Do
	 0ylJBSYb9ep8jfw0xu2azqQwOKpK85r8pv1tWTAYUUjqrbmKSbb2kq3XSVbTsIXpeTQ4Q
	 FeKV1rfoIOam+4XwTkoBaGVPyo7Y0S+XjIGiYjQwN8ZMmth/YaMfXE1m+1+2Pbm4nAfTx
	 B/I9hUuWqlPjQp/TUO9oVReSw0zkIdHon7g7uCOJryg67u2t4y5/rPqERZBVwLhi+Y8GD
	 RJ4q2sKauuW3bEa1IlriamlyYQ+jhoMTSUeTtOi3MYjglBqfiu77cLASYxED69WWDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOUKWXsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3569D606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 11:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOUKWXsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA141F000D9;
	Thu, 24 Dec 2026 11:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112798;
	bh=/r4omHkbDYgWUvLIyLxZsnyRBgXiW/8+nTaMRrZ+meU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OOUKWXsmO+mfjNri2CHm4HclqA9e/Q3Iv4giY/12K+aGuk2gWiSz/wNV6a/JHjXXS
	 /iANIsxderN6j95mcs8EfRS9a49NSYlmU92vwRCRNP2bpF2O3hCqWH0vbEbmW81ui7
	 GksUVvJs15PhS2zZP/KgsVYsPth74PYZuYY2CHknhgg76Un7NhxeWIAn6z80+Mjc9E
	 c8i2/v8io5QSVTAk4nOjrVVVRfqUo+zxaoG7b8fAsN5hqtUZLgBoNFv2CO+vuaHt0g
	 xyUKCY/iwc+tiNzRaRHPbm9h7XFR7i2e9MpEaRvg6+9FWNg/iXTXZrt4hA4f52wsvg
	 rmvnK9MG7wEHg==
Message-ID: <sashiko-outbox-287257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] rtc: test: shut down alarm timer on detach
Reply-To: sashiko-reviews@lists.linux.dev
To: arifbalik <arifbalik@outlook.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <GV2P189MB3078E3336AA2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
References: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
 <GV2P189MB3078E3336AA2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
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
Date: Thu, 24 Dec 2026 11:46:37 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] rtc: test: add_timer() on pending timer in
  test_rtc_alarm_irq_enable() [1]
--

commit ddae62ef45c977fb92c474d16020a7e461915d30
Author: arifbalik <arifbalik@outlook.com>

rtc: test: shut down alarm timer on detach

This commit registers a devm action in test_probe() to call
timer_shutdown_sync() on rtd->alarm before devm_rtc_register_device(),
ensuring the alarm timer is stopped when the device is detached.

> diff --git a/drivers/rtc/rtc-test.c b/drivers/rtc/rtc-test.c
> index 94f995febe5b4..8bb29743794bb 100644
> --- a/drivers/rtc/rtc-test.c
> +++ b/drivers/rtc/rtc-test.c

[ ... ]

> @@ -138,6 +144,11 @@ static int test_probe(struct platform_device *plat_d=
ev)
>  	timer_setup(&rtd->alarm, test_rtc_alarm_handler, 0);
>  	rtd->alarm.expires =3D 0;
> =20
> +	ret =3D devm_add_action_or_reset(&plat_dev->dev, test_rtc_timer_shutdow=
n,
> +				       &rtd->alarm);
> +	if (ret)
> +		return ret;
> +
>  	return devm_rtc_register_device(rtd->rtc);
>  }

[Severity: High]
This problem wasn't introduced by this patch, but can
test_rtc_alarm_irq_enable() call add_timer() on rtd->alarm while it is
already pending [1]?

When rtc_alarm_irq_enable() enables the alarm interrupt, it calls
rtc_timer_enqueue().  If the timer is earliest in rtc->timerqueue, that
calls __rtc_set_alarm() -> test_rtc_set_alarm(), queuing rtd->alarm via
add_timer(), and then calls test_rtc_alarm_irq_enable():

drivers/rtc/rtc-test.c:test_rtc_alarm_irq_enable() {
    ...
	if (enable)
		add_timer(&rtd->alarm);
	else
		timer_delete(&rtd->alarm);
    ...
}

Calling add_timer() a second time on the already-pending rtd->alarm
triggers WARN_ON_ONCE(timer_pending(timer)) in add_timer().  Using
mod_timer(&rtd->alarm, rtd->alarm.expires) instead of add_timer() would
avoid re-adding a pending timer.

[1] https://sashiko.dev/#/bug/linux-20b12b20-6ca9-4a0f-9805-7110e51a1397

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/GV2P189MB3078E3336A=
A2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM?part=3D1
