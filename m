Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659849;
	b=mzwxeDdaFMNqn2A7pN+mOStQzZWCmY/lwAZZynDae95NY/5NnZo6156jY5Fu91wBJhue
	 3u9RvRUBmgo1aj19B0BxxIuQYkA+t0KsXhVqIjSasYzuPCrlBS9KnuyBokZsy0O0mufyr
	 KCaDQyS2qFyZD6unPCEeYeOUUJlpjPwG3y2kVzD6K8nakKc7lVW16Wf7rJ7g7sNX0V5ij
	 q6QdIuujtfGnKbUDMpyN8DB4XXcA4ROVYETw7otHc9UKj1erU8Jsfq4oDeRNfu/q0OChh
	 WpQhS4CCu7JDbwUEDoQ5Y1bmwPDgrMz9isOSCP3u5kFxwCoSRq8XuQh9hilTJ+Z+pjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IDJeJk9jM+3YGC/ihoyQ1PxnpCsXxWlP0/htSt76a7o=;
	b=KcCRjqNIhHOvfLQplHyIcbdPakO/DEBkdkwGcQdMNzMA+YI2VwLQ7ETYP2y/3if/dSLu
	 bRj2ukiMvJi0aqGuc/0wyzlhce8cgVIPmIcMVbGhR6cGIKnxElQV5R3m4O8sSGfYaMR29
	 5C0wno2meROfiDvvKRTrwBud56C88AMocLeb1EcGGsqT3IvE9VC9ZW14N2t4dAmfAeVts
	 r6R+/uUD1ORyU/s0Nthiq9X2M5tDTuJGllSYTDROZQ5Thdnby/GLQBrmpU0BEpVdUvwiI
	 cBsPDwSHf1jOGtPvkzAWbyrAh1HtnV1GzqI9jHFK4C91dUVRO1hwCbETvoNEBo4LHgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eITqDnLk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8AE606A6AC;
	Mon,  7 Dec 2026 16:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eITqDnLk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659849;
	b=wl4BaaZOyJLDTrGqcJH+j0FxhTdRYImdrq0R/fMNxRGjLU9cFqVjB2gou52nqC1tZWP5
	 8+MiZIpG4LCcgM2n0ohbhhyJLKJM50b37RglrZyjdgTcxJA4tERu9fJxJwmpRVsxlEhs6
	 OAmKPgxDK12hnaf/3quBz4Zemx0R4hw+7f1CpkpCRxZh4c4Pw48BeNdf/AAs8Kz/3F+gN
	 iovpfr9uD9JxnA8CqprC+X7c4pzyFCZBXDYh6+FSd8UqV2FtRpStZd6dA9Cy3kIUzet6q
	 EHpsD2s3rCMohHXOLiDKaoqEIl6K9Uh47ebTeiMfXBl+CiiNyNuhUuvmfEAeB/3oniQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IDJeJk9jM+3YGC/ihoyQ1PxnpCsXxWlP0/htSt76a7o=;
	b=JxeIQkF5xj8xjFES0RL9pOoet63QSUdg9P/DvheTQEBHKBULwRUtJIif8u5k/Rf/4kd+
	 K8rjFBdYQbFUYvHq8E7u07vZtZmv0ZnoGQailQ3ZZvaCpdbQ+aart97F7QPSe5rt7Jd49
	 hutlzs7V6MbXeaxnUdp4v/+oJhFQ+Drn0NsCZ7p8p3P6ZWclssy4+a4kbenTmBnKsp9Bf
	 Xl2soV5gf2rQJfoc0wndmv+NCJdG1L1OJjqLigfQAop0C/kFrqOj8iMia5TiJ5T1IyKDU
	 pW3pKWZG8QxlTBDK1IBUc0bLo08Jnv9M6wpvRIBI/VGDR6oz2JIUAQzjj/59rvbWlTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 287D01F00A10;
	Mon,  7 Dec 2026 16:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659849;
	bh=IDJeJk9jM+3YGC/ihoyQ1PxnpCsXxWlP0/htSt76a7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eITqDnLk3BA7M5Y8FCwSv0SXwqBCG5aeCtFXooD08zeWFsVJns9DJ5Pug/mn7t/yH
	 IyL33KF9R+Q4qDyimnU/pp2amzqCtAq098aVtVSHkg6gUjwxEGFSwye68/z/rNFrDj
	 RL1sCm0jrqExvG4HzlToEkresw7KCNNZkW78o0y+bezgjmt8IwRENSe9IgiqfPqLr5
	 bo8hNP6qPaeJe3hCE1lVZpY0xQrv3ItZtSd2pUfvUi5uV/l/sllaF3CpIDxzoaWsYB
	 65uldmZhw2p95cZd+16VsyM/ZsNFjHgeQ1sMuoeItOfCm3SmS5IM1Z7WMEGptmsEyu
	 LVNtoV2J694gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9907150E29;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:54 +0800
Subject: [PATCH v2 15/17] dt-bindings: riscv: sunxi: add the YuzukiHD
 Avaota F2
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
Message-Id: <20261208-v861-v2-15-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=884;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=indD9xQLP+kyseIggWOa29aPQgsaN2A3O4NP9Ky2ATg=;
 b=S9oGC09R3F3BD6LsKZ0pnML2j2/xcNhkM2gGt1XpzRmSCHhScaNmesUUTd5k0K/CpyDaMgpAd
 0UnHVPLgk0cC9ifntqpxIHq/IvfXGrElbNKG946F7brSEvXvZHkgjov
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Document the YuzukiHD Avaota F2 board, which is based on the Allwinner
V861 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/riscv/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/riscv/sunxi.yaml b/Documentation/devicetree/bindings/riscv/sunxi.yaml
index b36e313e13a6..9e993a5752e4 100644
--- a/Documentation/devicetree/bindings/riscv/sunxi.yaml
+++ b/Documentation/devicetree/bindings/riscv/sunxi.yaml
@@ -69,6 +69,11 @@ properties:
           - const: widora,mangopi-mq-r-f133
           - const: allwinner,sun20i-d1s
 
+      - description: YuzukiHD Avaota F2
+        items:
+          - const: yuzukihd,avaota-f2
+          - const: allwinner,sun252i-v861
+
 additionalProperties: true
 
 ...

-- 
2.55.0


