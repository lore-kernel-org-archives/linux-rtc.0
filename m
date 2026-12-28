Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479118;
	b=2orFPW6Zw+JmxSRTyQ0Q+nSKLTyl36SUPREnFkXgUVtvkVNsYqPBVwjBwoofW3GCjJDy
	 r3e4zKADtEATEntfWO5j88wrJaf6M/5N83RCRrjRw5jF3GehpudG6Tmxi7ubiAZC0N+zn
	 wRaKLbyE0r6K9emA1dnJbd+46ssMSflq/+hpRCKeuTCcjXHWvBjS/+Diwygpt1aQ4O0LM
	 j1r3U/y5YX+QWAmKo+/veH1oEmnogWNAUSRgVjeksmHU5bfWf1msF2PaJtJ3BtvNeCkzT
	 W6y08AGXE90HYrDOE/bqHOt3tnxq1E344oVBwqMrustxSWrd09Zf6mzXYy9UGgzeH2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479118;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/yxoWgWNB2yB0Vdy0CmoLgcjr4fjK5HDeN9+DkIfdBQ=;
	b=fk/q8yo4nZ4VwPtGvKccz5gI/inthabzWzK1/CskdH6T3SWf+Jckb+NUB+N+FXd+A5r9
	 z5lt0Wf6U2xqE+RPpqObq5723X6A3x0MbMXNb2CcSoSo5wFB36iqh+P4GQsNc4f4nGzzO
	 vfO06llmhdrfoMoj0KqdlK70N9I5IlnwR57vPkKfezfNSLy6iMtbaChDNOVYLdvBKDbVM
	 64mMjcS23icvugHoD0pSwrxxfJyMaR8Zcvc4eOFdJBjKKvAlCDJTR8yElFG3Ww+EAYKmf
	 5OS72Fkq0OGdhCaH7RQk5qzkiBl4PpCpiA7FHwiPxwTwzd99U+CWbO4NU3rVyAT0Iqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=wyTFvdnp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.30
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010030.outbound.protection.outlook.com [52.101.228.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16341606A335;
	Mon, 28 Dec 2026 17:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16341606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=wyTFvdnp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JDo5VUvwNpX4uy75s6pgA5XYqCLiK2b7SLvVH0NlSCDUD48HjeHy2+zBITHu2Eso7DYP46vQuciD/vcH4tIz66mKOs2TTZDm6/7N8gGVouGjUf81dNlbmSO+/qNFXZtx+SIZroP34rm0CWtdpwYXHvaY6u0pA9qq/qBCB9UtLuW4pTNeHlnM7p3clFYa19a/o0EBbsxAqdgyQ/FbTV0tNyp4wRePOCL52jtqSja2h+xNk1F97Xwo4u2ikV+d3dt3gMG3QrtKCl6fdGIk0ApprnGyrKaRiEsh/SRPzEO1BVlukZXCmX0RlOGgslgMzAdcQueTrrBBWqF8EYMQdnIm3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/yxoWgWNB2yB0Vdy0CmoLgcjr4fjK5HDeN9+DkIfdBQ=;
 b=CF+1UHR0DaYsJnC0R2MSchPi0QODy6TzjwYiDsp0gDgTjq4XUaVuAGtgQL8S1Lu6FhOeesllraCiU85cIXBT/S4VVTGV8VDe5/rhQSzS1Hx0t8NxEMpP1BaBs2fEvdg3YuBv9a1dcmyOH10sAye/98L/7IA6O8cZpiUVRjq1r0aK17B0IADc1yDupePksw9n5PmXot/7Nx7VyKMOWeXYwCtSPGZPfrmqgbx0jBr8/Pn7i2YDpk7gblrX5p7Wbbglb1w2X1GyoDXzyTy5vQD+z5ooSgcwY/3emEwb10Wwal4NR41x+PSRhgxFfcynheQVXXdzEfxwFN9g9Nls6iLtBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/yxoWgWNB2yB0Vdy0CmoLgcjr4fjK5HDeN9+DkIfdBQ=;
 b=wyTFvdnpAvNK7zwwl+6pjzl2ZGyi5VlgoNP8p5q/S70Pg4p5ZKzrUoCBMGyQBepV9+/b/Vjoy1gABmmMhxtYqiQ+3WUwJXFbeKl17lR3F+3fVcRZZlHT5OtlUOBVXCuHkY/SflVRhbPGaxBPJ27NuIJPn5TQg/4A873Lf4W6vbA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB8541.jpnprd01.prod.outlook.com
 (2603:1096:400:172::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:31:55 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:31:55 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Mon, 28 Dec 2026 18:31:34 +0100
Subject: [PATCH 3/3] rtc: isl1208: Use standard alarm mode
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-3-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com, 
 tomm.merciai@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798479104; l=1179;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=Xy2kCFJ4xTb9GoZE8xdtL+WZTlT+ZGtenurc/m6m+ys=;
 b=lNCa6Q8lSAzj8gEC7Sb4Rk4Jdz/xhzocNqVwj5IMihW0LPMkfLzwRzMXYNHwJkC1g1pmDsNEu
 9k1LniTT1ABDIOAmi0nCYAGlZJC9ofDk3ourXA6ac/r2wix942Bk5bu
X-Developer-Key: i=tommaso.merciai.xr@bp.renesas.com; a=ed25519;
 pk=J15CiW2gJfhl906eXCszPfqo+ddBW7v9wVMkAFyVDys=
X-ClientProxiedBy: LO2P265CA0495.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::20) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYWPR01MB8541:EE_
X-MS-Office365-Filtering-Correlation-Id: a41aa146-bfeb-4edf-5507-08df650877d4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	Y26ZrDIpUhH2+mPNr6JI1DbmTMSeq2ZO+Sg10cE+j2iSOQucMMG0v5PdwjmNNXg44YN/yCifr8TjWo0YR+MSf2IgFYGF9+vABWmmNoJJLLI4DC1Pl3aGjJRMinyuniXoqyy5SkysaytxxxCvzF+9Y0Yn2lk0z7kv4q3QvkmKpfeoWrXC7PX9mhSRVMS1heX/FkT1TvQZSEwQloULo+GFfz8Dl+vuie+frYcNT0c4GocLh8V2RxpchK5B8mR9SpoA7qJ0IiDkZPyEYlHGUxb/rwaAP/2q1Kmcn7LE4ibjpctVhbDaSmjp0ebX/rSlHmvH8xcr0YQ5QEr1g0tLLdJ7WLYMEEeH8UIjq+yR4Dety+1xVsVWJo3KS8CRTWfFOb9N2k/mu7tpGZE0n7I+/TFDdZVCHkEJi1YPo3rPslh8F7g8kSLD0dDa2T1rHeOLEFhMyKQM8zfk5iYZVihCIxc3sJmoYhTvcP1hcgZMBTFfVhV3MHZ82LwIfEhAzFwp7zaHuea8NyXzh9KjFcxgDhUNkIWfZghi02dWB30UOZ+o/hAbFQkeo4f0Cjfwz0mQmNK5WA0ZM8aocFn4bhOYBG1RM5vURyFc+YwJ52m7js1kx6Gj9tAlsB18VxTMLqWGSRHW9/iOWEpafa9rCxIrCgpiu2U6AfB51UCXY6xq5PSBp5MuVnDLjPBb+RTygX5Uw8RNpAaIfPUO7Oazmm0O8hnsiPm+1W1MCWf56J6MVNWTe84=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z1M0dWt3Y0ZUUzZmU0RMMzNhckxodGs3MnhWaFdySGlBbURWa2NLQXV3NHdu?=
 =?utf-8?B?QndMdnNtZFkzQ2xBS3VIK2srZ2dVRTBIUlVxRE5MMXN6VDltaWduV1RCUWdI?=
 =?utf-8?B?d2t1b2lqM1RraVI0UWd2Y2xCc2Y5UHJQWnBVRUFlNW8wbjhTZVhQdUhXTkpD?=
 =?utf-8?B?M295UHpKWkRUOFBQR2w3YU5jT25Xc04yQlBWK2RlbXhCVkZiUzBaZkpxbDZU?=
 =?utf-8?B?anVCT3REcHJyTi9veE5Vd1dhc3puenRNOG9OSVFHWm5lUi8rSWhXbDRXTlJq?=
 =?utf-8?B?VFZ3RU9qUEpzTGdjeEljNEwxTDRQSCtaZ3BOL0toMGZMZnN0TE5aMnV2WTZ5?=
 =?utf-8?B?ZU9MdHFEbnZOMlJmUVBKaVA5dWNOVkpVTHEweUt3T1BLeXpjRFdIR1RoYXV2?=
 =?utf-8?B?bWRxZGRuWHBXNXFDZ08wSmVIby9lMWhCZTNaR0M0Vkpjcko0Uk9yUjVRb00w?=
 =?utf-8?B?Uk0yWVlzeS9RaUh2N0NiRTlHN2dIdC9QZlhDckQwVlBJMVRoeERuRDVmSHJR?=
 =?utf-8?B?ZkZjTnpPRHd4K2ZPbXN0NFY0djVma2lyM2hwZXpianB2K0h1enF5aE9LaGQ5?=
 =?utf-8?B?dkIybjBnaXkxSzBJdjZPbXZOMVNtVXFXYUZEWENwRDFoUTQvekh2SlpNWlFs?=
 =?utf-8?B?MEh5VEdzNGVFbnFyWjhzRTNkUk1wVStoeTR3WGwwMDhCT1g1Q2I1S2xwMVNF?=
 =?utf-8?B?VTlvWG5hb2RmNEFVNzhFRmV6NVptYyt2UXRHUHBFMXdneG5OcndQRmgrRHlm?=
 =?utf-8?B?cTRjZ1pCV3dQSzQ3dHh0aU85bC9mMm05akJmbzBvVXRpL0pKQXR3K0NZVnBW?=
 =?utf-8?B?UXJPZXl1VXF3SjRYQW40cHlmdjRhYzFPT0U5U0ttN1hMdmsrNDBZVEc2bTRW?=
 =?utf-8?B?ZWEwWFhySGxBNG5FcENvMUZLbmx3RysxdVBjb1RBdUd0Slo4amF6ZWo4bTg5?=
 =?utf-8?B?K3dEV2FkUFNyeG40RHlSZ09MUmNJZ2JnU01ucUVSZ1hKMTN4WTlTWWJaZFkw?=
 =?utf-8?B?ckU4ZVRrTjdSZTd6RUQ4SkZsTUh1bGhOWjZuVWw5dkNUVUZNeVdBTzdzTjNa?=
 =?utf-8?B?MmJJZGl4V09DTUNjdGNzengyalhtK0RPcTIxY1U1TU1BMkxBTTB5Tkgyalo5?=
 =?utf-8?B?cnI5UFhENVBsS09jbkYzZG81RmppQkdXL3ZNcFhkL1hUeEZ3NHVNZ2RUTUtD?=
 =?utf-8?B?NkdUaG1scWVhZzdUODJXbndlT0tqTy82d2ZnelBBL25yYnVTYkZWb1BLc2Vn?=
 =?utf-8?B?TDJ2SzRUWnhTand3Vm5rSmRKZmM3cS9NTnZIQWtRMGYwTUVZbTlXMmluT1dF?=
 =?utf-8?B?VTBTaFNrZlpMbkxhUjJCVzhYUVB6WUdIdEd2Rk1adGZraWZWbWlUbW4xd3RZ?=
 =?utf-8?B?aHZneGQxNUlHSmNsTjJOZHB4TWZDaE4wMzBYb0VaUUZsM25mWVdvWXhOZTBO?=
 =?utf-8?B?MU9NS01yejN1cWhENkV4YklaaVA0SSt3d0dXNVBQVzBWbWt6Q09OUTQ2eXE0?=
 =?utf-8?B?bDFmelZzQjBOa3RtR0pTTnNCUXNPVGk3L0ZrSUUxSWU3Q2M5bS85eFNRbnRB?=
 =?utf-8?B?c2U3dWk5UCtPMzFjK0wzNFQ1Z1RhSXdXNmU3d25SNHBFUGYzU2N4NlVLVU0r?=
 =?utf-8?B?K2RsYitpTnRYRlJZTTg1aFFDZkFrOWx0THdYd1I0TUZyNk5BbDVsQ3Z3VkQ3?=
 =?utf-8?B?VForUHFvdWZHL3pmcnhZZmg0Tk5IT3VMc0Q2UmN1VkFDZmwwcUVkaEZNQzJp?=
 =?utf-8?B?VFk3N2RDc29KeWJUc2VheDYyTXpobmdTSnljQzhPdll4TTl5Tk1Tb0dWbjh6?=
 =?utf-8?B?SDA5R1JzTXVXa2FqWFVGaytRUmFKYnVscU05eXRvTlVyZ0NPeUcwV3pzS1E0?=
 =?utf-8?B?VmlHVFNPbldxb1pXZEFFK28xMnJReEVYd0xCdGE3V1hBU1JOdlpGZU1qU1hU?=
 =?utf-8?B?L2JFOHhBZmNYYlJJUGwzYkNuMDlLbU9YKzRoaTBGbmtUakRpRCtmaGpON2Q5?=
 =?utf-8?B?SXhFTDA4Q3VDeGtNR1dLa2JBZjBSWnVmcmFueFhxanJGcEVPRFd6cms1MCtr?=
 =?utf-8?B?dVZHcjEzeTZOWEwrVGZRbytlQWRtRk5VYkxEWHpHQi81RGQ0YzExUUJyWXQr?=
 =?utf-8?B?SEQ2V212Zk9WMHdjenFLdkRWOGUvN3NscmZWUitvR1NVdXkya1BicUZWdFEr?=
 =?utf-8?B?OFpNYVhVbGtiQVNka3EyNW4zS2Z5aFpFNTY1WVlPSGZkcUpCdHVZeUN4MmdU?=
 =?utf-8?B?c0VseGFuUlZsQXl5ekJIcE00QVg5KzFFOFJKYStNd3BKYnhlaGxvdVlyQ2hK?=
 =?utf-8?B?YWZiOEhSNUFSWlhoNFJDZEhUNEM1UDAvc2J5bUNTVG03aG9YQzdkMWljUzc5?=
 =?utf-8?Q?uTKgZ4hFnVSy6N5xcRrDpfO+M26tAurSL6i9h?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a41aa146-bfeb-4edf-5507-08df650877d4
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:31:55.4996
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RIDtBfblA6r+jiuUsNXMRM86qQDA6ZCaz5elOkaf2rbtMGu9dZ9lk2THu2Z/THtKshQchOEYd9GLK0k1YnqeO5+1x+kkVtW9PulDY52/LxeWCdsXAFfGerSE7T3f3XZu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8541

The alarm is enabled in periodic interrupt mode (IM = 1), meant for
repetitive alarms, while the RTC core only programs one-shot alarms.

On RAA215300, re-arming it every second (UIE) keeps INT# low across
alarms, so no falling edge is generated and UIE stalls.

Use single-event mode (IM = 0), where INT# stays low until ALM is
cleared. With this all tests of 'rtctest' are successfully passed.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/rtc/rtc-isl1208.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
index f928b664ba0e..c81b135b5b39 100644
--- a/drivers/rtc/rtc-isl1208.c
+++ b/drivers/rtc/rtc-isl1208.c
@@ -281,10 +281,9 @@ isl1208_rtc_toggle_alarm(struct i2c_client *client, int enable)
 		return icr;
 	}
 
+	icr &= ~(ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM);
 	if (enable)
-		icr |= ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM;
-	else
-		icr &= ~(ISL1208_REG_INT_ALME | ISL1208_REG_INT_IM);
+		icr |= ISL1208_REG_INT_ALME;
 
 	icr = i2c_smbus_write_byte_data(client, ISL1208_REG_INT, icr);
 	if (icr < 0) {

-- 
2.54.0

