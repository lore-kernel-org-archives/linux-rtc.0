Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659847;
	b=ZMkjjEy2AEq4FMOHvgAJRwTKH3dM1Jwmg3gXGiwzTpjKI5h07qeIOBBZO2QPoayQmCVD
	 Ikb/GnpAu3kfZgUtvr48WqnSQkhAXzCXL62bMznyUuTmGZ7OFq8LqRGnamayGrLJb09Xk
	 NEdtEM6ETsYbUSPS6Sbn/ZD2izlGfXer3I+FlIkCA97gv/wiLJ9ZN5wamGyw2juCezAY8
	 zTOuDTOK5nW/q2mjVxkTsYeKRkU2dtsouP77V5dOhkOj/KhsbVzWnIChAJRr4dw6+Vdbm
	 GTNpMgiDtrnafLCmJvQsMZ+mcHMsMPYowdj15O6W94MRMkaBjxFAvmBwODzrr22KA7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwuR9yGb4uN5A1RBi2Or5YoFj7XQtWnFW20Xv/LwLvM=;
	b=BDEHSgnQaczijQA2ShqD8+n/N4nGg1D3FGJEFbXyk8P5ULJ1hilzRPQ1qLwQ7ZNVAPvc
	 /pAA4yQvDFR/VkgfSKYoArrrEYQX5evjmfvTsvmllCUu617PANIh+pOFsgiY7MSlBWRh9
	 /tb4sPB3TqOvyp4KI8qsr1ZUvJkPVRSdUUFroWaPLI4PjErRCS9Wx9R82eW77czeAFYWE
	 AlNpfaGTPdv0hoCpiRwlU2tOlUNBbZ6yBCeGu2xiP6g8N7n/8v2QEHLAldVx/92iNjtTS
	 CK67FONLLb2pElRr+SrYusLbhCrIQ210ZOvhcHo6f2jO04fJLsdv3654Fjy1t1ex3OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOgIaLW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B80606A6A0;
	Mon,  7 Dec 2026 16:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOgIaLW6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659847;
	b=OThOm/fUDZkFjSvX4qnhyLmbtKZ+Zj7wPqPe4dRH/d3+nyNxrfw5cXe/LEPC4EwE/xln
	 X/NhWROCIsehWp+ArqdhdXdNFNiGA40l5wUKys+3h8WN3HMqgapAJs1ufsypkOggkldUU
	 ZOeUwFCxe+/GK6MZGzImalcGz7+FfK78X83tWOX5vMMjLuLLJq4nje6blGlxGGSxDv/iQ
	 tdiIP3NQk5rInLSc7IbjFiBjc/Spe7o1AjKC1V8ixVQt6XFQY+OJKaMNvXmoQ6Lgm2Td8
	 2M8ac35/AVh1fbuePo+kTd/AVcrmHwbiWVBbOsO2ScsdPN1JjH9+ajfceifp9E5Duiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659847;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jwuR9yGb4uN5A1RBi2Or5YoFj7XQtWnFW20Xv/LwLvM=;
	b=nU7zs8mr6SLtF12jU0sJ8uzMA/02K1y3luwSLAe6ADLjdg1mtbSApV7dInRvToSp64pK
	 gwFCGJ8Pu/X6GUQJcNA/MtJTsVpSR70YvERojZisYrL/DCAWiU4inEa3/eoCypHCVtzQG
	 Nd6kyAu0QomAaITBoK5BqyzI4WD8r9472ik/GOPrJMctg9/4sahj3Rt/9eXntWwPuWtxq
	 FCh7P0KpZhbn2uJ4jg6qRnGOqDyZ0EdBSBNMrOw0MQzG/1hYACK4gYqxRXzkMRM/ynMXv
	 Cs/v3geTCHJ1vZBsQRu0MmQts17izrX/0ctrbsNCPvDeyBCXnUlrUrGCLKYz7JGd7WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E34E21F00ADC;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659847;
	bh=jwuR9yGb4uN5A1RBi2Or5YoFj7XQtWnFW20Xv/LwLvM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SOgIaLW6oOVonhvh81FlR2MYRJH4cTzi/Ua+ZvXsiFEtx/JpAM/2jDzjkN8JCCYk0
	 orwqwbLdUwfsFV21WKIT1Y61LEtOP1lm1Q/e4qt5nrxEYsEqBohiuulv82DT4fdbdw
	 1iAkEPkOVcMg5njS+7IkIhL23Izx4vX3MNc78hEJk5odMfY5rTae0bJ20XPQEyo+3M
	 oatvTocRd+p18CpTpNTDgc3cCEJ+MVVJi/UDRQJeJtyjrW5+NHxjQJY+zTzoK6TeVC
	 M0ZIBfkXQ2x4LfZ9j00YE7rrXkzPX8RITeHLQ37bUhyco//H2dZdP6tKIWw3WuX5Wv
	 CvcB/TrNQlRlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 419BD50E21;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:52 +0800
Subject: [PATCH v2 13/17] clk: sunxi-ng: sun6i-rtc: add Allwinner V861
 support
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
Message-Id: <20261208-v861-v2-13-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1824;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=1a3Xhp+e940GV4qHukd4g+nsbOpQY3FfAhVxdXS7Q38=;
 b=NSWKvNNiErNAbpUdZlUzjSIeNFLiMwkyKf/oop9BgJj/DmEgbsNxlW0eIjqyCbDt5Ni4vDhki
 41c3L2dSHNLD4ZrVXIth0Le2Edt3Kobn3E/AO3DelUHuDXRBTdEtfUz
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The V861 RTC clocks are like the A523 ones, with two differences. The
32k fanout clock has only a gate. Its only parent is osc32k. The 24 MHz
to 32k divider averages 32768 Hz instead of dividing by 750. Model it as
24 MHz * 128 / 93750.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sunxi-ng/ccu-sun6i-rtc.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c b/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
index 7a46536a19cd..3fb5468ad195 100644
--- a/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
+++ b/drivers/clk/sunxi-ng/ccu-sun6i-rtc.c
@@ -392,6 +392,20 @@ static const struct sun6i_rtc_match_data sun60i_a733_rtc_ccu_data = {
 	.osc32k_fanout_nparents	= ARRAY_SIZE(sun50i_r329_osc32k_fanout_parents),
 };
 
+static const struct clk_parent_data sun252i_v861_osc32k_fanout_parents[] = {
+	{ .hw = &osc32k_clk.common.hw },
+};
+
+/* The 24 MHz to 32k divider divides by 732 or 733 and averages 32768 Hz. */
+static const struct sun6i_rtc_match_data sun252i_v861_rtc_ccu_data = {
+	.have_ext_osc32k	= true,
+	.have_iosc_calibration	= true,
+	.osc24M_32k_mult	= 128,
+	.osc24M_32k_div		= 93750,
+	.osc32k_fanout_parents	= sun252i_v861_osc32k_fanout_parents,
+	.osc32k_fanout_nparents	= ARRAY_SIZE(sun252i_v861_osc32k_fanout_parents),
+};
+
 static const struct of_device_id sun6i_rtc_ccu_match[] = {
 	{
 		.compatible	= "allwinner,sun50i-h616-rtc",
@@ -401,6 +415,10 @@ static const struct of_device_id sun6i_rtc_ccu_match[] = {
 		.compatible	= "allwinner,sun50i-r329-rtc",
 		.data		= &sun50i_r329_rtc_ccu_data,
 	},
+	{
+		.compatible	= "allwinner,sun252i-v861-rtc",
+		.data		= &sun252i_v861_rtc_ccu_data,
+	},
 	{
 		.compatible	= "allwinner,sun55i-a523-rtc",
 		.data		= &sun55i_a523_rtc_ccu_data,

-- 
2.55.0


