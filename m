Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931754;
	b=wtadYMF0r171tFMukRGczVLCVeAZx82pUB070r283ntCdnQvcarjXVb+VzCimQYT9YUx
	 BQhu9eDCDs1inT8KSDSfIbfZsqDpsiMj+3Xd/yFdHQGz6yfmY8Tu6mx3iQJlSQyK5dfpR
	 6QktNCkV2YWTxFNz9bxRHiENf+wd5QosDx9n8QFnWFcFCh1tsBQARHpS7mO+Ll5XVY87t
	 dJGXQsc2aI+Nsv8ms+VujjfAFVhJJReIjULbEGjBrLrTLFX2fz5LEicwAwCdfag+TQC/k
	 2sa0OXHFjpMKH3REfnyMdnEMjVwYBHafp0BE7JgFHEK4cmag6vustt5mjx0+H+cLozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=IlM/0Ly7Aug9f69HnbfDZLyCyrJ5aF9iKKGGzBQW2Bk=;
	b=qXGhgCgfLW+ZNtQS7k1g+kZSitRdCTf9nhw9XGj5NvS4B3b13GLdHQbZkT+2zMz66/ZP
	 bQ0HmNi3nXHAWcUOdHbWvMPkkJA2w4wwqWzQ9eBiKYSCrwsKaSRvP3127RTNajFaYdSY7
	 HESpq0KW74qAi9BtTNk4yrtccJKoTqLYA8J0kdCciSlBPBDRdByGLJxionNDL+SUQdT2g
	 1JSY1k1/w9f4mpsl1NP3Sf7UJsdB7tVtfwTVm/n7BCvod8zNzyDPQlcBUd2J05qx73Xic
	 zPgQpVLqfvl3nm3VkXfv0LpFAR57rAhm4uNJTBWqQUImFdTnL3ay3VOv6pHnqMD59lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP+uyMpe;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB482606A327
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 19:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB482606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DP+uyMpe
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so1523695e9.0
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 11:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931751; x=1797536551; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IlM/0Ly7Aug9f69HnbfDZLyCyrJ5aF9iKKGGzBQW2Bk=;
        b=DP+uyMpehZdnTicEZey/wHmWYI4A90wApyywYl+ldndfSN/jP3gJLDGj1BU8KJnWSa
         T2L2kJ+wCYdnx8wg23dBNyc1IS1r20x+Onpl6uF3MsLPnHc2qkbeJex3LHTP8NOith3+
         VrYvaAVFYsicr9j5iT71sp+XrtPJt4XHhg3rClyywHinesvL6sCky2JHwyxIvHVUB1gv
         2Un50Uj6PL3eYxqt2MM/DByE+iGmf+cIEMfPFg3XXswBSbibaOy9+NN/ax2JgijS/LfQ
         FhDb+U5H6MnDo2ic3QER7129DzP52tUW2viKNoOe9SH2g3B5Bpsuym0wSfyIrkvTT7FB
         vH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931751; x=1797536551;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IlM/0Ly7Aug9f69HnbfDZLyCyrJ5aF9iKKGGzBQW2Bk=;
        b=2aMTkk2H0GfokE+JeYG/TKJwx5ITFg4agiBtKGSTY5H++uHd74sP+eHCf/zY9VqWjJ
         Z1q4ZwXPQqZFzEpupdC+1cThT++oBY4O6B0U3yZGqY5KHFOWPMzkLT/rRGK6Lm1nOGBW
         jbFZ4lyqVcQ7UKJYdHcVZRZSjOn6RUUtpDr5d/JLfTTEjXBlyxIXryz0Q9RA3IBpGioA
         lliyR3R+9IBHXVT6j875WK1BtKl5T4Q46ubl/ohMRuLikSeJj3VVfeykM4Trb4ysrhWE
         aJIWguGFfZgrkFV5UkvXshz4m5of8uYZ3WYQUxYeXlFwCvEmWP8gw4mn91V0XMak1gt0
         ypjA==
X-Forwarded-Encrypted: i=1; AL+hErEOevGpjzMINoDxFJPdzfS4ww0+j9DDhofhs5mcc7FSrgCp14QCoCrdx5/1OSCEpMt+9nKgfdMLgc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KTF829BVovnlgI/9A/A7Kg8Zm0ElGBXgBPPqUs09KgUxBetYK
	vDPvEUAZp8xfaWisoIO7r/7QthzVXM5Q53iNR3VW7WdbIywhSu+QBVYB
X-Gm-Gg: AZFdTZdTFU5JAwD4LK2beMZVX1bL102bSLSNGLYkkF6iuCNsLK4haZq/T10Ik9Y6768
	PMH4OBBPtGKob4C7j24QaFK6mUY69721cmXlD49ROKYjd0UZA7jY1DaGgyZcyAXvZMqtFSnW9Ns
	lSmQHiCp9jdKTx34QFWJnIavW6i5zzsEnmK/HF3VjKskxW07Z+sLDXBOCCSGMNST2qakWdr2gGn
	6eDHEV4IYZQp3E7q1mocvrkbWMU6bPWqBrFnDpP1a9eFll+j6yYBG8Rmx9rEzMkV6yjOMqAuOXA
	5L+atPtB+cXZIU8m0C9VglOccAqkMFkRRD5I4VpuC8UNawc4CSArPx0qU4+vJFWA/ib/Gr5FIwX
	a9jpsdAji3WtDFMHr+DhPrAQa9cvvudW7SmBE5SUVwckRcBkH64zM4CCIBogoM3KVFFQiPUG4Ly
	cAoyDdYsomHbihYeh8+BAqnPWIlVzg5L9gvSXLYSerkWRnfcykgioiQoy6xXywmnHik+jP8KoLC
	dJb4zqsSk7+Ue4WjjiQPsyTm95cGCFquZHK89oMBcIeTSeOp9hKHIOWaZh33dSYIN0th/HPsDl7
	vjzz3xb6rp8yu0f10jlHOQMyFe8sQE0147U0344SBrtyT+Ir8mdmC+wiYOJYKGi+OeFwyBADRsR
	OUySLNM5rGnyT1Mv5GfAHFERzsoj2YL8mV+pktMT5/EqWN11L7q68PMTTXfUUGsUzOLCvUSdKCy
	FX3lyaLZVsOK0T0Fx450kBxDRFiI7IPf8zVN+NMq/6GchBAGeg45G1svx1UO4PoTXltXeb3/HLN
	ziul7LNShUpAJU5on6WmG/xvpi78KN7HKOU3sZoWrSbDbLwrXgFxqYbSw==
X-Received: by 2002:a05:600c:3e0d:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bc279f2411mr8647695e9.6.1796931751123;
        Thu, 10 Dec 2026 11:42:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm4388205e9.1.2026.12.10.11.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:42:30 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 09/17] clk: sunxi-ng: add support for the Allwinner V861 CCU
Date: Thu, 10 Dec 2026 20:42:27 +0100
Message-ID: <h0lod2pXSDGTHhm1v1o0Og@gmail.com>
In-Reply-To: <20261208-v861-v2-9-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-9-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:48 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Add the main CCU driver for the V861, based on the A523 one. The driver
> leaves the CPU PLL, the CPU subsystem clocks and the E907 clocks to the
> firmware.
>=20
> Unlike on the A523, the second divider of the 27 MHz output is a power
> of two. pll-audio-4x does not pass rate changes up, as its parent also
> feeds the UART clock mux.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  drivers/clk/sunxi-ng/Kconfig            |   10 +
>  drivers/clk/sunxi-ng/Makefile           |    2 +
>  drivers/clk/sunxi-ng/ccu-sun252i-v861.c | 1117 +++++++++++++++++++++++++=
++++++
>  3 files changed, 1129 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/Kconfig b/drivers/clk/sunxi-ng/Kconfig
> index 6af2d020e03e..890a0cbb45b6 100644
> --- a/drivers/clk/sunxi-ng/Kconfig
> +++ b/drivers/clk/sunxi-ng/Kconfig
> @@ -22,6 +22,16 @@ config SUN20I_D1_R_CCU
>  	default ARCH_SUNXI
>  	depends on MACH_SUN8I || RISCV || COMPILE_TEST
> =20
> +config SUN252I_V861_CCU
> +	tristate "Support for the Allwinner V861 CCU"
> +	default ARCH_SUNXI
> +	depends on RISCV || COMPILE_TEST
> +	help
> +	  Support for the main clock control unit of the Allwinner V861
> +	  SoC. It provides the PLLs, the bus and module clocks and the
> +	  reset lines of most peripherals, so it is required on boards
> +	  based on this SoC.
> +
>  config SUN50I_A64_CCU
>  	tristate "Support for the Allwinner A64 CCU"
>  	default ARCH_SUNXI
> diff --git a/drivers/clk/sunxi-ng/Makefile b/drivers/clk/sunxi-ng/Makefile
> index a1c4087d7241..01869330dc4e 100644
> --- a/drivers/clk/sunxi-ng/Makefile
> +++ b/drivers/clk/sunxi-ng/Makefile
> @@ -27,6 +27,7 @@ sunxi-ccu-y			+=3D ccu_mp.o
>  obj-$(CONFIG_SUNIV_F1C100S_CCU)	+=3D suniv-f1c100s-ccu.o
>  obj-$(CONFIG_SUN20I_D1_CCU)	+=3D sun20i-d1-ccu.o
>  obj-$(CONFIG_SUN20I_D1_R_CCU)	+=3D sun20i-d1-r-ccu.o
> +obj-$(CONFIG_SUN252I_V861_CCU)	+=3D sun252i-v861-ccu.o
>  obj-$(CONFIG_SUN50I_A64_CCU)	+=3D sun50i-a64-ccu.o
>  obj-$(CONFIG_SUN50I_A100_CCU)	+=3D sun50i-a100-ccu.o
>  obj-$(CONFIG_SUN50I_A100_R_CCU)	+=3D sun50i-a100-r-ccu.o
> @@ -55,6 +56,7 @@ obj-$(CONFIG_SUN9I_A80_CCU)	+=3D sun9i-a80-usb-ccu.o
>  suniv-f1c100s-ccu-y		+=3D ccu-suniv-f1c100s.o
>  sun20i-d1-ccu-y			+=3D ccu-sun20i-d1.o
>  sun20i-d1-r-ccu-y		+=3D ccu-sun20i-d1-r.o
> +sun252i-v861-ccu-y		+=3D ccu-sun252i-v861.o
>  sun50i-a64-ccu-y		+=3D ccu-sun50i-a64.o
>  sun50i-a100-ccu-y		+=3D ccu-sun50i-a100.o
>  sun50i-a100-r-ccu-y		+=3D ccu-sun50i-a100-r.o
> diff --git a/drivers/clk/sunxi-ng/ccu-sun252i-v861.c b/drivers/clk/sunxi-=
ng/ccu-sun252i-v861.c
> new file mode 100644
> index 000000000000..af84c49fbaf1
> --- /dev/null
> +++ b/drivers/clk/sunxi-ng/ccu-sun252i-v861.c
> @@ -0,0 +1,1117 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn>
> + *
> + * Based on the A523 CCU driver:
> + *   Copyright (C) 2023-2024 Arm Ltd.
> + */
> +
> +#include <linux/clk-provider.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#include <dt-bindings/clock/sun252i-v861-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-ccu.h>
> +
> +#include "ccu_common.h"
> +#include "ccu_reset.h"
> +
> +#include "ccu_div.h"
> +#include "ccu_gate.h"
> +#include "ccu_mp.h"
> +#include "ccu_mux.h"
> +#include "ccu_nkmp.h"
> +#include "ccu_nm.h"
> +
> +static const struct clk_parent_data osc24M[] =3D {
> +	{ .fw_name =3D "hosc" }
> +};
> +
> +/***********************************************************************=
***
> + *                              PLLs                                    =
  *
> + ***********************************************************************=
***/

Drop this style of comments across the files.

Sashiko comment stay.

Best regards,
Jernej

> +
> +/* The CPU PLL at 0x000 is left to the firmware. */
> +
> +#define SUN252I_V861_PLL_DDR_REG	0x010
> +static struct ccu_nkmp pll_ddr_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.p		=3D _SUNXI_CCU_DIV(0, 1), /* output divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_DDR_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-ddr", osc24M,
> +							   &ccu_nkmp_ops,
> +							   CLK_SET_RATE_GATE |
> +							   CLK_IS_CRITICAL),
> +	},
> +};
> +
> +/*
> + * There is no clock output at the VCO rate (2.4 GHz). The outputs have =
their
> + * own dividers, so model them as divider clocks of the VCO.
> + */
> +#define SUN252I_V861_PLL_PERIPH0_REG	0x020
> +static struct ccu_nm pll_periph0_4x_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_PERIPH0_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-periph0-4x",
> +							   osc24M, &ccu_nm_ops,
> +							   CLK_SET_RATE_GATE),
> +	},
> +};
> +
> +static const struct clk_hw *pll_periph0_4x_hws[] =3D {
> +	&pll_periph0_4x_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_periph0_2x_clk, "pll-periph0-2x",
> +		       pll_periph0_4x_hws, 0x020, 16, 3, 0);
> +static const struct clk_hw *pll_periph0_2x_hws[] =3D {
> +	&pll_periph0_2x_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_periph0_800M_clk, "pll-periph0-800M",
> +		       pll_periph0_4x_hws, 0x020, 20, 3, 0);
> +static SUNXI_CCU_M_HWS(pll_periph0_480M_clk, "pll-periph0-480M",
> +		       pll_periph0_4x_hws, 0x020, 2, 3, 0);
> +static const struct clk_hw *pll_periph0_480M_hws[] =3D {
> +	&pll_periph0_480M_clk.common.hw
> +};
> +
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_600M_clk, "pll-periph0-600M",
> +			    pll_periph0_2x_hws, 2, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_400M_clk, "pll-periph0-400M",
> +			    pll_periph0_2x_hws, 3, 1, 0);
> +static const struct clk_hw *pll_periph0_400M_hws[] =3D {
> +	&pll_periph0_400M_clk.hw
> +};
> +
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_300M_clk, "pll-periph0-300M",
> +			    pll_periph0_2x_hws, 4, 1, 0);
> +static const struct clk_hw *pll_periph0_300M_hws[] =3D {
> +	&pll_periph0_300M_clk.hw
> +};
> +
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_200M_clk, "pll-periph0-200M",
> +			    pll_periph0_400M_hws, 2, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_150M_clk, "pll-periph0-150M",
> +			    pll_periph0_300M_hws, 2, 1, 0);
> +static const struct clk_hw *pll_periph0_150M_hws[] =3D {
> +	&pll_periph0_150M_clk.hw
> +};
> +
> +static CLK_FIXED_FACTOR_HWS(pll_periph0_160M_clk, "pll-periph0-160M",
> +			    pll_periph0_480M_hws, 3, 1, 0);
> +static const struct clk_hw *pll_periph0_160M_hws[] =3D {
> +	&pll_periph0_160M_clk.hw
> +};
> +
> +/*
> + * The video, CSI and NPU PLLs share one layout: the 4x output divides t=
he
> + * VCO by one or two, while the 2x and 1x outputs divide it by two and f=
our.
> + */
> +#define SUN252I_V861_PLL_VIDEO_REG	0x040
> +static struct ccu_nm pll_video_8x_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_VIDEO_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-video-8x",
> +							   osc24M, &ccu_nm_ops,
> +							   CLK_SET_RATE_GATE),
> +	},
> +};
> +
> +static const struct clk_hw *pll_video_8x_hws[] =3D {
> +	&pll_video_8x_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_video_4x_clk, "pll-video-4x",
> +		       pll_video_8x_hws, 0x040, 0, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_video_2x_clk, "pll-video-2x",
> +			    pll_video_8x_hws, 2, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_video_1x_clk, "pll-video-1x",
> +			    pll_video_8x_hws, 4, 1, 0);
> +
> +#define SUN252I_V861_PLL_CSI_REG	0x048
> +static struct ccu_nm pll_csi_8x_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_CSI_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-csi-8x",
> +							   osc24M, &ccu_nm_ops,
> +							   CLK_SET_RATE_GATE),
> +	},
> +};
> +
> +static const struct clk_hw *pll_csi_8x_hws[] =3D {
> +	&pll_csi_8x_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_csi_4x_clk, "pll-csi-4x",
> +		       pll_csi_8x_hws, 0x048, 0, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_csi_2x_clk, "pll-csi-2x",
> +			    pll_csi_8x_hws, 2, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_csi_1x_clk, "pll-csi-1x",
> +			    pll_csi_8x_hws, 4, 1, 0);
> +
> +/*
> + * The audio PLL VCO feeds three output dividers. Two further dividers, =
in
> + * the pre-divider register at 0xe00, derive the 4x and 1x audio clocks.
> + * Their alternative fractional dividers are not used, see the probe fun=
ction.
> + */
> +#define SUN252I_V861_PLL_AUDIO_REG	0x078
> +static struct ccu_nm pll_audio_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_AUDIO_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-audio",
> +							   osc24M, &ccu_nm_ops,
> +							   CLK_SET_RATE_GATE),
> +	},
> +};
> +
> +static const struct clk_hw *pll_audio_hws[] =3D {
> +	&pll_audio_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_audio_div2_clk, "pll-audio-div2",
> +		       pll_audio_hws, 0x078, 16, 3, 0);
> +static SUNXI_CCU_M_HWS(pll_audio_div3_clk, "pll-audio-div3",
> +		       pll_audio_hws, 0x078, 20, 3, 0);
> +static SUNXI_CCU_M_HWS(pll_audio_div5_clk, "pll-audio-div5",
> +		       pll_audio_hws, 0x078, 2, 3, 0);
> +static const struct clk_hw *pll_audio_div2_hws[] =3D {
> +	&pll_audio_div2_clk.common.hw
> +};
> +
> +static const struct clk_hw *pll_audio_div5_hws[] =3D {
> +	&pll_audio_div5_clk.common.hw
> +};
> +
> +/*
> + * The audio PLL P0 divider also feeds the UART bus clock mux, so keep a=
udio
> + * rate changes from propagating to it.
> + */
> +#define SUN252I_V861_PLL_AUDIO_PRE_DIV_REG	0xe00
> +static SUNXI_CCU_M_HWS(pll_audio_4x_clk, "pll-audio-4x",
> +		       pll_audio_div2_hws, 0xe00, 5, 5, 0);
> +static SUNXI_CCU_M_HWS(pll_audio_1x_clk, "pll-audio-1x",
> +		       pll_audio_div5_hws, 0xe00, 0, 5, CLK_SET_RATE_PARENT);
> +
> +#define SUN252I_V861_PLL_NPU_REG	0x080
> +static struct ccu_nm pll_npu_8x_clk =3D {
> +	.enable		=3D BIT(27),
> +	.lock		=3D BIT(28),
> +	.n		=3D _SUNXI_CCU_MULT_MIN(8, 8, 11),
> +	.m		=3D _SUNXI_CCU_DIV(1, 1), /* input divider */
> +	.common		=3D {
> +		.reg		=3D SUN252I_V861_PLL_NPU_REG,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("pll-npu-8x",
> +							   osc24M, &ccu_nm_ops,
> +							   CLK_SET_RATE_GATE),
> +	},
> +};
> +
> +static const struct clk_hw *pll_npu_8x_hws[] =3D {
> +	&pll_npu_8x_clk.common.hw
> +};
> +
> +static SUNXI_CCU_M_HWS(pll_npu_4x_clk, "pll-npu-4x",
> +		       pll_npu_8x_hws, 0x080, 0, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_npu_2x_clk, "pll-npu-2x",
> +			    pll_npu_8x_hws, 2, 1, 0);
> +static CLK_FIXED_FACTOR_HWS(pll_npu_1x_clk, "pll-npu-1x",
> +			    pll_npu_8x_hws, 4, 1, 0);
> +
> +/***********************************************************************=
***
> + *                           bus clocks                                 =
  *
> + ***********************************************************************=
***/
> +
> +/*
> + * The CPU subsystem clocks between 0x4fc and 0x50c, including the IPMC =
used
> + * for CPU power management, are left to the firmware.
> + */
> +
> +static const struct clk_parent_data ahb_apb_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .fw_name =3D "losc" },
> +	{ .fw_name =3D "iosc" },
> +	{ .hw =3D &pll_periph0_600M_clk.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(ahb_clk, "ahb", ahb_apb_parents, 0x510,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 2,	/* mux */
> +				  CLK_IS_CRITICAL);
> +static const struct clk_hw *ahb_hws[] =3D { &ahb_clk.common.hw };
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(apb0_clk, "apb0", ahb_apb_parents, 0x5=
20,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 2,	/* mux */
> +				  0);
> +static const struct clk_hw *apb0_hws[] =3D { &apb0_clk.common.hw };
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(apb1_clk, "apb1", ahb_apb_parents, 0x5=
24,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 2,	/* mux */
> +				  0);
> +static const struct clk_hw *apb1_hws[] =3D { &apb1_clk.common.hw };
> +
> +static const struct clk_parent_data apb_uart_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .fw_name =3D "losc" },
> +	{ .fw_name =3D "iosc" },
> +	{ .hw =3D &pll_periph0_600M_clk.hw },
> +	{ .hw =3D &pll_audio_div2_clk.common.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX(apb_uart_clk, "apb-uart", apb_uart_par=
ents,
> +				  0x528,
> +				  0, 5,		/* M */
> +				  8, 2,		/* P */
> +				  24, 3,	/* mux */
> +				  0);
> +static const struct clk_hw *apb_uart_hws[] =3D { &apb_uart_clk.common.hw=
 };
> +
> +/***********************************************************************=
***
> + *                          mod clocks with gates                       =
  *
> + ***********************************************************************=
***/
> +
> +static const struct clk_hw *de_g2d_parents[] =3D {
> +	&pll_periph0_300M_clk.hw,
> +	&pll_video_1x_clk.hw,
> +};
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(de_clk, "de", de_g2d_parents, 0x600,
> +				    0, 5,	/* M */
> +				    24, 1,	/* mux */
> +				    BIT(31),	/* gate */
> +				    0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_de_clk, "bus-de", ahb_hws, 0x60c, BIT(0), =
0);
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(g2d_clk, "g2d", de_g2d_parents, 0x63=
0,
> +				    0, 5,	/* M */
> +				    24, 1,	/* mux */
> +				    BIT(31),	/* gate */
> +				    0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_g2d_clk, "bus-g2d", ahb_hws, 0x63c, BIT(0)=
, 0);
> +
> +static const struct clk_parent_data ce_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_400M_clk.hw },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +};
> +
> +static SUNXI_CCU_M_DATA_WITH_MUX_GATE(ce_clk, "ce", ce_parents, 0x680,
> +				      0, 4,	/* M */
> +				      24, 3,	/* mux */
> +				      BIT(31),	/* gate */
> +				      0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_ce_clk, "bus-ce", ahb_hws, 0x68c, BIT(0), =
0);
> +static SUNXI_CCU_GATE_HWS(bus_ce_sys_clk, "bus-ce-sys", ahb_hws, 0x68c,
> +			  BIT(1), 0);
> +
> +static const struct clk_hw *ve_parents[] =3D {
> +	&pll_periph0_300M_clk.hw,
> +	&pll_periph0_400M_clk.hw,
> +	&pll_periph0_480M_clk.common.hw,
> +	&pll_periph0_600M_clk.hw,
> +	&pll_video_4x_clk.common.hw,
> +	&pll_csi_4x_clk.common.hw,
> +	&pll_audio_div3_clk.common.hw,
> +};
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(ve_clk, "ve", ve_parents, 0x690,
> +				    0, 5,	/* M */
> +				    24, 3,	/* mux */
> +				    BIT(31),	/* gate */
> +				    0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_ve_clk, "bus-ve", ahb_hws, 0x69c, BIT(0), =
0);
> +
> +static const struct clk_hw *npu_parents[] =3D {
> +	&pll_periph0_800M_clk.common.hw,
> +	&pll_periph0_600M_clk.hw,
> +	&pll_npu_4x_clk.common.hw,
> +};
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(npu_clk, "npu", npu_parents, 0x6e0,
> +				    0, 5,	/* M */
> +				    24, 2,	/* mux */
> +				    BIT(31),	/* gate */
> +				    0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_npu_clk, "bus-npu", ahb_hws, 0x6ec, BIT(0)=
, 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_sgdma_clk, "bus-sgdma", ahb_hws, 0x70c,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_ndma_clk, "bus-ndma", ahb_hws, 0x70c,
> +			  BIT(1), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_msgbox0_clk, "bus-msgbox0", ahb_hws, 0x71c,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_msgbox1_clk, "bus-msgbox1", ahb_hws, 0x71c,
> +			  BIT(1), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_spinlock_clk, "bus-spinlock", ahb_hws, 0x7=
2c,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_hstimer_clk, "bus-hstimer", ahb_hws, 0x73c,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_GATE_DATA(avs_clk, "avs", osc24M, 0x740, BIT(31), 0);
> +
> +/* The timer bus clock gate has its own register, apart from the reset. =
*/
> +static SUNXI_CCU_GATE_HWS(bus_timer_clk, "bus-timer", apb0_hws, 0x744,
> +			  BIT(31), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_dbg_clk, "bus-dbg", ahb_hws, 0x78c, BIT(0)=
, 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_pwm_clk, "bus-pwm", apb0_hws, 0x7ac, BIT(0=
), 0);
> +
> +static const struct clk_parent_data dram_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_ddr_clk.common.hw },
> +	{ .hw =3D &pll_periph0_2x_clk.common.hw },
> +	{ .hw =3D &pll_periph0_800M_clk.common.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE_FEAT(dram_clk, "dram", dram_paren=
ts,
> +					    0x800,
> +					    0, 5,	/* M */
> +					    8, 2,	/* P */
> +					    24, 3,	/* mux */
> +					    BIT(31),	/* gate */
> +					    CLK_IS_CRITICAL,
> +					    CCU_FEATURE_UPDATE_BIT);
> +
> +/* MBUS runs at a quarter of the DRAM clock. */
> +static CLK_FIXED_FACTOR_HW(mbus_clk, "mbus", &dram_clk.common.hw, 4, 1, =
0);
> +static const struct clk_hw *mbus_hws[] =3D { &mbus_clk.hw };
> +
> +static SUNXI_CCU_GATE_HWS(mbus_dma_clk, "mbus-dma", mbus_hws,
> +			  0x804, BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(mbus_ve_clk, "mbus-ve", mbus_hws,
> +			  0x804, BIT(1), 0);
> +static SUNXI_CCU_GATE_HWS(mbus_ce_clk, "mbus-ce", mbus_hws,
> +			  0x804, BIT(2), 0);
> +static SUNXI_CCU_GATE_HWS(mbus_csi_clk, "mbus-csi", mbus_hws,
> +			  0x804, BIT(8), 0);
> +static SUNXI_CCU_GATE_HWS(mbus_isp_clk, "mbus-isp", mbus_hws,
> +			  0x804, BIT(9), 0);
> +static SUNXI_CCU_GATE_HWS(mbus_g2d_clk, "mbus-g2d", mbus_hws,
> +			  0x804, BIT(10), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_dram_clk, "bus-dram", ahb_hws, 0x80c,
> +			  BIT(0), CLK_IS_CRITICAL);
> +
> +/*
> + * The MMC controllers use timing mode 1, in which the card clock is half
> + * of the module clock, so model that with a fixed post-divider.
> + */
> +static const struct clk_parent_data mmc0_mmc1_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_400M_clk.hw },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +	{ .hw =3D &pll_video_4x_clk.common.hw },
> +	{ .hw =3D &pll_ddr_clk.common.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE_POSTDIV(mmc0_clk, "mmc0",
> +					       mmc0_mmc1_parents, 0x830,
> +					       0, 4,	/* M */
> +					       8, 2,	/* P */
> +					       24, 3,	/* mux */
> +					       BIT(31),	/* gate */
> +					       2,	/* post-div */
> +					       0);
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE_POSTDIV(mmc1_clk, "mmc1",
> +					       mmc0_mmc1_parents, 0x834,
> +					       0, 4,	/* M */
> +					       8, 2,	/* P */
> +					       24, 3,	/* mux */
> +					       BIT(31),	/* gate */
> +					       2,	/* post-div */
> +					       0);
> +
> +static const struct clk_parent_data mmc2_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_600M_clk.hw },
> +	{ .hw =3D &pll_periph0_800M_clk.common.hw },
> +	{ .hw =3D &pll_video_4x_clk.common.hw },
> +	{ .hw =3D &pll_ddr_clk.common.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE_POSTDIV(mmc2_clk, "mmc2",
> +					       mmc2_parents, 0x838,
> +					       0, 4,	/* M */
> +					       8, 2,	/* P */
> +					       24, 3,	/* mux */
> +					       BIT(31),	/* gate */
> +					       2,	/* post-div */
> +					       0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_mmc0_clk, "bus-mmc0", ahb_hws, 0x84c, BIT(=
0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_mmc1_clk, "bus-mmc1", ahb_hws, 0x84c, BIT(=
1), 0);
> +static SUNXI_CCU_GATE_HWS(bus_mmc2_clk, "bus-mmc2", ahb_hws, 0x84c, BIT(=
2), 0);
> +
> +static const struct clk_parent_data psram_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_480M_clk.common.hw },
> +	{ .hw =3D &pll_periph0_400M_clk.hw },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +};
> +
> +static SUNXI_CCU_M_DATA_WITH_MUX_GATE(psram_clk, "psram", psram_parents,=
 0x850,
> +				      0, 5,	/* M */
> +				      24, 3,	/* mux */
> +				      BIT(31),	/* gate */
> +				      0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_psram_clk, "bus-psram", ahb_hws, 0x85c,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_uart0_clk, "bus-uart0", apb_uart_hws, 0x90=
c,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_uart1_clk, "bus-uart1", apb_uart_hws, 0x90=
c,
> +			  BIT(1), 0);
> +static SUNXI_CCU_GATE_HWS(bus_uart2_clk, "bus-uart2", apb_uart_hws, 0x90=
c,
> +			  BIT(2), 0);
> +static SUNXI_CCU_GATE_HWS(bus_uart3_clk, "bus-uart3", apb_uart_hws, 0x90=
c,
> +			  BIT(3), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_i2c0_clk, "bus-i2c0", apb1_hws, 0x91c,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_i2c1_clk, "bus-i2c1", apb1_hws, 0x91c,
> +			  BIT(1), 0);
> +static SUNXI_CCU_GATE_HWS(bus_i2c2_clk, "bus-i2c2", apb1_hws, 0x91c,
> +			  BIT(2), 0);
> +static SUNXI_CCU_GATE_HWS(bus_i2c3_clk, "bus-i2c3", apb1_hws, 0x91c,
> +			  BIT(3), 0);
> +
> +static const struct clk_parent_data spi_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +	{ .hw =3D &pll_periph0_200M_clk.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(spi0_clk, "spi0", spi_parents, 0x=
940,
> +				       0, 4,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(spi1_clk, "spi1", spi_parents, 0x=
944,
> +				       0, 4,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(spi2_clk, "spi2", spi_parents, 0x=
948,
> +				       0, 4,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +
> +static const struct clk_parent_data spif_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_periph0_400M_clk.hw },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(spif_clk, "spif", spif_parents, 0=
x950,
> +				       0, 4,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_spi0_clk, "bus-spi0", ahb_hws, 0x96c, BIT(=
0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_spi1_clk, "bus-spi1", ahb_hws, 0x96c, BIT(=
1), 0);
> +static SUNXI_CCU_GATE_HWS(bus_spi2_clk, "bus-spi2", ahb_hws, 0x96c, BIT(=
2), 0);
> +static SUNXI_CCU_GATE_HWS(bus_spif_clk, "bus-spif", ahb_hws, 0x96c, BIT(=
4), 0);
> +
> +static SUNXI_CCU_GATE_HWS_WITH_PREDIV(gmac_25M_clk, "gmac-25M",
> +				      pll_periph0_150M_hws,
> +				      0x970, BIT(31) | BIT(30), 6, 0);
> +static SUNXI_CCU_GATE_HWS(bus_gmac_clk, "bus-gmac", ahb_hws, 0x97c,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_gpadc_clk, "bus-gpadc", apb0_hws, 0x9ec,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_ths_clk, "bus-ths", apb0_hws, 0x9fc, BIT(0=
), 0);
> +
> +static const struct clk_hw *audio_parents[] =3D {
> +	&pll_audio_1x_clk.common.hw,
> +	&pll_audio_4x_clk.common.hw,
> +};
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(i2s0_clk, "i2s0", audio_parents, 0xa=
10,
> +				    0, 4,	/* M */
> +				    24, 1,	/* mux */
> +				    BIT(31),	/* gate */
> +				    CLK_SET_RATE_PARENT);
> +
> +static SUNXI_CCU_GATE_HWS(bus_i2s0_clk, "bus-i2s0", apb0_hws, 0xa2c,
> +			  BIT(0), 0);
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(audio_codec_dac_clk, "audio-codec-da=
c",
> +				    audio_parents, 0xa50,
> +				    0, 4,	/* M */
> +				    24, 1,	/* mux */
> +				    BIT(31),	/* gate */
> +				    CLK_SET_RATE_PARENT);
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(audio_codec_adc_clk, "audio-codec-ad=
c",
> +				    audio_parents, 0xa54,
> +				    0, 4,	/* M */
> +				    24, 1,	/* mux */
> +				    BIT(31),	/* gate */
> +				    CLK_SET_RATE_PARENT);
> +
> +static SUNXI_CCU_GATE_HWS(bus_audio_codec_clk, "bus-audio-codec", apb0_h=
ws,
> +			  0xa5c, BIT(0), 0);
> +
> +/*
> + * The first two parents provide 12 MHz, from a 48 MHz clock synchronize=
d by
> + * pll-periph0 and from the 24 MHz oscillator.
> + */
> +static const struct clk_parent_data usb_ohci_parents[] =3D {
> +	{ .hw =3D &pll_periph0_4x_clk.common.hw },
> +	{ .fw_name =3D "hosc" },
> +	{ .fw_name =3D "losc" },
> +	{ .fw_name =3D "iosc" },
> +};
> +
> +static const struct ccu_mux_fixed_prediv usb_ohci_predivs[] =3D {
> +	{ .index =3D 0, .div =3D 200 },
> +	{ .index =3D 1, .div =3D 2 },
> +};
> +
> +static struct ccu_mux usb_ohci0_clk =3D {
> +	.enable		=3D BIT(31),
> +	.mux		=3D {
> +		.shift		=3D 24,
> +		.width		=3D 2,
> +		.fixed_predivs	=3D usb_ohci_predivs,
> +		.n_predivs	=3D ARRAY_SIZE(usb_ohci_predivs),
> +	},
> +	.common		=3D {
> +		.reg		=3D 0xa70,
> +		.features	=3D CCU_FEATURE_FIXED_PREDIV,
> +		.hw.init	=3D CLK_HW_INIT_PARENTS_DATA("usb-ohci0",
> +							   usb_ohci_parents,
> +							   &ccu_mux_ops,
> +							   0),
> +	},
> +};
> +
> +static SUNXI_CCU_GATE_HWS(bus_ohci0_clk, "bus-ohci0", ahb_hws, 0xa8c,
> +			  BIT(0), 0);
> +static SUNXI_CCU_GATE_HWS(bus_ehci0_clk, "bus-ehci0", ahb_hws, 0xa8c,
> +			  BIT(4), 0);
> +static SUNXI_CCU_GATE_HWS(bus_otg_clk, "bus-otg", ahb_hws, 0xa8c, BIT(8)=
, 0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_dpss_top_clk, "bus-dpss-top", ahb_hws, 0xa=
bc,
> +			  BIT(0), 0);
> +
> +static const struct clk_hw *tcon_lcd_parents[] =3D {
> +	&pll_video_4x_clk.common.hw,
> +	&pll_periph0_2x_clk.common.hw,
> +	&pll_csi_4x_clk.common.hw,
> +};
> +
> +static SUNXI_CCU_MP_HW_WITH_MUX_GATE(tcon_lcd_clk, "tcon-lcd",
> +				     tcon_lcd_parents, 0xb60,
> +				     0, 4,	/* M */
> +				     8, 2,	/* P */
> +				     24, 3,	/* mux */
> +				     BIT(31),	/* gate */
> +				     CLK_SET_RATE_PARENT);
> +
> +static SUNXI_CCU_GATE_HWS(bus_tcon_lcd_clk, "bus-tcon-lcd", ahb_hws, 0xb=
7c,
> +			  BIT(0), 0);
> +
> +static const struct clk_hw *csi_parents[] =3D {
> +	&pll_periph0_300M_clk.hw,
> +	&pll_periph0_400M_clk.hw,
> +	&pll_video_4x_clk.common.hw,
> +	&pll_csi_4x_clk.common.hw,
> +};
> +
> +static SUNXI_CCU_M_HW_WITH_MUX_GATE(csi_clk, "csi", csi_parents, 0xc04,
> +				    0, 5,	/* M */
> +				    24, 3,	/* mux */
> +				    BIT(31),	/* gate */
> +				    0);
> +
> +static const struct clk_parent_data csi_mclk_parents[] =3D {
> +	{ .fw_name =3D "hosc" },
> +	{ .hw =3D &pll_csi_4x_clk.common.hw },
> +	{ .hw =3D &pll_video_4x_clk.common.hw },
> +	{ .hw =3D &pll_periph0_2x_clk.common.hw },
> +};
> +
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(csi_mclk0_clk, "csi-mclk0",
> +				       csi_mclk_parents, 0xc08,
> +				       0, 5,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(csi_mclk1_clk, "csi-mclk1",
> +				       csi_mclk_parents, 0xc0c,
> +				       0, 5,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(csi_mclk2_clk, "csi-mclk2",
> +				       csi_mclk_parents, 0xc10,
> +				       0, 5,	/* M */
> +				       8, 2,	/* P */
> +				       24, 3,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +
> +static SUNXI_CCU_GATE_HWS(bus_csi_clk, "bus-csi", ahb_hws, 0xc2c, BIT(0)=
, 0);
> +
> +/* The E907 clocks between 0xd00 and 0xd0c are left to the firmware. */
> +
> +static SUNXI_CCU_GATE_DATA(fanout_24M_clk, "fanout-24M", osc24M,
> +			   0xf30, BIT(0), 0);
> +static SUNXI_CCU_GATE_DATA_WITH_PREDIV(fanout_12M_clk, "fanout-12M", osc=
24M,
> +				       0xf30, BIT(1), 2, 0);
> +
> +static SUNXI_CCU_GATE_HWS_WITH_PREDIV(fanout_16M_clk, "fanout-16M",
> +				      pll_periph0_160M_hws,
> +				      0xf30, BIT(2), 10, 0);
> +static SUNXI_CCU_GATE_HWS_WITH_PREDIV(fanout_25M_clk, "fanout-25M",
> +				      pll_periph0_150M_hws,
> +				      0xf30, BIT(3), 6, 0);
> +
> +static const struct clk_parent_data fanout_27M_parents[] =3D {
> +	{ .hw =3D &pll_video_1x_clk.hw },
> +	{ .hw =3D &pll_csi_1x_clk.hw },
> +	{ .hw =3D &pll_periph0_300M_clk.hw },
> +};
> +
> +/* Unlike in the A523, the second divider is a power of two. */
> +static SUNXI_CCU_MP_DATA_WITH_MUX_GATE(fanout_27M_clk, "fanout-27M",
> +				       fanout_27M_parents, 0xf34,
> +				       0, 5,	/* M */
> +				       8, 2,	/* P */
> +				       24, 2,	/* mux */
> +				       BIT(31),	/* gate */
> +				       0);
> +
> +static const struct clk_parent_data fanout_pclk_parents[] =3D {
> +	{ .hw =3D &apb0_clk.common.hw }
> +};
> +
> +static SUNXI_CCU_DUALDIV_MUX_GATE(fanout_pclk_clk, "fanout-pclk",
> +				  fanout_pclk_parents, 0xf38,
> +				  0, 5,		/* div0 */
> +				  5, 5,		/* div1 */
> +				  0, 0,		/* mux */
> +				  BIT(31),	/* gate */
> +				  0);
> +
> +static const struct clk_parent_data fanout_parents[] =3D {
> +	{ .fw_name =3D "losc" },
> +	{ .hw =3D &fanout_12M_clk.common.hw, },
> +	{ .hw =3D &fanout_16M_clk.common.hw, },
> +	{ .hw =3D &fanout_24M_clk.common.hw, },
> +	{ .hw =3D &fanout_25M_clk.common.hw, },
> +	{ .hw =3D &fanout_27M_clk.common.hw, },
> +	{ .hw =3D &fanout_pclk_clk.common.hw, },
> +};
> +
> +static SUNXI_CCU_MUX_DATA_WITH_GATE(fanout0_clk, "fanout0", fanout_paren=
ts,
> +				    0xf3c,
> +				    0, 3,	/* mux */
> +				    BIT(21),	/* gate */
> +				    0);
> +static SUNXI_CCU_MUX_DATA_WITH_GATE(fanout1_clk, "fanout1", fanout_paren=
ts,
> +				    0xf3c,
> +				    3, 3,	/* mux */
> +				    BIT(22),	/* gate */
> +				    0);
> +static SUNXI_CCU_MUX_DATA_WITH_GATE(fanout2_clk, "fanout2", fanout_paren=
ts,
> +				    0xf3c,
> +				    6, 3,	/* mux */
> +				    BIT(23),	/* gate */
> +				    0);
> +
> +static struct ccu_common *sun252i_v861_ccu_clks[] =3D {
> +	&pll_ddr_clk.common,
> +	&pll_periph0_4x_clk.common,
> +	&pll_periph0_2x_clk.common,
> +	&pll_periph0_800M_clk.common,
> +	&pll_periph0_480M_clk.common,
> +	&pll_video_8x_clk.common,
> +	&pll_video_4x_clk.common,
> +	&pll_csi_8x_clk.common,
> +	&pll_csi_4x_clk.common,
> +	&pll_audio_clk.common,
> +	&pll_audio_div2_clk.common,
> +	&pll_audio_div3_clk.common,
> +	&pll_audio_div5_clk.common,
> +	&pll_audio_4x_clk.common,
> +	&pll_audio_1x_clk.common,
> +	&pll_npu_8x_clk.common,
> +	&pll_npu_4x_clk.common,
> +	&ahb_clk.common,
> +	&apb0_clk.common,
> +	&apb1_clk.common,
> +	&apb_uart_clk.common,
> +	&de_clk.common,
> +	&bus_de_clk.common,
> +	&g2d_clk.common,
> +	&bus_g2d_clk.common,
> +	&ce_clk.common,
> +	&bus_ce_clk.common,
> +	&bus_ce_sys_clk.common,
> +	&ve_clk.common,
> +	&bus_ve_clk.common,
> +	&npu_clk.common,
> +	&bus_npu_clk.common,
> +	&bus_sgdma_clk.common,
> +	&bus_ndma_clk.common,
> +	&bus_msgbox0_clk.common,
> +	&bus_msgbox1_clk.common,
> +	&bus_spinlock_clk.common,
> +	&bus_hstimer_clk.common,
> +	&avs_clk.common,
> +	&bus_timer_clk.common,
> +	&bus_dbg_clk.common,
> +	&bus_pwm_clk.common,
> +	&dram_clk.common,
> +	&mbus_dma_clk.common,
> +	&mbus_ve_clk.common,
> +	&mbus_ce_clk.common,
> +	&mbus_csi_clk.common,
> +	&mbus_isp_clk.common,
> +	&mbus_g2d_clk.common,
> +	&bus_dram_clk.common,
> +	&mmc0_clk.common,
> +	&mmc1_clk.common,
> +	&mmc2_clk.common,
> +	&bus_mmc0_clk.common,
> +	&bus_mmc1_clk.common,
> +	&bus_mmc2_clk.common,
> +	&psram_clk.common,
> +	&bus_psram_clk.common,
> +	&bus_uart0_clk.common,
> +	&bus_uart1_clk.common,
> +	&bus_uart2_clk.common,
> +	&bus_uart3_clk.common,
> +	&bus_i2c0_clk.common,
> +	&bus_i2c1_clk.common,
> +	&bus_i2c2_clk.common,
> +	&bus_i2c3_clk.common,
> +	&spi0_clk.common,
> +	&spi1_clk.common,
> +	&spi2_clk.common,
> +	&spif_clk.common,
> +	&bus_spi0_clk.common,
> +	&bus_spi1_clk.common,
> +	&bus_spi2_clk.common,
> +	&bus_spif_clk.common,
> +	&gmac_25M_clk.common,
> +	&bus_gmac_clk.common,
> +	&bus_gpadc_clk.common,
> +	&bus_ths_clk.common,
> +	&i2s0_clk.common,
> +	&bus_i2s0_clk.common,
> +	&audio_codec_dac_clk.common,
> +	&audio_codec_adc_clk.common,
> +	&bus_audio_codec_clk.common,
> +	&usb_ohci0_clk.common,
> +	&bus_ohci0_clk.common,
> +	&bus_ehci0_clk.common,
> +	&bus_otg_clk.common,
> +	&bus_dpss_top_clk.common,
> +	&tcon_lcd_clk.common,
> +	&bus_tcon_lcd_clk.common,
> +	&csi_clk.common,
> +	&csi_mclk0_clk.common,
> +	&csi_mclk1_clk.common,
> +	&csi_mclk2_clk.common,
> +	&bus_csi_clk.common,
> +	&fanout_24M_clk.common,
> +	&fanout_12M_clk.common,
> +	&fanout_16M_clk.common,
> +	&fanout_25M_clk.common,
> +	&fanout_27M_clk.common,
> +	&fanout_pclk_clk.common,
> +	&fanout0_clk.common,
> +	&fanout1_clk.common,
> +	&fanout2_clk.common,
> +};
> +
> +static struct clk_hw_onecell_data sun252i_v861_hw_clks =3D {
> +	.num	=3D CLK_FANOUT2 + 1,
> +	.hws	=3D {
> +		[CLK_PLL_DDR]		=3D &pll_ddr_clk.common.hw,
> +		[CLK_PLL_PERIPH0_4X]	=3D &pll_periph0_4x_clk.common.hw,
> +		[CLK_PLL_PERIPH0_2X]	=3D &pll_periph0_2x_clk.common.hw,
> +		[CLK_PLL_PERIPH0_800M]	=3D &pll_periph0_800M_clk.common.hw,
> +		[CLK_PLL_PERIPH0_480M]	=3D &pll_periph0_480M_clk.common.hw,
> +		[CLK_PLL_PERIPH0_600M]	=3D &pll_periph0_600M_clk.hw,
> +		[CLK_PLL_PERIPH0_400M]	=3D &pll_periph0_400M_clk.hw,
> +		[CLK_PLL_PERIPH0_300M]	=3D &pll_periph0_300M_clk.hw,
> +		[CLK_PLL_PERIPH0_200M]	=3D &pll_periph0_200M_clk.hw,
> +		[CLK_PLL_PERIPH0_160M]	=3D &pll_periph0_160M_clk.hw,
> +		[CLK_PLL_PERIPH0_150M]	=3D &pll_periph0_150M_clk.hw,
> +		[CLK_PLL_VIDEO_8X]	=3D &pll_video_8x_clk.common.hw,
> +		[CLK_PLL_VIDEO_4X]	=3D &pll_video_4x_clk.common.hw,
> +		[CLK_PLL_VIDEO_2X]	=3D &pll_video_2x_clk.hw,
> +		[CLK_PLL_VIDEO_1X]	=3D &pll_video_1x_clk.hw,
> +		[CLK_PLL_CSI_8X]	=3D &pll_csi_8x_clk.common.hw,
> +		[CLK_PLL_CSI_4X]	=3D &pll_csi_4x_clk.common.hw,
> +		[CLK_PLL_CSI_2X]	=3D &pll_csi_2x_clk.hw,
> +		[CLK_PLL_CSI_1X]	=3D &pll_csi_1x_clk.hw,
> +		[CLK_PLL_AUDIO]		=3D &pll_audio_clk.common.hw,
> +		[CLK_PLL_AUDIO_DIV2]	=3D &pll_audio_div2_clk.common.hw,
> +		[CLK_PLL_AUDIO_DIV3]	=3D &pll_audio_div3_clk.common.hw,
> +		[CLK_PLL_AUDIO_DIV5]	=3D &pll_audio_div5_clk.common.hw,
> +		[CLK_PLL_AUDIO_4X]	=3D &pll_audio_4x_clk.common.hw,
> +		[CLK_PLL_AUDIO_1X]	=3D &pll_audio_1x_clk.common.hw,
> +		[CLK_PLL_NPU_8X]	=3D &pll_npu_8x_clk.common.hw,
> +		[CLK_PLL_NPU_4X]	=3D &pll_npu_4x_clk.common.hw,
> +		[CLK_PLL_NPU_2X]	=3D &pll_npu_2x_clk.hw,
> +		[CLK_PLL_NPU_1X]	=3D &pll_npu_1x_clk.hw,
> +		[CLK_AHB]		=3D &ahb_clk.common.hw,
> +		[CLK_APB0]		=3D &apb0_clk.common.hw,
> +		[CLK_APB1]		=3D &apb1_clk.common.hw,
> +		[CLK_APB_UART]		=3D &apb_uart_clk.common.hw,
> +		[CLK_DE]		=3D &de_clk.common.hw,
> +		[CLK_BUS_DE]		=3D &bus_de_clk.common.hw,
> +		[CLK_G2D]		=3D &g2d_clk.common.hw,
> +		[CLK_BUS_G2D]		=3D &bus_g2d_clk.common.hw,
> +		[CLK_CE]		=3D &ce_clk.common.hw,
> +		[CLK_BUS_CE]		=3D &bus_ce_clk.common.hw,
> +		[CLK_BUS_CE_SYS]	=3D &bus_ce_sys_clk.common.hw,
> +		[CLK_VE]		=3D &ve_clk.common.hw,
> +		[CLK_BUS_VE]		=3D &bus_ve_clk.common.hw,
> +		[CLK_NPU]		=3D &npu_clk.common.hw,
> +		[CLK_BUS_NPU]		=3D &bus_npu_clk.common.hw,
> +		[CLK_BUS_SGDMA]		=3D &bus_sgdma_clk.common.hw,
> +		[CLK_BUS_NDMA]		=3D &bus_ndma_clk.common.hw,
> +		[CLK_BUS_MSGBOX0]	=3D &bus_msgbox0_clk.common.hw,
> +		[CLK_BUS_MSGBOX1]	=3D &bus_msgbox1_clk.common.hw,
> +		[CLK_BUS_SPINLOCK]	=3D &bus_spinlock_clk.common.hw,
> +		[CLK_BUS_HSTIMER]	=3D &bus_hstimer_clk.common.hw,
> +		[CLK_AVS]		=3D &avs_clk.common.hw,
> +		[CLK_BUS_TIMER]		=3D &bus_timer_clk.common.hw,
> +		[CLK_BUS_DBG]		=3D &bus_dbg_clk.common.hw,
> +		[CLK_BUS_PWM]		=3D &bus_pwm_clk.common.hw,
> +		[CLK_DRAM]		=3D &dram_clk.common.hw,
> +		[CLK_MBUS]		=3D &mbus_clk.hw,
> +		[CLK_MBUS_DMA]		=3D &mbus_dma_clk.common.hw,
> +		[CLK_MBUS_VE]		=3D &mbus_ve_clk.common.hw,
> +		[CLK_MBUS_CE]		=3D &mbus_ce_clk.common.hw,
> +		[CLK_MBUS_CSI]		=3D &mbus_csi_clk.common.hw,
> +		[CLK_MBUS_ISP]		=3D &mbus_isp_clk.common.hw,
> +		[CLK_MBUS_G2D]		=3D &mbus_g2d_clk.common.hw,
> +		[CLK_BUS_DRAM]		=3D &bus_dram_clk.common.hw,
> +		[CLK_MMC0]		=3D &mmc0_clk.common.hw,
> +		[CLK_MMC1]		=3D &mmc1_clk.common.hw,
> +		[CLK_MMC2]		=3D &mmc2_clk.common.hw,
> +		[CLK_BUS_MMC0]		=3D &bus_mmc0_clk.common.hw,
> +		[CLK_BUS_MMC1]		=3D &bus_mmc1_clk.common.hw,
> +		[CLK_BUS_MMC2]		=3D &bus_mmc2_clk.common.hw,
> +		[CLK_PSRAM]		=3D &psram_clk.common.hw,
> +		[CLK_BUS_PSRAM]		=3D &bus_psram_clk.common.hw,
> +		[CLK_BUS_UART0]		=3D &bus_uart0_clk.common.hw,
> +		[CLK_BUS_UART1]		=3D &bus_uart1_clk.common.hw,
> +		[CLK_BUS_UART2]		=3D &bus_uart2_clk.common.hw,
> +		[CLK_BUS_UART3]		=3D &bus_uart3_clk.common.hw,
> +		[CLK_BUS_I2C0]		=3D &bus_i2c0_clk.common.hw,
> +		[CLK_BUS_I2C1]		=3D &bus_i2c1_clk.common.hw,
> +		[CLK_BUS_I2C2]		=3D &bus_i2c2_clk.common.hw,
> +		[CLK_BUS_I2C3]		=3D &bus_i2c3_clk.common.hw,
> +		[CLK_SPI0]		=3D &spi0_clk.common.hw,
> +		[CLK_SPI1]		=3D &spi1_clk.common.hw,
> +		[CLK_SPI2]		=3D &spi2_clk.common.hw,
> +		[CLK_SPIF]		=3D &spif_clk.common.hw,
> +		[CLK_BUS_SPI0]		=3D &bus_spi0_clk.common.hw,
> +		[CLK_BUS_SPI1]		=3D &bus_spi1_clk.common.hw,
> +		[CLK_BUS_SPI2]		=3D &bus_spi2_clk.common.hw,
> +		[CLK_BUS_SPIF]		=3D &bus_spif_clk.common.hw,
> +		[CLK_GMAC_25M]		=3D &gmac_25M_clk.common.hw,
> +		[CLK_BUS_GMAC]		=3D &bus_gmac_clk.common.hw,
> +		[CLK_BUS_GPADC]		=3D &bus_gpadc_clk.common.hw,
> +		[CLK_BUS_THS]		=3D &bus_ths_clk.common.hw,
> +		[CLK_I2S0]		=3D &i2s0_clk.common.hw,
> +		[CLK_BUS_I2S0]		=3D &bus_i2s0_clk.common.hw,
> +		[CLK_AUDIO_CODEC_DAC]	=3D &audio_codec_dac_clk.common.hw,
> +		[CLK_AUDIO_CODEC_ADC]	=3D &audio_codec_adc_clk.common.hw,
> +		[CLK_BUS_AUDIO_CODEC]	=3D &bus_audio_codec_clk.common.hw,
> +		[CLK_USB_OHCI0]		=3D &usb_ohci0_clk.common.hw,
> +		[CLK_BUS_OHCI0]		=3D &bus_ohci0_clk.common.hw,
> +		[CLK_BUS_EHCI0]		=3D &bus_ehci0_clk.common.hw,
> +		[CLK_BUS_OTG]		=3D &bus_otg_clk.common.hw,
> +		[CLK_BUS_DPSS_TOP]	=3D &bus_dpss_top_clk.common.hw,
> +		[CLK_TCON_LCD]		=3D &tcon_lcd_clk.common.hw,
> +		[CLK_BUS_TCON_LCD]	=3D &bus_tcon_lcd_clk.common.hw,
> +		[CLK_CSI]		=3D &csi_clk.common.hw,
> +		[CLK_CSI_MCLK0]		=3D &csi_mclk0_clk.common.hw,
> +		[CLK_CSI_MCLK1]		=3D &csi_mclk1_clk.common.hw,
> +		[CLK_CSI_MCLK2]		=3D &csi_mclk2_clk.common.hw,
> +		[CLK_BUS_CSI]		=3D &bus_csi_clk.common.hw,
> +		[CLK_FANOUT_24M]	=3D &fanout_24M_clk.common.hw,
> +		[CLK_FANOUT_12M]	=3D &fanout_12M_clk.common.hw,
> +		[CLK_FANOUT_16M]	=3D &fanout_16M_clk.common.hw,
> +		[CLK_FANOUT_25M]	=3D &fanout_25M_clk.common.hw,
> +		[CLK_FANOUT_27M]	=3D &fanout_27M_clk.common.hw,
> +		[CLK_FANOUT_PCLK]	=3D &fanout_pclk_clk.common.hw,
> +		[CLK_FANOUT0]		=3D &fanout0_clk.common.hw,
> +		[CLK_FANOUT1]		=3D &fanout1_clk.common.hw,
> +		[CLK_FANOUT2]		=3D &fanout2_clk.common.hw,
> +	},
> +};
> +
> +static const struct ccu_reset_map sun252i_v861_ccu_resets[] =3D {
> +	[RST_MBUS]		=3D { 0x540, BIT(30) },
> +	[RST_BUS_DE]		=3D { 0x60c, BIT(16) },
> +	[RST_BUS_G2D]		=3D { 0x63c, BIT(16) },
> +	[RST_BUS_CE]		=3D { 0x68c, BIT(16) },
> +	[RST_BUS_CE_SYS]	=3D { 0x68c, BIT(17) },
> +	[RST_BUS_VE]		=3D { 0x69c, BIT(16) },
> +	[RST_BUS_NPU]		=3D { 0x6ec, BIT(16) },
> +	[RST_BUS_SGDMA]		=3D { 0x70c, BIT(16) },
> +	[RST_BUS_NDMA]		=3D { 0x70c, BIT(17) },
> +	[RST_BUS_MSGBOX0]	=3D { 0x71c, BIT(16) },
> +	[RST_BUS_MSGBOX1]	=3D { 0x71c, BIT(17) },
> +	[RST_BUS_SPINLOCK]	=3D { 0x72c, BIT(16) },
> +	[RST_BUS_HSTIMER]	=3D { 0x73c, BIT(16) },
> +	[RST_BUS_TIMER]		=3D { 0x74c, BIT(16) },
> +	[RST_BUS_DBG]		=3D { 0x78c, BIT(16) },
> +	[RST_BUS_PWM]		=3D { 0x7ac, BIT(16) },
> +	[RST_BUS_DRAM]		=3D { 0x80c, BIT(16) },
> +	[RST_BUS_MMC0]		=3D { 0x84c, BIT(16) },
> +	[RST_BUS_MMC1]		=3D { 0x84c, BIT(17) },
> +	[RST_BUS_MMC2]		=3D { 0x84c, BIT(18) },
> +	[RST_BUS_PSRAM]		=3D { 0x85c, BIT(16) },
> +	[RST_BUS_UART0]		=3D { 0x90c, BIT(16) },
> +	[RST_BUS_UART1]		=3D { 0x90c, BIT(17) },
> +	[RST_BUS_UART2]		=3D { 0x90c, BIT(18) },
> +	[RST_BUS_UART3]		=3D { 0x90c, BIT(19) },
> +	[RST_BUS_I2C0]		=3D { 0x91c, BIT(16) },
> +	[RST_BUS_I2C1]		=3D { 0x91c, BIT(17) },
> +	[RST_BUS_I2C2]		=3D { 0x91c, BIT(18) },
> +	[RST_BUS_I2C3]		=3D { 0x91c, BIT(19) },
> +	[RST_BUS_SPI0]		=3D { 0x96c, BIT(16) },
> +	[RST_BUS_SPI1]		=3D { 0x96c, BIT(17) },
> +	[RST_BUS_SPI2]		=3D { 0x96c, BIT(18) },
> +	[RST_BUS_SPIF]		=3D { 0x96c, BIT(20) },
> +	[RST_BUS_GMAC]		=3D { 0x97c, BIT(16) },
> +	[RST_BUS_GPADC]		=3D { 0x9ec, BIT(16) },
> +	[RST_BUS_THS]		=3D { 0x9fc, BIT(16) },
> +	[RST_BUS_I2S0]		=3D { 0xa2c, BIT(16) },
> +	[RST_BUS_AUDIO_CODEC]	=3D { 0xa5c, BIT(16) },
> +	[RST_USB_PHY0]		=3D { 0xa70, BIT(30) },
> +	[RST_BUS_OHCI0]		=3D { 0xa8c, BIT(16) },
> +	[RST_BUS_EHCI0]		=3D { 0xa8c, BIT(20) },
> +	[RST_BUS_OTG]		=3D { 0xa8c, BIT(24) },
> +	[RST_BUS_DPSS_TOP]	=3D { 0xabc, BIT(16) },
> +	[RST_BUS_TCON_LCD]	=3D { 0xb7c, BIT(16) },
> +	[RST_BUS_CSI]		=3D { 0xc2c, BIT(16) },
> +};
> +
> +static const struct sunxi_ccu_desc sun252i_v861_ccu_desc =3D {
> +	.ccu_clks	=3D sun252i_v861_ccu_clks,
> +	.num_ccu_clks	=3D ARRAY_SIZE(sun252i_v861_ccu_clks),
> +
> +	.hw_clks	=3D &sun252i_v861_hw_clks,
> +
> +	.resets		=3D sun252i_v861_ccu_resets,
> +	.num_resets	=3D ARRAY_SIZE(sun252i_v861_ccu_resets),
> +};
> +
> +static const u32 pll_regs[] =3D {
> +	SUN252I_V861_PLL_DDR_REG,
> +	SUN252I_V861_PLL_PERIPH0_REG,
> +	SUN252I_V861_PLL_VIDEO_REG,
> +	SUN252I_V861_PLL_CSI_REG,
> +	SUN252I_V861_PLL_AUDIO_REG,
> +	SUN252I_V861_PLL_NPU_REG,
> +};
> +
> +static int sun252i_v861_ccu_probe(struct platform_device *pdev)
> +{
> +	void __iomem *reg;
> +	u32 val;
> +	int i;
> +
> +	reg =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(reg))
> +		return PTR_ERR(reg);
> +
> +	/*
> +	 * The PLL clock code does not model all bits, for instance it does
> +	 * not support a separate enable and gate bit. We present the
> +	 * gate bit(27) as the enable bit, but then have to set the
> +	 * PLL Enable, LDO Enable, and Lock Enable bits on all PLLs here.
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(pll_regs); i++) {
> +		val =3D readl(reg + pll_regs[i]);
> +		val |=3D BIT(31) | BIT(30) | BIT(29);
> +		writel(val, reg + pll_regs[i]);
> +	}
> +
> +	/* Derive the 4x and 1x audio clocks from the integer PLL outputs. */
> +	val =3D readl(reg + SUN252I_V861_PLL_AUDIO_PRE_DIV_REG);
> +	val &=3D ~(BIT(28) | BIT(24));
> +	writel(val, reg + SUN252I_V861_PLL_AUDIO_PRE_DIV_REG);
> +
> +	return devm_sunxi_ccu_probe(&pdev->dev, reg, &sun252i_v861_ccu_desc);
> +}
> +
> +static const struct of_device_id sun252i_v861_ccu_ids[] =3D {
> +	{ .compatible =3D "allwinner,sun252i-v861-ccu" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, sun252i_v861_ccu_ids);
> +
> +static struct platform_driver sun252i_v861_ccu_driver =3D {
> +	.probe	=3D sun252i_v861_ccu_probe,
> +	.driver	=3D {
> +		.name			=3D "sun252i-v861-ccu",
> +		.suppress_bind_attrs	=3D true,
> +		.of_match_table		=3D sun252i_v861_ccu_ids,
> +	},
> +};
> +module_platform_driver(sun252i_v861_ccu_driver);
> +
> +MODULE_IMPORT_NS("SUNXI_CCU");
> +MODULE_DESCRIPTION("Support for the Allwinner V861 CCU");
> +MODULE_LICENSE("GPL");
>=20
>=20




