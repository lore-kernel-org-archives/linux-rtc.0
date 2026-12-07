Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670646;
	b=FFCRFvdA++L7Gc01ZLsQT+TwCX4DIhQkjWg+Jc9Utk1OyaJ9JEAvTDQQ8P6M01D8HX/D
	 D1DnWgbVLuke6aMmGL0rs7YLC5kEAzRo+2obF7vYdjp2JojRDvoFn9ssAV+0OfZ2kYpi2
	 CIvZpPLSC1EuM9cQPyDljnZPQ3mC/IVLO2ZsF54+c/jM6eF1KdDB7FkXAzarlA8vg8/s9
	 aRb3hyMs2SUSuShOPD7Y42VEOjR4xSYYBitfxw/oQdveSqFR4qAPUCNgqvkQbpSdkR0aw
	 ZpdmVJc4u8UAUQgfeO9966qwEDft0kYI3s6GFO4oO5KWOV00H8BXZpZxUQ0k0XLmAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670646;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vULPrEX8Pbr/6ch4NxD4gIcg2O5ANTPQ6hZv2iqPXQY=;
	b=5GGfuLam6CphH8UmTVSbRWaonl9Fybjd7Db+IDjYvWevq2k44e8WDsWVICJPJmtdsL4o
	 MPHvS4jm80hDIcWvruJV4gmaeCfBEjq+ZJ2Yf9bhuXvve1amhvsNnD+U+tvagnQFwkMxQ
	 SDmxGrerbkAXH8e3QVtjgu2BdcNWXaP37c4CeC7LvlTVXvnBqIlAn6CtHU/aRzURK3pWd
	 bXwgYHUYz64BreGewxgQ040y6g4UqGxt3JLXsBk1lCWW5boRABWQeWv1Q+pSS/1ciBKy1
	 LoG0Tk6MdUlE4FI7C2kZLtRTNt3BlYAc3QIzIX60ydbGmxzDOsulxoRxAnaoDYgNn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EqU1du/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F8A606A31D;
	Mon,  7 Dec 2026 19:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EqU1du/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082711F00936;
	Mon,  7 Dec 2026 19:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670646;
	bh=vULPrEX8Pbr/6ch4NxD4gIcg2O5ANTPQ6hZv2iqPXQY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EqU1du/4HE8kePQ/pJeywMSih5F09WJTqbYQn5A1L4J6x7PQMQJQlSlN76W2JU8ZV
	 Q704I3Yy/LPDfiuOhc2Uo9hrSY9lQ5iD2ununKSJ50iJaqXt0PSjPULacXLQaWscuU
	 +yER8F/t8454hrFh6tpKl4aeOyQ0n9bYKGAX5oKANYY7CnVOd24eq634wYnVa8Cc9M
	 So3OvWCLlRc0HPqCUZ9ghsnZhmkP8sEPkid3/pZinD/jgU9eV63NuEdAgoOY+1jJ/d
	 wDRajZw2XpJKRV98/DjficFUEcZyc4EZFlbMEICeLN4PWLiF+8EOA0k/+MQXa8v9p1
	 K6S33nakzM61Q==
Date: Mon, 7 Dec 2026 19:10:38 +0000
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
Subject: Re: [PATCH v2 05/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT SSWI
Message-ID: <20261207-perm-pantyhose-d894bbaed144@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-5-5f227d05c20a@iscas.ac.cn>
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
	protocol="application/pgp-signature"; boundary="nUeGa3Im11Ntem3B"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-5-5f227d05c20a@iscas.ac.cn>

--nUeGa3Im11Ntem3B
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--nUeGa3Im11Ntem3B
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcErQAKCRB4tDGHoIJi
0lXvAQD+S0Mc5iuXCiIsdWb/3hsxPsBFjNqpQNdPd1xurZe2qgD+MVapTU1TPw95
n0Q00Fafi+dRr6QxGhBWgc0lCUM2wwY=
=jD4V
-----END PGP SIGNATURE-----

--nUeGa3Im11Ntem3B--
