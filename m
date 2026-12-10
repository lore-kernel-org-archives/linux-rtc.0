Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895667;
	b=iB1BPhrcddkzZrkIz0CWouQoS7SsOA+Sy/tepwgDti7gXepMN1JCyIV28Cb5/7yon8TR
	 yetWEwu75Kz1tFtNezWOPbWKE5vQdYZP+kStimnlaclen/RZMVZ3r+aqgP3ieWu6yOcse
	 VlM2wgdmZAccJhBPYGZp/ian7kPCql9A2530tEKAuwUED2XL6cdVq/KbGtXom/CuuBZiM
	 ZHPnrRtIiScD7mmSxwfAq0hC5MOlzGfCsoFOP/I7hAGQYIvoZ2WKRR3ZiMlrSMq5pPvqT
	 8tSwx6N5YexA6l9S8+tKm91OsKgjRU5mlxiedoPmWFJw7HgLCnuvUiwU8Fm0XguS7AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895667;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zmVHpViiJSjI+kkWwWI9RkqbNtLGrTXvl8RNQU+8gNA=;
	b=W9Q1IDKocFQ+wkulj2G855TPK7yipsI7tGdT8InmxRtMZtOWCL4pBGcbmqiOX1GB/GCy
	 0u6yM2xm39NgqI15UXNj5YdA0ES745PNZfFXWQTqxQ5+cIwmBfEFDY92dxjgTjTxGB+I5
	 A6BE6yszfibXhMs2JUzZ53xxbFFVLpDLYctueSk4jmCCPmbqseny/2B8oBJidXWAvS1e4
	 C5e3RWc7PWQDX1iMwI45rFNCIwGwkZr0wcQHcpKI95OOyviqWVnFZDg00z95m0CY3+IPo
	 9jXSouzpF0rNiU1Es+aYKciSb/Fa4yTNbSVgsn+vyoA7lJGoWrWz4oevEoKGJ3B3Jyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.111
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2111.outbound.protection.partner.outlook.cn [139.219.17.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FF3606A31A;
	Thu, 10 Dec 2026 09:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=ekqL0xLVZeEA9dqfDy42sKtfzcHZ0rhtdnVpRFrT00sZKTV9Rzd3HCe33Epk/YTvLpEeW/zUnyVGw+R6YBeAmB0QAbK0WprYQLxcjmAAacrXiOTQHMbGRLKw0/5OLajbFDDf1HYvegbOst3w5NkAAWCLjPrvdnSP7MIB9lxOP28/8KZeverCBCv1rbMZITBLuC0tHS/T+mLdcrgOVjaUBw07TqNVs91+e5Bb1XCQeNu7GN7RJprUk/lU5tHUY9wVqjieNhqz9ghg7KaS3bTzv0UO6yO+wc+5Ezhcms2ISQvydVX1/jhxw9uKnjbeeWBExv+ZYJcDfb1rYdocOsewwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zmVHpViiJSjI+kkWwWI9RkqbNtLGrTXvl8RNQU+8gNA=;
 b=QD+5+6lNbWNpi+npr9D0Jx0N2KLpzkZSp2lD3QYjEOHS0YdqwifS4suh4sqPRqEV1EZ+Pnyf7KxK01Bs+JtILpC7gX9nXcagfMFs+vT5UxaZv8vf7TQRJKPZFbY84EjD1+y1KUIJDFn3tMNo+dwLkp/Et52imd/AMek4eAlqmUnwVdkzaoYimrg9Z7mm3emiRn/XzImLpcxdyzRVwsQ5kX72ZeKa7GrrwU9oLy9Sai6CkkDouHkTuZMeudw/+pXzo/DFQHwIhwhpW3TD6xb+Uozlqcf/0f41icjvrQ5h2dKmn+JDSCDoVNWElTFxY/w+A3PklwAnkm+qG6vG2iPuoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1262.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:e::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 09:40:55 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 09:40:55 +0000
From: Hal Feng <hal.feng@starfivetech.com>
To: Owen O'Hehir <oo.hehir@gmail.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, "linux-rtc@vger.kernel.org"
	<linux-rtc@vger.kernel.org>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Philipp Zabel
	<p.zabel@pengutronix.de>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>, Conor Dooley <conor@kernel.org>,
	=?iso-8859-1?Q?Uwe_Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>, E Shattow
	<e@freeshell.de>
Subject: RE: [PATCH v3 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Thread-Topic: [PATCH v3 1/4] dt-bindings: rtc: Add StarFive JH7110 RTC
Thread-Index: AQHdcGFOJDGouIqDEUu3uk7SyUim/7dWMlTQ
Date: Thu, 10 Dec 2026 09:40:55 +0000
Message-ID:
 <NT0PR01MB1102A9DE1D1F929CDBFA0A22E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-2-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-2-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1262:EE_
x-ms-office365-filtering-correlation-id: b6bef7f5-1e51-4bc8-d74d-08df56a1b05b
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009221727099003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info:
 fE38/8knyEfkvVCGYPvw/y/pXVl0lfw0wyjmv50omcctN+IamV9keYzA+8HYfR/BWvTv9rpOolkt/5KXzaxH0DRl3pPga3rItANf+nPp/VJSygnasCO+rLwi0IUJI0cNn3hwx7CsU/DwshD/KriLNh06KcK8sp29zbBdJp7APLnzl9ojXWYazBY+tBIa/Qnro1kEIDESwc96NXwMW083l+kKs6oM6m7F8j+lb/TqoaCRJdb12w5aXB1sllqA8+ZUa8u+Lp+79ICc1275L9tXB2yqXxHSHFbfsVqyG8hNM+IjMw2Af13vdBWP2fYs3FXNySdKCcydig6eOgKiihJK+k8NIndLCG/P2YY2DcgMZR4Ofq93RH5s8LGq5OHI7R1/EsNfZlVmsF9IHuPkMTxpp88LgghRY6r7X3FEhEjnn0AAasqIUpXVF9noEi2zfm7C4/U/Vf0HmsdP+s7zwt5VvYTC3fdF9JurQjzVWBGCPJvU6xUdBqWciqsgPo5hQFb4n+nW+Du5/hSH3pbq5SQi34qlQsxtnYA/ERMAiDIPmutGn2CXV8OJYRfTdWI1B+9s
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?54s6DRGP62tDIETDaPTubb+xs9qjw8pBLYsPSz2ijDtKXVYcXQesQQBvNx?=
 =?iso-8859-1?Q?3TwEt8+hU1OxOB2z17aFF3N2SrKoLw9foo5xsj81VEX/KzPtZkWkyt16xO?=
 =?iso-8859-1?Q?F36k81+wwQoY4K0Loc+3wcqf8j72Ix0pVKjHnQMYaf+p9GkhzOTG+YoSyI?=
 =?iso-8859-1?Q?faPKxt8t8eazlCcgeAZyPYrPUcuGQHCIXjtASYocapdqVv9euriZd2D466?=
 =?iso-8859-1?Q?ozYliwyTJlEDiLZDSY44WJF7EFLrsxr0a0Dtdf346N3/NvjcrbK4SH7ajr?=
 =?iso-8859-1?Q?KjlkHzpqJnx0vgGLrA1XdGSPa626v4oOa9yUu8m29wfJvewBOUajuiRYTL?=
 =?iso-8859-1?Q?nRX4I69pp6NebiQj53lqT6DSXxNrUnIeD/cE7S4UZKmV/LmtuGPllRfy9B?=
 =?iso-8859-1?Q?+dxdd7g7RHEPdT9iaH8Kalf9Vzrt1Fm1t6atWYPByWD99eBbuM/IiayIUA?=
 =?iso-8859-1?Q?5e5kFLOM7dL6k9iZyiaX0lK41SMkd7w/TNGjnlXUNYyaYMewT9ZXY1gHu7?=
 =?iso-8859-1?Q?YlrYw2tTyAHFy8JdIm5LXf7zIJFBPu7SLNNdYSQW+FZmNfcdh4UVnEJ3IU?=
 =?iso-8859-1?Q?hxHxC4LqvBPQ+UsRO5JJFYUrmEmo6BOS4GWMBl0Ynd3Dmhdp9QQAHbx6f4?=
 =?iso-8859-1?Q?sHAFYV9QdBQ2wTrIETA/VouKh5qHu1aUmUp8kURAx+vMd4uQvRM/X0af+u?=
 =?iso-8859-1?Q?7F3tuwNMU0VasV6MeFANb1pe0UwMPrALudTkxeAmHlikxVPNoo2fEHQZtd?=
 =?iso-8859-1?Q?q+Z908zu6G4fy6Egmzy9XfUum99LcdTecmJ3VfwnhLIsQAAdqZJ6PZ3cmD?=
 =?iso-8859-1?Q?3k+kuP8F5nVx/QefLrpFX1bOmj/hHWIjmOAfbM+GsPSKZ6C8c8KmxNBFJY?=
 =?iso-8859-1?Q?c5+IZ+msSkhIkZeyL55Z758FXz7BYH+OkdAG/R9399wljdxd+vSj6Jn5/F?=
 =?iso-8859-1?Q?Lsg3pR/T/ZwcU793FodzK0mFh7g56TQqrLT+AKf+3uW6X9ftOC0Zo2Mpsv?=
 =?iso-8859-1?Q?wuMzbywRIL+UjsURPt9dKMHKx3whJFCiKR09uCO7hZXrr4FjueUiWdy0Qw?=
 =?iso-8859-1?Q?1khJhE7dbtDrGR4TEWBsx7n0MNNALsWutBYjVt+TiCBdMCnNEddm/mygSs?=
 =?iso-8859-1?Q?42tJYXGoxipj3mvwnwZ99yM/CTMhkULI7F5o6LOog8iVgLRtuaRSZPkJ3V?=
 =?iso-8859-1?Q?OhzbGa4NlY8kU+jicU0Q8hJTLhsNg/0acWp2z/zGH3905mFwevqtb/klCw?=
 =?iso-8859-1?Q?nK5UcVWQSmBCK0Aq0O8BS7cxuleJtbpfgvVi269sna88em9Zf98l3uYpCO?=
 =?iso-8859-1?Q?lGecjQVI2U6HJ/ge9YuMUUMERKPvMwND6+eBjubKu2V/TeA9QaXVsAzXYY?=
 =?iso-8859-1?Q?0A2Xv91umMH65+gT+3PYAOb5SoL8c6+uL9u32U7zVJ2A70EN0vvm8wMoil?=
 =?iso-8859-1?Q?qFXKsrGXWUtlY4fwkYeVLXv1yWtTYZ8YwpnNYf0TnJaVoTXQKvdN+IOEt5?=
 =?iso-8859-1?Q?Wqrz7sKsdnM75FtR5WRGIYhIc7EDBRF3viIREh4ZyrLnHQBvx29lXq/h95?=
 =?iso-8859-1?Q?iPh7fF62qtJdtvU94xSejCX9/h2sycxncE62exJ4ElNVg9Cr0cqMBUs5Up?=
 =?iso-8859-1?Q?0SPE0p0rhgyOYpiWoE6fOE8cjo3uMsz6/XqggzU+i4GQksZqqg/4zthSui?=
 =?iso-8859-1?Q?zluEPzD7qM4Z/kY0nrmnrUqrolkLb3wSpnkX/3jTj2u/W5Nx87iAgowgDJ?=
 =?iso-8859-1?Q?u1FmR7AlXflD0yxYlZntz4xYCzElB5EqFT/iS6qDe41Mmrsg1qNdCJyJvn?=
 =?iso-8859-1?Q?XWt1bbsDVw=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: b6bef7f5-1e51-4bc8-d74d-08df56a1b05b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 09:40:55.8031
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xwVJp9XcfhyWAxzotuJDA3nKu+fjeLhn/6vnUW6RnPZzwhuL3bxDJi9r0TC0cGNA7UyDmT5MfoISbac+5eEh5Os1+9Tdp+coPK2HdZ/5NCI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1262

> On 26.11.09 23:45, Owen O'Hehir wrote:
> Describe the RTC in the always-on domain of the StarFive JH7110 SoC.
>=20
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../bindings/rtc/starfive,jh7110-rtc.yaml     | 85 +++++++++++++++++++
>  1 file changed, 85 insertions(+)
>  create mode 100644
> Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.ya=
ml
> b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> new file mode 100644
> index 000000000..a88ab91ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> @@ -0,0 +1,85 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) %YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/rtc/starfive,jh7110-rtc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: StarFive JH7110 Real Time Clock
> +
> +maintainers:
> +  - Owen O'Hehir <oo.hehir@gmail.com>
> +
> +description:
> +  The RTC in the always-on domain of the StarFive JH7110 SoC. It counts
> +BCD
> +  time and date from a 32.768 kHz clock and has an alarm, a frequency
> +offset
> +  adjustment and millisecond and one-second pulse outputs.
> +
> +allOf:
> +  - $ref: rtc.yaml#
> +
> +properties:
> +  compatible:
> +    const: starfive,jh7110-rtc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Millisecond pulse
> +      - description: One-second pulse
> +      - description: Alarm and calibration events
> +
> +  interrupt-names:
> +    items:
> +      - const: ms-pulse
> +      - const: sec-pulse
> +      - const: rtc
> +
> +  clocks:
> +    items:
> +      - description: APB bus clock
> +      - description: Calibration reference clock
> +      - description: 32.768 kHz counter clock
> +
> +  clock-names:
> +    items:
> +      - const: apb
> +      - const: cal
> +      - const: 32k
> +
> +  resets:
> +    items:
> +      - description: 32.768 kHz counter domain reset
> +      - description: APB bus reset
> +      - description: Calibration reset
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - clocks
> +  - clock-names
> +  - resets
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/starfive,jh7110-crg.h>
> +    #include <dt-bindings/reset/starfive,jh7110-crg.h>
> +
> +    rtc@17040000 {
> +        compatible =3D "starfive,jh7110-rtc";
> +        reg =3D <0x17040000 0x10000>;
> +        interrupts =3D <10>, <11>, <12>;
> +        interrupt-names =3D "ms-pulse", "sec-pulse", "rtc";
> +        clocks =3D <&aoncrg JH7110_AONCLK_RTC_APB>,
> +                 <&aoncrg JH7110_AONCLK_RTC_CAL>,
> +                 <&aoncrg JH7110_AONCLK_RTC_32K>;
> +        clock-names =3D "apb", "cal", "32k";
> +        resets =3D <&aoncrg JH7110_AONRST_RTC_32K>,
> +                 <&aoncrg JH7110_AONRST_RTC_APB>,
> +                 <&aoncrg JH7110_AONRST_RTC_CAL>;
> +    };

Reviewed-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal
