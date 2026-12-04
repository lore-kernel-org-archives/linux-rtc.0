Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393054;
	b=ZBXZtKWKNJmF20ufyGzrFXZ0I7fmt5bT3orHPtZwzCtiBQuvucTp5kHCBzzGUyuCnjWp
	 uLhzuz07DkTcMAb3n1IRFZ+pmanr8Y8uGGBfBA3Fi0c8sB4So/BlXkKH7GC3Z48L5tpWl
	 HiuOzXIKC3u0d9BP1LZytE5qZUNx8cL20K+7n59B7Y0BubHPCZPGg0QYWEzy4aw2p4Ry+
	 frY9zbWB+zYwW/kqA2Gizipuv+v7PYZ2G8JAU1Q+Pu8yqicMPvVRL7oBqJQ+Q5pUHJmqe
	 Ut7Hp2SBuZHk/eMRdKiUPQQAvm5lWOxvcdlRh9bOzBWALA+GIYpKNUgfOkx0hXH2a5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393054;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	b=mBvw7mYb7OJPCb/Z9wFo24NgMyXwchNt9Z2m1V8mMj7RufhC11weor2+LMvOrCHT9IIg
	 iSlVBjZdxG1Mwl/ulKF+rNWg7ct067oPCPa3aUuVEk6XiRbnIJGj07S/ryCWomyvjw8zm
	 0yHVvXs6ovXHM8T3K/sIcPbwpkgX3D1Gkpi+832po5ElZZjI6vp3xPb2GF4WuUI9B+DBN
	 UPRR/UH8PQL92kf9MPiwbxbERJrggFvfXgX3Qj+05EQPRuQxRnAI11qBkG1zFXOILBlYb
	 4vGeDPbp0iU8Aro8EqlMmbEaRfbG4ovXh1hzOlBcerwmeaRhACdMBwcngc8xvye9IQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P37H5HdP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1890660A2610;
	Fri,  4 Dec 2026 14:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P37H5HdP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393053;
	b=iWgup42GKqh8oGofvoNX2nZV56F/Onm6NMkdY566OQiBPAcVkP/dI7dIB+0/BNTjx7sP
	 duixPGnNWPFgeDWGfcOpV62TEcwD9BWu2GIDXuQKd/by+XQqqMUWANn5zljWeU8EsK/Pr
	 WQMqTGWyOypRdaEMhGKmcgsNpDQ/gaPm5xrYhr4ZXtX3YpvYzL91048dhM8zcK3BhZheb
	 m7ef9njDXjX+5GdLXfHJQUEyywzj5LQUw/6MCrFkhjHVSdWoImn9xP/TPXqmpyh4FNTu8
	 YovanZ6o9BLQbS58H+WPb3WBU3qMdSi6qg35xDTH2g74fj2Xd0gtEhpSKmEYwgjXTjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393053;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	b=jcgO2o/LgXiwZBNH3SwQyag+n90jlzGLi91lQcuafDy0uuM2rSpCk4BWMiU97bJslnh7
	 JbfK11utXN5SdTPSUXLLF9Vrd1qdmjLAhNjaGruexiI0NYpJYwvIUSO44mJarDGGwEt4g
	 QGKSD4BQunpoOslhrbd1CYEO2mdJ5LzwRVDj8VdSQYbUJ5M4CEYWVUrJzoo1gAzuMpRma
	 mQ8Fl3W6CqtDd47CE7qWx+CMHhHZmeHEDb6OEbwUmDvCxrYeSWyPYGgCjtKVqPt64ckUY
	 2RJsHuQVZJIovzu7OBCbq2Y9kPcfdIlCzsRnldiok29KaTX3CiuyXFZNJk+IKHxJyZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F27091F00935;
	Fri,  4 Dec 2026 14:04:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393053;
	bh=mKaXGpKQlE06WW54wmNJLqXXaGw2uTrI6HiigvS1X7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P37H5HdPyKOUAUuXFJ54b963zKbg30AaG/+RgAxcvMiZDWBJvThycbrQPcsRfS0Ca
	 KD49vlnhOwc7u2btNGrzV2y7LMUtgvi7KCNPa5/nWbgKx6yCwD6j0eaSSjKKaJbfkp
	 SndXcvk7RKjIH3iklsW3GE75rtnOdcOGG1XK6GmM59w0nvLsWOViWUJIX8IbgTK2Px
	 m9tVEowFyVjqdt+0Nav0a4YecoWJizQUeo9xlJgDji2rSf5KDKkTpGF70bQx0XnWQT
	 o/XB4FEr+LxgUfd5Qyq4U2LKMXEX9GespVlw1UsKWLZsCviS9G0gM2u3mH/Qtkdvhv
	 UPT/Z58ChOu6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34AF74DB38;
	Fri,  4 Dec 2026 14:03:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:57 +0300
Subject: [PATCH v7 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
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
Message-Id: <20261204-b4-cs7542-rtc-v7-1-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393036; l=1801;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=CBYnw+ri14QKq+zM9m7ntb+EdpkEpptrPaCWKN6GUOs=;
 b=sWjc/QaxDL+Wtg08JNr21EBJderbU0nP6I9XGA/zU2Qt9Tu85hR7CxmroxYwCz4X6JKaHoPtm
 6aSkyZoc3o9BSt+ju2s3+voQLqcy1bPB0Vf9VV/kLuZl+2XOP0Vf1el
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/rtc/cortina,cs7542-rtc.yaml           | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml b/Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
new file mode 100644
index 0000000000..5caabb2080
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
+unevaluatedProperties: false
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


