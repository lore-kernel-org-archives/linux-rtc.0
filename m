Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680541;
	b=XOE9lKpGA0p+NL3m4hAMzVlNNVh3tpx42Ep/Wr6HTtNTnp1eZUH+/95HgqRmp2Kw1MFZ
	 SptECeP1CwPe3WtL4CHGd/Szs2f0yNXeTxxj17ysASPN8z2suIQSwPkyJkb3Q5LPxCHmU
	 f9hRBZiQ/8oyhf0f3+EehXsfMGEf9WXGWhxNwwr4faMsv9DU7osI30LjjL9a+mftrqlpZ
	 CN0buEjRtbpJA5RI6XtnvDlKW6GFA10O9sN49oYvfuHs3skrtKKZH/C04hxzT99q9YGI7
	 27wadftZTMm4XK/TF3+6JYmSUfpdcNSwny89sdq4IT7SdSVaKe/YdWEkVJKN9nXuq6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680541;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6aBpHozBLvCPyU3uWuGrwuiJ1dsOAeDCyy551JeMK8I=;
	b=TMmdQBhW41a2KAkREdWxxn18O6KvKlACmtMc3b8bKZyfreKvO90X3nFavusYQFqo1/qE
	 XlBLQ6aJkz65bauBxBdGJhEffX11J+VSfus5AZl+8RFW8/9Q+smPqesSmG6hrZcNzBeBA
	 6R17W2AneoxkczLNg5EZQWlY0+ebQQGdkFGjY38OFx9/hjs60glj/S6cqmVdAbN4hKYD3
	 +Pr2+AmkS6ugd7k/GaPoLKMDiB/OB4LW3/33x3quuYo6nLRWP9PbTrje2sk6XkC/Uwqi9
	 86rT5hW1jPJd97MN0GTM9FmtZ5ZfgKMBj5VBs09Q2ucw8AC2VYaJ0RXmpZ9FcAsSL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXdMGS7+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D155E606A31C;
	Mon,  7 Dec 2026 21:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXdMGS7+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725F51F00936;
	Mon,  7 Dec 2026 21:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680541;
	bh=6aBpHozBLvCPyU3uWuGrwuiJ1dsOAeDCyy551JeMK8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lXdMGS7+4pia/JZ8PstN6HPby6v+iR/HsOM6oHT6O4x6oUpInRf5BvFwdQFCFeIWx
	 o/GUaeNTApzWgyW6AsIs8Y8ab29qM5ooZU6KIjpxnvo61D24leoC2XgUQvfkjNQMVV
	 khxrYiaUyR2EdbUd37yD/JWm0f8jMuGF4f4bOoEXTL3t3hLWbX9j3MyMQJjs8alX+2
	 xVkqkllT8fSQ7HKj7nM/CvOPHrwH552361tkVc3znaz7DgmKOTuT98lMbQGaYwGH6G
	 R4N4JhMuJ6WGg8cJ0PGScj6tLcDZ7W4SurdxpaoEuRVZpCiNmIKOfj1aGHmqLxc9FD
	 7LorxLj+pBtFg==
Date: Mon, 7 Dec 2026 15:55:39 -0600
From: Rob Herring <robh@kernel.org>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, potin.lai.pt@gmail.com,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
	pankit.garg@nxp.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com
Subject: Re: [PATCH v13 1/2] dt-bindings: rtc: Add pcf85053 support
Message-ID: <20261207215539.GA3434397-robh@kernel.org>
References: <20261207104101.3113844-1-lakshay.piplani@nxp.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207104101.3113844-1-lakshay.piplani@nxp.com>

On Mon, Dec 07, 2026 at 04:11:00PM +0530, Lakshay Piplani wrote:
> Add device tree bindings for NXP PCF85053 RTC chip.
> 
> Signed-off-by: Pankit Garg <pankit.garg@nxp.com>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---
> V12 -> V13: - Split primary and secondary interface examples into separate
> 	      examples using standard I2C node names.
>             - Place vendor-specific properties after standard properties in
> 	      the examples.
>             - Drop Reviewed-by from Conor Dooley due to binding changes.
> V11 -> V12: - Drop the nxp,write-access property as write ownership
> 	      is no longer configured statically.
> 	    - Describe nxp,interface in terms of the two hardware
> 	      I2C interfaces.
> 	    - Update the single-host and dual-host examples.
> V10 -> V11: - no changes
> V9 -> V10: - Add description for the active-low level alarm interrupt.
>            - Move the PCF85053 MAINTAINERS entry to the driver patch.
> V8 -> V9: - Document optional CLKOUT clock provider and add it to the example.
>           - Disallow interrupts and nxp,write-access on the secondary interface.
>           - Describe the alarm interrupt as active-low level triggered.
>           - Use 'const' for the single compatible string.
> V7 -> V8: - Use 'unevaluatedProperties: false' instead of 'additionalProperties:
>             false'.
>           - Fix typo in 'nxp,interface' description ("ready only" -> "read only").
> V6 -> V7: - no changes
>           - Added Reviewed-by: Conor Dooley <conor.dooley@microchip.com>
> V5 -> V6: - Dropped driver-specific commentary from property descriptions.
>           - Simplified and clarified descriptions for better readability.
> V4 -> V5: - Updated schema validation logic to enforce correct combinations of
>             'nxp,interface' and 'nxp,write-access' using oneOf clauses.
>           - Refined property descriptions for clarity and hardware alignment.
> V3 -> V4: Add dedicated nxp,pcf85053.yaml.
>           Remove entry from trivial-rtc.yaml.
> V2 -> V3: Moved MAINTAINERS file changes to the driver patch
> V1 -> V2: Handled dt-bindings by trivial-rtc.yaml
>  .../devicetree/bindings/rtc/nxp,pcf85053.yaml | 100 ++++++++++++++++++
>  1 file changed, 100 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
> 
> diff --git a/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
> new file mode 100644
> index 000000000000..01da2693bf6d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
> @@ -0,0 +1,100 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# Copyright 2025-2026 NXP
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/rtc/nxp,pcf85053.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF85053 Real Time Clock
> +
> +maintainers:
> +  - Pankit Garg <pankit.garg@nxp.com>
> +  - Lakshay Piplani <lakshay.piplani@nxp.com>
> +
> +properties:
> +  compatible:
> +    const: nxp,pcf85053
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +    description: |

Don't need '|' here.

> +      Alarm interrupt output. The ALRT pin is active-low and should be
> +      configured as a level-low interrupt.
> +
> +  "#clock-cells":
> +    const: 0
> +    description: |

Don't need '|' here.

With those 2 fixed,

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

> +      Present when the CLKOUT pin is exposed as a clock provider. In a
> +      dual-host configuration, only one PCF85053 interface node should
> +      expose CLKOUT as a clock provider.
