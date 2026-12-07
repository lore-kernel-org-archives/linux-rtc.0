Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659846;
	b=WzKOcWr1wjz2DwjrIOILxhx7N5B1jO7Vjs1C+G3GZLl27nOzlhRDFtvkoM+GLB1DciTb
	 uJpm7HIQoJV2vg25HYndE7MgKjTn+5/KT+Sv5p3NJ8QlLiZKop3UtUmU7kcT0sjCZZikZ
	 yUaWn0KpmIMTHgDzSMLOvb1Ct0rR0Y1nkb0Mclv0oVW66WRDMKjUnyzJ/f0RtpeYt0oCL
	 b7tU3F+79k4UDCfeXsm+NY2+9Q+vvnU3FvSBZbkO7UteobJOjD3lmpPUiipPb/aExuYpq
	 Z4e2WxkDX6lf0LUCBpgSeRV7olBU+1BRBUI7uTu+umpT43R6Wqej5iBLQkU+gHscYxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2z2Z/ebqSPVSY1R6zl20x9x4oyg3ePpLTgmqFgGzFqw=;
	b=1rHr1rdqH1QF9D4p6TFs5BjPTbRhQVwb/AxwmZr0xxpqnze//GBILq26dKOyee6YU/uP
	 oUrtABBh0Py3Z6JKMmwt2MA36oOJug97DTy+Gr4eNds1t+rGRiliYX08aKfLqqg5dYetU
	 ONWf8hhvv+QRQrWWnOHieK5NsvB6ygs1Zdz740YWEavAltOak4t0QKXvq/nW52nfeidIj
	 MxHmZPyBfNixoj5XgACDJdRwjRGKzR2d+Ac9FWFWzMyxt5EA//2DY94MiudMFR8ssHpie
	 WtRdNFeuBQ4TArBEYhAkjmazQRTcnVshtuM/xZI9jrgb+XO+tiF2q/lenx0y5i9pUmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhcoULxe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD32606A689;
	Mon,  7 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhcoULxe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659846;
	b=ygqGP1XyyF8LARskvv+oUfEnS42235TZInTCJsbAvsyGd4Q34ojTiT+Gqxt5Ubk7N4q+
	 Z6N4zZ6efEIXMneRhhscxPtExNqcBTdM+m6uJXdqtIUeBJl7Z8oI5f5NDiKYWibjzIYyh
	 BGvsz6Wip248nNsHgSgoE6SKrsuW2XLPM6XjHoj2pTUAQOqk2QvezXK4WDKesE7z/E1Sr
	 9J9vrPXFIjUZQeiNvigrGjh+sCpwSzrrjzSuc3Uaw/iDobzUvm4V2WeSNdWQqaisPG0O3
	 u8wQdSIFyKOD+CNiMzJsidwklWa3M4fJ2H8nigLA3wv2Kpd1JruzIMnZpvI6bo3ytXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2z2Z/ebqSPVSY1R6zl20x9x4oyg3ePpLTgmqFgGzFqw=;
	b=J5k6bFFKqdPi4lO0gJSVkoGdLgZR+rzBWlX7d8hxoueVfnA1rF/GpPzbuK9C8/mqG9jf
	 FtlpDuvjj8cx8pnePDn3nQd3Mcpx/lh0isDjfMg44Cfky0PwMBdT/psdcoc7q6y3sSqo2
	 587SA0hboArw/xwzUEAXOV54mIZF8kOrc4FiulB3N56ERRgZ48YR4Rb24ujqOfvJATX6O
	 Ifgijpsxc7h7jLdWV2bAL3yHJpkUbgdVHZwTFC3TTlWIVrK9lZ9m0GHIQwIZxH9h4/MbY
	 hPduRyokTYC130lBehAwNJ/TZzu/+IlD/4Am/GVNRQ5pj+l6H1GY/QGVp1A5WUCpPZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6ED561F01813;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659846;
	bh=2z2Z/ebqSPVSY1R6zl20x9x4oyg3ePpLTgmqFgGzFqw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hhcoULxeH0YVP0jXzW37c6u94ElMPrVW+c0S0DcxRb7rkwHVrX38g7VrrNGJAhWma
	 AIqUWbBPZ4LH/tlfsDcScrpFDiT2arl54NoKIREB4T7mhKALJZzoMUMPQM+nk1w+tZ
	 XKHcDWINNBCUTfp09CW3Q6D3BINcstrl0L5iIxR4d4+dHts7fvlaLWKBY0dbO73CB9
	 z9KNVQCVju6KxXz3ETUe6Py0P7pReZM3wAXD+92lVJTME0gnguMhMQqzWsAnwmuFc3
	 ahux5Oy7Vidrpki9kPi+b6eOa7Yd8kkisBCrtODLoNaHJjm1FLiTS1xu6Ehw3iqHCE
	 vV1SRDCYKJQ/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC61250E19;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:50 +0800
Subject: [PATCH v2 11/17] dt-bindings: rtc: sun6i: add the Allwinner V861
 RTC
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
Message-Id: <20261208-v861-v2-11-5f227d05c20a@iscas.ac.cn>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1019;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=YXpjV4eAXEmXDFBnVOfrE9nGUVoiqCJZOLuDHl1CjYY=;
 b=wnN9z4tg8Xz+KEgyfIgB5H3yi4gekL3kSaUAB7VflBtNamIbRF3r++ApPg3ZjGJB35YGmsO7h
 bB89NGvSeUzA/w82OCwhK5e1SvqqLkZsdHPoglvpLrIA4sjJE/SYJR1
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the allwinner,sun252i-v861-rtc compatible with
allwinner,sun50i-r329-rtc as the fallback. The V861 RTC is compatible
with the R329 one.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml b/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
index ebe35f893f8c..9d05b61acedd 100644
--- a/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
+++ b/Documentation/devicetree/bindings/rtc/allwinner,sun6i-a31-rtc.yaml
@@ -33,6 +33,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-rtc
+              - allwinner,sun252i-v861-rtc
               - allwinner,sun55i-a523-rtc
               - allwinner,sun60i-a733-rtc
           - const: allwinner,sun50i-r329-rtc

-- 
2.55.0


