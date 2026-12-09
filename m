Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804719;
	b=Ub33B03ISvaNgxefFOrQvlQ399nRGR6yVAKUfnNdlzU+xEDEwNfDjExt7367ryS1p+Bl
	 +rGZIq3sE46CduLJ7Scfub7SzE5FZGlYfpWAoqkJUNSZrpcO96Hq4Gr4V5/xEtyHgyEzr
	 NQ1x/qzcYkPdAZkMHKlnL/SrEk53r6T11CITTo137AjfMXw0X/aLvx2ZQ33lA37SzGbHK
	 ogPqF6Hfhq0VqYjQzo0mKaZ7o1ffP9Dp9VvJ0Qcyy1DTh+/Ii58OfhK9jjf/oJxkGw1lm
	 +YuO+iMjdjUCZWk/rSx2aXSTGFFw2lFk5UDs7FyfQm33pQz3cm3hi4h25an3jxLbGHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804719;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=opJGRRTjmVCu+4adWEuQJZo+8Na4v1WlweCuI06EzWg=;
	b=j6ag+Cjg3Uhxflo9v3JzLKNZyUSe5ENHvEeEyFU1+WjIEr63nZsZoAX+iT1iZaSifxQz
	 NM7W+4DSUxpneUoTp9yZo0Em2ozJZjrXRTotC6asHEkTrAji6OC+KKZV0TttuBk2qzUOf
	 jOt1IsHbjUwdxO+5md9iq42XIyjg9FlrvwG2MEmAhzt9rWlxs2SBeM/255rxsXEiROBfX
	 a3Afhpo7h5qXOdXivYwSw8QbdM8mOl3P+PF3/rYUAhGIuzzlcl0YSmfHjjhClwsWtvZW3
	 8kroz9twsl1v6V0//mZqMkLjUci5UVxtMLHwT2Fu4c3Cg+WhpkWDtM2y8DtgZJ/k3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=a2pPrx1S;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E5A606A334;
	Wed,  9 Dec 2026 08:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E5A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=a2pPrx1S
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 74D0C60000BD;
	Wed,  9 Dec 2026 09:25:17 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dW_Ony3GXsEq; Wed,  9 Dec 2026 09:25:16 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id 0AF22600009E;
	Wed,  9 Dec 2026 09:25:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com 0AF22600009E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796804716;
	bh=opJGRRTjmVCu+4adWEuQJZo+8Na4v1WlweCuI06EzWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a2pPrx1SCC/fAJXhFr3lzZNnun12/2gbeUBbRPvBcK9jgD3U7mWf7XUAeo2IViohf
	 mn7Pb9/UHRszDM47f0Wt8TkQ2dXR4+dheFWvYgyf5d1K9mAPcG6di7gi3RcC/scXOU
	 Mc6mweQj9jKpRKXsUEK/8NtLLFBNbVYasC1wx3W0sE/bHhTB0Bk4FdbhOGZ7++anBJ
	 9gLIIXzYTWjpi/UKZxrPY1cWmoDgFd58II9cRPdjSuQFKTiQovOG1sVcuDUbBRA13k
	 1R+ZSfQhGwSlY6A/mudFjpNsV11/nNLZ/2NdTK9Em/scrUzFmcbLRGBNG4UdwbavhY
	 jBvuovKJNJLdw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id C82151800229;
	Wed,  9 Dec 2026 16:25:14 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	potin.lai.pt@gmail.com,
	changhuang.liang@starfivetech.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org
Cc: pankit.garg@nxp.com,
	vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v15 1/3] dt-bindings: rtc: Add pcf85053 support
Date: Wed,  9 Dec 2026 13:55:06 +0530
Message-Id: <20261209082508.2006858-2-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
References: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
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
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
V14 -> V15: - no changes
V13 -> V14: - Drop unnecessary literal block scalar indicators from the
              interrupts and "#clock-cells" descriptions.
	    - Add Reviewed-by from Rob Herring.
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
V3 -> V4: - Add dedicated nxp,pcf85053.yaml.
          - Remove entry from trivial-rtc.yaml.
V2 -> V3: - Moved MAINTAINERS file changes to the driver patch
V1 -> V2: - Handled dt-bindings by trivial-rtc.yaml
 .../devicetree/bindings/rtc/nxp,pcf85053.yaml | 100 ++++++++++++++++++
 1 file changed, 100 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml

diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
new file mode 100644
index 000000000000..f32f11653b34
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
+    description:
+      Alarm interrupt output. The ALRT pin is active-low and should be
+      configured as a level-low interrupt.
+
+  "#clock-cells":
+    const: 0
+    description:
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

