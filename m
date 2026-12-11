Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969339;
	b=NBqjNH2naUMcBjRKk/5wa8NmG/ieisFezyzoEVcY2fKVrc+/9JaeSfqmLBjfmkJ+ZuHu
	 M1EV74pUZWev34bMDXObGzhr0TqRoV6GiG8YA/aQKtCmEKE7+/ffTxgDTZsrAV3nVZI8U
	 kxOHB30Gj5hHm5K/GSnRe0LC73RmG0VLDCL0Ef6aocrXCZlOwp6Lw8r1mGWICOqXvmx/2
	 6F1Hp/A8dzoqm5P2uVKYjEqoXguOdrQwGEYWQqz1RmUw6TOjPivTpXm5C7IgTjVb2AHyr
	 4B9ST3TCj8MmcAohvRWUfIT1IxAhiyGRckvye2M3fsLYa5q8WYKes8EeSea0A1tWZRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969339;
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
	bh=oeGQlkfhJvF/eAjtLxdWAREU1q6fZSdPNDde0dOLvzk=;
	b=n7g88E7xIExU0wDOxcXDkv0eeDCUUfonnBNg3blwUeU680IKeBXG0PPDZ+E/bRnmyqs5
	 g2xlxtUinThqr33VLPPHHtlejleuGFg/3UV4exccuDEpYXWZdvFIxg62vQHinkAQvLR+L
	 Y4/rdIl0LoBgIXk0QUwxnLH7VETpnEeC83eG7+moAuPXiZ1puJmH/t1VKxVkmTsnaMWOv
	 Z6qhkIaTkIAV96nSbg8TK4v0E/rJh6T2L2vEsYCt5Ritr1puDZjjAaZhY6A5c+Xi/Dkpx
	 fJcq6kDt/TWmnmTrHhaoG6bqf2nxxCk+GM7zLmsgPOUorqf8zDon2XHKaysTlimZxJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.111
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2111.outbound.protection.partner.outlook.cn [139.219.17.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9E1606A31A;
	Fri, 11 Dec 2026 06:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=V7FKR7Xx8V12X0PXea0d0mKDRN4zG1JjpPnKobNZ3y9CNcNEu+pxrBLJUQogxye5fzz8HEQLX0fLnDdj9M5u7fj2F2nhnuCDADvnhsy2YQVGvr1lCVRQd8IkWRkoS4OZJFUFS6RSa7qNApv9HcvmQ5VnIOxUODwW/Rf8tjObUD5cF+t41w1YdwxK482YgoJ1WZJjHib9HizmKG8d6C8qcmlG0dPnBvTpn7/QUmuN/+S7wWCzxfI9n2E6urn9QYwRZ3QA5oBMlYYnoffpKLdb6aHz4/He4tPMPkCsZclR+O4Vmn3uJtoRLWhZIH0CVTzuIGa/fmDYLRN5JOQx6Cayeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oeGQlkfhJvF/eAjtLxdWAREU1q6fZSdPNDde0dOLvzk=;
 b=CENEfpPLsj36GILsNXtW4omom++7uibHZEDzOqNkgloPI8cVaHrfL5w9GzhgC1Dz3WTHY6Q7AwSr/povS6CqMwq00jprSeeH5pM0cmVOIsPace6lBiZsolGRN+9WMZfWGA80W29U+ZRunRg5Mtsi2XhsKwvpBs+4taQ65BUhlTcAzZhGsCR8AK0ujJta1qEyO4gPbFheLEOxetrJCE4TtM51s8bryy5R8mAv7yTqYUQhpgFqaIjAAwyaMdK2zXL9VwR0FZneUtMPxys1jIPOOP+PTHJdtJUBl93apIKsbmkuAWU/e4U4f3Un8/omGX7aXtp6nw4okNrFDXuX2T7zDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:7::10) by NT0PR01MB1216.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:11::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:08:52 +0000
Received: from NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn
 ([fe80::be4a:d29e:5188:b37e]) by
 NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn ([fe80::be4a:d29e:5188:b37e%6])
 with mapi id 15.21.0688.013; Fri, 11 Dec 2026 06:08:52 +0000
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
Subject: RE: [PATCH v3 2/4] rtc: Add StarFive JH7110 RTC driver
Thread-Topic: [PATCH v3 2/4] rtc: Add StarFive JH7110 RTC driver
Thread-Index: AQHdcGFR1Exio6BXykW59hvmSCMbc7dXVMtw
Date: Fri, 11 Dec 2026 06:08:51 +0000
Message-ID:
 <NT0PR01MB1102B753CC836A14B4D8E834E6532@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
 <20261109154501.63762-3-oo.hehir@gmail.com>
In-Reply-To: <20261109154501.63762-3-oo.hehir@gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: NT0PR01MB1102:EE_|NT0PR01MB1216:EE_
x-ms-office365-filtering-correlation-id: 109443f0-03b8-4e12-2764-08df574d3ad8
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|38070700021|261022113327099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261021121427099003|261021135927099003|10067099003|261028144727099003|261026121527099003|56012099006|4143699003|6133799003;
x-microsoft-antispam-message-info:
 8Wcu9LEanEz8YDUYMEH/nJjzwHcqJn4uoLMLPVklfr2BZecz7MTIZrzktpOpMicE7ySCBkA3GwEpQAE6w3I2LnlxJ8Wqi2JSwzkftOsvCl+8zI7iBbnevLEtCBOkLbEt2hO8/CVrAiYUdDCyT0jiTPxe0lXuj8G2s6QFaUKlmQ0zucOIX503boaYKJKPR8ZEThO7dCLWxRZB4T5l67ZOR1LoNAnx60+j38WL5hB7hZSpg7REHi1Yu1iLh9A/R1uEFLVqT/CAvjStn0bPDIc23x0dOOuBDvSEUa7OnxQJNueMYrsVlFORcVt0H29dfp+SZutT5RBjcYWbKk3Zy1oJ/KdmOAfy6ZRvSMLn3rGADdYD3H1g14bgte3z2xa2f/B/mLLibPZQPOEQfklZ4geUb4qzVJyw+25x6NfyPrMAr8acueZT/WP5LGpdarqnU0LUVkO/KlxY9ffVEzypnsjh/MtnYAJDfLUk4Yj2wSBmpvFpNAP5YMIbolB2InsO/8qg+pYllTzrGj4R9xvgFfHZMnLX0puhS2VDsWOqP1L35Dsvqun+CCCPkWVQLjcX/ud/
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(261022113327099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021135927099003)(10067099003)(261028144727099003)(261026121527099003)(56012099006)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?s5eSHfrF37CzQhAwGnKeaT/gOrcRpHMV2Ay2Erb83zmuJLrHUuGpvZgIUC?=
 =?iso-8859-1?Q?mwQDqLEIlA70cw9kvyPM+KRomeQWxzQrmnUFDwjCGj+uOvitSh+h0FjMWj?=
 =?iso-8859-1?Q?q5BvJpzvOTK89VOvKiFkZSuHTHfvL5ry9wk/QJL0NDzgUCKs7oqT7m2hW0?=
 =?iso-8859-1?Q?z8ua4H6bxqbG8gdW5q0rApsXG7euWnJzGJT/VTiE5UOLQ4l+cMq92EVqJA?=
 =?iso-8859-1?Q?0c91qXGB31PV85vOAJsJfq9bzZ0Myeu9isa85WfRBPS/ghpSC+FOKFGl8d?=
 =?iso-8859-1?Q?k5DUMC+z34dCU2AHm3ZdiKw52RCjstbso8N36l32kXcS91Qq9V/5V9hRfb?=
 =?iso-8859-1?Q?eivww9ZjnPRUFocdQ7grBInGEWLRtbF79aHNp2vy9nHUQbN6siKgfkPT6H?=
 =?iso-8859-1?Q?sdqKAbymffFQgkrxCVqbAmSFA2YAWzBw4d0eluPhP3OHy7jGLrNPsUBN+S?=
 =?iso-8859-1?Q?HdQb2EQwD4MrG6BXPct2SctrEyHud9D7VpwR2Rw8WmgNtYmkxraosj529Q?=
 =?iso-8859-1?Q?WUOMJi7IeGaBSEy9FBK/Sq29st+qUDAiSnxGYCZFFNAAzNq0pCFIAXNsSQ?=
 =?iso-8859-1?Q?09Of673GTeQse9td9BQvuOg2lCidcVqk9NJOwMgaHPn6P4Do/VJ3AD3X7P?=
 =?iso-8859-1?Q?W8+Nxdy+ERp3WpWbgwvxuXsGtUQEdHEGgW5ZvPlOQUeHlZ3//TZHkXcWbV?=
 =?iso-8859-1?Q?P9B+be7on3M2UlirOCmy/qSHwbx1l04oXyqDxUb+xidOzdQ0gi1uIeZtfb?=
 =?iso-8859-1?Q?pCLArikmFzyD/TMgP322mm9W8gBdXA2Xzopd+zysDoNT770XS0nCUsocYl?=
 =?iso-8859-1?Q?O0n8T32MvApaFqX0IshXyUEU8+fruYQt/47N97jXp0ap/bbfa1YHPF8hpE?=
 =?iso-8859-1?Q?DYvwy8WRXMFK5YdTCDATsr+n1TMbmOLQGEnhkrUtkXT/jt3D1+K7gfD6lo?=
 =?iso-8859-1?Q?srERBmlKq31Y6GhdtP3SBolvIBd89rj/LNPRtZXEWhNfZLUVUJn+AJAxQk?=
 =?iso-8859-1?Q?MkzhBmSz83zsOOVEMyT63RK4UabvVsKQx4K5q6MztTpwg1nT4WZumi8kJT?=
 =?iso-8859-1?Q?C7sI2C9bEYs9nsBWdJkAtrzkAaSwyQ5JbcvaV+z7fvQe5ZN664IOrMkHU4?=
 =?iso-8859-1?Q?9kxp3tbtTEsXyT3ea+MZ3zKIqOPdTlZgSsGTDaKpJx+f6ib5R5s5ATRK1Z?=
 =?iso-8859-1?Q?6PkSIx2N/vmcLBldFrXYAhS3+Bxm6UddfWb1gk7vEdOaLIo1+ZYQNFsyFY?=
 =?iso-8859-1?Q?OVGl8HENkkH1Potn4JeUZHSjzBh5m6ithjd+OgPrlC/p4kXTRqy/fEh5jX?=
 =?iso-8859-1?Q?42T40EJ4WePTsVqsfNIFm43SbkZSrD5rMNKUeFFnb9wHMUjjKidJucSM8c?=
 =?iso-8859-1?Q?GeUYFcVdP1j15i91WYFbMJeAOnOpGE0BRPOx+pbuPD2OQpEZl8sHsAbndx?=
 =?iso-8859-1?Q?7YgumCRYxgt9NciWxdfcsHloHheAhGrTpXk2Z/U2Ym0Nzf/dcZG4KJgwJy?=
 =?iso-8859-1?Q?/KHFhgM6ZNSp39vgZI0gfHy7wAhgryep41TqDQkW8m6VyOGFGV2QEGY4MS?=
 =?iso-8859-1?Q?eRcRpdXEqZ8aqaDcRQO0qNzQMEqztZZ0n/37AlGG8AiMnumMhNikLPUPai?=
 =?iso-8859-1?Q?hYTjeW+8TEQUlvBaGvOj3H5/n0H0E41jns5mCh5dg5FCueysNa3Wf0nRi/?=
 =?iso-8859-1?Q?aLHm4476UpVM674ZRKh9a2TFkhbhG71kSRyNR9nui3AFlphw4T5W+Am+2K?=
 =?iso-8859-1?Q?UhUEwbdbY+T4S3ijTZ/BzEGK2OcUnGiFwxJnE1bCkXbx2YFZCqjarpKgsP?=
 =?iso-8859-1?Q?3mj8lCTWEQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 109443f0-03b8-4e12-2764-08df574d3ad8
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 06:08:52.0293
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bOBT0qA6TRqzrOdfC4h9hNS6Ejl0l/ewg1EliCdm6Job7fxIYDR9AXC51aDyIWK4gjmosmTT+XaVhuJuvAwD9iAhe7VOE9bUW4uSGrmNZQc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: NT0PR01MB1216

> On 26.11.09 23:45, Owen O'Hehir wrote:
> [PATCH v3 2/4] rtc: Add StarFive JH7110 RTC driver
>=20
> From: "ziv.xu" <ziv.xu@starfivetech.com>

Change the commit author to yourself.

>=20
> Add a driver for the RTC in the always-on domain of the StarFive JH7110 S=
oC.
> It supports time, alarm with wakeup, and the frequency offset.
>=20
> Signed-off-by: ziv.xu <ziv.xu@starfivetech.com>
> Signed-off-by: Hal Feng <hal.feng@starfivetech.com>
> [Owen: rework of the StarFive vendor driver for mainline: drop hardware
> calibration & the default time set in probe, use the generic wake IRQ
> helpers, wait for the update bit in set_time, re-read a time that rolls  =
over
> during the read, round the offset to the nearest step & follow the  sysfs
> offset sign, enable the 32k counter clock]
> Co-developed-by: Owen O'Hehir <oo.hehir@gmail.com>
> Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
> ---
>  drivers/rtc/Kconfig      |  11 ++
>  drivers/rtc/Makefile     |   1 +
>  drivers/rtc/rtc-jh7110.c | 324
> +++++++++++++++++++++++++++++++++++++++
>  3 files changed, 336 insertions(+)
>  create mode 100644 drivers/rtc/rtc-jh7110.c
>=20
> diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig index
> 73ec9230e..332f2e022 100644
> --- a/drivers/rtc/Kconfig
> +++ b/drivers/rtc/Kconfig
> @@ -1807,6 +1807,17 @@ config RTC_DRV_MPC5121
>  	  This driver can also be built as a module. If so, the module
>  	  will be called rtc-mpc5121.
>=20
> +config RTC_DRV_JH7110
> +	tristate "StarFive JH7110 RTC"
> +	depends on ARCH_STARFIVE || COMPILE_TEST
> +	help
> +	  If you say yes here you get support for the RTC in the always-on
> +	  domain of StarFive JH7110 SoCs, with alarm and frequency offset
> +	  support.
> +
> +	  This driver can also be built as a module. If so, the module
> +	  will be called rtc-jh7110.
> +
>  config RTC_DRV_JZ4740
>  	tristate "Ingenic JZ4740 SoC"
>  	depends on MIPS || COMPILE_TEST
> diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile index
> 46f1a0fc2..a5cddb8d8 100644
> --- a/drivers/rtc/Makefile
> +++ b/drivers/rtc/Makefile
> @@ -82,6 +82,7 @@ obj-$(CONFIG_RTC_DRV_IMX_BBM_SCMI)	+=3D
> rtc-imx-sm-bbm.o
>  obj-$(CONFIG_RTC_DRV_ISL12022)	+=3D rtc-isl12022.o
>  obj-$(CONFIG_RTC_DRV_ISL12026)	+=3D rtc-isl12026.o
>  obj-$(CONFIG_RTC_DRV_ISL1208)	+=3D rtc-isl1208.o
> +obj-$(CONFIG_RTC_DRV_JH7110)	+=3D rtc-jh7110.o
>  obj-$(CONFIG_RTC_DRV_JZ4740)	+=3D rtc-jz4740.o
>  obj-$(CONFIG_RTC_DRV_LOONGSON)	+=3D rtc-loongson.o
>  obj-$(CONFIG_RTC_DRV_LP8788)	+=3D rtc-lp8788.o
> diff --git a/drivers/rtc/rtc-jh7110.c b/drivers/rtc/rtc-jh7110.c new file=
 mode
> 100644 index 000000000..2dc9f64b1
> --- /dev/null
> +++ b/drivers/rtc/rtc-jh7110.c
> @@ -0,0 +1,324 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * RTC driver for the StarFive JH7110 SoC
> + *
> + * Copyright (C) 2021 StarFive Technology Co., Ltd.
> + * Copyright (C) 2026 Owen O'Hehir <oo.hehir@gmail.com>  */
> +
> +#include <linux/bcd.h>
> +#include <linux/bitfield.h>
> +#include <linux/clk.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/math64.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm_wakeirq.h>
> +#include <linux/reset.h>
> +#include <linux/rtc.h>
> +
> +#define JH7110_RTC_CFG			0x00
> +#define JH7110_RTC_CFG_ENABLE		BIT(0)
> +#define JH7110_RTC_CFG_CAL_SEL_HW	BIT(2)
> +#define JH7110_RTC_CFG_HOUR_24H		BIT(3)
> +#define JH7110_RTC_SW_CAL_VALUE		0x04
> +#define JH7110_RTC_IRQ_EN		0x10
> +#define JH7110_RTC_IRQ_EVENT		0x14
> +#define JH7110_RTC_IRQ_ALARM		BIT(4)
> +#define JH7110_RTC_IRQ_ALL		GENMASK(4, 0)
> +#define JH7110_RTC_EVENT_UPDATE		BIT(31)
> +#define JH7110_RTC_CAL_VALUE		0x24
> +#define JH7110_RTC_CFG_TIME		0x28
> +#define JH7110_RTC_CFG_DATE		0x2c
> +#define JH7110_RTC_ACT_TIME		0x34
> +#define JH7110_RTC_ACT_DATE		0x38
> +#define JH7110_RTC_TIME			0x3c
> +#define JH7110_RTC_DATE			0x40
> +
> +#define JH7110_RTC_TIME_SEC		GENMASK(6, 0)
> +#define JH7110_RTC_TIME_MIN		GENMASK(13, 7)
> +#define JH7110_RTC_TIME_HOUR		GENMASK(20, 14)
> +#define JH7110_RTC_DATE_DAY		GENMASK(5, 0)
> +#define JH7110_RTC_DATE_MON		GENMASK(10, 6)
> +#define JH7110_RTC_DATE_YEAR		GENMASK(18, 11)
> +
> +#define JH7110_RTC_CAL_MASK		GENMASK(15, 0)
> +#define JH7110_RTC_TICKS_PER_SEC	32768
> +
> +#define JH7110_RTC_SYNC_TIMEOUT_US	1000
> +
> +struct jh7110_rtc {
> +	struct rtc_device *rtc;
> +	void __iomem *base;
> +};
> +
> +static void jh7110_rtc_reg2tm(struct rtc_time *tm, u32 time, u32 date)
> +{
> +	tm->tm_sec =3D bcd2bin(FIELD_GET(JH7110_RTC_TIME_SEC, time));
> +	tm->tm_min =3D bcd2bin(FIELD_GET(JH7110_RTC_TIME_MIN, time));
> +	tm->tm_hour =3D bcd2bin(FIELD_GET(JH7110_RTC_TIME_HOUR, time));
> +	tm->tm_mday =3D bcd2bin(FIELD_GET(JH7110_RTC_DATE_DAY, date));
> +	tm->tm_mon =3D bcd2bin(FIELD_GET(JH7110_RTC_DATE_MON, date)) - 1;
> +	tm->tm_year =3D bcd2bin(FIELD_GET(JH7110_RTC_DATE_YEAR, date)) +
> 100; }
> +
> +static u32 jh7110_rtc_tm2time(struct rtc_time *tm) {
> +	return FIELD_PREP(JH7110_RTC_TIME_SEC, bin2bcd(tm->tm_sec)) |
> +	       FIELD_PREP(JH7110_RTC_TIME_MIN, bin2bcd(tm->tm_min)) |
> +	       FIELD_PREP(JH7110_RTC_TIME_HOUR,
> bin2bcd(tm->tm_hour)); }
> +
> +static u32 jh7110_rtc_tm2date(struct rtc_time *tm) {
> +	return FIELD_PREP(JH7110_RTC_DATE_DAY, bin2bcd(tm->tm_mday)) |
> +	       FIELD_PREP(JH7110_RTC_DATE_MON, bin2bcd(tm->tm_mon +
> 1)) |
> +	       FIELD_PREP(JH7110_RTC_DATE_YEAR, bin2bcd(tm->tm_year -
> 100)); }
> +
> +static int jh7110_rtc_read_time(struct device *dev, struct rtc_time
> +*tm) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	u32 time, date;
> +
> +	/*
> +	 * re-read if the time rolled over between reading TIME & DATE, since
> +	 * that rollover can also change the date.
> +	 */
> +	do {
> +		time =3D readl(jrtc->base + JH7110_RTC_TIME);
> +		date =3D readl(jrtc->base + JH7110_RTC_DATE);
> +	} while (time !=3D readl(jrtc->base + JH7110_RTC_TIME));
> +
> +	jh7110_rtc_reg2tm(tm, time, date);
> +
> +	return 0;
> +}
> +
> +static int jh7110_rtc_set_time(struct device *dev, struct rtc_time *tm)
> +{
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	u32 val;
> +
> +	writel(jh7110_rtc_tm2time(tm), jrtc->base + JH7110_RTC_CFG_TIME);
> +	writel(jh7110_rtc_tm2date(tm), jrtc->base + JH7110_RTC_CFG_DATE);
> +
> +	/*
> +	 * The counter loads CFG_TIME & CFG_DATE on this pulse; the bit
> appears
> +	 * to read back as 1 until the load is done.
> +	 */
> +	writel(JH7110_RTC_EVENT_UPDATE, jrtc->base +
> JH7110_RTC_IRQ_EVENT);
> +
> +	return readl_poll_timeout(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
> +				  !(val & JH7110_RTC_EVENT_UPDATE), 10,
> +				  JH7110_RTC_SYNC_TIMEOUT_US);
> +}
> +
> +static int jh7110_rtc_alarm_irq_enable(struct device *dev, unsigned int
> +enabled) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	u32 val;
> +
> +	val =3D readl(jrtc->base + JH7110_RTC_IRQ_EN);
> +	if (enabled)
> +		val |=3D JH7110_RTC_IRQ_ALARM;
> +	else
> +		val &=3D ~JH7110_RTC_IRQ_ALARM;
> +	writel(val, jrtc->base + JH7110_RTC_IRQ_EN);
> +
> +	return 0;
> +}
> +
> +static int jh7110_rtc_read_alarm(struct device *dev, struct rtc_wkalrm
> +*alrm) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +
> +	jh7110_rtc_reg2tm(&alrm->time, readl(jrtc->base +
> JH7110_RTC_ACT_TIME),
> +			  readl(jrtc->base + JH7110_RTC_ACT_DATE));
> +	alrm->enabled =3D !!(readl(jrtc->base + JH7110_RTC_IRQ_EN) &
> +JH7110_RTC_IRQ_ALARM);

Add

alarm->pending =3D !!(readl(jrtc->base + JH7110_RTC_IRQ_EVENT) & JH7110_RTC=
_IRQ_ALARM);

, but not necessary.

> +
> +	return 0;
> +}
> +
> +static int jh7110_rtc_set_alarm(struct device *dev, struct rtc_wkalrm
> +*alrm) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	u32 val;
> +	int ret;
> +
> +	jh7110_rtc_alarm_irq_enable(dev, 0);
> +	writel(jh7110_rtc_tm2time(&alrm->time), jrtc->base +
> JH7110_RTC_ACT_TIME);
> +	writel(jh7110_rtc_tm2date(&alrm->time), jrtc->base +
> JH7110_RTC_ACT_DATE);
> +	writel(JH7110_RTC_IRQ_ALARM, jrtc->base + JH7110_RTC_IRQ_EVENT);
> +
> +	ret =3D readl_poll_timeout(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
> +				 !(val & JH7110_RTC_IRQ_ALARM), 10,
> +				 JH7110_RTC_SYNC_TIMEOUT_US);
> +	if (ret)
> +		return ret;
> +
> +	return jh7110_rtc_alarm_irq_enable(dev, alrm->enabled); }
> +
> +/*
> + * 1 sec for the RTC =3D CAL_VALUE + 1 cycles of the 32.768 kHz clock.
> + * Default of 0x7fff =3D exactly one second.
> + * Each step of CAL_VALUE changes the rate by 1/32768, about 30.5 ppm.
> + */
> +static int jh7110_rtc_read_offset(struct device *dev, long *offset) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	s64 ticks;
> +
> +	ticks =3D (readl(jrtc->base + JH7110_RTC_CAL_VALUE) &
> JH7110_RTC_CAL_MASK) + 1;
> +	*offset =3D DIV_S64_ROUND_CLOSEST((ticks - JH7110_RTC_TICKS_PER_SEC)
> * NSEC_PER_SEC,
> +					JH7110_RTC_TICKS_PER_SEC);
> +
> +	return 0;
> +}
> +
> +static int jh7110_rtc_set_offset(struct device *dev, long offset) {
> +	struct jh7110_rtc *jrtc =3D dev_get_drvdata(dev);
> +	s64 ticks;
> +	u32 val;
> +
> +	if (offset < -NSEC_PER_SEC || offset > NSEC_PER_SEC)
> +		return -ERANGE;
> +
> +	ticks =3D JH7110_RTC_TICKS_PER_SEC +
> +		DIV_S64_ROUND_CLOSEST((s64)offset *
> JH7110_RTC_TICKS_PER_SEC, NSEC_PER_SEC);
> +	if (ticks < 1 || ticks > JH7110_RTC_CAL_MASK + 1)
> +		return -ERANGE;
> +
> +	writel(ticks - 1, jrtc->base + JH7110_RTC_SW_CAL_VALUE);
> +	val =3D readl(jrtc->base + JH7110_RTC_CFG);
> +	writel(val & ~JH7110_RTC_CFG_CAL_SEL_HW, jrtc->base +
> JH7110_RTC_CFG);
> +
> +	return 0;
> +}
> +
> +static irqreturn_t jh7110_rtc_irq(int irq, void *data) {
> +	struct jh7110_rtc *jrtc =3D data;
> +	u32 events, val;
> +
> +	events =3D readl(jrtc->base + JH7110_RTC_IRQ_EVENT) &
> +		 readl(jrtc->base + JH7110_RTC_IRQ_EN) & JH7110_RTC_IRQ_ALL;
> +	if (!events)
> +		return IRQ_NONE;
> +
> +	writel(events, jrtc->base + JH7110_RTC_IRQ_EVENT);
> +	if (readl_poll_timeout_atomic(jrtc->base + JH7110_RTC_IRQ_EVENT, val,
> +				      !(val & events), 0,
> JH7110_RTC_SYNC_TIMEOUT_US))
> +		dev_warn_ratelimited(&jrtc->rtc->dev, "interrupt events 0x%x not
> cleared\n",
> +				     events);
> +
> +	if (events & JH7110_RTC_IRQ_ALARM)
> +		rtc_update_irq(jrtc->rtc, 1, RTC_AF | RTC_IRQF);
> +
> +	return IRQ_HANDLED;
> +}
> +
> +static const struct rtc_class_ops jh7110_rtc_ops =3D {
> +	.read_time		=3D jh7110_rtc_read_time,
> +	.set_time		=3D jh7110_rtc_set_time,
> +	.read_alarm		=3D jh7110_rtc_read_alarm,
> +	.set_alarm		=3D jh7110_rtc_set_alarm,
> +	.alarm_irq_enable	=3D jh7110_rtc_alarm_irq_enable,
> +	.read_offset		=3D jh7110_rtc_read_offset,
> +	.set_offset		=3D jh7110_rtc_set_offset,
> +};
> +
> +static int jh7110_rtc_probe(struct platform_device *pdev) {
> +	struct device *dev =3D &pdev->dev;
> +	struct reset_control *rst;
> +	struct jh7110_rtc *jrtc;
> +	struct clk *clk;
> +	int irq, ret;
> +	u32 val;
> +
> +	jrtc =3D devm_kzalloc(dev, sizeof(*jrtc), GFP_KERNEL);
> +	if (!jrtc)
> +		return -ENOMEM;
> +
> +	jrtc->base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(jrtc->base))
> +		return PTR_ERR(jrtc->base);
> +
> +	clk =3D devm_clk_get_enabled(dev, "apb");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable apb
> +clock\n");
> +
> +	clk =3D devm_clk_get_enabled(dev, "cal");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable cal
> +clock\n");
> +
> +	clk =3D devm_clk_get_enabled(dev, "32k");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable 32k
> +clock\n");
> +
> +	/* Never asserted again, as that would stop the clock & lose the time *=
/
> +	rst =3D devm_reset_control_array_get_exclusive(dev);
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst), "failed to get resets\n");
> +
> +	ret =3D reset_control_deassert(rst);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to deassert resets\n");
> +
> +	irq =3D platform_get_irq_byname(pdev, "rtc");
> +	if (irq < 0)
> +		return irq;
> +
> +	jrtc->rtc =3D devm_rtc_allocate_device(dev);
> +	if (IS_ERR(jrtc->rtc))
> +		return PTR_ERR(jrtc->rtc);
> +
> +	platform_set_drvdata(pdev, jrtc);
> +
> +	jrtc->rtc->ops =3D &jh7110_rtc_ops;
> +	jrtc->rtc->range_min =3D RTC_TIMESTAMP_BEGIN_2000;
> +	jrtc->rtc->range_max =3D RTC_TIMESTAMP_END_2099;
> +
> +	val =3D readl(jrtc->base + JH7110_RTC_CFG);
> +	writel(val | JH7110_RTC_CFG_HOUR_24H | JH7110_RTC_CFG_ENABLE,
> +	       jrtc->base + JH7110_RTC_CFG);
> +
> +	ret =3D devm_request_irq(dev, irq, jh7110_rtc_irq, 0, dev_name(dev), jr=
tc);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to request irq\n");
> +
> +	ret =3D devm_device_init_wakeup(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to init wakeup\n");
> +
> +	ret =3D devm_pm_set_wake_irq(dev, irq);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to set wake irq\n");
> +
> +	return devm_rtc_register_device(jrtc->rtc);
> +}
> +
> +static const struct of_device_id jh7110_rtc_of_match[] =3D {
> +	{ .compatible =3D "starfive,jh7110-rtc" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, jh7110_rtc_of_match);
> +
> +static struct platform_driver jh7110_rtc_driver =3D {
> +	.driver =3D {
> +		.name =3D "jh7110-rtc",
> +		.of_match_table =3D jh7110_rtc_of_match,
> +	},
> +	.probe =3D jh7110_rtc_probe,
> +};
> +module_platform_driver(jh7110_rtc_driver);
> +
> +MODULE_AUTHOR("Samin Guo <samin.guo@starfivetech.com>");

This email is invalid. Change it to

MODULE_AUTHOR("Samin Guo");

> +MODULE_AUTHOR("Hal Feng <hal.feng@starfivetech.com>");
> +MODULE_DESCRIPTION("StarFive JH7110 RTC driver");
> +MODULE_LICENSE("GPL");

Your code looks good and clear.

Reviewed-by: Hal Feng <hal.feng@starfivetech.com>

Best regards,
Hal
