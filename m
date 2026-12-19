Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696115;
	b=pmQAG0HwkWVbhNKFM5Oc2RpNSdajBmG9J4aG+FlrGRQp5VmyPXsF2gibcHCEzCU3Al6t
	 PoBG1eLHYXDcNH5g3xgs81k//m517RrKyfBiqJJp/g7s6PapWhUJbbhMQ2ls8aT8KmDZl
	 uaFRz9lGVavLkyBwzECWtlvyTEx7KSm+mOUgvApAfYu2ksZZg/cFyS/JSsOlZRf+Z35ZT
	 24Fx/1y6kFFlsjm+wfgJ94GWCqzPN0zSkNFcjpH/4qmEWSGcVTsWwezxVCTWnxmuizZy/
	 nn4oDj7Nz6ZSEakdhe18x0ohZfNvuuvgsilH13usnha/KK0LOVil8Lxm1DeWngnhgnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yall5Ui+wZwNXRxzi9FrWLHAcuPQ0/CLcFlI9cIlZ08=;
	b=OrJIgOHdWu/pO+DQEbcifzZ7DWAmTKgA67Hji/230u1K1ts+2MFHjvUvnPqi/HsEeg+d
	 /uJtgZFI75tlGcbM3e/PI0eZ0MQhuR2MmohdOxUISY4Xl4mnHpyVAfhxbXe8W7bTe2SJa
	 ff5CFRvGLDJ7nDz4rgii3XuQEkQYUAPeflGUgwwtqa6KtVsWz4V7XsiRi403u4nvtQuro
	 wE5EWIPS91I9JqDJMTu+8MPoxwdomd1ZNbDZ1leVnA1XjcRXeKhA3ObPA8ugHfMuCY1Tp
	 SsuIqS8CBHpQ60H5lmaCZQDOnACsJH5n1eiDA3gA+pTXrSe+7kwQY2oQyklVdIEOABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAwmtNyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F8A606A685;
	Sat, 19 Dec 2026 16:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAwmtNyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD591F000E4;
	Sat, 19 Dec 2026 16:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696114;
	bh=Yall5Ui+wZwNXRxzi9FrWLHAcuPQ0/CLcFlI9cIlZ08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lAwmtNyUDjwYl5bMoJ8FrUklfh7KuatAluWVUx9DqI9EY5Z1zVoyzlIDCculclZwH
	 /5QSts+W7ILMx78BjhaDteHwTTNLCYRqJtHDH6EeBGoQgfAUMnDF3WIcRZRK+ddVEB
	 oIfb9hk3fPYd+04eZNCU7ltF1S/56a1xsjDy88A6cPpdFv1Wyv/ZL/NJ5iWJJfNL63
	 IT9ASu4FxujGuiN9pZ1459uH96xcjN3gXTJSS9NCy+3MvdgxxxV/F8ZgE8uGvguRCV
	 ulQIbH7NQrFt16ZgBY3+B2g1YFE7DRdvY/sr/5kgYBeeIKjnlkIBX3YfRNjHhhVS1L
	 JfyW0Cs8L7KoA==
Message-ID: <sashiko-outbox-279641@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3dlbiBPJ0hlaGly?= <oo.hehir@gmail.com>, linux-rtc@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219155654.97927-2-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
 <20261219155654.97927-2-oo.hehir@gmail.com>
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
Date: Sat, 19 Dec 2026 16:01:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: rtc: list clocks before interrupts in JH7110 RTC
  schema
--

commit dbf9fc486a8df6b069aa0d61567c7930764ae5cb
Author: Owen O'Hehir <oo.hehir@gmail.com>

dt-bindings: rtc: Add StarFive JH7110 RTC

This commit adds the Device Tree binding schema for the Real Time Clock
in the always-on domain of the StarFive JH7110 SoC.

> diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.ya=
ml b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> new file mode 100644
> index 0000000000000..ec69203f46794
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: starfive,jh7110-rtc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Millisecond pulse
> +      - description: One-second pulse
> +      - description: Alarm and calibration events
> +
> +  interrupt-names:
> +    items:
> +      - const: ms-pulse
> +      - const: sec-pulse
> +      - const: rtc
> +
> +  clocks:
> +    items:
> +      - description: APB bus clock
> +      - description: Calibration reference clock
> +      - description: 32.768 kHz counter clock
> +
> +  clock-names:
> +    items:
> +      - const: apb
> +      - const: cal
> +      - const: 32k

[Severity: Low]
Should clocks and clock-names be listed before interrupts and
interrupt-names here, as well as in required and the rtc@17040000
example?  DT binding conventions put clocks ahead of interrupts in the
canonical property order (compatible, reg, clocks, clock-names,
interrupts, interrupt-names).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219155654.9792=
7-1-oo.hehir@gmail.com?part=3D1
