Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983568;
	b=mkr8V5kbNcwgJ5fkqyhYtyVuca22tYurbjkJhXBaqup7LKAqRneCS2axvfW1WLomBnza
	 EmksS/kTRdlaIrqAP50kAWIjnU6wJix3HYx0rlZojbNb0kDAQkL0UeNEGuLUTil9avmSb
	 QaW7EGGTEo2gBoQ9jEwdWncrzcZcRtAP2CwrsluYOVVuXpXyud/neZiuXoApVSZaZG0ll
	 Nz72i/RKcHSTNCw8utmKLM2IFcx/pLC125D9G7tJSfWgB0gPZYxJmf+0Z/QmyYQtHbTVN
	 hbHhkJoh0oEQkcM7eOaTKahen5HEZNafCw0+tRixoq9HlCYXtbq/VZLI1mnBQRWnUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UM+k/w/M1YV0AMZbehQXNUTdUXSB9mU5tcxR34bN9OQ=;
	b=iRGaf954JsN+WB93S5jTYU7kOKH9LujHeEHtmGCuCwPlLl6HVY9unMl0+3ky8I2Nuvsi
	 iokLxrno6HlZOpquKV06wsvM9a9d0TL6aDl23XhnMlk2zLep372JV5oTu21zNiRRu4VrQ
	 ZkTsfDrey5TeBcmcIYkyLYhvKw6WCOIx14Bhdyc95BiL4/1eB9bbWjueOYDOgQ7yDK/sN
	 JKJinTsqgTP9/gZtYNj9uLv7RGRS79251Lb/BtYDF479DhzYmUrfqOanv6otO/418AHQ8
	 VOoNiNxIK2/pkTMZjvYV0GCxqMN+b5Zq/+JM0u2o2+u0PT6bxVc0FqY2u/Dq0mOzxOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHGCH95h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B462606A31A
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 10:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHGCH95h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6ECA1F0092B;
	Fri, 11 Dec 2026 10:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983568;
	bh=UM+k/w/M1YV0AMZbehQXNUTdUXSB9mU5tcxR34bN9OQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHGCH95hz3vnzvRUE6EINqbnDXG1DXKYz4onzHU7Txi574p/DtinUrbc7Q6SWxdyo
	 6lJqA9DSMllKuQv9RzgLVbkuT2mmDfiMcvnoQiVf/gkhnCMdVAmvLpmqG/BiCqgRiJ
	 hTzDXNEN0BPf0dAB6DRu454gx8FaddQ206i0veuPCEFXgcgCPAACtGUq9iWbvlJWk7
	 Ck7NFev564WsNuoo4aUCQHZnTaaLe8DL7eMszeSuOop42U+mVvTt6LTi8pV1rF3/r6
	 KhKbFlRJpybZ1aeLFjiJnoHfEH4Ut4ZCIFvKRLCSxMW9CbpYgi6aPEiGoky/3GYbs3
	 RxkYimeyIR3Pw==
Message-ID: <sashiko-outbox-263036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ds1307: Remove clock providers on device teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Xuechen" <202300460064@mail.sdu.edu.cn>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211092008.1139383-1-202300460064@mail.sdu.edu.cn>
References: <20261211092008.1139383-1-202300460064@mail.sdu.edu.cn>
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
Date: Fri, 11 Dec 2026 10:06:07 +0000

> The DS3231 and DS1307 clock providers outlive their managed clock
> data. Use managed hardware clock providers so their registrations
> are removed before the clocks and lookup data are released.
>=20
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
>=20
> Fixes: 6c6ff145b334 ("rtc: ds1307: add clock provider support for DS3231")
> Fixes: 18d39c71e317 ("rtc: ds1307: add support for clock provider in ds13=
07")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092008.1139=
383-1-202300460064@mail.sdu.edu.cn?part=3D1
