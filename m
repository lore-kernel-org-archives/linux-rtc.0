Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=r9X1+ZjDID3Lll5sg+4pHq+C+Alb34XYIMlK53Bj5xUi0MKqSqbWovA3UiZKsxU6GwXI
	 l88Z0Rxr/p8MjEAs5BjKNTCZKFy+oSLWSBWaMgNhXLBMcasXJFTU6u9G2bmnLu/UsoRMZ
	 ZRdD3xi+IcKAqI76V1JGF/BpdNSra4Ggw8HcJ8fAdzQOSRMgEHfcJaf7MpJwiU5m2rbGe
	 b47n2gziJqTYdyFEnefchnb+f7XrzYDkiVqv2RfT3qvOkJhO7lGqxJzQwcygvDnN/+q5p
	 uifNpjbHMyohzcmkuhA78yi9lX2zAT3qvgZ3nZwoyk9P6LlgJ05p3nuD4hM+Vmu3U/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=UeeTK2F0yJ+TpcKf3gFc10bYND0/tnToT6LYNh6bd3QVePoFIWuk9vogJflOFeZtg4eo
	 +IS49H0dXmxYQF6lkiinpwoWPQWEeNhPkEPGZ8+NNVKXKL7kbSylkKn5Q1m06E/8iCwci
	 fEJKFpMhRDdLTzzLDTe217tsfW7rTfp04SC0XazNx2bnA13gUU5bN9oCrGwTzW3uLcuBI
	 1gWU1J49+Sb17t7TG5VeACn4Ps53f3VjRklJJDJbFi5jDhaxIfHmRNZqTiUi5sPdqDFmW
	 3t2ap2l//x3+O+uJKD66LrTAw+XlqQEjGpMJd+2LafXnw0weEBEUKssyb14IzQD73og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9179606A68C
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9179606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68215b119ddso3897101d50.1
        for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=IQFTHgbtCkh5lqoNOwjETPuYNc5OoTKd7mDO+1Q1ANDs0mB8RR+ls5iot/UMsUOyhF
         gW+MMgcPX/GMW+aUJgXDyvTpHIJBlhqCmqyJf2tFhKqos0JgjtoPFbeRYayWGCR4iGRZ
         qu7vRt2XPgzHjYvgPktdwwtakRoqL7YduseT7h08Tr+8l0dgcGtk8END43DTV8YGcXHu
         GCl5FGrlMFcbdHe99aQD6wRhtU7GefNkf7WwbhJib+5k9UjxpCafV5r83f/MjtnoBzYu
         JIdWg1QQWfqOMb76rKCRAJvbdIWtFfhApWmG+KFxe1KSK3eqNYkPC7qKn3Kozf00thQ+
         /5fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=xq0QZMHN3Dt6rDu4+nD6M9nGFnMfqPHtfK3etKNbYcw=;
        b=RBufUgw6HYp3JxuQOK2GXb2eEN9UmrJiUCGssoGHAgzeW1g7Q3p4ntLhrTRAdOWi8u
         2FRQfxMBC3nq6XpcvIj0kRrp6L2DMdTRTWmVr4yyRNKF61nc1F+q/+gPjcAtIPPGHurB
         AFB6yFkEgvrp+je2zheHJL6LkG4Mxq/RIUfoOL0baFOcTwcfjFsWnn8u2+YsQpUo+dxy
         ANzWZOYSUMSFO0X4SBnhj23NF/nm3skJJAqhN3ygvPFJ7JsqMFyrQQGWE6+zQapHxLi/
         ZJEs4xxUr8VNrbyCiVpnrVEh8EcmlCQodsEbaIAgRNnFDSDOUSyCTeGFm3m3GM2hcVU+
         rGHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=jU2GPdExm004/PFZFgCbIx/X/MLDzu58eYm3d/H1/n/znWeaOrDDdkiAsawjdDiljz
         wp893kGj0phrYqMiFBWUW8BAfoJ3sKhEdOR8qWUZ9oifkqyaYW4Su1V/kVYpL/LdDoDo
         DNPoM3oFKOePJqOqW/h7ktcxTC/ltkWwKHmmDIxDd3RHmALxG+66c+SBuqVj5IaK40p9
         E+N9n1lYWPTYaG1Tn8H6v8TU4pm99cMG0fSUiOmGVO2P83LxqKyufgZkqxNzrVLhjcXM
         MCNbqyrwvoRwHeU29PGylRDo6KcvWfxyG+JsULhlAMpJntsLL1NK18O86L1RkyfnCpR/
         pnYQ==
X-Forwarded-Encrypted: i=1; AL+hErHWnx7JebTy/BoowdisPGMo9ZDsth+Y5YBdyMUUtEOI4TFPrPX4a81d10Lt1JOUHVTXS/v/0B7Mwgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgf7hFKHmnfnHq9E934uwBQhq/bBd6TzVMXHhZ8VmnJzNrkdan
	CrHrygmnMSIvn25+mEbW9JQyFt6j1MaB2f9TmoqIIO/PRLYVRq+XpynWH/bsSIREkR5JfqzZBXO
	RzNpKw5TcFTq0XLFvUFfEY16yqoND5JU=
X-Gm-Gg: AZFdTZd5j2qL9aGEslJjvXLcnWWRLsBYg8rDHxRPrCerco03sGWFXyOzyWqQbJRiwjc
	dfup8Oh3Sr8vnjoHLUCaW5bcPfWgMheNZwTo04TIObJuohgai97wBH4NDSlqDHExTR+dAaP1gUC
	LahZcUO/tdUWiPUNdVJ0UshJBeHXJxG4P6j6inBZj1sewcebyaPVf+5YWuMe19Yq3RRFk2TXSN0
	wduYNmPkpEec0LSGJOylN4PCcLBgCqvfUi8Uysxl0+SD3u03sXDGB+lsZtA0zS7QS4ZCNKQabj3
	LlPIpbpkue1tOHDxmlnJ0/JMMLdDoqCZxVHt23MOjUyqYsyO4amadyjX+BVkcGpg86r3LyE1Zyt
	M4MSsDwiooF9rAe/+JJ1MJKWom2R7CmUCOgR7N2Gsos+CFVNIBvUjc8obp5FYO2/DC17UwtiMF1
	aLeoXeZ8YDX9qF3PGmXXJeDvZrGQxqZ9QXZuoUqpW6AZNpGJdUxDPs2guOWGv1RqFj7YdJUc7hY
	FoqyDX6E6tkdQim1TCgsq+iuTP15+di7T9uQgIdT+gBaFCD0c+MV+lZaQYB1vCTGC81xpfwAfvC
	gTEfbiIuoiQoQbvYMg==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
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
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
