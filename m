Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640069;
	b=nRY07QoHLpg8rbujENnJTEhKSnX9aU7/GdniKi/yTgUBuO+oTRZWPOvcfHCDGHUZo4Gg
	 jiyqoaIYSAgXOGmG3DHJYKaYgriBlMbwwa958xePnS4BZNNK60frRHDkHrzKE3Hf0E3sz
	 ym0kAa8L3HhQpwrNNk6F7gjYBXw7E01U6kQO/pDcOdT+NQx9NTk6DYLeVlnIdNwu4fufd
	 CV7bsYzw3mLW5jPwZY7zw3P25DsTH1La7vXh1FDIv6Y4PlRQRRUFZ0ZmdtMGgzuyFSH8k
	 5ix1U5lNXxcSuOctkoe570vxHzhW1wL03XywsoFZ2t6Hd7HpjSxb5/1eKljimOYh/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640069;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7jdOgkM8BDsv1fpn8gwGxLzkdl2YbNuCwt52tKQAZjM=;
	b=4fQV6FHOJqTPLxustBIxkUEmftCT/BJbviN2EhoXMeGFB863869iIqlsfWdUur6HKqx9
	 sy1Zkzsb+ydkJC9V/3bBRJoBsNbMf8pyMAjb6gd9XyKnRr7yifuUW9ZDSF8fMPg84jh5H
	 GAMkFFlp+wPx9KYbilNUGF9s62/tqlDeQ/RLbHQvbeZpBj/kdl6F2QXE2r51if8t1DjS2
	 IlIm8uoYM+41t+DOnUTepwMnQBy6fqosnmJcGNR17aP8gPHqi+7kS9l0BRK65PmrIk7ZD
	 magYIrgFBSunJDjS0fwyakz5nH7/BkAyeoEKwtZ+0cd9VklrzC8lT89RVYWpcyrRPUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=k7kwk6zW;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D16A606A31D;
	Mon,  7 Dec 2026 10:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D16A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=k7kwk6zW
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 93E146000485;
	Mon,  7 Dec 2026 11:41:07 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rrZs4VnZfU6W; Mon,  7 Dec 2026 11:41:05 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id 2502560000BB;
	Mon,  7 Dec 2026 11:41:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 2502560000BB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796640065;
	bh=7jdOgkM8BDsv1fpn8gwGxLzkdl2YbNuCwt52tKQAZjM=;
	h=From:To:Cc:Subject:Date:From;
	b=k7kwk6zW6SXGrnyBfBl1tHv6yawWGYkOAKa9QTpPmfFgiL050l/Agyej/Y51nBXKB
	 VCS7F0Jsf0c2IDf5oue/K+usBBH15s1Ig0F2oQ2WhUV6Sp5h8lz785Agpyfw56hJfr
	 h6ABLDEmnIMS+SfEytcnkLjBOKgeeIaGcoEPwsbj7MZUoIjED/trt++j8C+GG9jQxv
	 bzfHm5bFQjyBVVLLp8ICj35P5dolkC56gF2SpGRdDgyW/6AM5cz/7mf2NhrpvITAyA
	 YCvVukOVDl2esgj/uNQCiStZJWM5ehEdahIcj7ExEQlARluDM3MojX/TaPSnTYmqhp
	 5WI1jteK4yu9w==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id E6CB21800226;
	Mon,  7 Dec 2026 18:41:03 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	potin.lai.pt@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org
Cc: pankit.garg@nxp.com,
	vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v13 1/2] dt-bindings: rtc: Add pcf85053 support
Date: Mon,  7 Dec 2026 16:11:00 +0530
Message-Id: <20261207104101.3113844-1-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add device tree bindings for NXP PCF85053 RTC chip.

Signed-off-by: Pankit Garg <pankit.garg@nxp.com>
Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
V12 -> V13: - Split primary and secondary interface examples into separate
	      examples using standard I2C node names.
            - Place vendor-specific properties after standard properties in
	      the examples.
            - Drop Reviewed-by from Conor Dooley due to binding changes.
V11 -> V12: - Drop the nxp,write-access property as write ownership
	      is no longer configured statically.
	    - Describe nxp,interface in terms of the two hardware
	      I2C interfaces.
	    - Update the single-host and dual-host examples.
V10 -> V11: - no changes
V9 -> V10: - Add description for the active-low level alarm interrupt.
           - Move the PCF85053 MAINTAINERS entry to the driver patch.
V8 -> V9: - Document optional CLKOUT clock provider and add it to the example.
          - Disallow interrupts and nxp,write-access on the secondary interface.
          - Describe the alarm interrupt as active-low level triggered.
          - Use 'const' for the single compatible string.
V7 -> V8: - Use 'unevaluatedProperties: false' instead of 'additionalProperties:
            false'.
          - Fix typo in 'nxp,interface' description ("ready only" -> "read only").
V6 -> V7: - no changes
          - Added Reviewed-by: Conor Dooley <conor.dooley@microchip.com>
V5 -> V6: - Dropped driver-specific commentary from property descriptions.
          - Simplified and clarified descriptions for better readability.
V4 -> V5: - Updated schema validation logic to enforce correct combinations of
            'nxp,interface' and 'nxp,write-access' using oneOf clauses.
          - Refined property descriptions for clarity and hardware alignment.
V3 -> V4: Add dedicated nxp,pcf85053.yaml.
          Remove entry from trivial-rtc.yaml.
V2 -> V3: Moved MAINTAINERS file changes to the driver patch
V1 -> V2: Handled dt-bindings by trivial-rtc.yaml
 .../devicetree/bindings/rtc/nxp,pcf85053.yaml | 100 ++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
new file mode 100644
index 000000000000..01da2693bf6d
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright 2025-2026 NXP
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rtc/nxp,pcf85053.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: NXP PCF85053 Real Time Clock
+
+maintainers:
+  - Pankit Garg <pankit.garg@nxp.com>
+  - Lakshay Piplani <lakshay.piplani@nxp.com>
+
+properties:
+  compatible:
+    const: nxp,pcf85053
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: |
+      Alarm interrupt output. The ALRT pin is active-low and should be
+      configured as a level-low interrupt.
+
+  "#clock-cells":
+    const: 0
+    description: |
+      Present when the CLKOUT pin is exposed as a clock provider. In a
+      dual-host configuration, only one PCF85053 interface node should
+      expose CLKOUT as a clock provider.
+
+  clock-output-names:
+    maxItems: 1
+
+  nxp,interface:
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [ primary, secondary ]
+    description: |
+      Identifies which of the two I2C interfaces of the PCF85053 this node is
+      connected to.
+        - "primary": SCL1/SDA1. Has write access to the control and status
+          registers, including the TWO bit that selects which interface may
+          write the time registers.
+        - "secondary": SCL2/SDA2. Has read-only access to the control, status
+          and alarm registers, and may write the time registers only while
+          TWO is cleared.
+
+required:
+  - compatible
+  - reg
+  - nxp,interface
+
+unevaluatedProperties: false
+
+allOf:
+  - $ref: rtc.yaml#
+  - if:
+      properties:
+        nxp,interface:
+          const: secondary
+    then:
+      properties:
+        # The secondary interface has read-only access to the control and
+        # status registers, so it cannot service or clear the alarm IRQ.
+        interrupts: false
+
+examples:
+  # Host connected to the primary interface. This covers the single-host
+  # case as well as the first host of a dual-host setup.
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      rtc@6f {
+        compatible = "nxp,pcf85053";
+        reg = <0x6f>;
+        #clock-cells = <0>;
+        clock-output-names = "pcf85053-clkout";
+        interrupt-parent = <&gpio2>;
+        interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+        nxp,interface = "primary";
+      };
+    };
+
+  # Second host of a dual-host setup, connected to the secondary interface.
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      rtc@6f {
+        compatible = "nxp,pcf85053";
+        reg = <0x6f>;
+        nxp,interface = "secondary";
+      };
+    };
-- 
2.25.1

