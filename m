Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815709;
	b=eQAKzSyAXUs9qndJnbj3T3QsdIvBqY0U3m87IxlsNMVGWVsHj2NK25GYtE0xkgwG8Sb3
	 ksAECnvF1AVEnVD67w8JsmKiRrmaPgGcAnFGLYJZLbVZq68KyGZMbxqZ/ZzEZ8mcyRPvb
	 DGnjD5kBD+HPeimLYEu1nEFWKrzs7OygUVno1JjaZLW3AYFA6ZWRLDyJte9atvPA1ySOI
	 L1JHUEtonpXvcd6w97xqWU+O/5ncgFz/OnRl7asL8ZxL41507A3IWmRuWy89sc8onAAuG
	 HEovdGIWF/j+EkXw6fmct+O6A4lmANa7xPckBZ1Vi/nCMf5joxW90Pm56SlnU3qO6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815709;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zfWXK4MajwcqwwlrZpC76hb+qaFYKwqq+c2+3cMP5GQ=;
	b=CitaUoqIB0cTNQ7iN6X4mMTwfzU5zb+zZdUPjMaQ8uaqOTYGmQUpk824h7jVfiIUfRrh
	 r1giTD27gxbH6g5nCz8Ckq3q1t3n5YRJVEsX4qlYJqZZwZIZypT9ixuWZu7twb1siSkpH
	 Mb212VfEvb9mKAdSYNbU6Bpi8X5tRWWOi+J4k6I/yfojr4yTf+cGjAL5TIbRhWSyzGFl7
	 KPQOS1SWBwBLaAOYp6Jy+DeutNteKX3Pr6vrpp3j54mmPINm6XyVDxpYCJlEu8xwn8GNF
	 O81fbmwBSuflnf9++kTQfoQQWEcKrbiaV1sS7EzixDwWHAF2mUguDvCi6lHphnZmFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eepOkVW5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E31606A691
	for <linux-rtc@vger.kernel.org>; Wed,  9 Dec 2026 11:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eepOkVW5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9A11F0092B
	for <linux-rtc@vger.kernel.org>; Wed,  9 Dec 2026 11:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815709;
	bh=zfWXK4MajwcqwwlrZpC76hb+qaFYKwqq+c2+3cMP5GQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eepOkVW5qnSa9md/oLPBFtUQ8ZeOG9OPokShclfKrONSoM/3lGIX9d0ogEYyFuPFN
	 rhR/eTMB4hfbv7AbGdXUm5eJRJropoV4UDCsqnGTqSrFIbHf3+FrfLAJDj35dmX6+f
	 NFqMcvevUExaqE1I9yeCTT8gNj6wmPYIH9+yQOGOaBvl6Fns0XSIWdYi+y6KJpW35C
	 USYUUl7963Gn5C/OVofZN2Bo7DkdWcKc4yz5u8j/D4TnG6g/tbtXMFmxPahAEXpSsw
	 0sr61V7+sG8ZDXnHhHHde3P+QwVxxqrb4pNLBW+5U8EqUilrqWWFjEyp7wE+Kmi1GJ
	 QAVGEeWTY7H3A==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso7303541fa.3
        for <linux-rtc@vger.kernel.org>; Wed, 09 Dec 2026 03:28:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHPzdd3zfgdNWCHF7hzgZISSrSGGkIuBtxBuq7e7cwh1riJ8QGzTuFe7RwLZdYrfU1c3edjS1EhyWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEunmYVdX/fm6cejTnc2XKN8uappiQI04FJnN6bsNCnaLE6sMEi
	LgUh29l9PBuMvzWDxYpOlAOXNc7ojZMPpw/AO8kgU6Et23esFNFJMtuQrnNCiHD+od8H8LLCFKf
	vo6QOC/3NchzyzUnaRBVBC+GLB8ni4Ys=
X-Received: by 2002:a05:6512:1245:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c3b4bfbecdmr678541e87.50.1796815708068; Wed, 09 Dec 2026
 03:28:28 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
 <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com> <20261206230741.12ba0f93@jic23-hlaptop>
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 12:28:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLko-TGpAsXMb+U8MrGrYpJm7akVpp6JyGvZAxkYDWyzAg@mail.gmail.com>
X-Gm-Features: Aa3M54qPHZmWAfwJSCKWflfuqRMeDbNuNUkPVneQlyhIe35M-zz2aROiaj2aUH0
Message-ID: <CAD++jLko-TGpAsXMb+U8MrGrYpJm7akVpp6JyGvZAxkYDWyzAg@mail.gmail.com>
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
To: Jonathan Cameron <jic23@kernel.org>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>, andy@kernel.org, 
	antoniu.miclaus@analog.com, asahi@lists.linux.dev, bp@alien8.de, 
	brgl@kernel.org, dave.hansen@linux.intel.com, dlechner@baylibre.com, 
	j@jannau.net, lenb@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-iio@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux@roeck-us.net, mfd@lists.linux.dev, 
	neal@gompa.dev, nuno.sa@analog.com, pv4k@odayny.com, rafael@kernel.org, 
	sven@kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:07=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> > I did some variations of what you're suggesting in the previous version=
 of the driver:
> >
> > https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev=
@gmail.com/
> >
> > But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of cu=
stom interrupts, so I removed it.
>
> This is how it tends to be implemented in practice though there are other
> variants of impact detection. Freefall is always all axis acceleration ma=
gnitudes
> are simultaneously below some threshold.   Where possible I prefer to
> describe what is actually being detected rather than the vague naming
> of these events we get otherwise.  Given the conventions are old (go
> all the way back to the first IIO accelerometer drivers) I'd hope
> userspace figured it out by now. In practice,

OK I believe you.

Gnome's iio-sensor-proxy does not detect it, so that would be
an authoritative reference if someone would implement it.

> the kernel is generally
> too slow to do anything much with these anyway (as it was about parking
> disk heads before the laptop hit the ground) so they are kind of there
> because the data is there rather that because it is that useful.

One usecase I've heard about is a phone making a sound if you drop
it, so you don't loose it. It doesn't require very fast response.

Yours,
Linus Walleij
