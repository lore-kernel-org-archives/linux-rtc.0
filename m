Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986210;
	b=r2w+pV3itw3DVEjjs+nh55k+Yt+x3BtogSDjVxRNHyx8maznBpzhB46UbkL99AQrqAtj
	 f7vBM9vPgqMu+u1PTRT8ePGGuMkIzWlYU4EFP4Rp3RYWk7uJ0wfgxBw2cRtcYGKTc8eoJ
	 gz0KagVrky1MIMoOI+v9mfwCG3raDIi5jjxNLeazoaDivFgzArQNqWHiXJQ5xZIfjhCzk
	 2l5fS9req4VDLAkyVsaieCGafr+2GJEdWsKjdG9BPq8DXTj/A7g75E5ZK9KnZwuALKhL2
	 PYNKrApFOdQnkVNgYHmZ+AnqSKuEn2Fy7EWS3VS/ifkSXZmATAgTX/ExrpOX08XCBXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Has/O1PXw6Fg9Mi4oVMlxFcTgKfnAseTw6ryBEaxsKQ=;
	b=NJjf8iFHUTM92t9qmi5HfSUUefXzcTR3GLHobHaV4gC+9jh6kn/5xOzVbVKkN7r5wB9W
	 GqcZqYI3Dqh5pWZ40KPNCJCaDVokk1uIoxQE+c5ZUOHkqCVWnCmSiuvMDSPyasA3G85mb
	 2tuqJ7z24phP2gmore345qfhMm7kUpKTfaGLCZ2bp/LAOQ4PAlbpnCqaC7IODPUIFJTad
	 90YclsPWkQnZDTpWTeZlMmhMX+6gYGYIUU8+Qq3MEUp6TFhyCQHjNAh/jkf9XIwp4rmls
	 9DMe8/HUTHLrPH4rOQRh8+pmTq4mymKLJ4GTzQa/JL7GiQlhBgoSKeMyXqQS327qdYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcb+EJ7g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE42606A31A
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 10:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fcb+EJ7g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56FE1F0092B;
	Fri, 11 Dec 2026 10:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986209;
	bh=Has/O1PXw6Fg9Mi4oVMlxFcTgKfnAseTw6ryBEaxsKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fcb+EJ7gwG/9q7myY1W//XxPh6l52MNOnDHmPV2Py69SgR1vlAnt5aJ/TbFfgxDEK
	 0ubYN7xcbNhAYxoZSl9HcHVuG/xjAmZpd4AU/ZDoU1Qg+ZZfFW5lxwaX5M2hYUPJM/
	 Pe4gsJvOnqe3OuPXw1ZUSbuRDXcN7fZEEwJwv8Us+izwmeEtb/DiNvcvl/LS4vvDnu
	 sK5fQbwGg6WiuXZWWJPL8AR14j3rT0bGBDPa4FeP54+jntV7Q8VIYxN0aZ5f7WfO3z
	 a0VKM5c8Vst+VBpRSGWE1MFNSGVXBw+gxLRtwotKa+XpXy7Bv9eFImsk2LcS/xnJcf
	 uasVU1Tb0vdhA==
Message-ID: <sashiko-outbox-263157@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: rx8581: reject a set_time call with an invalid day
 of the week
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
References: <20261211101654.1859852-1-zhugl3@xiaopeng.com>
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
Date: Fri, 11 Dec 2026 10:50:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] rtc: rx8581: rejecting invalid tm_wday in rx8581_rtc_set_time()
  breaks UAPI
- [Low] rtc: rx8581: missing Fixes trailer for introducing commit
  a7fa9851b6dd
--

commit f26096f3088a72186239ea0f9a6ed0bcf8d66285
Author: Liu Chao <liuc63@xiaopeng.com>

> rtc: rx8581: reject a set_time call with an invalid day of the week
>
> The day of the week is stored as a bit position:
>
>     buf[RX8581_REG_DW] =3D (0x1 << tm->tm_wday);
>
> The RTC core validates the seconds, minutes, hours, day, month and year of
> a struct rtc_time, but not the day of the week, so the value that
> userspace passes to RTC_SET_TIME reaches the shift unchanged and a day
> above 31 shifts by more than the width of the operand.
>
> Refuse a day that does not name a day.
>
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

[Severity: Low]
This fixes an out-of-bounds shift in rx8581_rtc_set_time().  Should this
include:

  Fixes: a7fa9851b6dd ("rtc: basic implementation of Epson RX-8581 I2C Real=
 Time Clock")

> diff --git a/drivers/rtc/rtc-rx8581.c b/drivers/rtc/rtc-rx8581.c
> index cf4dab94c337b..4c3bc6d98557d 100644
> --- a/drivers/rtc/rtc-rx8581.c
> +++ b/drivers/rtc/rtc-rx8581.c
> @@ -140,6 +140,9 @@ static int rx8581_rtc_set_time(struct device *dev, st=
ruct rtc_time *tm)
>  		tm->tm_sec, tm->tm_min, tm->tm_hour,
>  		tm->tm_mday, tm->tm_mon, tm->tm_year, tm->tm_wday);
> =20
> +	if (tm->tm_wday < 0 || tm->tm_wday > 6)
> +		return -EINVAL;

[Severity: High]
Can rejecting out-of-range tm->tm_wday here break RTC_SET_TIME callers?
rtc_valid_tm() intentionally leaves tm_wday unchecked because userspace
is not required to populate it and often passes -1 or leaves it unset.

In addition, rx8581_rtc_read_time() sets tm->tm_wday via
ilog2(date[RX8581_REG_DW] & 0x7F), which evaluates to -1 when the lower
7 bits are zero, breaking an RTC_RD_TIME to RTC_SET_TIME round-trip.

Because rtc_subtract_offset() recomputes tm->tm_wday for 1970..1999
dates but returns early for 2000..2069, the same call with an unset
tm_wday also fails only for current dates.

Since rtc_valid_tm() has already validated the calendar date, computing
the weekday via rtc_time64_to_tm(rtc_tm_to_time64(tm), &calc_tm) when
tm->tm_wday is outside 0..6 (as in pl031_stv2_tm_to_time(), or centrally
in rtc_set_time()) would avoid the bad shift without breaking userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101654.1859=
852-1-zhugl3@xiaopeng.com?part=3D1
