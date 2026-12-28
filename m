Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=5PbYyETu/QQ4L3N8xtH457OffH3EKv1qprzqIujnC+NPHN0i3sQLKHN+eub4tBesBrNh
	 yVhNrSRCUrknkJSiknZC8cKhRo96qAZooNV9GyUjr54EKAQa93Cgkv247KlmhsJ8Eq0ZK
	 ISk9L9tAZPdsdhVF5mosIgTYOagL4rHURz1NQtoQ2uVBT1NhBXg4Zw7zlg4XdSg2+kw1S
	 vNzX1pe8do6G0ZGmrxJklqmMeGzKnfqEisH7fMTtfj3cF4jbeeUq7tG1YCLlQ22aM6vaZ
	 gyaFHp/yl61M3N6bYCi343hHWIDfUe61MGs8c2cJ0jWn9BCiRpY165bqj1NqeluEOGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=FFPj8LoMqBbJy98fEz21Jl+MrQjELwObnl0NmzoV3Ej0hdrgyFtPIf1hZPf3a19V9Wha
	 /ksM7uZlxjLtl7KecWMHnQRAGlANuWyNyd+ZlRdqOmJVbJVXtZbPAfpyEOLcCNHzDlY6A
	 BTVl9lsrE9C+5d638lPoHdhJWQS8I3G0Jv4iz6+k8QZu9mWmEj3Agvxp/OgnCZ/GS6y+t
	 JxbWS14+5l29vSg7ISKQFzQfLd2JuG+BrQk26cRtpVWkg6ZC5MlbI1W5Fk6ytfgj5R5/v
	 NjhNyHVtK7hpcWHgorFbw6xXRo8jkom0Xca1DFH+9tBQ7EPPE39iILOIDcYSw65AtBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8061606A31F
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8061606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68254bbabf3so927705d50.3
        for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=h2DOC8ATNapZitOLQbWZQm51lD3w/D07WZq+VZy58/gzbbeL9QQ1V1Klp3w9fx27Z1
         W4SKdPaBBzZVyQjg8C4/kFKhCDuoOAGGn16YU7D2BQIyeEcz1MCCAwJ+63lrUht8KtXo
         zR9nn8aJnNR6PPTXe7SDG/g1/YA/d6TfOSrd8hUw12tYpdgOh9j8k/oea10ZbQ0dOpUH
         zboC9v3o6uJ7upPvDJRnWecZuUqoxuzn/8v3bIyDr0W3GfMVkFnQK3PAcdlScTjrWxOG
         PfcAP4KnPwWLSb57HLsK7fwVfk+vTgaqSFrwqnZmD1XkmP530lduIyjAbv58GkEpXZ4S
         4bEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=YtlUToMuPdJA5xDYir/z7hCtScmARIPZEQc4ElJsXc0=;
        b=SUiwLJBXLmkpvXbzLbN/+d8epNl1y+HofDhultL9Qeyp4tTMmYSeR/wpJbsEmSYoGW
         pAm4UEGOS21mSPT3CTJMTAcpuTAYejj0aFB0scbghcHDKwqDTeTsJac20Kpu6a/qXlHp
         zTahwaZjZZ6K4yamN+9nRZDb28wkBvb2PjcyCDgxYQCkE8i9TvcqJFLjtfi5qiTlBHy7
         58neCEhtZiyyTLpgaZYRtgSEMcLuV1ecnjcBnFath8ELcOGJGnt6SCV0DFFPKwXQaMot
         WFfEw3CMlT3CaPDgxxafBgCdIDhamR9CMeaBeX+ZGgx05oRsmBa6eQNoG2sGv6+wFGbF
         MQJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RQk+braRQjQh6PYkz5EOXb6Wy9mGkem7bSFi2ezXtlSlVpXg6AWDDv7dwRQ5BHP3wi
         bAk7dx+U5vv0fpct/jlMiTcAK2QkgHpeyBelDk9eaOkfAM1nniFAsXlEAZcCXasv99cQ
         Mm/IKUFLm3yrgqlrYLskVeHfMyCUphpT22DmdlfLx4nUA6oHbQnTboh+1hI9cHe7CmL+
         dh0EZ2ONJj6IvvH+iSiNKNFrdgwi9ZpsyCNfNtLm/v6ALU2X2gjhLCVIpTXXQ07X43s8
         SP0qqKkgh54uW8UMmhKl2wvZTL0+5ozPqBR3Dz9pqTZ3m5pzk6268070BxyR0HwXPqZe
         QXEQ==
X-Forwarded-Encrypted: i=1; AL+hErHtUmir8pT3w6OtMRxHkPwXEA64gNirVym+2TBq/6PYdnUppGydbL2dHrbYTjTVwNzwV/AIj2ugy/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtME4eBlohf7NiopUPU+geJktChSziTRYnVUCf/nXd+kIy+otU
	uoKJRVGlLevmbzgTpcV9z+a7iWKEQ4VSeWRxjsZhIBOG5nJU6cR77RKJHVdGnnajvh3MGTQOIU2
	uPD9W+d7y3Cfa4UldznQc4UfGy2tzyu8=
X-Gm-Gg: AZFdTZdGbn8/LmAS+QPAud0MN6GZbqFkuHMDhwqTGferC5SmrTzTYHr1oryd/qb4Too
	xhNbvy46TgAYDkwzUz0egSNwBmi4ICi5+iZyix8Bsd06iQ7rcyhliFbh3VFpv5ORSvWpul3AsQX
	wUwWnbahOLvabkQ0LKUPkQ5NiLElBFmsPJ3HScVWJy7Ow0mOib249N0SptF8r3VWgNggBM/iRpJ
	hM96Nm+G2FpJ0klf3KwJBMJxQVQkRXCh4seeojcQaXPAK8+Vr8dwm1O9nT0DL7qk1Lxv4Jq9Me1
	qgHjdFL2vvg0s98irHQOP4E+YQ9cgxzYuI2srAnor97ks40JZCOQzgVgaBirph1F+oipoAgFWWN
	9HXR0L2GYOPZfrJOAOo4/AEkb+7AeGlT9ds64kpYsUbF5zmjSXAME6YDMk46JQg0E4VN65Gz74L
	SYWsyO10IaljC6GDR8l1VxSQzHMx8kPbB22H8qTg/AUQ2LQbxAplwxR72GvVFl+jEGvznmr40d3
	BmS5eHL8p4RoH7N+tNZTP1GInP7wCI09LlhpuHinXvK5oOAleQzy5l7sw6kOp5Xh3VqCvySOtQ6
	XHowRfuJ5jYI4xNaBN2hBnHWfN3hqhFH/o+K1fY=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
