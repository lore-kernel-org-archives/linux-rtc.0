Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884173;
	b=D3tgd04Ip/8crGrtLLL0A7Eh3+tv4DKwCTkNsmrJk+AkFk3il+aRnKoPQJB3u/qNoy9w
	 K4QhRad3BDJnXcWeQaelNK9u//XzfgXcBCvpeqQPW/Y3MfzYf4XeDFV8vP2bCkQ528Ixw
	 GqAMHD53b5oANDuz1dXXHuqTu25gtNYU7nOnU2jDlf3V6fG5H1VOrMn0cZBmcBQPSYiL1
	 qeJPh+mQPI+Maig2tokx0x1cB5V0A+66SHDE7WGoOA6RZGchNBW3MCdK0rHyZA5Q/esa3
	 PJI2PWL12G+BY4K+z9jVFkVuohlaxj1BO0k8mOOqQzajWADmrNOmEjdWlxmqwFO2IzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884173;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=D6r4z0Fp4PMEVpKV7pa//b8Uum2DreAPcUv9Gzi3UBQ=;
	b=EeZaUD9idb+OuSnqjMSLEvkfcl3ZjnfIZQGkCEajbUZtA4oQffaiUxavKxtsabtwRksB
	 pp9fa5JMJYgCBZqGN0NWUFq1q0T+UOR6eu2MQO+XecHrKrlsmqiPTKoEIya8pt7IFy610
	 wLCM6EwUMwVIgs+e63pDPa+cNi/Jpn+8rdvCrw7stdc4mP1EUVth6Uc1M5JPtZnODXshY
	 5wsMT5cIa9k+nmB0oP24610tYL5DN/0WGrZG3fgiMjXUNm8amIyS+CHkZSfJa3MYjPSvL
	 HRO1qXkPz4EdOkBykZJd41NwqSfDIUH5NtwIVuZ0BFY6msT4uwvvMoMrXOVBJudOJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcTGalno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E95606A31A;
	Mon, 21 Dec 2026 20:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CcTGalno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F581F000D9;
	Mon, 21 Dec 2026 20:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884172;
	bh=D6r4z0Fp4PMEVpKV7pa//b8Uum2DreAPcUv9Gzi3UBQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CcTGalno1T7b73sXAw7Hp/R3cRmqDzUeAvZtlpj1qYCmuI+WoZKlKcJJ+WdjJ3Fz3
	 NH7YOAso5nzFF7bNDErGijd6vlDzK+pahlfsJw9jImd286hZPFqpJXfsxYe84e55st
	 HTmesgt3zXVffgp3wDsGDsb2hvTXtuQC+JFkGWu8OgvkAz3c+Im/bKxaEot0vl96D3
	 iFfxTJ+iFPStOfnoeVsSB908Z5rHvbAz54GmrHPapEeDdqUSYok0uLLZA6TjhrDWFA
	 h4R4QYbgJSVcnt31+b14oPqOehLCNlBdYQ2d+uFDoSilKUuMkxXB6W375gATbOC80H
	 C+rVnemqnMG2w==
Date: Mon, 21 Dec 2026 20:16:08 +0000
From: Conor Dooley <conor@kernel.org>
To: Michail Tatas <michail.tatas@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: rtc: trivial-rtc: add rohm,bu9873
Message-ID: <20261221-vanish-postwar-64f181e4871b@spud>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
 <20261221000500.765193-2-michail.tatas@gmail.com>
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
	protocol="application/pgp-signature"; boundary="KlhdZfYdArJAGwgE"
Content-Disposition: inline
In-Reply-To: <20261221000500.765193-2-michail.tatas@gmail.com>

--KlhdZfYdArJAGwgE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--KlhdZfYdArJAGwgE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymJCAAKCRB4tDGHoIJi
0nFLAQD+UY2hQ/nut3q+eXnWOKchdQrmZvKPmeC5Ty6suWMrCgD9E8pVrhI3fVcz
fL2F1wPdghzNqtg+lnw2QtXUUd+eVws=
=fBYq
-----END PGP SIGNATURE-----

--KlhdZfYdArJAGwgE--
