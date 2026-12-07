Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670665;
	b=3TSzvTHaZb1axxrHr5+f2VcMNsze2Z41IHbuagt08at6K5v0cWe+/JbKyjOu2Ssvq9UC
	 e2crduAFM+JiB326lQhbpbVNfdWeUJHR7M56mZN75T06AkpIdAKCPBiaxPQCS1SLvYZVT
	 CUTi719vR9Wpu6EENDynPKsknvVh2GgSnQRM+nGsrpOc+ML2OyJrXugyX0wkKc3768WVd
	 yPLS2B2G9ulyK0IUA8Z6P0i+XikvhavUJBFBAGwbI7MKx3RF664iV4WQ3v9gEnNe8EJZI
	 PDiYQi70SHk/VM5NXtD51xnJphHOdUo9c9Fbq7XizQbvk42w8cr4V7FtH3Jh7TMfT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AbR7xhrx/Vc1n3qSLTMr2z863AvXYMBaqzRFEQNW5Os=;
	b=G8ZYdjCSVrJ8KEXNPLi4+HXfmy6yfFqhcjHwd/P4iTDQxCj2rlDWoPtYXU6G9iT9TTak
	 ITXx70Bg0j3aV4+TfJeGCALa7+gGxM7TZC5j+wAiCf1WD2oHoeBz4DZIXc1bGqcqHDFSq
	 Ftii87nWLp/0PGAOegKeqvDDOKiRHnEzFH71Zr71aJSz8+o1SDcI53DDnUJOYPUSytKSn
	 nIAucZkv7zeOj4sB62/EnC7fSEDILkd20K0ch5/dlWU1Y+VoUCDrml8hEfN+pr46SFsW2
	 VpVWfOzNwdyJkYtZUapxjgYZnH5DECnbbZaJNl+cVAQleCD9+EQBcJPVJysA9iuR70A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABMeRSXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DB6606A31D;
	Mon,  7 Dec 2026 19:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABMeRSXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0CD1F00936;
	Mon,  7 Dec 2026 19:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670665;
	bh=AbR7xhrx/Vc1n3qSLTMr2z863AvXYMBaqzRFEQNW5Os=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABMeRSXTZwxr+l5px1eUxFkrzjCJIeKPUJozi1UcXm1j1uUefhRyGHnWrbndrGTjg
	 proT4jOcAvboYwgvzvxP4k+5eLlz/cu+BCxmJolJmhjUZJKd4DWCl1XA853GSBZVel
	 TXErFNVUYWVD6EkIt4aWgERb65DlRhwzZVkZAYanPGgEyHFVhme3HkBwHKkPTv+j9v
	 pAusZ36sWSgp335CGkwpwVpU3lv0nQl3vnEiuXpqWG0bPgGI2RdJsA1rjgV5u53akZ
	 eLnY5ODcJyICOoZWox7krdOaL0sJtj8e0f+7gzwDY920uihQRXWFTJkn9GX4rDUzsq
	 P9Mz6zu9slXhg==
Date: Mon, 7 Dec 2026 19:10:56 +0000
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
Subject: Re: [PATCH v2 06/17] dt-bindings: timer: add the Allwinner V861
 ACLINT MTIMER
Message-ID: <20261207-emphasis-hydrated-7b2391edacef@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="vc94Upp5Wc2ygsNS"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>

--vc94Upp5Wc2ygsNS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--vc94Upp5Wc2ygsNS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcEwAAKCRB4tDGHoIJi
0gUrAP9KTxLuGRns5btflqNSyAUnvwlOV4iPRMnqtZiHcHGneQEAiG4+3n7CljWP
WURJq45fuO5rcGtpTQKY2BfmTc4v/w0=
=o6Qq
-----END PGP SIGNATURE-----

--vc94Upp5Wc2ygsNS--
