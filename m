Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898613;
	b=OvuUZvhrJ3hLjnAWhQiUUYIMP7XPD8i6Fjk0tKdyVDyK8MUNTg4vHMXa1EJ8pPLu1V6T
	 M3/XL3xH10D4X/iZ80MXLT7JFzSTQujD0Wa0yTTgzqQkahnp4AAZTkUwENgf/UIkpecaC
	 DUpPlUz8HvMWa9TzSW2DTi7X6H5qUtxKgVOQcuGCbgP/jeZ8gYiRa2INlZJipDhAzF+kX
	 OhBSxVR5wOyrg5MhYriFfbAhJeke1h8I0g+nvnud1lI2NzN+zb49NOoLw4m2SXDUEtNhI
	 URAulhGyFVVVE9fpFBPK871Zc3yyucizQldHtYTDlDD9xO0ZTNpMJjqx9a2f14giv6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898613;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yY7+tTCLB3c0fN0Rgk9UEjk+B0QCyg2SuOzRh/ziEZw=;
	b=ne55+wWmUyzFjVQwvQdHwJopSapQ+W2IS0WgzNhIpNycpFvAW73i9atLkD91Ie1QTVz8
	 0/T3BfLT5MwaEQ9PT/3wDbzhpw/ylmLW1fu+X9S1hovSl76ZPdphE1/5IHRr/uBs+pDer
	 pyvdGE+3jF5/B7yP3uBPZfn/v+3dpY7igccOMZ/7G0GpDFJjLGiiXd9Uvelc+hXBdI8AE
	 b9wlInlptY8CTXO1RWBnVapDqeTm5WQHsK1k1FdxUnVzUeFMDGgQbE5woU0OXK41cfeSU
	 b1WH228pM4SIbRBhX9VvAb69IDTDUEHhEMCFuq6iDhh5Vb7Opw0bZPjP+SAn+JqssWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wpG6XaYg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43FF4606A327
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 10:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43FF4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wpG6XaYg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OpWkQ9ocAqZpEbZXy98eZofyN7mu93mtvKTKmFpEIsD8FSqu0PydgAchYt4Pk6lemnr5oQIgVkwo7GbAYC+icatQa+SN1f205BJkoxB+P3D1+ltHN/C8uOC9igbHwm90l7apRPP8/1b+E0uaJlBQe2imRMqTnhI/KEcQbCEx/7349k2YOJOJRRMM8hnotDuH0LPUT9hIB8LMDhrRZe956MEdVCKqdRFanO5Fu2vsSbeZQnMbfGOxIyjRBCMESRoJKWKi/V0cYLyyHl+gfNUL0JwNxqMV6Jm/nZZ5kYTj7bFGs+sX4b2tQCpfbnFweZDrc3zsQ2ZnfnO/cxN6uqT+zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yY7+tTCLB3c0fN0Rgk9UEjk+B0QCyg2SuOzRh/ziEZw=;
 b=qEmGhSy9tZutoDpp/Ch42+RC7bt6W4+EdWyOzqzX8V9a8LOehQ55TmLO77xY9bT0YRMRuXcdSFua/FG58Ro62/B3+c5A7m45nVfJr9NervKlZ8cSFSCg54QxNtAXwXzZjCKjina6hOGWmGLSE+0CLngScRzyXWx3eu6civPuq9WNvZLeZyuNYVYS9ZXE9+2Y5npT5UTRs1ZMxJuSt359pgUWP36r6R30+GwGLxvRKy7+T3+uLsQwNBzmvAj74+eh4uYuMdpHBFdzSuO8bwgVz2JwcqR//A9nZt83v9oLuBCW5Bc0cr9XgEMUjhuqZm/6MwXKZ1pWp5elFuU4kguQ/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yY7+tTCLB3c0fN0Rgk9UEjk+B0QCyg2SuOzRh/ziEZw=;
 b=wpG6XaYgSlHju7HzuXmQTYKqzTyvUnYqISbGMQR7jGKi3dKMRMPCtRv4tUrJyj+uw+sRg/sSaSd7J5CAT7eEoW6YmKewqSxREXw4RNnTjcG57s2ZK3Zc97RlwsjAzgk1n8+DAFZyaZWcgNFSQGH56pIlUeJT0PGupK9UErEfjKtcYOyzP/bpNbYndbuTX06kVaAnF07IQnyGPko6HFJATGZh9L9KPWUoV/QfmM74cUqBp0G12uLQftuFL+CJRm7Vq+zI2zM0PwKowHDy3CUsCvGE3PsaasEqMN9K5VyFw7m4cdZfQ1b+DRyMyqPTrNrBZWkr83Gwx/zMsNae19zrBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI9PR04MB216695.eurprd04.prod.outlook.com (2603:10a6:290:84::7)
 by DU2PR04MB8998.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 10:30:09 +0000
Received: from MI9PR04MB216695.eurprd04.prod.outlook.com
 ([fe80::35a4:59c2:632b:db2e]) by MI9PR04MB216695.eurprd04.prod.outlook.com
 ([fe80::35a4:59c2:632b:db2e%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 10:30:09 +0000
From: Ciprian Costea <ciprianmarian.costea@oss.nxp.com>
To: Matthias Brugger <mbrugger@suse.com>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: NXP S32 Linux Team <s32@nxp.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	imx@lists.linux.dev,
	Enric Balletbo <eballetb@redhat.com>,
	Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Subject: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Date: Thu, 10 Dec 2026 11:30:06 +0100
Message-ID: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4PR10CA0001.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::17) To MI9PR04MB216695.eurprd04.prod.outlook.com
 (2603:10a6:290:84::7)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: MI9PR04MB216695:EE_|DU2PR04MB8998:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0d232381-f163-4fcf-9e7b-8fea1492ecda
request-id: 576d9b20-360d-4f44-4ffc-08df56a890da
X-MS-Office365-Filtering-Correlation-Id: 576d9b20-360d-4f44-4ffc-08df56a890da
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|261021121427099003|261102123227099003|10067099003|56012099006|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uORh7vj1JbuuOFVNEk21D1Atl+F4UrRld1xDbMUWrQAUg9+mqti05NXwbMaVS87ZOrIaLUFPXY45OHdiMIWvleyZECgTQ2MMDTnQSpUVD6hPUzJpRviGShmf1yFv7q03x+ev6580SVHoEsIyL677k/cBUxif6AcOo5ZkQc0pP6XDKOqRZjDyzsaMhpqzZZYWEeJeO/PzQ+QPhtboBvVCDyY5kEmB8uyBoO72FvPuoRTMR2g5EoOfYjiWZ06dtJ4G+Zwh6Tch4QniGdApN1lCRJOFFCpfcIR4GFbO4hmy/IFcChf5zaMDAPHx7NUQicbH2eeoPOBlYLTT4PwHNMIL/l4RyVhyHNxhnYXCr43My7JT9bCABvZdX7oLWXgeOhu3k7BJQMVoKOulkuyEQviffUuabaRal7L8dKa5Ic5rBZLLcYGqGNCSVurithoS/gY4/58/MS4hEmen0kbr08RKYFWteGxnPq1lHa5OHVhjMWBeu1ybepsQQiu/JhD4wBGgoI8FOBk7uOsmQxMZYcXoT51aChpv0PfD7VzNO65GZPD1aujML/SIBqcAqD1SA4wn+pRA8xLvC2X4yMpYRwWVx4yK4qcFgmmwRYdTVV7/aWezEJEEfd9GasfMhVDonT/vpdAgW+ccckreSzc4qvYg9RFNTxTP/IM4ZFVF5yWh7m8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(261021121427099003)(261102123227099003)(10067099003)(56012099006)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NW1FeGNqcXQ3VHhnMjJ1dTFhckNudVBHUDd6SnVtQzM4VXlmYzlHdUtMbExE?=
 =?utf-8?B?dENiY3YyZVZUTjhXdXo0YW9CVTZsdkxZb2ZjRUk5Ym5mVWdPcnE1U1hSU3lz?=
 =?utf-8?B?bUtkUU5pR3A0MXhiZ3NyNThNZXpwVmdCNUdEWGpRanF2RU81Q0JSa1ZvanpD?=
 =?utf-8?B?Zmhrb1VpcDV1azY2RjcrcmpBSTBhcnVPdEh6Rks1WG41b20zcnVsL2VWS09n?=
 =?utf-8?B?eU93b3RqU3l1T3k1clA1WTlPd3FsSC9LUnVPdUp1RC9oS09yV1F0c0VuMnNk?=
 =?utf-8?B?dkxrdmg2dG1Iak5HWDc1UjVTTDBZRmVaUXBqMWlHS0Q2ZlI2S1JzNmpQNDdD?=
 =?utf-8?B?Q3B5K0V2TFE4K1dRVnd6cW5kWnJ1b1lXdE00bmY0NFAxUnJ2eXRiUnN2TWhW?=
 =?utf-8?B?ZUswYXhPRmIzRjJKa3ZGOUh5RGJRK3dBMnNWQ05oMGkzcEd3ZnhXMytoaFAy?=
 =?utf-8?B?UmpCNVpTZDg4Ly9PWVpVZVgrQTJZMG9VYmluZHgwSCtxVVVzVS9sbk1QL1ZS?=
 =?utf-8?B?bWlZZkU0Um15c3FxcXhnVHh2Q2ZSbFNGdm0yT3p3VnF5cHpTcWhSZm50V0dy?=
 =?utf-8?B?U0hkK3BmbHF0dWhMb3NpNjByT2ZYVk5pSSszeWdMQ2FrMXB6WWxRVHJoQ1JS?=
 =?utf-8?B?Rk1kUU05REhCREt6YjNzejVvOEQ0R3ZwaUVYSyszMnF1c0dFVTY4N2JFNzBK?=
 =?utf-8?B?Y0J2NmtGRHhHSERLdFJpbWFiU1psZU1Qc1ZwLzNWSFUvRmgxNkFMeFloaWMv?=
 =?utf-8?B?dUQrVlVEeDVxd1JtZHg3Y3dnSnBuell5NjFmdXppeVdJeWF4UXRCRlJ2SjhN?=
 =?utf-8?B?bGZ3Y1V5Ly8rUSs0YXEyZFJuZ1ZtWTlmVEhsTEFHK2RyZFlhTGlaeDB4eEZW?=
 =?utf-8?B?d0pFcnJrb2JpTVJTSHo3eFlUanV5ZHZHV3pYSHpvQTlFSWtlR0MwZ0oyM2x4?=
 =?utf-8?B?aDk2WkFIOGYrRTZiZGNXWGE1QWtFVDl1LzAxbnNDUXZ2Z1NyOU54SUF5MXQ4?=
 =?utf-8?B?ZXNmRXJCaWtkZDBVS0JhbzErVmtZZEJweE9SZU9mVWdTcUp0ZjB0V2ZNeXgv?=
 =?utf-8?B?STZkRHJIUCtZMVV1NnlHVGxiZmhwZ3QzUmttb2tlNWVva0JHdEVPVVRIaGxy?=
 =?utf-8?B?dHlTTGhkc0NpemlQYU9vbG1ITG16c0VERDNHeDE2R3RUS0I1TGMzalpWb3Ni?=
 =?utf-8?B?aCt0WjVRWWpQcytzUlZ0YVVwTXRKamZyNjZOU3A3R1JVQWN4TC9XSXdwcWNh?=
 =?utf-8?B?UkNLSUVtTWRSR0VQUmxTeXQ1QmxaVkpuWWt4Ykt2VXRYdUhjcUg2Q3dmUS8v?=
 =?utf-8?B?Y3hRR2podXNpN0hWR2JIZnRNbmdsKy9xZlN4Z3V4K2lSSEFEY2huK3RkUnN6?=
 =?utf-8?B?aDQra3dYcFEydm1iRHViUVFuWHVFZ1pZM1cyT1NjVkhZNTdBdVo0eWpIS3lC?=
 =?utf-8?B?VzVOTXpKWk1WNEtOZFlRUjlEbmN1VTdGN3NoRDk0NUVDYTRVelNjdXBkUjBI?=
 =?utf-8?B?YTBJd0V2dkdPa2htNVJVWVlpd1pxdFZOZjdUSVlDRzUwSDZBVlQ5OHQ4eldh?=
 =?utf-8?B?L2dmVy9TN3NIZTJMSTJtLzlMRzZNVFRLQ1doaHRYNnRvQ2N5YkRxNHgyN1Y5?=
 =?utf-8?B?dEhmdGlzQXZOQjdoYW0wcmRLdGNvREcxZko4U3NBVGtnbk1pR0tmTGNrcitm?=
 =?utf-8?B?UzFwRjFPNlJOMzVDOUtJNlhUdGx5N2JFZnpNNkcxbFIrb3lTdmxQY3p2QWtW?=
 =?utf-8?B?WGdvenZMNm5HWWNYQXhlbHBRTWRFUXU3anRQdEFVOTJnRGE0R2ZsalZENitP?=
 =?utf-8?B?eitwT3VNcmV6MEVxMldKR2dmL092Ni9LU1U4SE1QbVZ1T2pKSlF1MlBXTHBU?=
 =?utf-8?B?WWgzTkJaZTVFU0cvRDkxOTArT0h2YmpkaDlIVkg1V0pUZEoxKzYwTnNZSlhN?=
 =?utf-8?B?ZmFQVUNVRkNZUkVLNEQ3RnlHSjBjUzhXWk1tcWpMZjVDZm9rbStIb21HYTVj?=
 =?utf-8?B?WW90dDBFOE9NQ0VlSzhWaFBReDVKUnhxZGtDOUdxcnFrcnljc1VGWXlvRFlY?=
 =?utf-8?B?cmFCRms0L1VwdWpReDRuZ3RuLzVJMlZYeWpOWTlFZjRqSURkR3FDMTJ5L3or?=
 =?utf-8?B?ZitPd3RqTjUxZmw4Zyt2bFVHRWt4akV4bVFnampmWmZWZTJzS0tCRkk2MGhk?=
 =?utf-8?B?Yi9WdWZKeUVmQml4c1R0MHRnR1NmMjdNSkIzNHZ5eVZHWkdjWk44SzNuZEV4?=
 =?utf-8?B?bGdXZjlZdkkwVGExYVovRVdUUXdnSHdHVGdCNGMza2NpWGtFK0xoMlBhTjhn?=
 =?utf-8?B?Vk9GK1pIL1gvTXczNkRmMmNLN0I4SThIMFBBV1dQUGtyVFZyTUFjSURDUDVJ?=
 =?utf-8?Q?gilJ3Srb1EsTk9gY=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 576d9b20-360d-4f44-4ffc-08df56a890da
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB216695.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:30:09.5469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JQ33QVac7F5tOTKhN/sM7z7THSysxIgAd/p2uT8EuxoU6ppAmYc0I7hL0w4GI9UMALkyYZ7F8KS+bUjXZIzce9HcXcyHv3FCPNQHkIHbSWg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8998

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Switch to devres managed version devm_device_init_wakeup() to avoid a
possible memory leak as wakeup is never disabled.

Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
---
 drivers/rtc/rtc-s32g.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-s32g.c b/drivers/rtc/rtc-s32g.c
index a8a67d496eae..6c6cc04dc019 100644
--- a/drivers/rtc/rtc-s32g.c
+++ b/drivers/rtc/rtc-s32g.c
@@ -284,7 +284,9 @@ static int s32g_rtc_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->rtc_base))
 		return PTR_ERR(priv->rtc_base);
 
-	device_init_wakeup(dev, true);
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
 
 	ret = rtc_clk_dts_setup(priv, dev);
 	if (ret)
-- 
2.43.0

