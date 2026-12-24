Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112178;
	b=wYseSfLDiW//4bmQCs2b+OIdFa5HkUFvVVCQWjDFf+BSanJYkicHoMAn9EjmFHG1X5RI
	 6L5R80jBRWcXO5o0eUxxiSufAbGLuKeoaLdpN3PLAFLbeLRuQN7W79szgNVsXL6F5ngBM
	 Jq10XwrsawTwXJAX4vcWQ0Ir/vaHPBoh0cryvJgvbHenYFxFaT10Z8L1GpryiBfo6rF3r
	 f7st25/jNbASA43LMmBsTKzh7K7nqfeTLMFatD1RjMXjXczxChKsauMIxD3VTTLNb5gqv
	 /fBPmg4bSrFLUsJ0QN27X8TQdSepz5xw1pceAic6I0HUPWphoW4Qg7yk9wXrDISXMEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112178;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=50GhEXZxsNg2b1dUANKS6B6K+GPh6JkFpGnjZ9MQvy8=;
	b=rHn9u2lQ+HzEFwOP86XpHDZ/5e3lpLC+R9w8QgvD8ZbP+ONaLabHIRKgEl2E7OJ4Dc8g
	 dAsBR883QeFM/pLJ28XI+wuBDCozFmMMLNzsFVUw/oDyVgsu7HOS17eFYypnK2XgF+dFu
	 UlM6oRwZ2e98jAc+mFZnHRxvL9p/PQc5drWwFISf7J2a3CJBcw7XkCfuGW8fSUtBRX6HU
	 Nv878bOp6FlxgqmklsgJIY6jXRp1DMsUHB3IhSWNnFGMuBVZC/8bj2E0MkZ3ZsDoxmgd0
	 Ic+Nfgzwpq+MutR6hy+Xju5esvkMvdD79VcHKd45vMrHQNxdwU2+PRO87OM5YNkzBdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RmjdVKLy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.29
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011029.outbound.protection.outlook.com [52.103.33.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAAC606A681;
	Thu, 24 Dec 2026 11:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAAC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=RmjdVKLy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=if80DEnpDcJErMJBCPtDolq0LzyOCBVQeMJsxqLadZeL3KiFlE173DCBS63t8wDxjoOxUbXL3POnLYpBqaQSzVq2/Z4/yGtT6TTwQRWoNgUU3HQhlbbfOGvCLJo9bq44Nj5YRaAlhyBFGcQ4H0pJ8Yyh19ohjtnkLlFC+P/DadGRhxJYRVibGtD8n7uNjL3NScrnAbnhr3quXfCzIgJq4squTcgMznSKY3nysLJDTYrbvNmY/NZQcH+3nhWPLbcHBwVE7xho8xxlN5HdPf0uy5Qgju+cUUaJe9D8JrER2gfdYq79mjGRW1bqYQjSJuZyirVQKYbiTAFAYc8NBKkpXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=50GhEXZxsNg2b1dUANKS6B6K+GPh6JkFpGnjZ9MQvy8=;
 b=cELaY4QC4sz2X9BURy6B+4Oej0u7lIABtKP4ijdJQGQrtQonai7UE7hef9tbzqsHNZVWfw7otfw5pF9sV9Pr3sVFQpHw9QBOR87cYB8v53+PWcre+D3w5wXF59du1IBqq849tdQGxiPjJecxLYtzh4QFTvldara94N0QYbpc7mi43JkSpf2RCGA0C/G4K37n09d6FTHYA6aDZH3zOou12MY9fejq7419ORltzErnjc3wYMPRwycq8xrKwRhK8NOIY0Bz7Y5JGjxB3JOX3flujecIw/g38cRwFxTxSPluMCQ6ZbS7r6XDI32NFwalEKYRDOdgRii5nDYOBj8Okv3M9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=50GhEXZxsNg2b1dUANKS6B6K+GPh6JkFpGnjZ9MQvy8=;
 b=RmjdVKLybiB1cfdcILqJFBjgYdJzmYIWzgcGQFWgdMC+Wy9EHMuBvKo8VHGzcMpg0hnnxPEurxagaVizBLUXdMs5B8rZ8vJNpXzFtaR7g8bnWEqJXcNWT7HGLWyyQ7PVu/HpUTpm6gwNw5DwEKtfEF8BxoOeDD9Sahg8G0237YT8ymztS5hMJ/g2CrUuuMTLWXWfm2xy/L0/aqdYwWHkBkLGn3V4F/g8KwPDUtqO+dk62lgopb0PoUrV03g/r5Lf5PfpJzFhMt6uVa/mRIj3VR0MlEyWuv/kZtNfaRTinAI84Aqip/vP62MLECxkWcev90eaGHooPd+Af/sl2nNZsw==
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:267::9)
 by PAVP189MB2333.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 11:36:14 +0000
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9]) by GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 11:36:14 +0000
From: arifbalik <arifbalik@outlook.com>
Date: Thu, 24 Dec 2026 14:35:39 +0300
Subject: [PATCH 2/2] rtc: test: use mod_timer() in
 test_rtc_alarm_irq_enable()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <GV2P189MB30782E24E225DBC9600EC383AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
References: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
In-Reply-To: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 arifbalik <arifbalik@outlook.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112168; l=1228;
 i=arifbalik@outlook.com; h=from:subject:message-id;
 bh=4JB1IkWrvfUNK2nkOSJp5EorZUVFENrTaj9qu1QKMQU=;
 b=tvT8JJaKtKko6ctzznQfWNvd8YG0F+1Wq6LFSh9ifF/laIqioQXoKitb6s9mKZ8reG09nvzHB
 JfWEiTQZ6zgCArLZQIqB4ybhooUwwCMjJFU7pUv/fmvo9Vf5alHquFC
X-Developer-Key: i=arifbalik@outlook.com; a=ed25519;
 pk=WKhJyl796LukGx0IXmaSF88yzBYBz7J7sJUIwTRDHzY=
X-ClientProxiedBy: VIUP296CA0155.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::9) To GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:267::9)
X-Microsoft-Original-Message-ID:
 <20261224-rtc-test-timer-fixes-v1-2-b942bae2ecfb@outlook.com>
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
X-MS-TrafficTypeDiagnostic: GV2P189MB3078:EE_|PAVP189MB2333:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3230ed7-9863-45c3-b951-b36965d3888e
request-id: 0b83554f-c60a-4249-ac17-08df61b21d94
X-MS-Office365-Filtering-Correlation-Id: 0b83554f-c60a-4249-ac17-08df61b21d94
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|41001999006|12121999013|15080799012|24021099003|261223233016899003|5072599009|6090799003|23021999003|260925184616899003|51005399006|25010399006|19110799012|8060799015|3412199025|440099028|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Q1FFWDc1aGhESkVrYk1WeXdyVVduTDAzM0VaazRTeG03L0Q2aWs4cU9aUVhO?=
 =?utf-8?B?ZmxlaWUvYlhqYU5Xclh4UmtnUk44VlVONXdvV1N1Tks0OCtSQVJMbjhVWFY4?=
 =?utf-8?B?V2M1eUpweU5hMVVQVmFYcTQ4RG9vcFpSWkYzeFFTWHNpM0xaZnlpcnFTblQx?=
 =?utf-8?B?NmpvbVh3ZWRHK1hzY2hhd0x1OE4wZ0JTdzZ6c0hHanZFVmE3eXA2N1BzYmdY?=
 =?utf-8?B?d05Yek1OdFpEWml5N0s0SVUxbnpEYUk5a3JicnMyQnFXZUxJVEEyVStDb3F4?=
 =?utf-8?B?RUw2VERxOUlaNFdHU3VHZzFMZ0ZNNnRDVUtKbXRMUm9QMEQzc1JSUHhrT1R0?=
 =?utf-8?B?YkFqZGZ4cnJrUVdldk5uNjJjaXpOaEJ1SzVoR1NhaGRmZXUwb1QvQ1NyVk10?=
 =?utf-8?B?eHFhUkh5UU95TThqNnJmb2p4dzJVazRieWhJTTZkOGlIYlRZRjRacGk2OWlx?=
 =?utf-8?B?dXRKbldRVWRwMGVyL0c4bXVSTndlNFMxRFRUQk9hZkNtajIwaDRoQ25Mc2ZF?=
 =?utf-8?B?bk1lR3h0ZUQ5SVZjMHZ2SEowR2luRHRlemoyZU5weXR6aUNURGhKbmcyMGJQ?=
 =?utf-8?B?QWhlRGFhajcvZWRMUUVlRTV1WjdqR0Vzb0FJa3ZWVFpxWk1kNGd0Mlh5TFFq?=
 =?utf-8?B?ZUViSFVZbmhZU3JqZ3k2aGEyRElKU2NTV0NnRjRhdHNZY0pMdTVoYk9JV3Vn?=
 =?utf-8?B?cTRhR3JDK245dloramxsRDZZUVEveDBzWlhCaTgvUFhkUTFqaDRmUmlFQVow?=
 =?utf-8?B?RGxRQWdOTFh0WUVQelY3SFFoTkpyVlZGcVNDbmJPSUNpbVBvV2UrZmFtdjAy?=
 =?utf-8?B?c1J2cmlvaWlKMEIybkxyY1BoNXVobmJnWml0OHAvTHprV3ZJOVU5RVFLeEgr?=
 =?utf-8?B?UENmS3NkYnhqdmVMTEdrUUxseS82amRENGJJbGs1NVg2dTFjaVQ2K3hxVEsy?=
 =?utf-8?B?alJJbmJ6ZDdjVmxhNnVoL0xWZlJSK1czVXI0SEZTQUJTcXcwTWtEeUttMFc0?=
 =?utf-8?B?TnpXSVo0VjFtSEpnUWZGaXZVNWJmMWkzVHltVi85RTFYcWZyQVZSRFpIcDBT?=
 =?utf-8?B?bXhGMytFS2Rja3I3aGU1dklNNFk2QXJ2eGQrNE5RZ2ora3Uxa0ZmTHpYckVD?=
 =?utf-8?B?UzZYQS9YditKQ1N3cXc4Mk1pT1Z5akw5MkI0Y3ExWm1SS0V5d3hsenY2U1JQ?=
 =?utf-8?B?bzEraTdyQUlQdzFkLzZtSnJkb25BMTMyTnR2Ukk1eVo0bmNiSHNNL09XMXI2?=
 =?utf-8?B?RWQwbGR0UmRJZHdrOTNFcnVlbExQMkFIbFdWYUVlVHFDeUd2SVRLYzN6QkNX?=
 =?utf-8?B?SjEySXJlZUZMMG9SQWRxM1o4S2c3VHg4UXNnSU9YUkVEMCtxMEN0R0h5TFJt?=
 =?utf-8?B?Vmk1b3FMSXJzc0NnMS92TmxPWExqeDRBMzZTYmdvTkRuRlVpcmp5NE50ZHJH?=
 =?utf-8?Q?1Uj1YfwL?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aGRzTWdWa01CRjVHMlU0dTRGdHFFQWsxZDFuSi9SdTZETHhpdkkvZTUvaXlZ?=
 =?utf-8?B?QzJEdWRmcUg5dzlWRmhLOWdDTndaQW1tcWZjYmJ5NG13MkNEM2k0L0dUSGxt?=
 =?utf-8?B?bFVyZUhuTUUzL3Erd2E2S1BVV2ZJMDdRSEZpblRDeGZZV0ordERzaE91eTA1?=
 =?utf-8?B?RDJ6WHNaVngzRjRvS3lmaHc1cGphRWZDWCtRU3pGUDZKczVHNVdzcXEzS1ZQ?=
 =?utf-8?B?cUwyWTRGclRvOTUydlhmUDVyWlozL01PUUdMeDBwNGpuenVtTXpra29Ha1VE?=
 =?utf-8?B?anN2RzVTbW9nNWdBWi9DOUpxTytUNVF6VUlzV2lnc1pFNU1kZ3QxRE1YcUxy?=
 =?utf-8?B?OGhBZjJaMGJGNUhFK3RKM2pBQmkwZVZMVW1tbHZoa0xLUWFVVHA0eE5CRWlx?=
 =?utf-8?B?WjNWbUVwUlBndHNYSE9iUUxpT1A4Z3k5RGZKMEVxOElMNGFWNUlDdTRUOVVj?=
 =?utf-8?B?MXJzVFl4Wmw1WE8renlsMEdiallybUhtWnpFMjBJbVJ4TmxzTW00SkgwYnlk?=
 =?utf-8?B?bTFieCtKY2N5YlZna2ZYZkhoZWlKeHRGbWp4cERWTVAxRnBLRi9uR0ZPV1pp?=
 =?utf-8?B?V0VjTjFMVmc0bEVKck9ZMjZ0SCtJSmlBQUZEOG5ONGd2Z1NsT1JNMjg1QzN0?=
 =?utf-8?B?VVJtcUVRY1I4UUZ0OG1MSXN1U1diYXVqYVdVT29lZW40b09iaXFZN3hTeFJa?=
 =?utf-8?B?R09vWFQvRktVSzlyQjVDZElhS3BrNnhJRVB0REN6MjQ3bmEvREtRcnJWR0t2?=
 =?utf-8?B?cHkrRE1wd0RrWFRhVlR2Q3BETWdmbFBFWG5rS0JhYXlTeHFROFpzQTlLNEtJ?=
 =?utf-8?B?ZDFyYkFpVmQxMWtGekwzUzA2elhrcTV3SGVFV1hIcXdBMTVHUWlzcDYrQ3hw?=
 =?utf-8?B?enZmbVZvOTBxYnhqV2RKUVZ4N0lZUTI1Z0xWcEFKSklEVW5lOUJnSzBqakt1?=
 =?utf-8?B?ZDNzVDVmNnJxdW1PUHkySDZoQWErU2wyVThOTFdCbWtkazdnM0xvTlJTYWd4?=
 =?utf-8?B?bGNIeXFpb0F5TFhKemNTOHJRNXlTWmJIY290MlhQQjhFVkd5YlpYYkJhYkhV?=
 =?utf-8?B?R2U0M1BXWVF1Q1FlNEYveFdFNGFBRXVGWVh3b05xTzJYRHJMUGF6UkNrL0lL?=
 =?utf-8?B?Z1dvU0E4am5SWnRjNGdYWGZCRzNmZmFJMk1PdjVBbndlUkZ2cE41dHFuSGwy?=
 =?utf-8?B?TFJ0S1BENXAyV2ZDZ3Fpcy9CMnNGRTJLL0ZnSXlkbEd5VnZLVEkvcktvN2pq?=
 =?utf-8?B?SUMvMXBET0E0SmdLZUJRQ2FxKy9xKzY1ekQ0aGNlUzFlOHNwRW5MMFM3NFhY?=
 =?utf-8?B?VVhSUmhWZis3bVB4bVFvdDVqMXQvYWhsajY3aFZsVDhNUlBlVjhZRmpsUkI3?=
 =?utf-8?B?RzVDYkwvRkFlY25UcDliZmVlQklNWUh2UFhJQVhrSUVEZlM1SGFFL2lYTUJh?=
 =?utf-8?B?YkdHODVTdjErSmYwWVNyaDZheWNHdlJYdTVjOXdHcUJ3K3ZRamk2ZFhpQVpk?=
 =?utf-8?B?WFJRa09Lam0zdS96eW4wa1lkS3V4OTZaWW9ZLzAwd29YY04rSmRzYUIyUkNJ?=
 =?utf-8?B?V3NqTnVzTE11V0VnUC9wUytVUlVyMUxNSUZERDUxU3Fmemp5VWFTV0lxWThv?=
 =?utf-8?B?cStBQVEwd0ZaWXozZjRSUDA1aklvT0tFSE9jWFUyZ2hDNXBUOGJQVUR5d0Zl?=
 =?utf-8?B?VFlLVGROUmMxS3FpUnRkVkdtRGxjdkpvNEtNbUxDYlRCWHFyZ1QzUllCTlEz?=
 =?utf-8?B?R0FKeGtDMFBjQlJXVDFyVHV1ZFhDZXp0dWZ0K0JvRUdsVlV5eUtBaWhDVGRn?=
 =?utf-8?B?YU5xZFk5S2p5NWRST2M1US84TlVTYVVaSXpZT3FBb3NZSFNhUEdGcjN3dFJH?=
 =?utf-8?Q?qNYJvVFl/ou/r?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b83554f-c60a-4249-ac17-08df61b21d94
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:36:14.1458
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVP189MB2333

test_rtc_alarm_irq_enable() calls add_timer(&rtd->alarm) whenever enable
is non-zero. If an alarm is already pending, issuing RTC_AIE_ON hits
the pending-timer check in add_timer():

  WARNING: kernel/time/timer.c:1248 at add_timer+0x7c/0x84, CPU#0: init/1
  Call trace:
   add_timer+0x7c/0x84 (P)
   test_rtc_alarm_irq_enable+0x70/0x9c
   rtc_alarm_irq_enable+0xf0/0x144
   rtc_dev_ioctl+0x4b8/0x87c

Use mod_timer(&rtd->alarm, rtd->alarm.expires) instead of add_timer(),
and timer_delete_sync() when disabling the alarm.

Fixes: 8be090299402 ("rtc: test: emulate alarms using timers")
Signed-off-by: arifbalik <arifbalik@outlook.com>
---
 drivers/rtc/rtc-test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-test.c b/drivers/rtc/rtc-test.c
index 8bb297437..9b87e8d54 100644
--- a/drivers/rtc/rtc-test.c
+++ b/drivers/rtc/rtc-test.c
@@ -84,9 +84,9 @@ static int test_rtc_alarm_irq_enable(struct device *dev, unsigned int enable)
 
 	rtd->alarm_en = enable;
 	if (enable)
-		add_timer(&rtd->alarm);
+		mod_timer(&rtd->alarm, rtd->alarm.expires);
 	else
-		timer_delete(&rtd->alarm);
+		timer_delete_sync(&rtd->alarm);
 
 	return 0;
 }

-- 
2.98.0

