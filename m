Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659838;
	b=VFwy4pm/1vJvxHadZxXuY6VxKjJYjeuO54ZxSiEyqYJ150zkf1r7VaV5lF3uRHlDJYZT
	 RAMZy/z2iYz6skZx3nlyH51rK9HUGciemBI2gsieBvLo4kI+jRp1LUTZwDGsRxWnsRUTJ
	 +1Bo6v66sBtNAL4rSiHKReCyBKFTWiC+v4ddPrz4t5iB/m+8hkdPEr9EuVFPbvyHwaRPo
	 vhjTYulGjBm7NPuojd6BBaPb2QhA5eoVF6yR5G+phwWXhaH0RUChuC14M3MO5HsJdRfoj
	 dLC9QVizUVkTXO6Z2vzPOkOlTBzrjLaBBJTSq4rruzxzHtSkt1uRybjgj2V/9Mnxy0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659838;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jZYoVDNhZkfrP1dRp3HtE3VjLWPRgX8xCrF1D93xiOA=;
	b=QIGDKKxb3qbQk47QJ6Z75ukkddWxUrWwmy1UAqawyAxp9/RaMt2wt4I6a/COijf5+Orj
	 5bdn7jqTWJimmMVMZoXmjF0hPLX2VgjENwP51/Pspo/rIbjLb7G6lPUGJSuxS960T2h1e
	 koJC25QNxICJSe6DTpxZiqgbIe7Jj/U3/BgCxPOpA3ip2eomcwJpsKKgxtayuBS5Tr2YB
	 Di+issMSq0hYiyOvSWG7MoFzwNX+zDPsCWvbHed9NJP00yDPipiSew7UPVA/ws6DOZnrp
	 Saj4xQNrKS8MHkHdDVg9KpgJq1zLdFbcVcDgCI98/JLzW4rJ5vL09DiCRuBK3xQM0gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leNqf0uB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CAE606A689;
	Mon,  7 Dec 2026 16:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leNqf0uB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659837;
	b=Zr7k/R3S/CE0ORAkyTDNsTJQPoICJekoI9QjumdH9OpQerFuuusivJrOL84AoJ33RMQP
	 xufJC49yiWClS/gQnq+51vWBLorUMRXJHLl5BudKyQVGCngK9+pM4FtZj7sjm+uwMSUXP
	 cr8J8qLreUayw9GXmw6buunycQYG2gb8v+pFO3W9CV6IIvb8HlZu/VovmK33zzS1gLjuO
	 KvtZq3UVWvACg6RPM115K0etf7cOdm0UB67+R6YzJzohZqSvlabb/rhpNZtHHLtCVJmML
	 hcCAN9xA2t+s8tX5No8FoJ6NxiolgXXyNPFLCviJWhPk03qbGPnja3bPPto0MQtnORQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jZYoVDNhZkfrP1dRp3HtE3VjLWPRgX8xCrF1D93xiOA=;
	b=kAM063kDZJrp2BSVgGWVLDoss5zcTKnh8ddpCvUKD6rXXHSFC7oFVe6se/5OMJovIcoV
	 pEmMNvcZd1tWNxZE2Vxzg4PF2HnK/eMWVMewxXT/lfaAEs7DuCmCxK5CJ4DC2P2+AgNxR
	 RHKopHcKIeGvMcEPuyFRB6m5nubPkA3Okif8lYHDwLB1qNaVQlWrUrjSW6pXTFFzlvC5H
	 ZAAc8UoXUSp88jmLumniyNkxICTrp+TSc1iUZsUFgpAQioLzpalStc6DF/Ofc7JTOJSeU
	 TmVipXukLYmurUKQv5ixfqLJrfodMzAjizdkzJq/V6hOQKYQaLSJzHaGHCRE3bw6FHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA4A31F00A13;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659837;
	bh=jZYoVDNhZkfrP1dRp3HtE3VjLWPRgX8xCrF1D93xiOA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=leNqf0uBnqKKEHZGNl0T1Yfba3wIsDwb5uDNAxTiXy2qe+vHcTg4of4vA7A+GxoDu
	 N1xcVhxlWvebhh6UJwXaTBz1tzpYZbCiUF0uChyjLsS3+HAl9Hh+TuWz3hDkKIFZIS
	 uhL0COO4J55nDtHHTC9a6nSQGsrcCn1aJanu/jbFP4y6Dv4bD/Ue6YDDwsnJpyo1GV
	 eTfNc1e+ZO2XBc4V11kA0T0C5YaGW6NZ/ePfzPsMSTNm2dQCmumB2VAwYC0mYYYfA/
	 5J0uLER8IR/X9WdGMmCtRG+HysMacqJDeGvje8rXUFHWjb+DC9OygLiLBtLveEMa7i
	 dBIj/xcjqgGYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4727650DF5;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:41 +0800
Subject: [PATCH v2 02/17] dt-bindings: riscv: cpus: add the XuanTie C907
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
Message-Id: <20261208-v861-v2-2-5f227d05c20a@iscas.ac.cn>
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
 Icenowy Zheng <uwu@icenowy.me>, Han Gao <rabenda.cn@gmail.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1083;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=BeO9z/B+zySx/0PdmT83iwEr8LZMMRDnJGasMwmS0SU=;
 b=dWwVFAWDVxRza4z+Z2eUE5+oPY4ExFHHEiPixVpCKYtQJYIZuBt7I4deZ/0Vu2fNeAUGbOsbU
 tWakw/c4J3VC5SMUs6/rb2QGKVF8nRNYj2shH3YE0lHb5+BdHeRFRmr
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the XuanTie C907, used in the Allwinner V861.

XuanTie is a brand of C-SKY Microsystems [1]. The C907 reports the C-SKY
JEP106 ID 0x5b7 [2] in mvendorid. Use the csky prefix rather than thead.

[1] https://www.xrvm.com/declaration
[2] https://www.jedec.org/standards-documents/docs/jep-106ab

Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/riscv/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/riscv/cpus.yaml b/Documentation/devicetree/bindings/riscv/cpus.yaml
index 0da219ae6769..bdb119ab8ee0 100644
--- a/Documentation/devicetree/bindings/riscv/cpus.yaml
+++ b/Documentation/devicetree/bindings/riscv/cpus.yaml
@@ -48,6 +48,7 @@ properties:
               - amd,mbv64
               - andestech,ax45mp
               - canaan,k210
+              - csky,c907
               - nuclei,ux900
               - sifive,bullet0
               - sifive,e5

-- 
2.55.0


