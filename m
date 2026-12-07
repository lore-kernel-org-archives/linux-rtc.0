Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631794;
	b=F3ZpfslJXqK5Sm7Vjf7u8m8WaFIQGzL76aQ3qAH3F3AkqD/y2PFwU7issgfNsArEOU1f
	 /lHN+1ShoeTYs8i1vRht8+L0oBk5z860x2GSJtjsy4c9pV+9tfFyyFc34i47Blr+wYkg5
	 PhWXuvVo8hfN6q1MsqJmYuKahqQjVlbYgIbUZckRdrLVhSFJis1C8TmI5hajvCMbECS4X
	 UzqotVB49jTYLR/YUr/d8nOpEqyVRa01EkzzXhICxAL5HspaHxiigF63CdjVd4auE1PU7
	 ATlyHI9WeN3Rj0tcEMc/c54VskG/lEpX/SjxqYgdTvty2KFWD7vbkCEyi68vjhaRfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5BGvoCbmdq4F2Bpdm8yfrERphvqYIuPzrezVWDikB14=;
	b=VoIUruVlJ6y6+uhH+mONz5CBONGXG9HojYju4US72PdOgCdDJd7X1OWZC1YT/3Ms9W3F
	 c9W5fdHJimPag71ajvWDbY1hn4kVeUsA8+SRNYUvT8DqPELHZJzZFTlSa6G09dzZkcqwk
	 1z9MpQYrPa2XyuDWSK2A33AjNsTkUCGWCEo8OBQ5u0pRDr4g1SGpHyJZY3DYdrPZ8N+aD
	 dwPj/cn2uKV6nPje78fpCjJja9V3PiCpLZx2TPsrKEnlbtRWy94jh8IrnQZlnlrNQuC7M
	 aRlQuA+SHyxw41huTd0qv9PiC81BieTkMtuOuggEWg81+UmmNRijbF+vuWj9rN21ULg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKojoGEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74F6606A31D;
	Mon,  7 Dec 2026 08:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKojoGEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E0D1F0093B;
	Mon,  7 Dec 2026 08:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631794;
	bh=5BGvoCbmdq4F2Bpdm8yfrERphvqYIuPzrezVWDikB14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BKojoGEAr5hpPXYLhqZEsH4cbeghcUHTzrL6hGC9vMhClnE+MsZ8mEgJl2YSxq4VD
	 W+TT0gnSbEQdxVCK5fKVenrt+KG1L0pcdmtUWbZqVqgMAczMYCTqE0adCfn6LWwcDA
	 vvBMA2BbHe9L+UzfMySSY/Yn4HfooqbBSICscPRBM9syn7qosiDcTsrsS4I4fkffAu
	 VOW1p7GfjJqyjwD6BeXnpj+YDLsrSFfpAc1dlSt5WwbJCNoOLj+UZf5DJG9xS86cpv
	 CaIcoVchehFHJzBRtvcIUSdN0gOOFH+/uOqkNkReT3r+tVdrfzS+bSNDZ6syzQW19n
	 mUn8OP1ysSt5A==
Message-ID: <sashiko-outbox-253556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/2] dt-bindings: rtc: Add pcf85053 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207081003.2902219-1-lakshay.piplani@nxp.com>
References: <20261207081003.2902219-1-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:23:13 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: rtc: stale Reviewed-by tag retained across major
  ABI changes
- [Low] dt-bindings: rtc: non-standard i2c0 and i2c1 node names in
  dual-host example
- [Low] dt-bindings: rtc: vendor property nxp,interface ordered before
  standard ones
--

commit 728332af311a0f06d4d7315ffc23189b4c70a7ab
Author: Lakshay Piplani <lakshay.piplani@nxp.com>

> dt-bindings: rtc: Add pcf85053 support
>
> Add device tree bindings for NXP PCF85053 RTC chip.
>
> Signed-off-by: Pankit Garg <pankit.garg@nxp.com>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Reviewed-by: Conor Dooley <conor.dooley@microchip.com>

[Severity: Low]
Should the Reviewed-by tag from Conor Dooley be dropped here?

The changelog notes it was collected in v7, before later revisions added
the CLKOUT clock provider properties, disallowed interrupts on the
secondary interface, dropped nxp,write-access, and redefined
nxp,interface.

Per Documentation/process/submitting-patches.rst, Reviewed-by tags should
be removed after substantial changes so maintainers do not assume prior
sign-off still covers the revised schema.

> diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml b/Do=
cumentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
> new file mode 100644
> index 0000000000000..a45c28afdba70
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml

[ ... ]

> +      rtc@6f {
> +        compatible =3D "nxp,pcf85053";
> +        reg =3D <0x6f>;
> +        nxp,interface =3D "primary";
> +        #clock-cells =3D <0>;
> +        clock-output-names =3D "pcf85053-clkout";
> +        interrupt-parent =3D <&gpio2>;
> +        interrupts =3D <3 IRQ_TYPE_LEVEL_LOW>;
> +      };

[Severity: Low]
Should nxp,interface be placed after the standard clock and interrupt
properties here and in the dual-host primary rtc@6f node below?

Documentation/devicetree/bindings/dts-coding-style.rst orders standard
properties before vendor-specific ones, which also matches the order used
in this schema's properties section.

[ ... ]

> +  # Dual-host example: each host is connected to one of the two I2C inte=
rfaces.
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    i2c0 {
> +      #address-cells =3D <1>;
> +      #size-cells =3D <0>;
> +
> +      rtc@6f {
> +        compatible =3D "nxp,pcf85053";
> +        reg =3D <0x6f>;
> +        nxp,interface =3D "primary";
> +        interrupt-parent =3D <&gpio2>;
> +        interrupts =3D <3 IRQ_TYPE_LEVEL_LOW>;
> +      };
> +    };
> +
> +    i2c1 {
> +      #address-cells =3D <1>;
> +      #size-cells =3D <0>;
> +
> +      rtc@6f {
> +        compatible =3D "nxp,pcf85053";
> +        reg =3D <0x6f>;
> +        nxp,interface =3D "secondary";
> +      };
> +    };

[Severity: Low]
Do the non-standard i2c0 and i2c1 node names bypass dtc's I2C bus checks
on this example?

In scripts/dtc/checks.c, check_i2c_bus_bridge() matches exact base names
(i2c, i2c-bus, or i2c-arb), so i2c0 and i2c1 are not recognized as I2C
buses and dtc silently skips i2c_bus_bridge and i2c_bus_reg validation on
their child rtc@6f nodes.

Splitting the two hosts into separate examples that each use a generic
i2c node name avoids conflating two host device trees and lets dtc
validate both nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207081003.2902=
219-1-lakshay.piplani@nxp.com?part=3D1
