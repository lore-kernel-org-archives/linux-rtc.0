Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666446;
	b=JoBnbccTb2zEliMbu1dObNNdjOPTPCRx48x/q9ZRUIln4oCl7DPG7vrE73Y9AKKnspcH
	 L3csFJG+mFvTp6TX2t9Q5U+pK4Y4i861vWpslM1VkGvQkpjej2UTza2uwz9k3HX7AzUCe
	 m+1uVmH8rbfmnQ1hjSk6GIAhhFVfzQqnYd41RkpW4JtM4kRWwaAUybhqU/tWf8y1Vlk1j
	 ozF7BaxUil0SLY4/T71rvZguoIYqWFNCd3ngtDdaJuln76ZRYpG29FdIrXP6BblOUTXQ3
	 kimopQ8pMna3XuUjaeZFlGlgEzkbJwj9Yh4bQett3BdaBYC6cyxb1XWdRl/qygfk7JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DDIKovKg0u8uS1rb/wGpv+fIln+mpz9ImzhS451Tlf8=;
	b=Y7fTysLBXFJEfRFN0M6hEZOkIAeCRLqVFQzVu+WPj3XZCb5xWg0A5sBSze3dIWM3Mv1m
	 /6s6azLm+89wdwGyk8D7IKFO3lfIeWyqmG2eC23gnzlPWrS6dCdlGnnNm0hQ1fp2yLwjO
	 A+412nkoF/UFZYyhAG+AqSl6R6i4lH3u/ttz9nPXjGamVEYZaAVYlKzwPMDdNrn0ctSex
	 ldeaFvha/09wrmVCcVvTykzUX96euWkCtsSfVFp8PokBLJ4BuVOocttypChmxdXxKvvKs
	 4lOMdce7px9jY9+fyYWQa+20EPPbUegRikKSMNMOOzdWZsB5dFAe6nfutXzlVKkSmaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YL77mkGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0638E606A334;
	Mon,  7 Dec 2026 18:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YL77mkGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51ABF1F00A07;
	Mon,  7 Dec 2026 18:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666445;
	bh=DDIKovKg0u8uS1rb/wGpv+fIln+mpz9ImzhS451Tlf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YL77mkGPGrEUKuvojZxKsNRCS5IWImSWGHBsC29ZH1RsRquInkA82/bUxI0RQGGrH
	 6LJLWcNUfLHywGYG3O4LZEhYNWB2o/G3mUBsw7gz7tGeh+DauqPlKdmgCadI3O4jxS
	 1G7xlkSIvjH5UoxHWFrEUx8+adTsY3VxDWOzHpxYDcwp6mAQAz8V5T3wczYfTFQIaU
	 rltvB/jGO+x/lPduH+mAymMh0JfZkM+irTwEnLcznUDsChOjn0N7uHonT56sWaCW5x
	 kWoo7Qae2E1GCOvOLJkro9K0G8AYFhGSBA/Uo0HUlJsARoyVm6lY/yMGs7qsDLaLol
	 WLDcdTz0yg50A==
Message-ID: <sashiko-outbox-254680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/17] clk: sunxi-ng: add support for the Allwinner
 V861 CCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208-v861-v2-9-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-9-5f227d05c20a@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:00:44 +0000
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
- [High] clk: sunxi-ng: tcon_lcd_clk can reparent to and alter
  pll_periph0_2x_clk
--

commit a51be6270ee1f8257e34fbca16a9383ea27a1c22
Author: Han Gao <gaohan@iscas.ac.cn>

clk: sunxi-ng: add support for the Allwinner V861 CCU

This patch adds the main CCU clock and reset driver for the Allwinner V861
SoC, leaving the CPU PLL, CPU subsystem clocks, and E907 clocks to the
firmware.

> diff --git a/drivers/clk/sunxi-ng/ccu-sun252i-v861.c b/drivers/clk/sunxi-=
ng/ccu-sun252i-v861.c
> new file mode 100644
> index 0000000000000..af84c49fbaf16
> --- /dev/null
> +++ b/drivers/clk/sunxi-ng/ccu-sun252i-v861.c
> @@ -0,0 +1,1117 @@

[ ... ]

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

[Severity: High]
Can clk_set_rate() on tcon_lcd_clk reparent it to pll_periph0_2x_clk and
reprogram register 0x020?

tcon_lcd_clk sets CLK_SET_RATE_PARENT without CLK_SET_RATE_NO_REPARENT,
while pll_periph0_2x_clk is declared with SUNXI_CCU_M_HWS as a writable
3-bit divider (2400 MHz down to 300 MHz).  Neither pll_video_4x_clk nor
pll_csi_4x_clk propagates rate changes up to its parent PLL.

When a display driver sets a pixel clock on tcon_lcd_clk,
ccu_mp_determine_rate() -> ccu_mp_find_best_with_parent_adj() evaluates
pll_periph0_2x_clk with modified parent rates and clk_calc_new_rates()
propagates the chosen divider back to register 0x020.

That silently underclocks or overclocks ahb_clk, dram_clk, apb_uart_clk,
and the other peripherals derived from pll_periph0_2x_clk, risking an SoC
hang or broken peripheral timing.  Making pll_periph0_2x_clk read-only or
preventing tcon_lcd_clk from reparenting onto it would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v861-v2-0-=
5f227d05c20a@iscas.ac.cn?part=3D9
