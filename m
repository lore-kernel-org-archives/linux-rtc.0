Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669043;
	b=DBpIQxL/N2RziybayAwG0lo3KhN7XFRB1gEPl6FEYpyzxqpF4mYSubvBHiUxVR3YptvI
	 D2nZPnD56rzGZx64YJthk4SX16ln93j1zzHRAyr/5i+zH6muBckAZjOTQwljnWPxllIx6
	 b3xiGjmSNaZfGzPYPntjJrIVrlfWmxdKAoS3DY30BHc6OqPtAuXaZs9wuIGQ6FQuUIMwt
	 pY4qLyPdlM4NGJtRY/ZWJuhmo6uKcyuKhJvS3fFODCTGngi6edEq/FHRQnpx5IgKOHZRF
	 LLIiiRgvk+ucUxFUEnGnewmYJNJRTF9Mhlxw+CLHESKnzz1oOXekwCIGiA/h5kJQdtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=O94RmvE5qteLGiTRa57QgrU7niDxr/pttDjOtTb6Ok8=;
	b=LsDLMerX+iNlmJesZ2r6Nzr22Qz53UzA7n2x6YJ9v/U7/7FYq5nOtxby5vpNaS9Wgd79
	 v4WS09mbt3FylDotdTzJtcCjEaokJguX2bvonsJ8fdfdXL9Ezyoq/V0tcg+a48i2QLfef
	 fJL8v8vSsMkY++Epg5NpkP83OU8Msx2G+BvK4jBXTs9hqpb9hCHlne+YK6oy8qft5Nubn
	 P+3Ac0KGW2SSwVAMeBiiTHu63tzHrsiyXkh7gliqzK8GhvDcrAgqicHtGcKuC+/XnIYlf
	 cVZWX6oaG9ojdby9ZAI6raEeacs5yehhGroGucje9Xi/B2JdT0NQtWteRapsFFLumQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUibchSt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6DD606A31D;
	Mon,  7 Dec 2026 18:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUibchSt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04781F00936;
	Mon,  7 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669043;
	bh=O94RmvE5qteLGiTRa57QgrU7niDxr/pttDjOtTb6Ok8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CUibchStvff6j0/F79OXNN1Fu7f12del45Ykrw2kyCGUoCESTz+f/bIeVTbRocZxs
	 4+e+KMCyswkZi0rguxI3DmOYoMMc4Jf4uBehKyC6ohvjzpUdiVswpVcihyxI7FOkF2
	 usCntY2rfWuLO4dXmt6PpuNJQIt1cNPVCJF/qvvFKqVWN3N4nE+5HwxuR58v7GJdcB
	 8KfE30aq6cXqAEmhXiiJRD4LlQ/Dq5crm8+Kxy4gkN/zkkj7PufIPUW1pMu+SxAWKD
	 ymsMNjHG+QA17rYNlNT+oZVAhBLDTKIa6kBuIxmnh4rAF2RTBNaKKchp4aPRIGhm0Q
	 bzOKGTwjl2ayw==
Message-ID: <sashiko-outbox-254769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/17] riscv: dts: allwinner: add the Allwinner V861
 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-14-5f227d05c20a@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:44:02 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] riscv: dts: deprecated non-generic node name osc24M-clk for
  fixed-clock
- [Low] riscv: dts: unused dt-bindings/reset/sun252i-v861-r-ccu.h header
  include
--

commit 77493f1d353727dc412298aef387ad740383862f
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: allwinner: add the Allwinner V861 SoC

This commit adds the devicetree include file for the Allwinner V861 SoC,
describing its two C907 CPUs, interrupt controllers, timers, clocks, RTC,
pin controllers, and UART0.

> diff --git a/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi b/arch/riscv=
/boot/dts/allwinner/sun252i-v861.dtsi
> new file mode 100644
> index 0000000000000..673ce77c62ad3
> --- /dev/null
> +++ b/arch/riscv/boot/dts/allwinner/sun252i-v861.dtsi
> @@ -0,0 +1,295 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/* Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn> */
> +
> +#include <dt-bindings/clock/sun252i-v861-ccu.h>
> +#include <dt-bindings/clock/sun252i-v861-r-ccu.h>
> +#include <dt-bindings/clock/sun6i-rtc.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +#include <dt-bindings/reset/sun252i-v861-ccu.h>
> +#include <dt-bindings/reset/sun252i-v861-r-ccu.h>

[Severity: Low]
Is dt-bindings/reset/sun252i-v861-r-ccu.h used here?  None of its reset
macros (RST_BUS_R_PPU or RST_BUS_R_RTC) are referenced in this file, so
the include appears to be unused.

[ ... ]

> +	osc24M: osc24M-clk {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +		clock-output-names =3D "osc24M";
> +	};

[Severity: Low]
Should this node use a generic lowercase name such as clock-24m or
clock-24000000 instead of osc24M-clk?

Documentation/devicetree/bindings/clock/fixed-clock.yaml prefers
clock-<freq> (matching ^clock-([0-9]+|[a-z0-9-]+)$) and marks arbitrary
node names as deprecated.  Renaming the node preserves both the osc24M
label and clock-output-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v861-v2-0-=
5f227d05c20a@iscas.ac.cn?part=3D14
