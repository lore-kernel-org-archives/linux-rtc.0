Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152363;
	b=R61BO13MoS2voqvPqKbR2gY9uaWpv8xAmvjdj7d7cU4F5MBUah8/6wLDbKenTMcivDfe
	 zOu1ig6W/yY3ZWwkJ6khuX8nYK7bThLGA4UBih7UsdIhvn8b2UcI6cF2/c7VjGrhCochI
	 WszfZZh0/yaQ8swx79puMkC2pg6GXRECN+hwARBCA4hK3iYvOS+TE7AgyX3XX/KBSOcKG
	 5R3UJNAf4UxrbzEhGqfBlExECD4M03lqmzXNtzr14ilet4JHyt9EeBYI33V9a9uUpfybp
	 cI0/ua8QlozQqitdGvjHn0+xiJQH1Or0KSgo4o6J5EHa8k6zSvXSMCb3WF2Zb5tQPfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152363;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=;
	b=Qsyfu8NIw2Cmfd879OQdUqAcNTJsruA26/X+AP0LjgleZyZL/yAtXx5VOu2ElK3Mrla+
	 PU3v+8XWRLAC1JsB7JhBG7KGSr3RQXIEowuh4z5EQ2VnN/GsVyri2HSODs8+u6sXifEcq
	 H9eSmBUiyhiPp50oVrKikd2Ek8yZ5bntCtiOycypqN3qsKRir7g85b+kBz0gJ9rbr/R5x
	 2fOGi01n98s5gsA0JDFtno0SntlXrlkLBkfdvnVRlar/VmW9DKBnHYEMuY7YfUVygnDUv
	 ihZfzazlvP5RIiTfyqAFuKzuczBCODDihnh684btcOIk4pzOCJrIXE/mts8G6a99X4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMjjh+fo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A1B606A33D;
	Tue,  1 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMjjh+fo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152362;
	b=h+yXEwSMJ38HTdRsFXwpNYVa/EEKLTLQ4k1tGb6/Q9it2Vt2mPIkqyWIUJfQfYbH5CEG
	 FP7rMesurmgycWPYf8LVi8hx5cdjKQy+dYifCUHL4mXYmKC9T0bqbDb8lezM1RYW9HXiN
	 RTu+5WHHrsBCkKN3A5Yw5jDGu6qrJ7sKkzrLsiPSwuz42fhkhMYe9Mdw61nZPSegNOkzA
	 zrZxoxnWvxjIE2ei+hCFY4Q9tAxlrdEoKRdM2Glkd/UaoWESi/CslRbqsvX66N+G0Bwbh
	 TGBVgjjhjHcvGaxN59x3RuGICd0Z+yqZzvHdUfI/pKZDuOGh+dSj5q5bR8yotNdoN/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152362;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=;
	b=L2h8TcaDOhMjF8GmKDGuLVf2TyCYyci1N91AvE+QjEV/xeRJYDxVw3mVmILQy7jOpnyg
	 aRoEJlzJxEdce0KtvNrYNoRO6RPCkjnIECN+oY1hg08C/ywM6LlKv21v7y9Balwd/5vzw
	 7cTp+lMZEjYXtcPm/9poZ0/LMhi/dhbp8cbgsJ91ZkM1zejhYKdgwC3Cd0oe4cIP7AlGp
	 yKB8syyA1fGNmnMUchYsuZJJlkS/dYpN19U3UM4JCti6c6rYHjFjgxABj8dbo+7LH28LE
	 96Wb8DVdL+8KCiWyC4f6NNv+C8HzBx0MqkgXVT/LgHhoVY2JwI2kWOJ8bag5VFCKDxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8FA2B1F0092C;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152362;
	bh=i/kH4wizIVHsvDdK12rN9ZJ889ceCkupyBGzpLSIC/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DMjjh+foNqJZrZ/SjpFsAplEFEyip5n2Ne+iIx62vyUDGAQOzvxPn8bQnMxcH+6/w
	 br4KDgiKazkUPr/BNjXc4Mk8M+VuN50Iurqctj1TijszSXBL03SD0c+8PS8NbFENaQ
	 RoeY3kH7yNhxVpGjLye8VH7ikWj8XC3ET5Nei6aWV+507//kwXKXRevHb0xvB16Wwg
	 sJOo9vJVNhuMWKzjxVHzH4n5qFHu9r1jd6p/pR+oNzzJx69+CMEN5+uc4vctbydhvB
	 zqXWVfOCgXAXuthGWhDLCmCSwbrog15XrZz3x3k/a5hnjxljgWMob7FQrTyBz4IT+z
	 bCOvOYra7Ta9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F7314EF81;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 22:12:21 +0300
Subject: [PATCH v6 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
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
Message-Id: <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152341; l=1727;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=uefYUgcU8Uk0ZNi1HyTggFmWoFiBq6VGw+H9KW170ro=;
 b=E57PS+gAC0P2YwVamLCwg8XnepASt+LOqB+LRANJCQ5ognGqVkeyxL+UWAKHVxx9VpRJ8j6wU
 hCIPfcxc04SAWTq1Cp4JCSStjgeEHLY5lRiPOvpyawin7Lemy7g0XHX
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the RTC register block and its optional alarm and periodic
interrupt lines. The initial driver supports the calendar without
requiring those interrupts.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/rtc/cortina,cs7542-rtc.yaml           | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
new file mode 100644
index 0000000000..8c2cc7ec9f
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/cortina,cs7542-rtc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 real-time clock
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+allOf:
+  - $ref: rtc.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-rtc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Alarm interrupt
+      - description: Periodic interrupt
+
+  interrupt-names:
+    items:
+      - const: alarm
+      - const: periodic
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    rtc@f4920000 {
+        compatible = "cortina,cs7542-rtc";
+        reg = <0xf4920000 0x50>;
+        interrupts = <GIC_SPI 10 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 11 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "alarm", "periodic";
+    };

-- 
2.53.0


