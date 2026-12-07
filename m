Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659837;
	b=tb3PL8iki2CW2wSySci+J9W8tFm1CEqu7EUtCPjGwmaCVaM3FY6UkSQvcla9V52IfeVj
	 /WmLSqAcsW76jPnJ/CjiUoQgdVFH4YSjYTQ8dFOC+KFtWbbJLVskHvZnbNokoYfokpc/M
	 UrJMXWwEL95rwmv0omgZPXJoeqNU+Hh3pvLLtWtbDKYyqL+/q8hgsasLQoWvno+vTe7H2
	 w7YpULEBlJF9X97t82X+V7VM1gV873kK+eFIXqzHRHRwsWp5rVrG7BWvrIhoCA1CIfmJ4
	 0j13XK94HWlwWhIHbgouJiktNbA5iSD7HB73++/Ddif8i+cYBXKOrMrSpC8pvpNRviQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659837;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=geZRq/pMCmDnLHpZQlTN9daFMMsFV9SN6ykeMeTzHmk=;
	b=x2bpM1/GynfRRc6eDDxxE/IiRBsPu651+F6F8H8TYLi+q5xYg6F+RIHruagKWtF1SW/9
	 PKPrhn1cQqyk7kL73bBNN43DBD0k0I8mCXDlUvaZ6wI6duZPmqqGlkLtTlEA+aqCissda
	 pRzk/zGFfDKGeAh1oEmBKiXgtHGor0UM7/W2TMNtieFGaoqDBRs/M/K+7B8dWiCrhb+Z4
	 FMKz1wwaQJylBMz1b+uGiElKwrXdEIW8QMtOA0lpksIKfKtU9mBXf6SfBTiEcY5FzxrzF
	 VCbq88WavnDeLnf0eU8ZVzAbU3t3WK5BuWh1yaL2eZvlawja4tsAWvV0ez12xc/h4Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiyqTGmd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F664606A338;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hiyqTGmd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659837;
	b=mi3wr3qb/d3sjzXdfdT8wcqoa+10DBNmmt9x62bxppDpkHEwlacDRM8qixvizrQqzKXk
	 mTVOlG0p++YO3U85nlrpkk4wF7uuK+bney11WGpL6mcq8sDbxc2fI8GfbBRqAXZDAY71O
	 Bx7BGprzdY3AeznWn9R+3FIF9i4Q77zlqndCRm1ySNIA0x7KEl+EJ4NHzK6RZG6+JGS3x
	 HhqGaJFYjqkYlZLuDl66AI9s6jARR/NCSj1PuXkeiBO/F52Hl7LS0nSx3OoUaVLcq4tIj
	 oDGtWC54TVHQqvapQN1ylS8uuGyaa72Iz2iBZSGTd8D4pC9DzPj/d3H/F+VMkkwxaUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659837;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=geZRq/pMCmDnLHpZQlTN9daFMMsFV9SN6ykeMeTzHmk=;
	b=KYBrWjdSNYogjfRdtPZ0HsGq5xdyGgNxVpK3/3ovgT6TSBsM4q1Kf8+RCHpdhuQoogHp
	 ft8eQZH4FIf+W7q/hmE4WuVEbOMC5SlGIj7M/D7xxxYbPgaXjBujiSX1Wi+QJkwfb/WAe
	 ewtdYTY65fanj+iV//D5v3Bf6/pmv239StidQy1av/Vlvv02FBVdQBzJpXrTa2FJsJ9Nj
	 z9jd3ioNb6YodhcRw5pxfh/SCEcdU2EORjU8ei6BvwQr98LiGhZKbcZij+zssj1XfqQ0L
	 cM8EXb4okNOjqTtji8I8fGGmsUrJmYHsK2Ax+mqb9LetrpDyuYVlKzveuu752rSdPpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1F081F00936;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659837;
	bh=geZRq/pMCmDnLHpZQlTN9daFMMsFV9SN6ykeMeTzHmk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hiyqTGmdoOWc0Z266ZyIfSkGu4RYxf5f/V8VJMJhHASAIC+Zcms15F5Z+wwrO86Jg
	 MIU2hmRXyRf0LAfv7G8cfXGmZFhww8ukqKAjKIjrVfMcYfdpgs60HCaM90mPF8szJw
	 1TphBwz3sdY4Vsx/o8BU+czlQz5v779g2qIQ2D1R5nmPTOY9Mox+nL10C9mODSLwz3
	 dKX7lkGE/+3XTy/KcMousP+3IeSSbDmxQkKLTP7iLY5evkKk4kfwD0L/3aTpFgMBwp
	 C/mgf4hA04Fr9jG3Tc4VEBj9ngptv4oitM3yO+yP+r/g4kDhK/sCXjj5eH6M26cYPW
	 zcfxkiZEEh9UA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 711D350DF9;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:42 +0800
Subject: [PATCH v2 03/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 PLIC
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
Message-Id: <20261208-v861-v2-3-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1105;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=knpYuBDRaXafVNrs09VECi+6SXG76j5pgfEJ9qWledY=;
 b=FQ3cGFx73cCvtXfGjqLNNYWopqSDLxVpRtpsmvuqC3vYCrfLoo8sa2+V5t9i7sL1jFDUjpR5x
 L/aBR1uGFEPBkOiIx2c4ZpLsZTvAfOzRS0WOq4JytlfVhrSYbVN1bj1
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the allwinner,sun252i-v861-plic compatible. Like the D1, the V861
uses the XuanTie C900 PLIC. Use thead,c900-plic as the fallback. OpenSBI
and Linux match it.

Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
index cde4bb691897..6178fea9bbdc 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/sifive,plic-1.0.0.yaml
@@ -72,6 +72,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun20i-d1-plic
+              - allwinner,sun252i-v861-plic
               - canaan,k230-plic
               - sophgo,cv1800b-plic
               - sophgo,cv1812h-plic

-- 
2.55.0


