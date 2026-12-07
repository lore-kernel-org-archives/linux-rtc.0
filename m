Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670616;
	b=Xl24sz+i2J9A0FUHEwEIRLLlwUvThThGOemiU+r+9kHWFfDOyUlVrkqeY42HGcZLAh6r
	 4ymB/AwGttBwKGfo8e+tD/U8gdECqkdjqo/1P+Ic2ukF0Rq1QPPD2zTKap5FmT+O7v0Xy
	 6Hc/iUHUo7Qvt6VCvoYuD2g87FSYyspwdo5y0P6PmxAG27KqUcp4pl53NbYIAYd4Pk30u
	 XWLm6rSDWBgs86sCqQlATu/mXiP9J5fOBemFvyDqIc693/B4Bk7u8pNGRoNv2Mdb0yrnb
	 NExP8q08FWNHfVjgGMOAYupwBFjDCzA2PPTKwzsAPIjWrChMHpsFec1lyliO3hK9wQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=APNqGp3mf34qDrr5rsdlnVGX8vGmSsRhxQS6cLceoxk=;
	b=v7DySewIQ51YwHh1Kg7DyBQnwlozNdToSJG+rz+N64rBpuSV6Awqo7JnqU/PqaX1m72u
	 +bDT65aJup1uUVGKkRNQ9uATHLY5J4Qv9SCr/3nmKDLghgORT9wNs9Sq+MDEJUg0FT9DT
	 Df0ZIHaCeyFbu4FLzkHr4whHpZJP5cNG43Z/JI0lyPtvYjpCm/73bTOuHDqoI3FZh9PyS
	 4QYBSwNqJhmGpb5KK51TTZcffxji848PS6Dk3fr82efoZ4Oq9fI9aw28VeGAtaCj3iJQA
	 qyEqAtAoUvLBRcNwUCJxhVq7NkTvSbchS0BEN6qyr48ns5pC8+dEUdhz/RAR4GzDiSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QrkEMp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB228606A31D;
	Mon,  7 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QrkEMp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4C31F00936;
	Mon,  7 Dec 2026 19:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670616;
	bh=APNqGp3mf34qDrr5rsdlnVGX8vGmSsRhxQS6cLceoxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z5QrkEMpqSN3qfVpO80I7Ru2hnlw3CzJKO8HhFUBe+PCkYE8EGmQGI/l6LT/b+oYV
	 S628zA5utKclJCULvw0qiV55f9lT0bDZyEfuTy9cAWvaTEejznJNKV8LWpa5vB/TQH
	 TNBg6kWfgJjLME1+40Hn8F5evYkXNfk6Zn/NJFtShu0v9xS2RETxiT+r7FW9eFzCKV
	 /LnDeptAA45LFat3/KfYc7Q9qLyVA+NKxMWpmS21TU4r3C3jY5mifgQyantQ0iITZi
	 HjE2SxsLIxly+LqOoS/foA8CNksqo1ETN87o0jVOToounku0jA055Az0Tnvp6WBq8q
	 45YG2trqCX3Vw==
Date: Mon, 7 Dec 2026 19:10:08 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Samuel Holland <samuel.holland@sifive.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Maxime Ripard <mripard@kernel.org>, linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>,
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-csky@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>,
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/17] dt-bindings: clock: sunxi-ng: document the
 Allwinner V861 CCUs
Message-ID: <20261207-phoniness-civic-01b822807d17@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="B7DpnPHPjT161UQv"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>

--B7DpnPHPjT161UQv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--B7DpnPHPjT161UQv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcEkAAKCRB4tDGHoIJi
0tswAQDFx7LwkWFHu8cFvfRbXj6Y+kZuwzj4P7xoDbBliFcF7AD+JKL14J12+OAE
EOADIblNzQwp2WpcW1ys7ImIg/xJnQ8=
=hwRm
-----END PGP SIGNATURE-----

--B7DpnPHPjT161UQv--
