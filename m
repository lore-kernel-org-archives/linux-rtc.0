Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659852;
	b=t0gllSJmvJZCIoplxabaBwWAn7eew7J6kMLdkyBMdTAy+XB84vD4Wlfq/mO9GOS4c321
	 89ZUMtgwls8q5RBYg7PZ4sKIQob8S2GJmkS5WFeUK6DMdqiYyyHYwORcFu7Oh7Vydic4w
	 vX/c1V5/dhZtceUTXFsfsCLekUTOWviXT0AgpW/SDAex0BqxcJtuMQ5oJG7cSKUlWD9/2
	 KnuhnNpZ4h03Zt/Iqww16rRIWpdh8OBTTE1q8o50oAEogRzF6XQmIMwckLDzwb5kMzyQf
	 9afKJzGvoSGAb85qRjHbH9RojaF8hGfNkorZYs+Cn/m5uu1kKyQZFXpaYYE0hWrToxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tAMzkHW3x619qcSE6ghe9OxhnYf9AsPfwmmVyuti68Q=;
	b=eSzWFSeSl6DD3UoaI9lfDWrkbv6CfPJZQy6oeOmk3wioSXI4/ssq54GWYSnfEZvUHaUd
	 Vyaj8m5F0m1s+rpmrJ65WOmEQR3dhyvl8p4imTIXzPZHklj3r3VU1bDcLwSPjkcJq35hG
	 c3cUaX8OIxqi26t3jwSvc5atJ831tZEAl+3u+jFPAAj3eekmSZfoIIv8TFnmG0GiZWuq2
	 JbY40e2JdZP6mHlp3VDJ3KuuBmciqU6/vycbAzOXJi4EdeG5bQx+qpYHaKjVk6mLJz6I6
	 D2dEiacDggDlfMbF/D31U2DEtOahDO0mR4UxEbiAKNBLZIjkQYKHNdBi3CWmEfAmX4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2VPoeLG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F6760A3824;
	Mon,  7 Dec 2026 16:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2VPoeLG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659852;
	b=s6IT14EUa6LIYL6dwQn3KHvTsXw/wqqYoxFEH8bHgN8vXPbtUNFlxNeR6y1OMh0ZOd/B
	 WO7tESU/q5QUBZuFWjoOjFDLF5sGptCZlUbD5PU58GEvATY/OekoxgKJkvP+2kEzduyQK
	 2IIFzz2wopviW7sQTnHImBYIGcB/q26S0hOXg+nya9P1T9AaKOJgSFhXp8aHtTq+u9WEh
	 /5HMXJ4f7qsa9AcybhAa0DviORf0v28dULgC8sZbo3nz4gFGLweNRlLWdLGJn4fgo9CjQ
	 fnuwAIsEpaBZA3HfOwWNJ1RK2Rrz5Aecd2FzyMocULp8RS9CcEIp/VPL8apL1OOrT5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tAMzkHW3x619qcSE6ghe9OxhnYf9AsPfwmmVyuti68Q=;
	b=GWm/FY1WpH5tGXQoGfk6Q18wASUo+pbhbXuO6RKfW7CIfp3qHwyW3ky4+i19mUM816Ga
	 krM+HBgm19+lzq7GNVbO+scXd9Lzti/hOY77eIAYW7s5rZj5iKI+0pwrQPOUzGjCOGUIR
	 +q/485FMMqprRQpl4m/wVJ1AMgBS/Ba5Vk5rycwFyt9XRQ5beMnKMuKiwNX0Jss4B30YM
	 KwsOpgqEdkLzLDlbvHE/eIKhXOE/HdYSXaxvfq1Vf8885rNzLKq8dcR54PjpzYjnzVcqm
	 DaYHImgSN7Z8cZCEsnvLLNl6IaLXWWyDnu43SQl+BXokAdX0+xv+r14c3eecp6JY5aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2C55F1F00A1E;
	Mon,  7 Dec 2026 16:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659852;
	bh=tAMzkHW3x619qcSE6ghe9OxhnYf9AsPfwmmVyuti68Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J2VPoeLGjigw2NEkOYALl4a2ygEtfSiAnnDiX94RCyfCILeNHSJ/2tDEsqdiRz6Kq
	 w/MQR9PXGAFcX50ZyE9hWV/fipLcaO9xN6jqFnNLs6oZZg4hJUwvnGmdFqVrzANYko
	 6zHJctrVl13m/OCduY2GF6EUl3T3hyhDLbiC5riQ/CJSyUwROQkYH0CWT++dVrZNN6
	 qYk7cJNIP7TNcVP+bU8f/NM+W15zt5pKxX8rFtpDNt5Qx4alVqjV/IB4fjOiITWrBO
	 S0qAF9Y8oipQROMDQ/fDH+MnevExBQGVny10RN7CkEVXUWA5IHVWyBFcCzlmwfBBUK
	 yQ0MODsuyI69A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C564A50E2D;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:55 +0800
Subject: [PATCH v2 16/17] riscv: dts: allwinner: add the YuzukiHD Avaota F2
 board
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-v861-v2-16-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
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
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, Conor Dooley <conor@kernel.org>, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-rtc@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=2024;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=KqCPsLCb1dJ4aF8ZRP+gwHxIPe0+kCAp6k+KqhGB/tU=;
 b=LZA5t40y05jG8xQbxoFnheF2GHdGZ8+FY0kuGrQq+vcORMQumN4ZX8+Fh2R18xNkH0iir64Hw
 IAOklfA5LTlC7j77aZv2M2P7IJ/oEY6CGsdbnBCFVqdFrFmthj0VNLN
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the YuzukiHD Avaota F2, a V861 board, with its memory and serial
console.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 arch/riscv/boot/dts/allwinner/Makefile             |  1 +
 .../boot/dts/allwinner/sun252i-v861-avaota-f2.dts  | 43 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/riscv/boot/dts/allwinner/Makefile b/arch/riscv/boot/dts/allwinner/Makefile
index 1c91be38ea16..725919d9a4af 100644
--- a/arch/riscv/boot/dts/allwinner/Makefile
+++ b/arch/riscv/boot/dts/allwinner/Makefile
@@ -9,3 +9,4 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun20i-d1-lichee-rv.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun20i-d1-mangopi-mq-pro.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun20i-d1-nezha.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun20i-d1s-mangopi-mq.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun252i-v861-avaota-f2.dtb
diff --git a/arch/riscv/boot/dts/allwinner/sun252i-v861-avaota-f2.dts b/arch/riscv/boot/dts/allwinner/sun252i-v861-avaota-f2.dts
new file mode 100644
index 000000000000..e3f5e6c8d350
--- /dev/null
+++ b/arch/riscv/boot/dts/allwinner/sun252i-v861-avaota-f2.dts
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/* Copyright (c) 2026 Han Gao <gaohan@iscas.ac.cn> */
+
+/dts-v1/;
+
+#include "sun252i-v861.dtsi"
+
+/ {
+	model = "Avaota F2";
+	compatible = "yuzukihd,avaota-f2", "allwinner,sun252i-v861";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	/* U-Boot updates this node with the detected DRAM capacity. */
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0 0x40000000 0 0x08000000>;
+	};
+
+	reg_vcc3v3: regulator-vcc3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+};
+
+&pio {
+	vcc-ph-supply = <&reg_vcc3v3>;
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_ph_pins>;
+	status = "okay";
+};

-- 
2.55.0


