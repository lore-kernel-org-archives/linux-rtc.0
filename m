Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395310;
	b=Hv7qQw6w9kpdCIYeQiJLCCyJbCDZY3OWKF2khKtW7S84ruqv8RDWEZOyMV4CqP5R47Pd
	 2rNKPS7V5AGu/fx55obWWjrvaHi0XgMy6bXen5pBSQWjUWVTfhVrqM5FUd3WqsC+rJ0LN
	 fTax6gF8fu3NtTWnv5vg/1hefZ5T5rsFI5fUi5wO2DylMcZWIUAB/3DYwkh/0Nd+Yy300
	 4UHC298dnfZ2ibvljOzrFtLRV4c5CgnjpAHWd7CBngOqUUP9STVv8cf4EujxmTpoAC5Ye
	 HpWnXHeNJluG/JfehCoukR6EClfyDH1GQZmstbk6xsF6V1zzpBoIgHBIaDKKFiFoQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Mq25H0LPVeGHdMieOoyXMWycY8rnmYt+cpUV6KJE3FM=;
	b=qUjHhkyeLWU1WDrg+4yVCZn6CP2f4FFdHHe3Bqe7sqw1GfiMwbbnxJqbG6NFP+b75QX9
	 VLj/x3f1wp9fWHQdZNdDvL8fJZEdBtAt2SjcTY01K0h7hcgZriJeYIcf8lqjul3vPQrGr
	 HrTF38gM3uLvJ5CWMovSC3mw5QMIwd04jUTon+w1LNnxySKYs9uRCWf7dQHxHkZUpejGa
	 n84dM4tOzdHf3SGRk4SktpAV7K+UEgDTmnyW8B2sDdit4gmy6wvvvC9G8WiBMOxZ4zu+w
	 QhPxe/PeKqvKBQfRgyiRP531LB/SsAdDzax/veKEbg8rV0veoO+jm2RrYm7cua8zEwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iq6S6viO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7605606A322;
	Fri,  4 Dec 2026 14:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iq6S6viO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3731F000CE;
	Fri,  4 Dec 2026 14:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395310;
	bh=Mq25H0LPVeGHdMieOoyXMWycY8rnmYt+cpUV6KJE3FM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iq6S6viOlSlJqTM/mNStBPmwj79xJsB0N1Dv3x6Sc6IyGyWz1b4e1icp4VppzTQZq
	 unc0n+8VbJ8SIQxjWsKPX0XoQSlBTZybDECONgvDFLUWmlikiOkYMhMKmx3+4VE7od
	 z/4kDAba8SoU2IMRpW96XULoQN+wgYicuxUofHRbCMqAjDVlBw3n9zImfQq9oJipBL
	 N9XvxEjG/Z4Wuc42XDtodG5SWolG5GWhH/dAzUM+K6CElESujCwhBsQDlhfQxTePMl
	 lNvThA1YuCxjNGTIPMxHmUdZFX5DBTelInrMGhEJfN8kRqKWCt5/5vl/Nf0wYY9rVc
	 cwTHBAqIdVOVw==
Message-ID: <sashiko-outbox-250000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/3] rtc: Add Cortina Systems CS7542 RTC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-2-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
 <20261204-b4-cs7542-rtc-v7-2-21a0bd289ab8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:41:49 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: cs75xx: g2_rtc_probe() advertises unsupported update
  interrupts
--

commit b35c72acbccf77fe94e04ebc8f568ba5d6a3a15b
Author: Fil Dunsky <filipp.dunsky@gmail.com>

rtc: Add Cortina Systems CS7542 RTC driver

This commit adds a platform RTC driver for the Cortina Systems CS7542
SoC supporting calendar reads and writes over years 0000-9999 without
alarm or interrupt support.

> diff --git a/drivers/rtc/rtc-cs75xx.c b/drivers/rtc/rtc-cs75xx.c
> new file mode 100644
> index 0000000000000..c51dcbd1273b0
> --- /dev/null
> +++ b/drivers/rtc/rtc-cs75xx.c
> @@ -0,0 +1,170 @@

[ ... ]

> +static int g2_rtc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct g2_rtc *p;
> +
> +	p =3D devm_kzalloc(dev, sizeof(*p), GFP_KERNEL);
> +	if (!p)
> +		return -ENOMEM;
> +
> +	p->base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(p->base))
> +		return PTR_ERR(p->base);
> +
> +	platform_set_drvdata(pdev, p);
> +
> +	p->rtc =3D devm_rtc_allocate_device(dev);
> +	if (IS_ERR(p->rtc))
> +		return PTR_ERR(p->rtc);
> +	p->rtc->ops =3D &g2_rtcops;
> +	p->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_0000;
> +	p->rtc->range_max =3D RTC_TIMESTAMP_END_9999;
> +
> +	return devm_rtc_register_device(p->rtc);
> +}

[Severity: Medium]
Should g2_rtc_probe() clear RTC_FEATURE_UPDATE_INTERRUPT in
p->rtc->features before calling devm_rtc_register_device()?

rtc_allocate_device() sets RTC_FEATURE_UPDATE_INTERRUPT by default, and
__devm_rtc_register_device() only clears RTC_FEATURE_ALARM when
set_alarm is NULL.  Without clearing it here, RTC_PARAM_GET for
RTC_PARAM_FEATURES advertises update interrupts as supported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-cs7542-=
rtc-v7-0-21a0bd289ab8@gmail.com?part=3D2
