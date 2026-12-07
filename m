Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670684;
	b=I7jWUDOysRaL+NuXjVnjYJJoqB/HO94KIU4QDR8AZcPce/6wS6xpnyhTKx4CqJjWwbWE
	 aPSGsufC+6d2ZRfFLiKguRKg1miABwz3QmEeBVeG3+p1mUU/2epRQlw3BfTLC8OAFuoXV
	 9/yiTanafcUqo/pW7CIxzW5CSwgu7RXps/8kyKj2ik27L53pCmbBXvikoJ0tseOlnqYZ0
	 E+aeDNXE/bqEE2hQPdiQbe49A9EKptZmT6CCA0IyG6m873CWKgBcSqoWgE+OVV5IadlpM
	 /cRV68dk8h8VqHVV30c0m3zJS3eRmYLWsv8AfFd2LKSJPM1pHiRpGwa1SyhGjWLUhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TgkQMsnqlYkrqDzDBkt5TnSxfcw0z2R1s35a/av/RmA=;
	b=B8aVEfLmb+z033XUtg1beJEnw79UZXSdJNRGgP10hYDC42zbjy3a2heRVuVJyGlujOsD
	 l3FDvKW5zCIY4toDeJNrOiMeiAA0dPnnjq9jirgy5+Nj13gp+uZSzMdfNJUQToXAN4F/4
	 AAUsCmzqSFf1qj4fsrm0vvn7CReXFRilbyCUgaGcVI5f/s+GuK/vPFlkQUA9jKjQmkFtG
	 jozF+4vT4WI4E5bpoI6OAo35ItYsSU4yOjct9TTGDo6UQA2yBjtlkHc1zOIn2A8SLJLiJ
	 gtt+sOcXCdaWHkhMbEZPFO1rmtBP4mfHKvgb9/2DsodPeXtaNuPuQdVzs9ZmPpcvrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXEy1keS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E355A606A31D;
	Mon,  7 Dec 2026 19:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXEy1keS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7479A1F00A04;
	Mon,  7 Dec 2026 19:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670683;
	bh=TgkQMsnqlYkrqDzDBkt5TnSxfcw0z2R1s35a/av/RmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EXEy1keSxiDH8mijS0mfxr22bWiMfq6qtNiIvYMPilYTVc7+EOUZ4pzBIgORK3Tnv
	 1e6zatTDcTy+1ueogo56ZWrH+DaypLur0R1uO/l/PCpG7eGiXJKR2JnyeoW/MdShgo
	 GiuTE+x1xWps22WH6DeC2em1Va8wZGPDRGm1an7pvoH6VHQ/FrSNrNCgD7hu+w0lsb
	 kGwYR1P9xxATPCoXvSX6xEaqVLpljv/YCN8St0qsClb9GCVmAyWNiK5StBAgjiGGk2
	 91Dkseba9V5RM8LlOha0XawZUC1HBhhpVZvPNz20WeW/hqXljdl5th6VUr6Qv9D1vQ
	 yllo7xTiK97Mw==
Date: Mon, 7 Dec 2026 19:11:15 +0000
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
	Maxime Ripard <mripard@kernel.org>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Palmer Dabbelt <palmer@sifive.com>, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
	Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 04/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT MSWI
Message-ID: <20261207-engulf-refinance-7a2417f28ea7@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="xjT98qB/WW3AmHRp"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>

--xjT98qB/WW3AmHRp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--xjT98qB/WW3AmHRp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcE0wAKCRB4tDGHoIJi
0viyAP9HrSLDJyHpl6zEUGHF2bZ+l7oGPZVL/u8jfZm1KwpWIQD/Rzo1GJ9NNnYU
6L5ehmHLCloT+qhmT5cLnvQexNbkQA8=
=PIbc
-----END PGP SIGNATURE-----

--xjT98qB/WW3AmHRp--
