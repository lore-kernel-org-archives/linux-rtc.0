Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663607;
	b=YoE1jAbawdx1ZyBY1eHCRQSmhY5wdRcOPMpms9NiGtTSDLmivBmsgV8lO8RFU/DyIMvH
	 I+AhWV3+XnmdH949KnGXa892zs8UlGbnYMuQTNfGT8yoePbF0r584pFKRYhDBdFQ5Af1J
	 SYwwaU1WDjs2uxqjCSIkXJoEJm6GAXHzsVvrzm73cKukN56P2ntwDQXj/bTmLAEmRjCTz
	 PDL5KCAs+z5f9fKRLZDwMlY6CZme4HqB8PFM9js7MIZ8Ad6VAuSaA9sbk3vxOB3jSS5rn
	 z9rgJw6vc9hMJyXjmUcBkUYX2gaZl7m8rlHs1M6qDWzmunfkdBUodU2EFkOdLEatQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9A18aXqoxuy61dFnYd3mvdRj6CrM9Wb0gpHs6dk28to=;
	b=QaBdLn123h3k/xlXRd7w/YniAd3VziAW2ouPk8d0RvnkYz4QaDXZdIVHHiRElp/DU8Wp
	 93CPYIPAK5L+B9K9NScMK8RcTyJyy1Wc8EFIIGsYqvAxWJwQ4WgAyyBKfNLTCSjNjs1ky
	 w0qXx5GjpIlQzC7Hv/OrM0EjzuFiYEyrrPYFupXZcy0BEUP6Jqf+aJcZEJAkLQ4ew+new
	 LvAZtwB3ye4mfYojO+eke/iAm2QfNG6Pcte/efFBWlcviWpfliGKrt1AtHD8WmPNhpAig
	 LBIglXZ6C6mLsoDiXOxLg8tF8pIRSrUVdAFXJzxoVCVMlaccrmUrsf+iloH4O1885Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/MwurTk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FBA606A31F
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 17:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/MwurTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDB1A1F00936;
	Mon,  7 Dec 2026 17:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663606;
	bh=9A18aXqoxuy61dFnYd3mvdRj6CrM9Wb0gpHs6dk28to=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V/MwurTkupb9DUuSl3M7vXOR4sqlSb/nL8Cx2g7j6xrF1c8CFgY+Z/lTHpkBDfPMr
	 lsnyysiCn+P7GJYr4e2YVTRCGRAj/Q3JCzXuRwXatPuRUvYeAgx9v1rlxnVenSostw
	 phx3eo0uDmKkNYQavs1RSJJekRCJRgzocdCtW74Mtmjo1BQAWjB2y0H6ofa3gGBapL
	 JPyGmTfGmPwbWQ1bqLLmnHyzp6vBlRK2yYIb2LRk4YEGQ5CECzLczx0ujiL/pG+BIS
	 a+2PRsHlOu0fXQGVOlrYmXaVrgM60jrxsko4bFrZZCBnd4h4w48c0LGofK1WDxzfKw
	 IHh7GOtlrLCXw==
Message-ID: <sashiko-outbox-254561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] rtc: rx8010: report minute alarm resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207153247.8939-4-n482525715@163.com>
References: <20261207153247.8939-1-n482525715@163.com>
 <20261207153247.8939-4-n482525715@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:13:26 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: rx8010: patch ordering after 54ccadf5fdda breaks
  bisectability
- [Low] rtc: rx8010: commit message misstates monthly alarm wrap as
  daily
--

commit a236a1ae94ffeb8e4334067b3df371915096daaa
Author: niu xiaolong <n482525715@163.com>

rtc: rx8010: report minute alarm resolution

This commit sets RTC_FEATURE_ALARM_RES_MINUTE in rx8010_probe() so the RTC
core accounts for the RX8010's minute-granularity alarm.

> Take an alarm requested for 10:00:30 at 10:00:20. The driver programs
> 10:00, but that minute has already started, so the hardware does not
> match it until the next day.

[Severity: Low]
Does the hardware wrap monthly here rather than daily?

rx8010_set_alarm() sets RX8010_EXT_WADA and programs tm_mday into
RX8010_ALWDAY without RX8010_ALARM_AE for valid day-of-month values, so a
missed alarm will not match until the same day next month.

[ ... ]

> diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
> index 120cac90adccb..136f637bbd27b 100644
> --- a/drivers/rtc/rtc-rx8010.c
> +++ b/drivers/rtc/rtc-rx8010.c
> @@ -409,6 +409,7 @@ static int rx8010_probe(struct i2c_client *client)
>  	}
> =20
>  	rx8010->rtc->ops =3D &rx8010_rtc_ops;
> +	set_bit(RTC_FEATURE_ALARM_RES_MINUTE, rx8010->rtc->features);
>  	rx8010->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_2000;
>  	rx8010->rtc->range_max =3D RTC_TIMESTAMP_END_2099;

[Severity: Medium]
Should this patch be ordered before commit "rtc: rx8010: don't enable the
update interrupt for the alarm" to preserve bisectability?

That earlier patch drops RX8010_CTRL_UIE from rx8010_set_alarm() and
rx8010_alarm_irq_enable() while RTC_FEATURE_ALARM_RES_MINUTE is still
unset.  At that commit, rtc_set_alarm() keeps the sub-minute expiry while
the driver drops tm_sec, so alarms with a non-zero tm_sec are lost.

Moving this change ahead of that patch, or combining the two, avoids
leaving a broken intermediate commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153247.8939=
-1-n482525715@163.com?part=3D3
