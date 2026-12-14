Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222435;
	b=QczScv/qlyJwVOWRYXi2ZRsM3n0WV6E6/av8brbuQwauQjZf3G7hziFhXltsJtlJApox
	 l2Cb2+MMwlN79r3jZAUNCYtiagETXdFpWx+wtJjhADAGk0POj1Mo4BHDTYdDtBJujd5gm
	 vZQRSs/I+CjsBRlooup6+dpdjtYI7wHSQqh5tj/w6+fyJK1idrMXSq8tzogvfhkdx0HNF
	 6UKHAHROuydr5ZE4z96WvcZEvW78CH+yB/PeTdVd3Y5xhWeUWUjWBWeMEoNHYdauYVewk
	 HStqfJ+EFmxp/ydpTvdpX/P4+UCZ3wJxp3vMUvRmOACfOjSYJVXJ4xHnol5W93QNllg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wM/Pu0OsnyBFonfFngBsl1KCn6P4GsBX4BtB7byjIUw=;
	b=lI6PHmDmCxzFSWYB//eBhmq+KYJf+NQo1R/BHIpaCnCN9SEoZw7LyBeEyZ+BRjvcrXF3
	 QLHZeq+YeTmBE1ePUGotBZu0pgUBvZ8zB8fJUsFAI7bTC57dK9xYsPzpWQzdwxolQKxec
	 3tUNCE3n33OjxZJ50RpecEbai0HrOnr8Cd0tiaNpTZAf935SaazxOJuxew9EYctsIafS5
	 wrFnuTZHWOXJR88O8tr7LNiAVj2oyRv7zfrygYpX8z9a5huv8mcV4zYxejie/WxSUZtze
	 ap1tGlHKW+Hqq9JzJda1HpRDp10nX2ILZAN3s9sbNcS7HKRQkJxOeLC/nf5kZuzLwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkCmMZJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE50D606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 04:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkCmMZJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3B31F01563;
	Mon, 14 Dec 2026 04:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222435;
	bh=wM/Pu0OsnyBFonfFngBsl1KCn6P4GsBX4BtB7byjIUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JkCmMZJG2mkwgPe4YLzTVMiFLreQhUUwFVGXZ+scAxGe9cmA625gBnYtfVDpnFIel
	 3Y5lvetQVrI08gj4v/8jvwCV26F3s+GYwVMX4jCpoBpR2JmQw+auJaS1HpVDXabs45
	 Z+EuSDrzSwrrzONc5Sfro2gmJEqyUj9Wm92LNQmwLda1GWjhbwiveCya9JZ9NqBCd2
	 dej6QQpdJNA2vAGp8/MtLTdAwcHe0YmejywB716Jgx/wsZfkuAEVJNUtCN7ybDLQ8H
	 +0uQYX5wyg7Fe5uNqxKpJEjT2L3izZ9kAiCz+mnFSMFXnEhQrSmKnaTXaxjIuwnJaN
	 XUTy2whKVh+Ng==
Message-ID: <sashiko-outbox-267795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] rtc: Add Qualcomm GIO RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 04:27:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: rtc_qcom_gio_probe() leaves RTC_FEATURE_UPDATE_INTERRUPT
  set
--

commit ce283e9d26809697241f4ff3603c4a89815f4396
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

rtc: Add Qualcomm GIO RTC driver

This commit adds an auxiliary RTC driver for the Qualcomm GIO interface
that reads and writes the TAD real-time register block through the parent
device's regmap.

> diff --git a/drivers/rtc/rtc-qcom-gio.c b/drivers/rtc/rtc-qcom-gio.c
> new file mode 100644
> index 0000000000000..21102ad9f483d
> --- /dev/null
> +++ b/drivers/rtc/rtc-qcom-gio.c

[ ... ]

> +	rtc->rtc =3D devm_rtc_allocate_device(dev);
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> +
> +	rtc->rtc->ops =3D &rtc_qcom_gio_ops;
> +	rtc->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_2000;
> +	rtc->rtc->range_max =3D RTC_TIMESTAMP_END_2099;
> +
> +	return devm_rtc_register_device(rtc->rtc);

[Severity: Low]
Should rtc_qcom_gio_probe() clear RTC_FEATURE_UPDATE_INTERRUPT before
calling devm_rtc_register_device()?

rtc_allocate_device() sets both RTC_FEATURE_ALARM and
RTC_FEATURE_UPDATE_INTERRUPT by default.  When rtc->ops->set_alarm is
NULL, __devm_rtc_register_device() clears RTC_FEATURE_ALARM, but leaves
RTC_FEATURE_UPDATE_INTERRUPT set.

As a result, RTC_PARAM_GET with RTC_PARAM_FEATURES reports
RTC_FEATURE_UPDATE_INTERRUPT as supported to userspace even though this
RTC does not expose an interrupt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-gio-framew=
ork-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com?part=3D3
