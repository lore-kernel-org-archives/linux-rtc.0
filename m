Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664681;
	b=sfBDDs0Q2yfUttHHV/D89vNDT0NiKTFA1zo6bgMsEc/R3j+mulT+8oQX6h0Kd4AEovnB
	 ueUFpqfMaOJDA9r6GLcaIduEA4u2YRZodyzfV8jXKPsvi3ouXOcP8fsY15qJmVSwEykog
	 LZp3R6SYw4kIcm8/rHhcq6PuR8iA+DpwpAQnHUeicSggvHRS15RPrKapKvnYmMIMsoNyx
	 4CpxtUDwaDbIkYHzuQ+/vvvYuzm/5RqrabnbDGJFPVfRf7+w5M8mdZEvez9RylETinPU/
	 /N9WTnGVcnRUwHVNG0pR3ee2TXdNXLjg6S6S7MKsa/+Y/Kt3mGdAVcDQkSZMdCHok3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664681;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YYlbPtigJ2mDF2SDamwcB8sM13pf412u7B3+CrNsrDU=;
	b=Z3gGuJZVK7KOk2GQuwyOjoiBz9ZAUeY72lkRnodlqumxxt+QXsEj9huNFSjK/1zYYfYI
	 W9xvd6/23l8e1cYdslWdcnTf6GVHWiN5m0iGsAig8+BqcurveVOeq4woO2YtrSZXVACGz
	 /TA4uEB8z7poPwoAIJNLldSZByprFYG+PO9QDUlnGH+o4OjR9bc8A5ry1jGW66t6AmH/2
	 zAQbGgs41v0Bbr7it6q5m++aBT+k3f/Z7Q4L4ogzqlkKBAYGxIcayAXOoueqLHiEI9gu7
	 gTBlFP0g5+oiVUtqYGzrl4HnKpcPzKGuNDu+dZy7TZ8CxoD/xNO27PjADgCFIo/vHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF+ilk+l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFEC606A321;
	Mon,  7 Dec 2026 17:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MF+ilk+l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356B21F0093B;
	Mon,  7 Dec 2026 17:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664681;
	bh=YYlbPtigJ2mDF2SDamwcB8sM13pf412u7B3+CrNsrDU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MF+ilk+lMmj2/JqjWAgts9LbAqXsUEqmjrVvrhbhJCf0CfZckjid5DKHJNR1jtNWp
	 Ya8oGhC2/YvQQa+kf+wdY6wqzzo5wAcZU/BM1+RypHgTKmuDWyBZfiLlO3/gI9Zchu
	 VC8vRao9wN4rLQDiKGUtPUh9+IdZsMymSdJjVXz7DKfi5z3VMrjRWvkatTmgKVcVSK
	 o56MzIk/agemnr5ummTiiBd6BYyEugE549AIBy59fMYbTz2v8G7PTPbjfPOKbEFivW
	 NmBo1b6Ffowg1ibaRSzAnqNvBeiZXHkS/hiYmMOw7lf5OJid+ooFY3qt9FZ/3H059z
	 0he3BZSbBwsmA==
Message-ID: <sashiko-outbox-254615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/17] dt-bindings: clock: sunxi-ng: document the
 Allwinner V861 CCUs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-rtc@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:31:20 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: clock: duplicate schema in
  allwinner,sun252i-v861-ccu.yaml
--

commit eea6b88040e4cb84633cab946a561220e8a7c92e
Author: Han Gao <gaohan@iscas.ac.cn>

dt-bindings: clock: sunxi-ng: document the Allwinner V861 CCUs

This commit adds the Device Tree binding schema and clock and reset index
headers for the Allwinner V861 main CCU and PRCM CCU.

> diff --git a/Documentation/devicetree/bindings/clock/allwinner,sun252i-v8=
61-ccu.yaml b/Documentation/devicetree/bindings/clock/allwinner,sun252i-v86=
1-ccu.yaml
> new file mode 100644
> index 0000000000000..d7df95c8541a2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/allwinner,sun252i-v861-ccu.=
yaml
> @@ -0,0 +1,87 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - allwinner,sun252i-v861-ccu
> +      - allwinner,sun252i-v861-r-ccu
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    minItems: 3
> +    items:
> +      - description: High Frequency Oscillator (usually at 24MHz)
> +      - description: Low Frequency Oscillator (usually at 32kHz)
> +      - description: Internal Oscillator
> +      - description: Peripherals PLL (200 MHz output)
> +
> +  clock-names:
> +    minItems: 3
> +    items:
> +      - const: hosc
> +      - const: losc
> +      - const: iosc
> +      - const: pll-periph

[Severity: Low]
Can allwinner,sun252i-v861-ccu and allwinner,sun252i-v861-r-ccu be added to
Documentation/devicetree/bindings/clock/allwinner,sun4i-a10-ccu.yaml instead
of duplicating the schema in a new file?

allwinner,sun4i-a10-ccu.yaml already defines the same required properties,
clock names (hosc, losc, iosc, pll-periph), and 3-clock main CCU vs 4-clock
R-CCU constraints.  Adding both compatibles there only appends to existing
enum lists without adding new conditionals.

If a separate binding file is needed for V861 (for example, to accommodate
additional CCU blocks with different input clocks), explaining that rationa=
le
in the commit message would help.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v861-v2-0-=
5f227d05c20a@iscas.ac.cn?part=3D7
