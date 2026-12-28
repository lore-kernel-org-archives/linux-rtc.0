Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479115;
	b=MA1X7olA+i2hlLos37TVnXZ6S51Ptw2/KQngw+8eYdeQnjLt4G5dRz0ZtiZ8m3Zf31PM
	 A3LH1z1U+p7n7ah9ZyGBo331VqyxC0BeE3la+++y93/Wf5ohv2AZn1EB7nPkanrQAtoNa
	 +YnoRSDd5EdWmnKef7yuY1VvPtH7KvVJPNJiG9/Gn9B8YdGIQCIIh02yZdFcajKERL3LP
	 KnEJz6cCxw0FKTVtCfKLtUzzVhkEMWDGML4n3k18rtWNwJGKHw5yIfHwn+fEBeGk6sQ6Y
	 vYwg17erGo4ouQ4tGqiQ+dc8GF18LPyZG/7QxG+RQVReMadjo3KM9vdu2N9jGMAshGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479115;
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
	bh=sqhbHIKDyCdGiPFQK1rrXr8tgzhLdy29vuCBwTjgOPI=;
	b=B2Z6xXPhHChK3xSRkhk+bXt0XiHCPMFfY3TXR0A4WoLmF2uVon7NLV9yYWXIiWpD2M8v
	 ul3FaJ79N8QCodJHBOo7g9K2VPx6du9NB941b1/D/U5DRiamMerOEs21KMKY6mUm5lgTc
	 UduhYYhXVvfnsv6BIjwjQiIJHn+mv9egQUZHTt5lHOjmgm57pz6kuC2UMHyl1Jj9nfEBm
	 UoprF4wygPC2/G3kBsCMo5vsT+dEJc4RmhJLCpFH9IMLP4L/gjtd4DdEyJyOGCFMVNsDH
	 vp3TeoY2g/ECSY62+AaARfGyjCAr416aYkRLh0fiVsUPYOCn0+xLvEpGjloihgUF27w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jMbNrN9L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011068.outbound.protection.outlook.com [52.101.125.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB448606A31F;
	Mon, 28 Dec 2026 17:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB448606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jMbNrN9L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DsmKwqqHsNZif79jgr2+/FsatPS3NR0VgT+espjeopzUmuhgMpR6q2aTjRnYV+LZoG5BD67fsBGgVMYkK/BQyC8hQCjURKqxwXZHjUk2h+1UH5vuwvibne/fGee8y8FoFBj57fBRjkF6TNLf6wvPPHz7jirs31waoFW7mqFpSxlXWQisRE86nngD9UchM2Ixpsk70+V1cgzFGqXfcjjpQokFMWevzUK7ml2jhkJ+mVHlHn9NX/Rz8lUMoavcYfwhEm7ZJlj2HuabpnhOK07Z2U8IBNfnILnROUe4T67+8VBtOwWLCHMXdurmxCEvg2yN748TIRTcp9/Dk4EHPg5+qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqhbHIKDyCdGiPFQK1rrXr8tgzhLdy29vuCBwTjgOPI=;
 b=PBCvA6A+bCamF5k5pKwXdQvwMbMpVia0WwdfNh5QdXz1zS/YIhWAdx/IINutM3tJETvKIstVRY3u3IfpnC+QlC3V4zCIoP2vSUL04va6KBOhbySXAgyr3Gk3/Wqb9wpc+KUx9+GI9tLrsDJ4aZz3rmBiZeDCoLtedym4hLdK3K/Xsb0y0McGio1fw+iW/d1NKN6LH+qkfKBBM/m+KfMoPouF5I5+x3H59zhpI0PvKFe3n21VSi09dFuHerYXENSLS5Exp0ydbgy8745SU0CDxSHuZ2cIjSI0m8/RHLlHuJm/VEf0HOl7epw1QoA0dO1KK8NIfekclhvF+iKWdDjErw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sqhbHIKDyCdGiPFQK1rrXr8tgzhLdy29vuCBwTjgOPI=;
 b=jMbNrN9LaaMH7k9lkO6KkREaAZBoT0f9xKQbHykF2Kg4jkyDP4N1GamGsZ9uYPGRSIyuXmKLy/6L65E/mlunwRn4cg4JWrgZeqLO7u751WIr+PzW0iDyIeo5xBfaDzgotu+hRCSJ1Iq6GVyBduUoUqTURaHhe8MMTb5XX01IDts=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB8541.jpnprd01.prod.outlook.com
 (2603:1096:400:172::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:31:52 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:31:52 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Mon, 28 Dec 2026 18:31:33 +0100
Subject: [PATCH 2/3] rtc: isl1208: Implement .alarm_irq_enable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-2-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com, 
 tomm.merciai@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798479104; l=1228;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=kTP00y1LcptwZ7emdSn+pXem/ijwqZoTO0E0MvH26RM=;
 b=1HmhbDXp1Ur2yo6kiHSRubzeUawvnW6gtLhfo0ISeFga2Q616TGT4ciYuqGhcCxxJvD67GbAy
 Nd2Vwmq65eZCOYqaZ1TUae6skHnIW7vidjUhlxWvXrimkBy0NtjebJh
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
X-MS-Office365-Filtering-Correlation-Id: 14e97d83-5fff-4091-da44-08df65087636
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ie3fqWECL2E/Qvlr+uxu2hUqzN5HGyFM5csZ0IM9pXlympxoqqx4xH04sBhhEAtSQzrsnUtOiSfmfUt4n60PQ7NK/D355xAhp1Tf9FBirae4LRhj/vxfZUVaoF7iX32+umRRbmyL4Mu/8nv5QD6vwTLk6x/gtiKDAZ3oztfldsN7FQdJIUiB6Qu9s858QH1q6AGDRYXwvK0K2/HP6/lfCWPtIrmju7GV5E/hQN3W+Qt1ta0TtRygMv42ge0il3k5WDi6BAvWh+31LLIm6dNzsmTRFfpVkhLojRB2UlqVz8UVlbBeFCnrZsUC1fM7Pxe9+TGKbjkM1CONqAAS3PNZW5ai8y1f+oRIT5qu8uHiiKZTCYzblUqw9JzhVI+G/8M2cro0Pge+vkwJ8l8TfB58go7uHkos5V21FS1uQ2/Kq5K80m/eARqf/Z7HiEqpzBkBuRa5iggFv4DfoOtaa5oAqJEi6c1DS8in8OwemcMofbr5vRelPOhSkWPoFZoIjKZgvMVIiuUAogE7VqVSDeTM4EiGZeYfRcTFyVO4TBorm5W0pawhHGqH+THWBDQnadRMSGf5V+AIpgI1sm16Z/pHmNwunHhKcLD6i+DbY2j3FZleT0CwmrYum2+1ypzQusmYUA+FC0B0EbVUAVBa9lYNCn1m0ed+VRIlztUtcRNcTZNAa9MFRCh06bZIerQNglnfIY2SDOWjOFNsqTEUyfL9Pg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QkNsYWJkL21rK1EyV3pyUVlydFpjWUtLdmoxc0wwS2hpSTM2TzlYMEN0eWt6?=
 =?utf-8?B?U0QyNldlMW1TTU94Qmhkc2p3ajQ2SEVNVkh2TmlOaEg0c3FUZFoyNDMzNmJt?=
 =?utf-8?B?aVY0L3NHOUN1d3B3TkdYZUFvV3BGTkI2M1lrYUU0QlNjS1ZJTldqSHI3UVp6?=
 =?utf-8?B?UTdzdm9oaFhPSWdaVnczaGMwbWQxOXBoODkzOFRBemx3dVdxeERoNXlmckZp?=
 =?utf-8?B?NFlUOTNNSEhtTnNzZWs1a1ZUb095TVpIT2packd4Z2VaeFYxdHdOMktGYmhN?=
 =?utf-8?B?NUZxZUpMalJ6ZzFzYklHUXoxcW4xY0JKNmJ2S3dCL0hVNE8rQ0MzQlpPbmxZ?=
 =?utf-8?B?UkFMbTdORkFHa1QrSUV5VDY3Z0xBL3FsU0VxNDhZbkZIdkszcU13WXN2Z01W?=
 =?utf-8?B?MldmZnVhY1RaWjNZa0JYUkNlV2J2LzEwdE5XcFBMTnVrZjNCYkxsUWtYTGpV?=
 =?utf-8?B?eXNRcnllMFVoSFN2aHNCbE04UzZtN3ZBRzZpeVdCOGtIN2RBT242eGhoc01K?=
 =?utf-8?B?dFpJUmpDeDEyMjdSLyt6aEdmSnR6d0lUUjlmRTl4VEVLdXA3a3VMRUZWNXFM?=
 =?utf-8?B?bHJaaFhQaExsTVN4dVduc3Z6a2NYenZYSUZFQ3VQc1dYRU42aFpKQlJjOUVG?=
 =?utf-8?B?Rk8xYjRxcmx0cUtHYThiRVhGVHVsNytoZzJPcXJqVHZUVW1tT3F6c1RDZm5R?=
 =?utf-8?B?aFlqZFVmVFR6cmdDcW9EcXRzNFA4UzczeVBFa1FGYXhGMkphRDV6OWhXbTl0?=
 =?utf-8?B?WHRSU3pPOTFCRS9YT1BRN2NWdFVKdG16RE50Ny9sdzFmU2s3L3hPM2VncENG?=
 =?utf-8?B?MHVvSWk4T3ZmS2xFTUw1Rm5FaTduMlFiUURMdktuNU9KSWlZMjV2Q0J5WVJV?=
 =?utf-8?B?M2x6OC9iK3FsMlRnV0tDVjlpd3lhbytwVGdOUWF6UEI5L3ZwTUFySS9LYkFI?=
 =?utf-8?B?eWNHczI4YS9UZXlmNHg0S0xEdVM3SnU4WURWaUh5RTY0OURnSFBzc1RrWXZi?=
 =?utf-8?B?c0pTbExyVUdQdkNWTmFBaWZwMC9wVU1kT3ZpZ2hpZVBUcGRUNEQwcHdlUy9R?=
 =?utf-8?B?aVhLNGtNSGgzaWpiWjA3clZqNG5SL2puZWZNTHVRd0VVN01vTElvSVhhbllI?=
 =?utf-8?B?MGwxc0pxU1RUUXoxSXZZVVBTcDF5dTFmVm44NVdoZkhCQmpidGYrUjc2TjMz?=
 =?utf-8?B?eGNBdytIb2U3ck92eVlBN0J4MGlzcWh3b3JONFkwaTNSb0lyS1VpRGUwbUlQ?=
 =?utf-8?B?MU9hYThuUzZYUVA0OVY4c3NieTF2YjFaUXZoeGZGNkZhUUZGYXBMOGJFUnY5?=
 =?utf-8?B?T1JYT092R1p3RmhLTmR1SlRLYVVPcWtZK3dxZWNDWWI1Ri9oR2t6MnNJMUV4?=
 =?utf-8?B?V3oyTTlCdFNCb0ltUFEwd2hLT2FUbGJHVVBxRWFlQmRra28rMGpaaktzTkFu?=
 =?utf-8?B?WGc5Q2tGZ1pzS0hVSEtKTzV3MjRxUUZ4YWt3ZEFCRVk4MXVQV1NMekE2bHJI?=
 =?utf-8?B?WmRmVjdjLzZPenJPQ1JTQTRGRTZFZ0ZNUWNFZ1ljRmJxSEdMOWUyYmJtdmZn?=
 =?utf-8?B?QWdOL1Mwb3djc0x4QUhIR2I0RHJPNnEvVTJFTTJRT0gyS1FPOFluTDR1RjNZ?=
 =?utf-8?B?NVdZYlNUcDN4UUZzZVlIUzMxSU13TjFNdUlOSlZHWk9kdlJZVWh4T3NjS1JV?=
 =?utf-8?B?U0ErTDVQWTRPZ1VrTFBlSzlDMUhvTDRZUys3b09rRm9RekR4YXBZSThEdlpw?=
 =?utf-8?B?WlZtWWF5Y3NqUVEyenJnTERYWjNmVG1reTM5VnJvUFczbzdFaUkzWTF1WVYw?=
 =?utf-8?B?b2hZUVQ3RkNWM3FUWm1VdlpIeGRqaGwvTGt1TWdJOC93Mmt0ZllXclA4K3pi?=
 =?utf-8?B?TStOZGNrOXF1TS9SRCtKRCtHU2N1QXhSWm9EL1Z5LzRMMEZneXIvVmV1YmJH?=
 =?utf-8?B?NGFoeHp1Qld0WlY0RHVWUVF2eTltcjFLejFOZWhCMUdnVWdnUU9DZHJ4dHVQ?=
 =?utf-8?B?dHdYNHM0dzkwZGZrbDlUeFl4R1MyMmpJZ2NUV0FyU3hlc3dOM1lvd2xKZE1U?=
 =?utf-8?B?dzJuemRsK3czcXRZV2UxNXlnemd6ZVpUTTBObUxGbWFCTmpGaXJpaWgxd3ds?=
 =?utf-8?B?dmpXL05sLythNDRja0NBclJDek1hNXFOTVQ4UmNXay82MFBQRVQ0RUMwNnZN?=
 =?utf-8?B?R2xPUEFnNTh5UnVRY0M1cmw1L0hFQXZTZDkwNGQxTjVqMDNydzBnb3I0dlps?=
 =?utf-8?B?SDY3enBabXNReDF4YklZVURiTWsrT3dhdDNYb2lQV2picCs3T0VzaHUwMHBG?=
 =?utf-8?B?S0FuTVFBSkEwRjFicitTdW9LV0ZiQ3Vudm81UFRsWitlTGg2R2VOVTdVN1E4?=
 =?utf-8?Q?U9CHXaAB+edJgk86ALSLmTtBQIU6jqQZJ6xTJ?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e97d83-5fff-4091-da44-08df65087636
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:31:52.7796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V14QuVoZLWCvJGUjyXF6JFWBE3pzbxbnmuyUP6rpMWDoROBnXcbLQIDVrsTe5e6IwcN9nIy/1xUqSnEtzpEb5plN4Q746TEHtLgkhA/nNxWIl9lq/rCidRVl0XKXRKrg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8541

Without .alarm_irq_enable, RTC_AIE_ON/RTC_AIE_OFF fail with -EINVAL and
the RTC core cannot disable the alarm.

Implement it using isl1208_rtc_toggle_alarm().

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/rtc/rtc-isl1208.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
index c017c8c78d15..f928b664ba0e 100644
--- a/drivers/rtc/rtc-isl1208.c
+++ b/drivers/rtc/rtc-isl1208.c
@@ -554,6 +554,12 @@ isl1208_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alarm)
 	return isl1208_i2c_set_alarm(to_i2c_client(dev), alarm);
 }
 
+static int
+isl1208_rtc_alarm_irq_enable(struct device *dev, unsigned int enabled)
+{
+	return isl1208_rtc_toggle_alarm(to_i2c_client(dev), enabled);
+}
+
 static ssize_t timestamp0_store(struct device *dev,
 				struct device_attribute *attr,
 				const char *buf, size_t count)
@@ -697,6 +703,7 @@ static const struct rtc_class_ops isl1208_rtc_ops = {
 	.set_time = isl1208_rtc_set_time,
 	.read_alarm = isl1208_rtc_read_alarm,
 	.set_alarm = isl1208_rtc_set_alarm,
+	.alarm_irq_enable = isl1208_rtc_alarm_irq_enable,
 };
 
 /* sysfs interface */

-- 
2.54.0

