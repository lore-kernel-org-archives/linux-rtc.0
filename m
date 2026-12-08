Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796721442;
	b=d4o/kGBgVJhw7ad99kQqxx9NTGNoyQo2eU/hd/Qk9zZEVqRa7aSweQVwKKNFYe5A8MxY
	 63BSGWp9+wPjxdP3LsIC/9/ufydDVfXOE7ptgZoe49JX/4dwhnfgjSGSuMPcbKHNL13Rl
	 4m9a0w3Y/TTqVpBXpAgFogx0EioWftgm1WZOEj3RhKzt/CmB7x1HETt/j5uggSJGOfJ8P
	 VgSSJ9rtdCfUgISP/BwUqfBZwQZMZqLFJEOQcp2TLoFP3lO7sSdXkMoVEmsbNTA9FrNtE
	 K+miDomeroQf0wByK9zwrm1NwaZFuHLR8/Ll0UMMDAjKfxbdzpRAz5H86+GU0lsMCXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721442;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-ZohoMailClient;
	bh=FT7ZxcNc97m65n0NbgmavCeZqDfxwI5y4+LHBQmV+i0=;
	b=d9J+0cauahuAiKj7Y5DXemssdJd3pmV/EZiWtkVgEPIKQNX3KSvdNVNEy61Xqx6h7xHT
	 RGPuL0zgUeDIqjut1QHKY76YuT6ihfHq141hjQiZwqp+nWw4QgvKEht7vl7Ez6jKqfeb1
	 l/pY3E1Cim0PLIykHbGFDKRGFrRkf84lCh7/8O5DGFijQbYHVjqwWXgXXPWzEQwtNpHGA
	 UqZ1fiNooqJoLUW4ULbH539t70AaoTmG0vzoxhTDxsmSZ7tN2vH44mrXRir+eUDrKOetJ
	 rt1QDtDkOehKgBv3co/NTJtuJY6eeVYlr/qcnspT/GTBbT94bQLRdF6zC5gXmT/UTQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pigmoral.tech;
	spf=pass smtp.mailfrom=pigmoral.tech;
	dkim=pass header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b="WA2X/vep";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617DE606A31D;
	Tue,  8 Dec 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pigmoral.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=WA2X/vep
ARC-Seal: i=1; a=rsa-sha256; t=1796721385; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=afwuDPXC1nIBepN08H5ip7TFRfdDVz53eLqoAnZZyJN78D1znpMRRIxF3+2ZSU9nMot8GD1GHUzqAE/A5KwxVmArWXTMrtczmWBtO8IQrclRuG8TqhR9DHZ9Rv9qbP8bs9HF7JUaFa5zAxOcQSQubD+VziaBefSX8GbAK1QWcGY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796721385; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FT7ZxcNc97m65n0NbgmavCeZqDfxwI5y4+LHBQmV+i0=; 
	b=jxKFwF/oDoXPJCV0QlgZttpBL2i5QfSnqzWPEnUT496KydPKzWfKY69giCxhWMhqpgl9ANdJ9D2yDWoKrGuWMak0k4OGprd1dPH+X2nqMc7C5JPfPZHdvARzjf7arXYH0qhwzeqaixzcFr5ipI5rCOzJEIZYSyyQqMIumUOrbG8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=WA2X/vepaejfiMvrppxFi9fJIuEV1saD+kAObRcw88dSiAwAMCrKm1alp6McQ4U5QZ9QA8OscqAmvirw5rSgFhvQEnHlC4fwnpkk+5EFqe0ReEyt1c+bC8XBQf107gK1epmIcqMNXGUWXn211mfptbUDIIwMyJiLmlSFZnChClI=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=FT7ZxcNc97m65n0NbgmavCeZqDfxwI5y4+LHBQmV+i0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796721382159618.4521390737586;
	Tue, 8 Dec 2026 01:16:22 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 17:15:47 +0800
Message-Id: <DNF8K80AESL0.2NJQNOIOZ9NYL@pigmoral.tech>
Cc: <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>, "Paul
 Walmsley" <paul.walmsley@sifive.com>, "Palmer Dabbelt" <palmer@sifive.com>,
 "Conor Dooley" <conor@kernel.org>, <devicetree@vger.kernel.org>,
 <linux-csky@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-sunxi@lists.linux.dev>,
 <linux-rtc@vger.kernel.org>, "Icenowy Zheng" <uwu@icenowy.me>, "Han Gao"
 <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 07/17] dt-bindings: clock: sunxi-ng: document the
 Allwinner V861 CCUs
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: <gaohan@iscas.ac.cn>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Guo
 Ren" <guoren@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Radu
 Rendec" <radu@rendec.net>, "Samuel Holland" <samuel.holland@sifive.com>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>, "Inochi Amaoto"
 <inochiama@outlook.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney"
 <bmasney+clk@redhat.com>, "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Chen-Yu Tsai" <wens@kernel.org>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Samuel Holland" <samuel@sholland.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>, "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>, "Maxime Ripard" <mripard@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
X-ZohoMailClient: External

Hi Han,

On Tue Dec 8, 2026 at 12:09 AM CST, Han Gao via B4 Relay wrote:
> From: Han Gao <gaohan@iscas.ac.cn>
>
> The V861 has a main CCU and a PRCM CCU. Add the binding and the clock
> and reset indices for both.
>
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  .../bindings/clock/allwinner,sun252i-v861-ccu.yaml |  87 ++++++++++++++
>  include/dt-bindings/clock/sun252i-v861-ccu.h       | 127 +++++++++++++++=
++++++
>  include/dt-bindings/clock/sun252i-v861-r-ccu.h     |  14 +++
>  include/dt-bindings/reset/sun252i-v861-ccu.h       |  55 +++++++++
>  include/dt-bindings/reset/sun252i-v861-r-ccu.h     |  12 ++

I suggest renaming these header files to "allwinner,sun252i-v861-ccu.h"
and "allwinner,sun252i-v861-r-ccu.h" to match their compatible strings.

This keeps consistency with the recently introduced A733 CCU bindings [1]
and other modern DT bindings.

[1] https://lore.kernel.org/linux-sunxi/20261112-a733-clk-v7-1-db7c5451ffa2=
@pigmoral.tech/

Best regards,
Junhui Liu

>  5 files changed, 295 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/clock/allwinner,sun252i-v8=
61-ccu.yaml b/Documentation/devicetree/bindings/clock/allwinner,sun252i-v86=
1-ccu.yaml
> new file mode 100644
> index 000000000000..d7df95c8541a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/clock/allwinner,sun252i-v861-ccu.=
yaml
> @@ -0,0 +1,87 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/clock/allwinner,sun252i-v861-ccu.yaml=
#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner V861 Clock Control Unit
> +
> +maintainers:
> +  - Han Gao <gaohan@iscas.ac.cn>
> +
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
> +
> +  "#clock-cells":
> +    const: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - "#clock-cells"
> +  - "#reset-cells"
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: allwinner,sun252i-v861-ccu
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 3
> +        clock-names:
> +          maxItems: 3
> +
> +  - if:
> +      properties:
> +        compatible:
> +          const: allwinner,sun252i-v861-r-ccu
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 4
> +        clock-names:
> +          minItems: 4
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    clock-controller@2001000 {
> +        compatible =3D "allwinner,sun252i-v861-ccu";
> +        reg =3D <0x02001000 0x1000>;
> +        clocks =3D <&osc24M>, <&rtc 0>, <&rtc 2>;
> +        clock-names =3D "hosc", "losc", "iosc";
> +        #clock-cells =3D <1>;
> +        #reset-cells =3D <1>;
> +    };
> +
> +...
> diff --git a/include/dt-bindings/clock/sun252i-v861-ccu.h b/include/dt-bi=
ndings/clock/sun252i-v861-ccu.h
> new file mode 100644
> index 000000000000..1123b894a493
> --- /dev/null
> +++ b/include/dt-bindings/clock/sun252i-v861-ccu.h
> @@ -0,0 +1,127 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + */
> +
> +#ifndef _DT_BINDINGS_CLK_SUN252I_V861_CCU_H_
> +#define _DT_BINDINGS_CLK_SUN252I_V861_CCU_H_
> +
> +#define CLK_PLL_DDR		0
> +#define CLK_PLL_PERIPH0_4X	1
> +#define CLK_PLL_PERIPH0_2X	2
> +#define CLK_PLL_PERIPH0_800M	3
> +#define CLK_PLL_PERIPH0_480M	4
> +#define CLK_PLL_PERIPH0_600M	5
> +#define CLK_PLL_PERIPH0_400M	6
> +#define CLK_PLL_PERIPH0_300M	7
> +#define CLK_PLL_PERIPH0_200M	8
> +#define CLK_PLL_PERIPH0_160M	9
> +#define CLK_PLL_PERIPH0_150M	10
> +#define CLK_PLL_VIDEO_8X	11
> +#define CLK_PLL_VIDEO_4X	12
> +#define CLK_PLL_VIDEO_2X	13
> +#define CLK_PLL_VIDEO_1X	14
> +#define CLK_PLL_CSI_8X		15
> +#define CLK_PLL_CSI_4X		16
> +#define CLK_PLL_CSI_2X		17
> +#define CLK_PLL_CSI_1X		18
> +#define CLK_PLL_AUDIO		19
> +#define CLK_PLL_AUDIO_DIV2	20
> +#define CLK_PLL_AUDIO_DIV3	21
> +#define CLK_PLL_AUDIO_DIV5	22
> +#define CLK_PLL_AUDIO_4X	23
> +#define CLK_PLL_AUDIO_1X	24
> +#define CLK_PLL_NPU_8X		25
> +#define CLK_PLL_NPU_4X		26
> +#define CLK_PLL_NPU_2X		27
> +#define CLK_PLL_NPU_1X		28
> +#define CLK_AHB			29
> +#define CLK_APB0		30
> +#define CLK_APB1		31
> +#define CLK_APB_UART		32
> +#define CLK_DE			33
> +#define CLK_BUS_DE		34
> +#define CLK_G2D			35
> +#define CLK_BUS_G2D		36
> +#define CLK_CE			37
> +#define CLK_BUS_CE		38
> +#define CLK_BUS_CE_SYS		39
> +#define CLK_VE			40
> +#define CLK_BUS_VE		41
> +#define CLK_NPU			42
> +#define CLK_BUS_NPU		43
> +#define CLK_BUS_SGDMA		44
> +#define CLK_BUS_NDMA		45
> +#define CLK_BUS_MSGBOX0		46
> +#define CLK_BUS_MSGBOX1		47
> +#define CLK_BUS_SPINLOCK	48
> +#define CLK_BUS_HSTIMER		49
> +#define CLK_AVS			50
> +#define CLK_BUS_TIMER		51
> +#define CLK_BUS_DBG		52
> +#define CLK_BUS_PWM		53
> +#define CLK_DRAM		54
> +#define CLK_MBUS		55
> +#define CLK_MBUS_DMA		56
> +#define CLK_MBUS_VE		57
> +#define CLK_MBUS_CE		58
> +#define CLK_MBUS_CSI		59
> +#define CLK_MBUS_ISP		60
> +#define CLK_MBUS_G2D		61
> +#define CLK_BUS_DRAM		62
> +#define CLK_MMC0		63
> +#define CLK_MMC1		64
> +#define CLK_MMC2		65
> +#define CLK_BUS_MMC0		66
> +#define CLK_BUS_MMC1		67
> +#define CLK_BUS_MMC2		68
> +#define CLK_PSRAM		69
> +#define CLK_BUS_PSRAM		70
> +#define CLK_BUS_UART0		71
> +#define CLK_BUS_UART1		72
> +#define CLK_BUS_UART2		73
> +#define CLK_BUS_UART3		74
> +#define CLK_BUS_I2C0		75
> +#define CLK_BUS_I2C1		76
> +#define CLK_BUS_I2C2		77
> +#define CLK_BUS_I2C3		78
> +#define CLK_SPI0		79
> +#define CLK_SPI1		80
> +#define CLK_SPI2		81
> +#define CLK_SPIF		82
> +#define CLK_BUS_SPI0		83
> +#define CLK_BUS_SPI1		84
> +#define CLK_BUS_SPI2		85
> +#define CLK_BUS_SPIF		86
> +#define CLK_GMAC_25M		87
> +#define CLK_BUS_GMAC		88
> +#define CLK_BUS_GPADC		89
> +#define CLK_BUS_THS		90
> +#define CLK_I2S0		91
> +#define CLK_BUS_I2S0		92
> +#define CLK_AUDIO_CODEC_DAC	93
> +#define CLK_AUDIO_CODEC_ADC	94
> +#define CLK_BUS_AUDIO_CODEC	95
> +#define CLK_USB_OHCI0		96
> +#define CLK_BUS_OHCI0		97
> +#define CLK_BUS_EHCI0		98
> +#define CLK_BUS_OTG		99
> +#define CLK_BUS_DPSS_TOP	100
> +#define CLK_TCON_LCD		101
> +#define CLK_BUS_TCON_LCD	102
> +#define CLK_CSI			103
> +#define CLK_CSI_MCLK0		104
> +#define CLK_CSI_MCLK1		105
> +#define CLK_CSI_MCLK2		106
> +#define CLK_BUS_CSI		107
> +#define CLK_FANOUT_24M		108
> +#define CLK_FANOUT_12M		109
> +#define CLK_FANOUT_16M		110
> +#define CLK_FANOUT_25M		111
> +#define CLK_FANOUT_27M		112
> +#define CLK_FANOUT_PCLK		113
> +#define CLK_FANOUT0		114
> +#define CLK_FANOUT1		115
> +#define CLK_FANOUT2		116
> +
> +#endif /* _DT_BINDINGS_CLK_SUN252I_V861_CCU_H_ */
> diff --git a/include/dt-bindings/clock/sun252i-v861-r-ccu.h b/include/dt-=
bindings/clock/sun252i-v861-r-ccu.h
> new file mode 100644
> index 000000000000..41eaf8aab2c0
> --- /dev/null
> +++ b/include/dt-bindings/clock/sun252i-v861-r-ccu.h
> @@ -0,0 +1,14 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + */
> +
> +#ifndef _DT_BINDINGS_CLK_SUN252I_V861_R_CCU_H_
> +#define _DT_BINDINGS_CLK_SUN252I_V861_R_CCU_H_
> +
> +#define CLK_R_AHB		0
> +#define CLK_R_APB0		1
> +#define CLK_BUS_R_PPU		2
> +#define CLK_BUS_R_RTC		3
> +
> +#endif /* _DT_BINDINGS_CLK_SUN252I_V861_R_CCU_H_ */
> diff --git a/include/dt-bindings/reset/sun252i-v861-ccu.h b/include/dt-bi=
ndings/reset/sun252i-v861-ccu.h
> new file mode 100644
> index 000000000000..4e0245c6c99a
> --- /dev/null
> +++ b/include/dt-bindings/reset/sun252i-v861-ccu.h
> @@ -0,0 +1,55 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + */
> +
> +#ifndef _DT_BINDINGS_RST_SUN252I_V861_CCU_H_
> +#define _DT_BINDINGS_RST_SUN252I_V861_CCU_H_
> +
> +#define RST_MBUS		0
> +#define RST_BUS_DE		1
> +#define RST_BUS_G2D		2
> +#define RST_BUS_CE		3
> +#define RST_BUS_CE_SYS		4
> +#define RST_BUS_VE		5
> +#define RST_BUS_NPU		6
> +#define RST_BUS_SGDMA		7
> +#define RST_BUS_NDMA		8
> +#define RST_BUS_MSGBOX0		9
> +#define RST_BUS_MSGBOX1		10
> +#define RST_BUS_SPINLOCK	11
> +#define RST_BUS_HSTIMER		12
> +#define RST_BUS_TIMER		13
> +#define RST_BUS_DBG		14
> +#define RST_BUS_PWM		15
> +#define RST_BUS_DRAM		16
> +#define RST_BUS_MMC0		17
> +#define RST_BUS_MMC1		18
> +#define RST_BUS_MMC2		19
> +#define RST_BUS_PSRAM		20
> +#define RST_BUS_UART0		21
> +#define RST_BUS_UART1		22
> +#define RST_BUS_UART2		23
> +#define RST_BUS_UART3		24
> +#define RST_BUS_I2C0		25
> +#define RST_BUS_I2C1		26
> +#define RST_BUS_I2C2		27
> +#define RST_BUS_I2C3		28
> +#define RST_BUS_SPI0		29
> +#define RST_BUS_SPI1		30
> +#define RST_BUS_SPI2		31
> +#define RST_BUS_SPIF		32
> +#define RST_BUS_GMAC		33
> +#define RST_BUS_GPADC		34
> +#define RST_BUS_THS		35
> +#define RST_BUS_I2S0		36
> +#define RST_BUS_AUDIO_CODEC	37
> +#define RST_USB_PHY0		38
> +#define RST_BUS_OHCI0		39
> +#define RST_BUS_EHCI0		40
> +#define RST_BUS_OTG		41
> +#define RST_BUS_DPSS_TOP	42
> +#define RST_BUS_TCON_LCD	43
> +#define RST_BUS_CSI		44
> +
> +#endif /* _DT_BINDINGS_RST_SUN252I_V861_CCU_H_ */
> diff --git a/include/dt-bindings/reset/sun252i-v861-r-ccu.h b/include/dt-=
bindings/reset/sun252i-v861-r-ccu.h
> new file mode 100644
> index 000000000000..ed0f3063df49
> --- /dev/null
> +++ b/include/dt-bindings/reset/sun252i-v861-r-ccu.h
> @@ -0,0 +1,12 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR MIT) */
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + */
> +
> +#ifndef _DT_BINDINGS_RST_SUN252I_V861_R_CCU_H_
> +#define _DT_BINDINGS_RST_SUN252I_V861_R_CCU_H_
> +
> +#define RST_BUS_R_PPU		0
> +#define RST_BUS_R_RTC		1
> +
> +#endif /* _DT_BINDINGS_RST_SUN252I_V861_R_CCU_H_ */
