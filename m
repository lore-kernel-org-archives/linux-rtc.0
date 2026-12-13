Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150857;
	b=UR48rovqPgI9wODpYWKj91C9B/KiXxiMpAfElxULgFUnS5tGGHh/uNQQUypykTLyX9+U
	 2N4leKcaFLoqPDzQDWwgLWxdiMhqeQPuU9usLzj6uHPO6nyogNbG08LEL3srW4R0RSyUW
	 LVl3tu2EMJPdPErlpv/O9j+hZGBUf6VOpBgCkoidrOY2O7H+7F5vcwrxQNf41kAwrSz/i
	 c+innmMhGibD/y4SSGFHhA1swXlkfnCH+nN3lyJFI8qtr+tTNE1ZR7YB+dleeRGbtOUWB
	 I+PVDhk077OxC0QdKPlkPFz2xeHsM9RbyWv/jcbRiEwDgG80zBQRAbgLE8mqiXC45dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=;
	b=HPTh41A9tE68Li30RM3pbD8Pnf9RZbJCVpMR624SYq4S3I+m9vjeONQGh0++g9TzJGof
	 9vi9KgxapEtpJT9H7Jgo9OmyEMO0bT84nb6mCLVUMJQDhtztArVgaNXvMFgLquUtfm3zI
	 84itu3jgn2RmO5V1VILEEGFCeG7yUyUNuUPr3kbojC/cimqv+eO5ys1rakSVva2tScrON
	 U7UjZxlagVBrpTo2vaJSVZWJ2qXpmIIpfHhsMSGlJTmgS7VKEohHaWxs454aFAQ84ZpUY
	 b72U5W2bPcFys0kLALggesS5ZbTenGduXba0lt7ZeLSbHfEmI7LUzDeqbP9xGTh9eyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMhwcMe2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10937606C20C;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMhwcMe2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150856;
	b=PUJ2+hzeENSi2cSlBHGIGHQCtZHetQxOu2+Yu+eA9skEfUYvhRhSVRjmn0NwmJrlBpIO
	 EXhyt7PSi1f84XMNsnOURui9I0WmWTaVdm0CPskEy0P1kMo8EEqU2f5CDM5TT6l7kKVHM
	 FFRkJLcZ4VFD6noC/H613ZAoTnlcdP92yEAIDhMwdS4FLv9zX5nX7qgoQxQiNbDA9e/Hu
	 CWU1Ksq9Emtjsap7yjeWlmBYdJ6JeTI2SI+Qu8YZIQ8fe2b+KgFGN7rVucbQuzdY1q3jb
	 Wgp0cJksj0PtRC6nbuF9HdBIEIxWtDCQZHyM2QCWfN3ViR0ZxUc9WOr8la5UYRVxmhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=;
	b=hDx7673f3NP2a8wMhNYBRpqYNqKjrx8qeQuMHafWBl6tDPRdPjOrBYAgx3CiKxceG43l
	 /NZ2/ubQLbuWUZeJ9WDJg6bpcdqcHBPJrjKk1bnQ8FQGzMDoa/b5x0qYE+g5PRmKuw7Ea
	 LQd/kun8AjUGErEoscoRSfwoORLniiJk9N1Rd8O05+AuZIfVNUvG0cOdqDnWSK10m80V7
	 5zGNWD8nNGVSXV3GcqxQLPn6DnonWYGUFycCzpihwUgRyRlOrmf7A9EqgsKO5yXFwDUrp
	 z+ym/zZ831JeWE3x5jtyNvOK8tMjQPKv4i/pNT10VSdnt1pEE2B5IGtgcJx2HlMSJAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35AE21F01566;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150856;
	bh=x1Au6nQlbI4AbFTG7AjouECClUUh4oH8I4ENsc4upGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bMhwcMe22Tj1dUQ4jBQFe6zWPd3MGFhZCqngxzT6tXOv9HUCnrU6/QsyNYDrGoEQV
	 y1YNn2Z0eChTTLW+EHaTh/BDIDP4ukZ7YCx7EDYkNQWOHfy7kDlb73zzo4vkjyjvxw
	 FacSUw4SENrQyx7kkBfiSxH2vy3TG9MhOaJHtFwBF6lv35cK7Ofnfh/IjzKhafFGB7
	 eVq4doqzSjRQ7UFk6fqZmLGvh0L5TPu1AHuW1DMkh8iHbs+zSE/cnCR3n2wYIyAeH3
	 WL2zuvEIRw70sEEIJmJSAyq30QZr2/NSFAxs0u8mYv9Atc9u4ki2l77Gdg48jRv573
	 clDOSWtzeDaJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B683753341;
	Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:15 +0530
Subject: [PATCH 1/4] dt-bindings: rtc: Add MediaTek MT6685 RTC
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
Message-Id: <20261213-aries-rtc-v1-1-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
In-Reply-To: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=1355;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Nc7d5a0LDhmoKZSsY+dwTYVsA2CbiaJu5K+9s1Tw9k8=;
 b=ZfzlKe4bw6o4/X3YljEg0Pt5mFZGMFiDSnwVB9236+txxDSCImmt7auyxVVVrZl90lNQwG+54
 pW41OPpNAfwCQYLKSo+8wNGKHcLy3gbA8W81aAB+d0R0kCSvplT49lr
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the RTC of the MT6685 SPMI PMIC, a child of the PMIC node. Two of its
battery backed bytes are exposed as nvmem cells.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/rtc/mediatek,mt6685-rtc.yaml          | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml b/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml
new file mode 100644
index 000000000000..b02bc6099018
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/mediatek,mt6685-rtc.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/mediatek,mt6685-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6685 RTC
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The RTC of the MT6685 PMIC, a child of the PMIC node. Its spare bytes are
+  exposed as nvmem cells.
+
+allOf:
+  - $ref: rtc.yaml#
+  - $ref: /schemas/nvmem/nvmem.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6685-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+unevaluatedProperties: false

-- 
2.56.1


