Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796102885;
	b=LFzadAtrIlHjrEs+dYHAgNjTj/TUoWVRkHKIlng0IS2QkfNHRZWaeJGfxpvRnhJbWx5l
	 9hPSSKFtMWEN5kzDP6MagiH0fYMbRt9dsH+F3gtnsY+fEt+4jx6N4RKRzvLIEfzPB2f4m
	 4NXq/S0FLpzbesvEnNLyPz2I7SgI06P3CMl3d4wGGFW5CRyCN5tNbs9nGHMsza31WW8IW
	 IvtX3q7WJ5g7DdHyRRghpZwXkqCebEtX35fbsdF55GUk6VKm54+0VkR8UsaiGmUR4Yngl
	 YGCN066sK7YVIuQbYr8Vfpgj2iwnXlBusJUuGcT/1EsgVKfPxEnVeVGPZWfViN4SEgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aGR2ezp9P4Ja129w/l+m8Ayy/DbyQLAojBQ0FlM8kps=;
	b=HJoDIPOkSo/4cqk1RdzPPquC8u/zSgIg7ZMRxVzr17m/6lzSGWrDXo1Sb6kAzfjOE7jD
	 4Z8dISi9ROzo8ze8c7mLgvGhZ6Ye/LU0ccufUDHqoxH2R996iiMEKtlLbjqh+x5iCYUON
	 Z9wuMVx+TvXB6PXMnmRT2yTMIjGkyuB20evRHfCXfOzzgtTkaFg4cIxwhpI8/WNPoEy1c
	 CO+FFv6k/rQYd4x9Dg8PkT5waz3lYRTlsQedbgdsQSUltwKQ1RDrcKRK0PBTJihx97mU/
	 Xq0Bdljz9XOT4xFgyGYpztseB+o4walplQcUHQLWRhjPlR37bkj7YP5xNn5AmT6BvVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E766uHpC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9EC606A31A;
	Tue,  1 Dec 2026 05:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E766uHpC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796102884;
	b=C05IKoHOeN5s6jGjC/UV4kbbcmZzO8mTv+8bJvHVYLzRxEc/x5C7KVepoZAi6bU4+p//
	 LmcfLXYJXVYjSzBe7n5jvesQ71uGNqDmcM9ae6demFo6q8tZ5TtWM83Dbn2pefdVjusqn
	 xDRJLpuO5sLOTS3ZK9TVW95ld3M2yfMyQeZ/jhfqI283olnq0WQO/oKMzNhfx1ugt2A/J
	 Vd2L6/hytsG/uTyhfMRFJ6dJCD/BBiLhC8ZwAb6nKTzuwMhNL6kmcvLqt+JXWcYgwKY0m
	 6Rk0uA+Pl9gGz+VVk6nUc1nGGA0xM8q9+CMgwFSpSQmjVRxVcBOr4mFHv6LEA3D0ulQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796102884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aGR2ezp9P4Ja129w/l+m8Ayy/DbyQLAojBQ0FlM8kps=;
	b=21CI8rKKPT2O2AxdmWvIlhrocFasysvIGpw/GB8s+j734eg7Z/BxG/tMCwmMKu/p20jK
	 sPYIMes6Zlir0WuGtXvYdUsUNWC1kltRpL8/diubCN2dWqUuqKJQ1ujEg8cO8y2x13HK8
	 ujq5Rvz75R8+Rnlmd6rYR2t16ubkfAfPWh85gq/87AVCPvl40WV+6X2Z/9xUr4WIdonhT
	 52idMr3ao9oxJjlTixzBg0NcnoSEjnO3eDKf8qJtRwvOzHokhyisK79nhlp3QboJKRzpe
	 wVroC0HCMeMyJ1+Y2C2BXVp0A7rBc+yluhE9ZIlzHpVZJbTqboVEq3tPbwr4s+R6Qpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B3DC1F00897;
	Tue,  1 Dec 2026 05:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102884;
	bh=aGR2ezp9P4Ja129w/l+m8Ayy/DbyQLAojBQ0FlM8kps=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E766uHpCL1DJmQbvk41hOQJ9ZUQEjyMFCGHGZ6iHWGJrDDudEQEssClJO3oHn4Lev
	 ZJQ5imufcfWa4SvCKcqDH4hug3lfqHknmvEaTSC+gbkGwgx1/IuA++fjRdYHQnovwo
	 Fq2vOn9F0RFfF6qX1hZ+pkTysAvTJHdllBk6UsqAY5LZhYVy7KMh5g9643xloiSnDU
	 3cc6aLzNl9vzQiAZo2ftddkn4IvQOdye2YG4J9KRVBwD1BjgZlywSkiYfujNFRuF6k
	 kzKb6nFmfCfBI93b3ydt8nHn32ZIRZHfv68P3U13ZGOkZRvjYtAhQXRbNeG5KtS0SW
	 g71ReXUG1nj6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BD8B4EBCB;
	Tue,  1 Dec 2026 05:28:03 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:27:51 +0300
Subject: [PATCH v5 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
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
Message-Id: <20261201-b4-cs7542-rtc-v5-1-4a86460e1fb5@gmail.com>
References: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796102882; l=1725;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=zpMLao1XyuPRjMljD/Vh3jkbZiWoCb7Hr28HjaR1ywM=;
 b=lmGHsllhDK/dHad/s+KxsvWyvh3SRrOMuRz8eIMQEc75Fx1c5IL6TduTSki8tlD8fffdQaiw+
 vfGilpUvp2oC2jBTkyIWoHWdMnjqC+FGBI9urw1Qiq9h3OeQiejZRrF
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
index 000000000..8c2cc7ec9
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


