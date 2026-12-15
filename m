Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338573;
	b=VAiqJWPHEEXbyXVFU5BSlWJQf+CKXn6YWsumCpmrd2q32Bk1MU6Oy/3A6TpfB6U6xQeC
	 VMvm2joYOTzLqNyrL2JUjPYtZNfnZqU2UwZOYyY+32jyX0EsPbRyeiPv0yw+01HCdEI7Q
	 LSjojQ3tDBzKx0fbomoiHDFh9o1xUB8uBn9fBoRWsImXqXP5Mz7U67DITxbHjRzm0dmap
	 TOyWC6dvFZ1v+BzFsdayViKpi1Npq81BjAjC8HCeHE1dUH1b6eDsjB1EMPYMR32gogN/v
	 LlxBqaOGVve4WrBVrSDmKg/kX4RJkbxhryhZCvpKVt7oBhiseBHXP407MCqUIRwlLmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gcabHkhQrL6QfbZEy6E8cUBcHfjXdpLAi8LT1SfxAls=;
	b=3g0IR4Ukj6Y5e/V7eyby9tLjbjgvjZg2EifdoA2DEvXpYPRvICT2R5rDTTbrh9eFXtVJ
	 y79qyvYxslvp7afTZ9OVGWEG2pQky2Wo8HOuFEyuuccKE4rJ0ybDfIGkBajXsj2ndDP27
	 4ZRxBOn6y6rCJl1L5jtiDaQM3Pc7u+Mn9kMJWTXM++C8g8ul5vTXPbDRSALZAy8y9i6yN
	 mr5xJnYjt3aDAmxAwwDHN6uO7vKoVEGadmC5K9J/yht5z9pmBezIflOgPTKD1YfN0c6Q7
	 7XUHZLNLLF/9zjJNXrxipyvngNxfLIAWtz6YhFDg8ZUMeLLzSLhAE9oo+n5mnJ3VKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK8Vxn4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF9F606A31D
	for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 12:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK8Vxn4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2B51F00936;
	Tue, 15 Dec 2026 12:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338573;
	bh=gcabHkhQrL6QfbZEy6E8cUBcHfjXdpLAi8LT1SfxAls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JK8Vxn4kfiuH4JUAqzRomc0J8FZ4tIWOy3gBGH+6ZnJh5p2y2G9vZ1RZCtLeFOwWP
	 SjYtl3vxDR1Ylpl752UrTWqoPCAz/zx7mxRQHueKQ/wY41z4zf95/Gm91tGZCwpbK7
	 jrAyXYbOUO1R1I3NXfTnEFNuMw3PJ8dGOTM1u7ScoaEpV/+HWys0iABV+vl9wRYVjN
	 MYsSLdxdBOgm8lxGkqAxrH6rB525Nu/InwhFX2w6RK9ee1mSeQpzMMT6dBgMa9XL59
	 DJbl3dvt0WqNWS4YnjQk4u6HoMZKaj/pQGE4e3XSt00J1ULZGpFl/Bi8AvN3YyNVG+
	 tBW0gam7VQUEA==
Message-ID: <sashiko-outbox-270606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting
 the oscillator
Reply-To: sashiko-reviews@lists.linux.dev
To: "Changwei Zou" <changwei.zou@canonical.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261215123342.120479-1-changwei.zou@canonical.com>
References: <20261215123342.120479-1-changwei.zou@canonical.com>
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
Date: Tue, 15 Dec 2026 12:42:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: m41t80: redundant struct rtc_time stack copy in
  m41t80_rtc_set_time()
--

commit 5ae1b7192b1a66411b7c4270c76b5d3030684259
Author: Changwei Zou <changwei.zou@canonical.com>

rtc: m41t80: Fix the time written when kickstarting the oscillator

When the oscillator failure flag is set in m41t80_rtc_set_time(), this
commit removes the 4-second adjustment and writes the configured seconds
value instead of the flags register value when clearing the stop bit.

> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa5189..24bf9e87ff74b 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -229,16 +229,10 @@ static int m41t80_rtc_set_time(struct device *dev, =
struct rtc_time *in_tm)
>  	struct rtc_time tm =3D *in_tm;
>  	unsigned char buf[8];
>  	int err, flags;
> -	time64_t time =3D 0;
> =20
>  	flags =3D i2c_smbus_read_byte_data(client, M41T80_REG_FLAGS);
>  	if (flags < 0)
>  		return flags;
> -	if (flags & M41T80_FLAGS_OF) {
> -		/* add 4sec of oscillator stablize time otherwise we are behind 4sec */
> -		time =3D rtc_tm_to_time64(&tm);
> -		rtc_time64_to_tm(time + 4, &tm);
> -	}
>  	buf[M41T80_REG_SSEC] =3D 0;
>  	buf[M41T80_REG_SEC] =3D bin2bcd(tm.tm_sec);
>  	buf[M41T80_REG_MIN] =3D bin2bcd(tm.tm_min);

[Severity: Low]
Is the local copy struct rtc_time tm still needed now that the 4-second
adjustment is gone?

Commit 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
added the stack copy only so rtc_time64_to_tm() could modify it.  Without
that adjustment, the copy is never mutated and cannot be elided across
i2c_smbus_read_byte_data(); reading directly through tm avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215123342.1204=
79-1-changwei.zou@canonical.com?part=3D1
