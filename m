Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631012;
	b=aLoJujyCF0PESxBEsnGVYVadTSUEXvvVgInjv87P+CffAm8IYi2sqXSH9R3/mm3jBj1d
	 so0OIxV1DMETrm6ED8+E+h0ik/ilIwTkdVoFyDz7+F2Hnis6TQvqYuOxzTilTbBdLu8QW
	 mBxlmtqDN+D42IjavFjdcGOx5Xfe1bLq2kzk65XRvFoMRBvyR5UcyueY0r7+ThLvAP1ND
	 QLMsawIAdSHZcetLq0i2+pVqJMnrG0q9pHEgI4cV9Da1rmDaomKJfygKKqDAoAURcv5ql
	 TZtpsSFMYvKf0Of8IBuDYXji+mMCPdjcBAW8F3lfdsQM2ahVxovbVJ20HRKqs4XFOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631012;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F6QyKFkXBPipEOT9EqnnKzgu5twD8eIFEKwbeH59ClM=;
	b=zz6RdNfy2iC7E4USomut5CWLiRs1pPK+MiJ8+NW9njq4cltTnkoiKWG2H9LAYxs1KpeQ
	 8Jj/f23pKxt7Hbz1FwoaHxmjXRDiOLVl9l9myhrqu8qt5AW5RBE5HuJljDGijQyZmHVOy
	 e6vVVHS9mwav8KBauGVOtGqNLxIyhlMhO7aWmKXu5p1Jg/8LBbetC9TH5FqWu3zgnTlj8
	 ZVZhh6gmHRkeJZfnQR3o7qAYo42a2OHo9jsO0ze7RWoDk3NHrLok7N8S6U9ZjkRdbPwXe
	 9Zpml3U6H28+BK0KmApVrdHurHY/ixQDu+lEC9cXVqApJAB8dVM2/lMuUmk/Xvl50gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b="NeI/tTVh";
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE639606A31D;
	Mon,  7 Dec 2026 08:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE639606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=NeI/tTVh
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 35E56600048D;
	Mon,  7 Dec 2026 09:10:10 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJhoB6bAx4c7; Mon,  7 Dec 2026 09:10:09 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id 21EAF6000484;
	Mon,  7 Dec 2026 09:10:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 21EAF6000484
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796631009;
	bh=F6QyKFkXBPipEOT9EqnnKzgu5twD8eIFEKwbeH59ClM=;
	h=From:To:Cc:Subject:Date:From;
	b=NeI/tTVhGhes9AngCoyOQf37Jy+OWIoo73iYnpAx/1g6HyZ0uFD4Q12P1QJeQgO8A
	 GqlZZxxOG3PnPk8p47eMe0nUbfsh8omhROtODCtE6sU78VFoV5siSIDGJ4P+JiaaN7
	 +ZLMVmC9RfN61O2NDYl9d5uWUZ9woV+Wn6Em721t10z8sPEK/4ixxXMQUPgSXKyiNN
	 LCqoRxNPXHYk/GWTFmoTEYP4UkvTt/8tHMURooir/E3WTQKfmTyEP+j7wPpzL+TbnI
	 /L28MFxVkHXS6sSAfGe51g5eZhV4cXJlbdvDeEIvNPWA2LyWdGGtVUy2DON4sWn6ZS
	 lJSwNfdFTAO+w==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id D8F5018000B6;
	Mon,  7 Dec 2026 16:10:07 +0800 (+08)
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
	Lakshay Piplani <lakshay.piplani@nxp.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v12 1/2] dt-bindings: rtc: Add pcf85053 support
Date: Mon,  7 Dec 2026 13:40:02 +0530
Message-Id: <20261207081003.2902219-1-lakshay.piplani@nxp.com>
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
Reviewed-by: Conor Dooley <conor.dooley@microchip.com>
---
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
 .../devicetree/bindings/rtc/nxp,pcf85053.yaml | 113 ++++++++++++++++++
 1 file changed, 113 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
new file mode 100644
index 000000000000..a45c28afdba7
--- /dev/null
+++ b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
@@ -0,0 +1,113 @@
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
+  # Single host example.
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      rtc@6f {
+        compatible = "nxp,pcf85053";
+        reg = <0x6f>;
+        nxp,interface = "primary";
+        #clock-cells = <0>;
+        clock-output-names = "pcf85053-clkout";
+        interrupt-parent = <&gpio2>;
+        interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+      };
+    };
+
+  # Dual-host example: each host is connected to one of the two I2C interfaces.
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    i2c0 {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      rtc@6f {
+        compatible = "nxp,pcf85053";
+        reg = <0x6f>;
+        nxp,interface = "primary";
+        interrupt-parent = <&gpio2>;
+        interrupts = <3 IRQ_TYPE_LEVEL_LOW>;
+      };
+    };
+
+    i2c1 {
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

