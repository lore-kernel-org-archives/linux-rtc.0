Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479110;
	b=lzSa+/l4shgWgPIjdmaQndKvNZwTZelzHELzFElnUg+e5WCYHY6X5UyRRANBlDmNan1/
	 v9uCDGOhbdEDeAqsktkvQylxwmFwc1eN8f5fww48rHnb4jMr24gJGuZFbwlIL5FuEru2M
	 qvzFGRr2DGv8eIJksWSrYvcoN3JvopUfaK23Nz+WpGtWNN1mX0IhCUYARoYTLc5Sbtlbc
	 pgYfHK1Cgmrt/6plLRQFr6PkP4r9lLXeNqRVX4f1zl0ExEsjU5RmeOuUdItienH2au+Sr
	 knltUUGnkp6hW42UD5l2TiNE1wyC9Y/V1CDgp0a6VaBrkoMpznb/kTosmOG778AK9Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479110;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=dhJ3i4XaEwHOBnPB4g+BkT+5wpa4eNk/yIwnamdgG6g=;
	b=r+zz1+6xeJrn4QlfcHbgnuO2BvJCzGTenMG/HF76eB4dqXrhUgv/PDENkaHPTv3ERi5q
	 ec73QxKHw8HID7nm02kC2bHoIVKWRK+vx2K8lybOnM+COh4Iu2XAlA4h3F4s6LiLrBr/v
	 DbNCs9Q8SG9wme/4fbROLMSf1fczwG542VPThWIDf5AB8ljNUehtLTBP2njXz+lb4tn2n
	 jBzyfNU7oYDlYPsCRpw3GGNx9lEcjM4eSYVIBtLRjD7Odk7pokioKIgGZqNxqm53wXG90
	 nO6+W3wwJk3iUO//EwELvJNrcAsMaxwoDD6xnDoCNKcoiBsSXTek9qdw5/5CLEwK9HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="Rfsk/tBD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010033.outbound.protection.outlook.com [52.101.229.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBA4606A31F;
	Mon, 28 Dec 2026 17:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Rfsk/tBD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l7XB+I9pv6GSCIF7BYypaJ4xWcfEAEWPpnQSoAvkNLd1ppKx/b/cvAbmGBx/rt5N1KWAlMMNLOLsibEQ/pFTrIh/x6VR7kRnfEl7eY9NFeLt29Ejsl+UnNlflB9BUdA1JLtR7cnJqFuwi51rQ3QFhTjQi26YJjF1zIWOraVVxhTlHAfe0F/DHEB8ZSDqpp7NpxOKC+CswweHFQky+Odb5NgzoNQyRe/NtY9EMJs72J8t+fs7I0iJCt58Gsmh2HUYBqeSq2SUNRqTiVKvL8xzVSufWko2r0GEtc9H7RXSAdCIsQym6Zmjgc/ANCpZL6xOJHYPRppk5ZwWnSe+QmmQFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dhJ3i4XaEwHOBnPB4g+BkT+5wpa4eNk/yIwnamdgG6g=;
 b=a0xHf9h/WLMwzF+ZqwU55GckqgCcrAfgRCxChcJDvhwQd3XDnjnfZZlvIVX+r5asiKolvOkQUJoZDxri4sLSjmdEuMohHoDpoEJwosvbgwO1KNn7+pouabtaQO2FJwBHUoNKnur+GqR0Vu9tL35cPfKK0IdEoMQ7EWOh87dG5gFoM7hY04E3r0HxILdV3Zaox6sqrS0vCim9CfxcNbPwZbQ2yd5nw3RjwsQMQyDf9eEwJUtO6QRXQ5Db/cy2ilSD+M/szjxidHBQAt4fJZ3hBAS41ypTCjHVPU5SJJe4ZvB7gTDwM/Rdm6iAM+CQx7n9Ta2hCGPDybKv9Zu4ZOcQWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dhJ3i4XaEwHOBnPB4g+BkT+5wpa4eNk/yIwnamdgG6g=;
 b=Rfsk/tBD8xQdD2xqIfS29ORrFMVZ9lD0fVHidhSDJLi5djuNvlLLgUit1R7S/FSGtExvQ+PeQBdAV8FT2X0syuBK58SUX9aIKOZL6YTA8JByQAurv01zsi20ihKF0VvpYq6r9GGE9B8sYfiQm4i55zDyon+cdq0BIVssCv4SIMM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB8541.jpnprd01.prod.outlook.com
 (2603:1096:400:172::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:31:47 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:31:47 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Subject: [PATCH 0/3] rtc: isl1208: Fix alarm handling and rtctest failures
Date: Mon, 28 Dec 2026 18:31:31 +0100
Message-Id: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPOcMmsC/yXN0QqCYAyG4VuRHTfQGfnXrYQHuqYtzGRbEYj33
 l8dPvDxfiu4mIrDqVjB5KWujzmj2hXA124eBfWSDVTSoSJKGHd0H21a2I2xpnqPFowu0xDigXn
 Vp6Y5dolKyJXFZND37+Hc/u3P/iYc3yxs2wf99FGqgwAAAA==
X-Change-ID: 20261228-tm-ssgrlpcsrc-3234-rtc-selftest-612b8779a820
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com, 
 tomm.merciai@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798479104; l=1566;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=strcA0hOvaqkUnVSHdGRpx6DiWTz0FnNQ4SddP9iAtU=;
 b=CpVeoKlxms6+pi3kDJiFEk2bDLRfmw6HznEid53r6uSqmlaCdrsE9BlS87FtZv5Hnn9Oy+5Ds
 6vYtdpgfvIFA7hZEAnA+7GRebLl3rQxY5RNQIWbeQjDdj6kRHpFGMFq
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
X-MS-Office365-Filtering-Correlation-Id: 3950c2e7-aee3-4230-3474-08df650872f2
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|3023799007|18002099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	LkYgkr7dER1l4JhYqk+tbpKy1XDvLIgxZDttznacwUeVhpDdUKsap1jy9S7Sd7SAkL+seDSjP5TRf7TGp/SBmZB56YmZsEk3+KDzpe7t66YLm7KLmbkokh7GM8uzexWrJNGctD1eIsaAqrGtJMojyV/KmaR3YGf5wZdrmC/3GmZrsTMb1wsdhqvdUezPAIrEEf+uQ5W3M9y2Jhbm9f4+f4ryrLN5AQ+oRe44VJFHPW+p4iuiGAmM2UGbqBj67v4JSu0SligD6tgK9xWLEXCTgDSI829v/b7xrGcVllVkjaAvWNGyLhA5ydFx4c1e/4kTyI6iUiup7cR+wOuhCQYL6CiO57CizJsBDpNl2FB2segon12Ky4zDte6hgzNM6X9Zqm364iIQ4mqYKbkWkLSFxgN5cDCC7tsotwUVD2ytiIkgZfDsbh3ogEH2j2iKJXSRu5jEuo+D8AW1nA3TVyg8UFVMBPjrTxIrpJzzhSze1GDfv6NzYcmEWvpm1Pe9GmK2eCmoRYCjRLAnbsXQWbkpP5MemWF/fQVdhgKN58m1TdFOhUHTQJSgauVVIgBJS4ATMrJUoWEa3vdfChUlubNLOH2xql6aA5HcOfFollUi9aHV/XUhqCVn3AZJjZsfB4fx36MvjNUqY0gr07J+fOhYErydCyxNg75MXnzwmzCBnKWY4vd1nheWPlw34kWwVfapimrvs1azp7A8Wg9eYvIxFXdxavfhhR96KRs0vV5tMN0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnloQ2dKRyt2eTVEMHJUZUJuSE5CU1g5djIrc1Z1ZWdkTXNUMjYvZ1pFOXpz?=
 =?utf-8?B?djhhWkd3NVBMUUJsNHNOSkNlQ0toWUdqNUJqZUFvTzZzMkt5VkRVYTF5QUhU?=
 =?utf-8?B?N09PdFNXVFBoaVkyQm9ZMjloWDB1eWpacFhsMW1GbjJ3T2JTeHNVWms5WXJt?=
 =?utf-8?B?Y1lBQzJ3aWpKVk9lTDNtRzJwcjBzSFcydlIzRTZoRXIxMHFsSlcyQXpRMi9M?=
 =?utf-8?B?ZjNmQjV6emlqNlI2SGRlTmdCNVdUd2pmVWNrTitMVlZoTVZTVWhoaG42WnMx?=
 =?utf-8?B?WmJZUW5TN3Nlc0NKY1BHTEU1d2dtY0N6SmNNbmFQVzhxTHkwRlFlK3dYTzIy?=
 =?utf-8?B?NzhPUjN0VXdXWXNxYW1ldVZXcW5mM1Vvc2Zndm5NV2Vud0RwaXhlWTNqYzRM?=
 =?utf-8?B?S2d6c0F5T1lGeWNzNGY2dzdacEUySytCWGR6VDNmTGlUZk12YzJqVmhldlBw?=
 =?utf-8?B?UUV0WEs4b2FNbE5mNy9WNndyck1URlo2OSs5UElCbndOOU1kOXhFUWdmUC9K?=
 =?utf-8?B?ZXN4MVF4SlNCdEdDWmhZVHE2NHlWajFJM0ZjbDM1TEVkYXlXL0pZTCtwK1J4?=
 =?utf-8?B?UmE3bmg5LzE4bldRNDJMUldrWjM0V0UvblB4bndKTTJIUm1OTm11QXR5cng3?=
 =?utf-8?B?ZjROem0zMk9rcUhUVDhLMnFqR1RZZlpwZVhUbGZxWEVqU1gxMTdxaDVqRHFS?=
 =?utf-8?B?Sy96bEpyT1UyK3ZKSGFyR3FISkhpQk5iNEFKcTE5Y2J4NUlaZVRlWEpDYVVi?=
 =?utf-8?B?V3UzWHpUSU5NTjJTL2JBNHJlb0hZNFRoUUhNanRPRGJNNHhYWXFod3hpR3Bs?=
 =?utf-8?B?U2lNdnEreGUzYTF1djV3ZWRkenpDeVBvcXdzOWF5RVhIYVdra0EvTng4TUdM?=
 =?utf-8?B?TWRaTFlZTEhyWGJEYmV1cDdjUWE0bUhnWUJrb0hGNnFyTWRaT2JwV2dnbkdO?=
 =?utf-8?B?NHUxUUIxNWtkRDc1V1ZlcTFNamJpTTg3blJjM3JDNUZJOVZlMkkzKzN1dnBN?=
 =?utf-8?B?WkVyaHhCelZrS2VacnVMT2JJWGJSV3gzU0YxQkd1OWRwU2ZiYWxydlFiaTZp?=
 =?utf-8?B?VjNpb0Y3ckJURE1ia3Z1WXZUVVFiRGhMNm95TktuRStwcUU3M0xYYi9kS2Rv?=
 =?utf-8?B?VjRmY2VvT05oTUU0NzFkeXJ6STM2MEdZSTU0YWY4VVUzZGdxQk1kTWlKU1pl?=
 =?utf-8?B?dzRiSzFLYUdudnhlcnJCdWJ4WmJrSXh5YlBhQVNrdG1EZWFIdDN1d2hmdjFi?=
 =?utf-8?B?QjhKZU42NndvZ21xVk1MRVNLNGdzVnBKR3JpakU0c3RNaUpSY2pIbHVuOTZY?=
 =?utf-8?B?Mk1ROUtFc0hzRUdwS05ycE1kSk9ndmxmYWRGU1VPY1dWUkZvckFIdEpZaGN4?=
 =?utf-8?B?b3VnSWpoVkx1enNyWnZUc1BXUGk4RWE2aktMenA5TjUyWTQ5QjNLcmtKb21z?=
 =?utf-8?B?bXg5Y2I1b2VYQmMxc29rUE5BMFlzZitWeWdIRzlBMnlLdUxEd3IvQkNOOUlv?=
 =?utf-8?B?UncrRXRMMGtuS3d4Z3Q5QWk1SXJwZFZ0RFZKbVlPOUlMRzVvY0I3M3g0L1Nq?=
 =?utf-8?B?MERKbDM4NENOb3AvKzdtL0tkSXRIcXpzVVVaQVBlUEZleHBydml1elpLUHNq?=
 =?utf-8?B?TDd0aDAweGp2RzRVMHo3RFRhc3RuZFMxUThCK202bzhRcUVpMXFwdSt0SGww?=
 =?utf-8?B?eFNsWkJIWHNhMCs1V3g4VENLdEtmelQvWVJ5c2JHZXF1ZGx4SjJDRTY0ZXkx?=
 =?utf-8?B?SWY1WmgzUStsL3JFZ3VZRVpGK0ZsSUM3TEF6K0RwaDA4NE15bjhvdUNaTDJs?=
 =?utf-8?B?T0RBZ25ONVB2ZGowZVFldUgxeVNUWHY0SXk2d0wrcjZIY0h5UFFTU08zZFc1?=
 =?utf-8?B?cW5HbVlxeXU1b0o5ckM0SmZKK2NUYm1RSHJ0SkZ5TUl4UjRicEQrQ1UwNlR4?=
 =?utf-8?B?R0o3QWplNVIza2FmN2I4VE42Q1p2WllxT0Rxek1idHZyUnk2ZHlRZ3d4bE9v?=
 =?utf-8?B?YTE1WTNHa3liNUF3ZU9XSG52QnFWaStkT2cwd1RET3pJYWN0T1loSURqd0hG?=
 =?utf-8?B?cklCU1UxWnZPZlAvS28vOHNZUlp2dUs1cGR0aDBFU0VvUnZNaTQzT3RFVjN4?=
 =?utf-8?B?YVBZOTJRcmxJMFUzMzI4cHBqRDBIZndTKy9PT2sxZERGOXVYeGhpa2xpV2FY?=
 =?utf-8?B?SEY3eWtkN0xmbWc2TXRja3dFNTdVQVA0dlFFcDNURGI3NzYrcFd1bDZHQXpw?=
 =?utf-8?B?L3FJUTNpNDJBRmcwRjZhV3R2bTBUYUUxSURLWUk2Zy84Y2cwbytMcjg0cURM?=
 =?utf-8?B?QWdzT29RTUxxQTRNL3RaTW5pcTVIS0xLeVV5VTZxV1Nmc3ZmR1FmclhsMUtM?=
 =?utf-8?Q?HG37F7yOZHNcDzJSkLyD+g0twpr8nTymG5sj5?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3950c2e7-aee3-4230-3474-08df650872f2
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:31:47.3297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j6/Rm/OlAn4qc0QuiTh+Dg1mhMFliuFjZMlTR17xTHmxNHU62OByk4zkUKuCTpP35pT+Bt761xivNTx3IQeLO5SJOfh26QnuTjHhiwSUdqQRcx55XZX6pfHQPkpi8cDO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8541

Dear All,

While testing via selftest rtctest the rtc of RAA215300 PMIC found
on RZ/G3E SMARC EVK board I was getting the following results:

date -s "2026-12-02 12:00:00"
hwclock -w
rtctest /dev/rtc0

  ok 1 rtc.date_read
  ok 2 rtc.date_read_loop
  not ok 3 rtc.uie_read
  not ok 4 rtc.uie_select
  not ok 5 rtc.alarm_alm_set
  ok 6 rtc.alarm_wkalm_set
  not ok 7 rtc.alarm_alm_set_minute
  ok 8 rtc.alarm_wkalm_set_minute
  FAILED: 4 / 8 tests passed.

This series stops the advertise of RTC_FEATURE_ALARM when no irq is
specified, also this implements .alarm_irq_enable and switch the alarm
from periodic interrupt mode to single event mode.

With this series applied, the same commands give:

  ok 1 rtc.date_read
  ok 2 rtc.date_read_loop
  ok 3 rtc.uie_read
  ok 4 rtc.uie_select
  ok 5 rtc.alarm_alm_set
  ok 6 rtc.alarm_wkalm_set
  ok 7 rtc.alarm_alm_set_minute
  ok 8 rtc.alarm_wkalm_set_minute
  PASSED: 8 / 8 tests passed.

Kind regards,
Tommaso

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
Tommaso Merciai (3):
      rtc: isl1208: Do not advertise alarm feature if no interrupt specified
      rtc: isl1208: Implement .alarm_irq_enable
      rtc: isl1208: Use standard alarm mode

 drivers/rtc/rtc-isl1208.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)
---
base-commit: 1a608ab0108fe2b95aefcdba130dbb50fadb3b25
change-id: 20261228-tm-ssgrlpcsrc-3234-rtc-selftest-612b8779a820

Best regards,
--  
Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

