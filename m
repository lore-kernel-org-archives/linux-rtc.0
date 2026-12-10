Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796896967;
	b=Us5FlQE+NDCouUb3ZSComS68yDzqgqoNDIPNd9szMLN9DEIn94MRNkA9asXZJtIFDkDc
	 wkbxV6gmcwAgFrTUp1/8bOjTzbWOk6WEXy7R1Zq352rYFlzds8Q83soFImVI1M2MdOIA1
	 ltodSn7IBkyE2OQygXE9Kzk4cqFnizHBXiz0kJSc7HnxhCt/Urf8eNkIxBR6fpGHxxFVP
	 /y+VIsqFRV+RiTMoKJSjFpHQE/Zc0UDwWBSOTrPK/X/RliiIoKyZHaQzJxoBdj4YJ8mzG
	 yPgF7hQqgxSdeOSI771pAWA0suDtZnIqgX21tYA9XidPy90kAlwgJVizcWtdwER7bdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896967;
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
	bh=d7CgPahSxBhdRjVv1U2txmFQyq5Yp/JVeLKP3lP2mo0=;
	b=QRQ8WNhqNaIEqSoyt3q8YiVGHqQSR+7judGs08Mn5pJciLkoaBphD4D2dKRvUX+D/3oo
	 wZacrWmlA8LkRIdS4q/5MXoW5BCmp72A3S1V58NKPDCJAulXGRMEFPhJG827/+Vk1AdaL
	 pImjC5asMolMSVWeojGiagYRM1UIgfgZ307wDLTNdMwEp8rbjC/fXajPFNtI2WI4glOAh
	 07O5Cj9yv2oxVp6yDNns+jcAemuj78hKXYfiQXaSMxpun3ewYxUWagBQDY50/kuiefxV2
	 lYuWFL/SGkGPUszBJAv0SM3B5+k6pXmBCBIuIbI7W9oyHerBmAfncRzFqPqNWa29cjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.133
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2133.outbound.protection.partner.outlook.cn [139.219.146.133])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FAA60A5BC2;
	Thu, 10 Dec 2026 10:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FAA60A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=Gqdz8m8AaGxCUoqUopk96S7wKVmFcfHCcgDAbTWCQrCLZ5A8EpHUkqnBbSeICUCINmijCmyXsltLhOfDyLUeqvM6eyxXrdeE9P2vq/1Hx4HN9hC7lj1DELjyHVtaPVtuBvfBz8WIebq1UoT9z66cHvzDGS+r9lQB0Aa/oFh1XcSaCzWdx0bOdv2+9dHj92U2ek5Tf6TGy6kxTPuK8BceGp5o93xmf/ZaTHkr2flWuqDatF8Z7P//b6/sjQCu2Hjz2jIno6XyEvWMleygY9EUTtnt1XY8Oq3E6iulnNc3vnZNOz7c+1UVkzH6BWEK52CPruRyJkP871frco3iLdootw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d7CgPahSxBhdRjVv1U2txmFQyq5Yp/JVeLKP3lP2mo0=;
 b=RnGJluE9S6hVfVcme58GLgHmCCcCYcCkDFKAd8uH83NXOG73Q3hT9MDGFbKHWQ0lxRldDfrIa5RUU2xqptcFQhe2sJlhQJ1zg2hjcolwvoEjPVer5HDKJlceVEXYV16bhx9w1Y60b95eK1Ft/LIMh7szSPaHaUrtTRfeVJTZs9eFbFHxucjdje+0GmJwdj9FadYL4TYms3nZP/aYir82wnxL5VsMJBu3PDPPW+hlklE26z/Wy1UF5wirDGcCJkncq//uQoBNmDphS0xIO2+Q1kgV4wvD6ucmuxbWCy93IInZVOsmRIQLoxHigAwquNQIYP1G4DCCQzJgQHOrZgxqQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1261.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:e::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 10:02:10 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Thu, 10 Dec 2026 10:02:10 +0000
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
Subject: RE: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC
 driver
Thread-Topic: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110
 RTC driver
Thread-Index: AQHdcGFQ0WCJdfAp2ka67qAFZNdMLrdWN3HA
Date: Thu, 10 Dec 2026 10:02:10 +0000
Message-ID:
 <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-4-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-4-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1261:EE_
x-ms-office365-filtering-correlation-id: 17123601-60bb-432b-ba9a-08df56a4a7ee
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 psJb6g7ZCcIdw4XRpdiwi5xKpqp66imcKXz6dR0SBAoWKBLnpdzjPivTEjuloVpgOIcQ/IBsEo73nBVcnAcNPnh/WNOyxr2LeaGiTK9+vfDf2GxD/CvygmUirN6qGJIWFXbGEd7zTeHSAEVnoFDAmMM/G5/PMS46ekQt54Eyo0CwPYLzbH0i7hMDdDXPAeEWnTXymi0xg8wn95BxuAIxfW7AKfj2Yt8d3eviiGd2M6heHBKE8xTD5TFWUqN3PtBinF4o2B+MqLO7VAW5IMCPegMtnQELTtU51maXngE6G4S9F+POkD+E7kIEeVq1Jbf/hzgRtZ/zFf5WH7C/zICq0alX63XeSlbOyShgjP9pAZc3JSBe6j4nr+Q9MriuDIuvcR1Q6o4b5WlPHXr7mCse4+IIIl23rWYwE+Q7awMMFipnqgnyGQH4i0VqtD7qZx3Z+67KqqjfP4DvUHU888mIN2aBmJ2rEgLCYNiAQyc5oUerlhM4SlY5dyYCzulXrwhY0TGnHg2+MdIbZhWq/ohfH/5jwTRD17+G13LKr3xz9d1fIMC7Ciwt0zPjOsGUbSmb
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?m2Y3l9vY+ZY+FazUbl9dP/IRpY1N1RlC1HqoqnPJr3RU+bhHz3lQZKF/ln?=
 =?iso-8859-1?Q?j+EZdq2QfBAizxqkvuzDaFm227NWchEzF3r7CIJ85zTU1PKE7Z4yeT5rqu?=
 =?iso-8859-1?Q?6vk7ef4gKXm2KpmhK3iTDhlztnba2DNkKySTbwerQMi0GtYZgfKEiYiUBk?=
 =?iso-8859-1?Q?5PbwDIHIaCG++hb2tSrsz4C15drZQt+1RBWegRzbMUCyfbKndryXKCyYMr?=
 =?iso-8859-1?Q?5pXraI5wZtElt1KNx8j37sm5lu1Yb/tr6ug9Qjt92pSMjHwiMB+mNY+RE3?=
 =?iso-8859-1?Q?34Qe2/diwsS66tTh+ZdOp0/+8W/4+jR95gj5tK2Rh4dlCEHqJ0UZCwr/K0?=
 =?iso-8859-1?Q?3XMlfU0Rx5WTUa7Ncg8EXlHk3K1hN1/5cT/SP2C2vVPMjf+6mimhzr0RGe?=
 =?iso-8859-1?Q?/T1C+cfJ/TmxbPRyRv0rSPutiJIICVTbrpr3mD4dSXoyoH5WgipPc6AQSH?=
 =?iso-8859-1?Q?cbE3AT9eiSPrxEcjes+YClnsU7qRcv/zpPia4N9efjPNgSPvhcPnU6hC78?=
 =?iso-8859-1?Q?onofbj30IlN8bkx38h9R6DnZFjDU3Pnh6CyEfwEwyjAwJiRQP+uqYe2aki?=
 =?iso-8859-1?Q?wVCmn+pfyGJj5mdsqJVAIpKK+FZdghTXcJ92up7Ir0acTqmnlV9e/0yue5?=
 =?iso-8859-1?Q?SQGQVHgHDZ/KIik75hBF1AuiwuvzPXPlKYi8ne7h2U5XDQfIMKzDgeJESt?=
 =?iso-8859-1?Q?jeLuFjIqh2VtBkjNDC8ixBsveHMcAYT7AIfm0Dfbp/x4+Bs3gqDgS4jnGg?=
 =?iso-8859-1?Q?cEm6fbXaSb3FIO1QXmcw1SbmVpWwARwjrUmkkgpe9Knoc2NkHOj33JjIWL?=
 =?iso-8859-1?Q?T+zNYlTVU4JPEVw/EK3pz89mn3i7GZgJghae3hWK8DFkCAUO4DY7+mVVCB?=
 =?iso-8859-1?Q?f9GaskIOtkEgOeiyLFOwqYOUQWwazFlbkmrzMagbK9KXxdou4fqi8hWA1c?=
 =?iso-8859-1?Q?sjx3TPB4IOPZI72+PdbBDXj1StFG1OK9Ec//H03e6dbxo0KeuC5gB8v62K?=
 =?iso-8859-1?Q?/iahWzKH1vMIJe4PGCntlNDwc6RWU7XW0A4Aibd6w9XuSpnzn7b9v/q47r?=
 =?iso-8859-1?Q?zySKvE/raTm3jjhwyuQGHkNeB+UdV/zqwhgFYiFcfTsLX7+cWg51xXQgqj?=
 =?iso-8859-1?Q?552v2TZsLDg84jfugehWEQnzJIstVcbF/+kkWXmWOzUrqlwW9tZwXbrPe3?=
 =?iso-8859-1?Q?qN244SMOtjmO6MzTNAhLGBwe0VSbSsxnlY1wJjd8286UbU6yCV79dzVMel?=
 =?iso-8859-1?Q?oS5Yx2lcf3Ec3mN/sA+Wgw8nc8/+9RSKU1QOyRA7BHllgq93laXFJKNWMA?=
 =?iso-8859-1?Q?EqnGzsm02VnI4imrQhlAA/bBiVdMoTDeANd3/bQjbux2bspOhWhMXkkMbg?=
 =?iso-8859-1?Q?t5vnQ4C8r1s6UdRQ4fY4voRu3FLCReCVRVoO+mn3VRUEcKWGY+3lRbiQxM?=
 =?iso-8859-1?Q?4WGoXivbs09Q37+eBr2XB5Lp5Pp2UYPykx1t/KKF1Ka9FGUafl7e/FHO3j?=
 =?iso-8859-1?Q?385+fZvDMPS3WCxkg/vQP5KTqUoVWBHikTqUNB22Uf5dZcuz3GLuyiI2p9?=
 =?iso-8859-1?Q?BkWlZEu+hq38x1mC8IznQrSXFSSKdYrlDQlz6prUlAkg+xhpPQd+FPCRGZ?=
 =?iso-8859-1?Q?MmKEuPOrOPrmlHcHRBXAw2szt07+TXsiDO2WIpn8xSSF6Q/WIWSnVvr8rd?=
 =?iso-8859-1?Q?urqPLmJ90aPCbpGCjAfMSgR5HaBxzr4RHe1nYAHKR3tdJRAamiwRkwrUM+?=
 =?iso-8859-1?Q?y55mgwfO83SmiPNCB4GeZrOC2nXGFayicxfSyfvuXJDopoJT2HMpfItaWa?=
 =?iso-8859-1?Q?h12nZ2Vi+w=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 17123601-60bb-432b-ba9a-08df56a4a7ee
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:02:10.1770
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: F0VT+kgKbk0w+BCheO7yQ3y3rNbEaWDUEEhhJb8pXegmbGD7MQkIcsBBJQCLHqOKobJzwB6y4DT9keDp0xMx+jrFTgdXxX3h/LjqNVtRJSU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1261

> On 26.11.09 23:45, Owen O'Hehir wrote:
> Add myself as maintainer of the StarFive JH7110 RTC driver and its bindin=
g.
>=20
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> ---
>  MAINTAINERS | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index aa647f5d3..2ee86a46c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -26877,6 +26877,13 @@ S:	Supported
>  F:
> 	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.ya
> ml
>  F:	sound/soc/starfive/jh7110_pwmdac.c
>=20
> +STARFIVE JH7110 RTC DRIVER
> +M:	Owen O'Hehir <oo.hehir@gmail.com>

Thank you for upstreaming the JH7110 RTC driver.
Could you please also add me as a maintainer? Thanks for your great work.

M:	Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal

> +L:	linux-rtc@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
> +F:	drivers/rtc/rtc-jh7110.c
> +
>  STARFIVE JH7110 SYSCON
>  M:	William Qiu <william.qiu@starfivetech.com>
>  M:	Xingyu Wu <xingyu.wu@starfivetech.com>
> --
> 2.43.0

