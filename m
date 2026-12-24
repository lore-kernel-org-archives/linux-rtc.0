Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112176;
	b=nKgrWJlhVezHdJe4yMUDrCQHYkPHUXlnoQyxKtFYkII7choQe7MJnJRrtOWW9cbEVZW7
	 7HbuMMFB6jDOQ4Z4UIdg+26XTJawM2t8905yVi097CVCj0UqtntPDSScubWNnHGuGnV3g
	 qdknr1UrpwGZV+O6ysAYSGNj42JyBz4IJRex/KvVBKzHje2FBd5N5RXFdSIpmrgMbfhe+
	 sLSo2zR69r+moediBOS5PdIrJYCQkZiihoGTjlITSmJ7xf9xIuNh5z8syfUs4lipZIsCA
	 GNTjOqQLFRFNdd5coQa7GgtrCwioSJiaGQp9c8Y+qAPRfBn1MkLLQk3AeP4xpBikfxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112176;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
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
	bh=vlMLMaXcgXEUpD4mVYiwLPdyAas/Ta2g0EV5G367YuM=;
	b=mXQjSwS8d3p+g+lD6yQBXbfpbsN+rcXFaY+bFwhhGGCesLex9SA443w3YbxO5mU5a/66
	 hYn/q9mBExxWMzK0cV11NiU1vGtQnJnKFsS0Xyf5/qZFfubJxqWyUv6j5Eq8+plhhjI4b
	 SdtWJO7zJ+lBc6obfA1mjhwndgLJZ6O+ELd2HkMyh4a/mgg+yBQcjRNbLWFKMADNahCHS
	 PBmTp3DLZ91gQHvT11/FwnQvlOsrkFznZ71i6kQ+zfjQ6asOz18EZuULr5kpKEJaPIbmg
	 0yWWMdNwQmZiAH1gHCNzlP5wBUkt6H90uCuLQnOLbTogrygUWTZihygOUumlMkrQoxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=spgPywxu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.74
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013074.outbound.protection.outlook.com [52.103.46.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E146E606A338;
	Thu, 24 Dec 2026 11:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E146E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=spgPywxu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZfyWcKYS9tpEwtxYORuSfAXfVl70T8TAf8zcShbIQBbTpOWMkNUxjavD5dz+M4RFteDgCITz+xcc+cQ77+Os8ThiBALKUnp4u+JkQLZQ9D0eyT7rEjac2w6EUOLSbgtUD9VC5CXyt61KeKwzD7tH+iJh7lF9YF0SKptCF3/+raKIRiM7SAMGffpSfyArJv3l7dSxKI8HHIELBFboD76sf0WLwMbHqaZDGWUfNfxMrzIVGeV4GLVZviNSemVkewEScgYAaBBF6uRXTxbLhigH/uWkCQhD/oanyzkHSWmqGPBRxwSfpWyfPpMU9SD5zeZD9KXC/mxYjTB9heKd1hZSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vlMLMaXcgXEUpD4mVYiwLPdyAas/Ta2g0EV5G367YuM=;
 b=VLgdkFK2/ZvuoRmIwb07QFZhP9q2s6KzBXDXHJgW0tLVatOuUQ9/ooWt2hVEWb4i6vCA5XBcHbKgygzdXPhtRfWXqVobsDoYEmBQS0mjMJ0UqcRBkRs61aj5+8kYPtoUELw8WLgRqRcmK0SS8ZuRK0fYPMvfpPVYNPYyclpyyGZg/SYl5CGbAxziTwk7vwcbVlMD4Xko+00AeRfs97Gt5+SZY4NmSMQVpmGm5N51FVb2st1bJUgXtjzsMm8/idMBYI72skmox+r8wfNXVHfUTZFkd9fuC3V0KQjGs9Sc7Z3fx9e02VWGsuAGWyffuTokD4cWbuob7UzJm3oQ/Cu4tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vlMLMaXcgXEUpD4mVYiwLPdyAas/Ta2g0EV5G367YuM=;
 b=spgPywxuBtvvhk0nxFJ9/q046MaNiZyWzHWKQDpDgzj583faxVdaCj2lacayKJrioHStCRW5arV1LV5HfQ1eghRPMkQkegDUIXPbFFDc2oWYi+6BSNahwOpzblPHAsEkDKK1hRPnoamQgvAVGVkmXbhyRBJcQc7XDI4OpxMABCSp5LpeIMTyC9KTsdVMUPxvG3eyD7Pywo0VkNnB+Lw1m27REHx4X1EY+thOBGgaQIHRAgzr45meRbuelpNlYTIrLmfa6m7I8qkWc5gky1aPCEDuE+9LBOUiEgFVd76PDh0bTtwFc86RFtQ2NEvcizNUU7PZEcHgn19peWH4qzZe+Q==
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:267::9)
 by DB9P189MB3139.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 11:36:12 +0000
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9]) by GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 11:36:12 +0000
From: arifbalik <arifbalik@outlook.com>
Date: Thu, 24 Dec 2026 14:35:38 +0300
Subject: [PATCH 1/2] rtc: test: shut down alarm timer on detach
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID:
 <GV2P189MB3078E3336AA2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
References: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
In-Reply-To: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 arifbalik <arifbalik@outlook.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112168; l=1765;
 i=arifbalik@outlook.com; h=from:subject:message-id;
 bh=CKIrNMyctiWKzAti3vtwiOhuNrata1zIRarglmArseM=;
 b=bzs8M71ECk/1Z1R1cuI2CvuG5YxFJQWuN3ApxL31WAwAF2aqZklAzoazpIWk8Etp2/JkjTSa5
 mLhBCSrUhm5D03Sg0bt0yXtsDUMBAZNU4eCrsdhPONC7kiFmWlupkWQ
X-Developer-Key: i=arifbalik@outlook.com; a=ed25519;
 pk=WKhJyl796LukGx0IXmaSF88yzBYBz7J7sJUIwTRDHzY=
X-ClientProxiedBy: VI4PEPF0000011F.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::8a8) To GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:267::9)
X-Microsoft-Original-Message-ID:
 <20261224-rtc-test-timer-fixes-v1-1-b942bae2ecfb@outlook.com>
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
X-MS-TrafficTypeDiagnostic: GV2P189MB3078:EE_|DB9P189MB3139:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1189a92e-8e88-4271-a182-a9a3e20383ab
request-id: a2e684a4-e59b-447a-f8d9-08df61b21c93
X-MS-Office365-Filtering-Correlation-Id: a2e684a4-e59b-447a-f8d9-08df61b21c93
X-MS-Exchange-SLBlob-MailProps:
	02NmSoc12Dcj/mAxI/NGvzdUkjNASRo/uccaFTUNMx9nDdXAHqIU6b1IogNnQyImjg/YxQnp2IvB3n5SmxNtszEGjgJwRK2l82SBuIlRlrwRNNR8DMmkdvTPyF9766nbToGTWZXx+zjZaq6BfDbZ7WrKiSUP0mBU7z6A6FjSGZv3E00DiuWgri9XXz33fkhzBUBP7o+vKwZiNLmHf/bUHGt2zt9veaCfpUcDgagOZtrLaNKxyVfIUiaCgZkuuXwKhJ6DrBsHbsM3cqQRzRC3Itzd+QJMAKP0hZNqj0Aj0Tg5YHyM6Xchf48rUNrL5gLz0HwtJF0WLI3lzMNuBe3xO+FmQSbsjJgsYybNPMqi13fbX2QPV4DO+MsfXIgLG4FrmAhrVoOVoUUMv1UWf/jshl5cOYpE31OedcdLG8Kd5uvIQFB5qq7ti6a6zdc+GmB5Ru3ItMpgHLtDVWspfvueAMd9uYCzPsGak01J2ENwuDvQB6FT5TPNkxMWXOGHwvy5xAIJeVQgGh6A+LBsFUwDFVvpMY40q1YjiiHRVnUj5QcRzEH9jBrprBiF7qSHo+M/sJsbFZMDUjYzUCYlvFfsoIjaLzS/OWaPXpSd3kN5BYSbuEXY/DkonGm62Zzw3IarWpqsgIur84W6K9wcork1NlLMK65ygQRXtG2AtM5mQIoKgBJjYRiPZ+33hwFmeJQduFLEZWb3TLDgntSfbvn2jR7nHU1uEvyZvlUWD1G09x8NXD8n3Q/Gv8MxDXt6o494
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|25010399006|261223233016899003|24021099003|260925184616899003|23021999003|15080799012|41001999006|6090799003|5072599009|51005399006|12091999003|40105399003|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?WXhBaFV5eHluL1BWeFczYk9HWUNUWjdDZUtsaDZDcWtOVUhhZHJiQkZTN2JK?=
 =?utf-8?B?c3YwTDFHR2FUbTl6bDBuM3dTT2cxYmp6QS8zbzFrUWQzelo1dzZWMitOVWUv?=
 =?utf-8?B?N3NGdjZWOUZnK2JvZE53Z0NSSGxyTUhkdnpsSFd0MURqVWJLTWZqTjBib21K?=
 =?utf-8?B?K2lQM2o0T29EM3Fneng3ODVDWWwxT3NUNThzckYvOUE3aUJFR3R2TlFmZjgx?=
 =?utf-8?B?TDU3bUgvRXNxaDVGRHdTRFV6OXFDZTlRWDZHNnkzQWdVaTBEVFo1MUN2eG9E?=
 =?utf-8?B?eWEwU09DamVvUTlXTkVwTWdzU2ZyVTNzdStXMEk0QS9YaDE3ZVBMamx2WUp3?=
 =?utf-8?B?eEVxUWpTR2lCcmxQMTRBMTRRdmNpOVZiR3FoaldDVUxCS2RZRnhjU05VbTJM?=
 =?utf-8?B?TUx0S3NxVWJ2aE5lUnI5dVJNcWxlNDhoTGc5THkzVDB2TElnUzUzY0pLSnR3?=
 =?utf-8?B?TmdNWEZFdFpmR0pla216cm9xT0hocnZvSFN6ZTRSWnA2bmtaMmtjbUJQdjdR?=
 =?utf-8?B?OUZXT2gwY3g3cERzSTZrblNQWFhWRFJLakg0Uzh4c0NjeXJsT3NQamhaVDN1?=
 =?utf-8?B?MXdMeDBNSjV5aWJmR3hHbVk5ajFwTFdrOGRlM3JkSjRWL3d3K1BmY0JzK2JG?=
 =?utf-8?B?U1dvWVpMRjRmVFZuSU83eWZ3TmJZRDI4a28rN3J3eW1Eay9GcFl0ekxOdlJq?=
 =?utf-8?B?dkYzb21Cb0hId0ZHTU1DWE9aN0wxMDQ3Q1ptdjdrVk15QWQ2TVp1VzdvK3R4?=
 =?utf-8?B?OE1WdEN3eEpIQmJuNG9rVndsNStCUFkxamdyOS9SM3g0ZDBpQmtZcWZZQlRa?=
 =?utf-8?B?SisvL1Q4dmJrdC9HT0dLeHhBeUw3bU9URlM0RlVPWU9NRUdra3Z6cHVoOVh6?=
 =?utf-8?B?NkNIUE1MVERFMGZSVEc4aWZvQmpreHNBMkp3QkhMMVluaUNjWjV6U2NidS9s?=
 =?utf-8?B?SVQxTklWWTYyOHNxUGswRW9FQkRuQ214aVpYVlVWWVdGVStBSnJ5d3BoQnNy?=
 =?utf-8?B?K3dkMW90VGJGM0tzUXhXQU9xWWhCRFlvdFVwRXp3WE5waVFrV2RkTVArMXFL?=
 =?utf-8?B?WWlYZ0cxZW40dUF2c1lMMHlHLzNIUXhKTkV2d3BFelNHTzB1TTVPdXVUMjV3?=
 =?utf-8?B?WUI3cEhFWElUMHAwcmZrdmt1eG9oSEZ6Y241bVZNSFVtVUZUSGkwbmdCWmFB?=
 =?utf-8?B?bEJvREtNblorSU9mcjVEMDlZZStnMk5oTjVCakJtbTZ0TTBOU3A5Vk50UFlr?=
 =?utf-8?B?TS9pTTFvVGV0dlFhZ0x0T1hydUc5UXBPR01GbFVvWVdrTkREeVovdEowWkgw?=
 =?utf-8?B?cVlUcm0yeHdKUkZ1TmxIVHJnNVJmWXJRWTd0Q3FzLzBlT3JkcU8wUjQ0QUY4?=
 =?utf-8?B?WDIxY2ZRckc0U1JDVU51M1BMRW9ISkdvMnpsN2h5R2JnSFlZUjlIZG5CNGlC?=
 =?utf-8?Q?L4AfsWIW?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cU5PYkVOYkliMDlrR200SmxGQkVMTnRiZmEwOTVaTU5tYm1XUytvdjB4Tzl6?=
 =?utf-8?B?NW1VeTJvajNYK3ZtZHZ6TUVPY1VHQkI0OUkrdFZHeXBicmQzbkNFOVNvUDdC?=
 =?utf-8?B?Y0VlSkVwY1VBQ2plSThkWE9ucUp3WkFGc2VLM2hkZUxNcUVoMklTU1JDZll3?=
 =?utf-8?B?d0NPOUE1S0Z6a3BwQVJVQlpJWnBuMkJtK0U3OHFPV2QvbmhMOFdtNWFvOGcv?=
 =?utf-8?B?T25QZlNDQVRrZVJKeFNTSXhWM2VMNlJGa1Jkcmx3dUFRU2NNR3cvTkRxSW9q?=
 =?utf-8?B?UWJwcS85c1ZCdmwvODlqaVliSEVaMjlmNWlnU1pROGF3ajFGNjViU1RDcEZZ?=
 =?utf-8?B?cTk5MkxsZzRFSDVVWm5ua29UbWlzYXhKWHlpd0JqNWw1dW0vU3dhQkliTmVT?=
 =?utf-8?B?UzlQeGhjMHpUZnpsNmQvMFVmbkt6cmcwOFZMUFFORzBaRVM0cElGaUxIUmxY?=
 =?utf-8?B?K3NJRFBrQ3FtNFBaeXZVVi9CTHdNTnRuZmtndnIwZmFHNWt3TytRVXhFNy8z?=
 =?utf-8?B?b0hTc3ZacjdaRll2YnhucG5yTlB5b2J3VTFLaWYrelBPWDJFN1ZoU3M4RDE0?=
 =?utf-8?B?YkJvbHFuNkJmVE45WkJ1dnFZdHBlK0VnL0JMUmhJTlRpWjlGRC9OL1ZFakVD?=
 =?utf-8?B?ejEvR0xiL292ZHV5a09Bano2VkYvNk5NWGNjZW1lQkd1ak5xTCttek5PV2xV?=
 =?utf-8?B?cXAwMDFQSTJDa1JUb1RySW1ya2JYNDFpUkNXQ2VOSDVWVVpweCs0ZCtLKzJ0?=
 =?utf-8?B?VnRFRlJFMWpkVjdzOStXMXo0d2ZKcWcrd253OFJkdWl1aXZoTDZZQ3piR1Vn?=
 =?utf-8?B?b3RVUkNzUmtLVXBPUUdtMHRPK0dDRDd4QzhpemNRZTJ0elJpa2h6eGVjTi9S?=
 =?utf-8?B?RjRoaTg2ME01VVJucEFVRkV6Z0ZCcWNjZ3lqM01yTzJRbFJyM0haUmV5K2pp?=
 =?utf-8?B?WExwMWRmZ0dQUmExSHZ0SXYrTmc0Tm9mRE5mL0FtZE54NTkySFY1OGszWW5w?=
 =?utf-8?B?VjJFbFJXM1MwTFcwa0syd2lwOXQxTUlJTC9heVdkczlIaktTaGxxUFZWS0VS?=
 =?utf-8?B?RkNJZTBJTzhLSXF2d2xXRTlPbjR5RXF1NTVuaStQci9kMXJGQ0IrbnFZVWVD?=
 =?utf-8?B?czFEUTBNUDRQQjA1VFVEU3pVRWZyNnk2enhCN3d2UnlmVUZzTkJuakJzWTZO?=
 =?utf-8?B?WkxEWVVHMU5LYnNJclhNWTFKT1B6MENDcDBOQTZlUnRuQkZucHZSazJtQXZX?=
 =?utf-8?B?K1dheS9lOHJpZWN4TU55UFNpK3dlN1Y3NHFqRzFHQVY1d0hkN09pRGFnb1B5?=
 =?utf-8?B?bzZoOTBIdmtwVmdLdUVlN3BXZHZCZi8xUWdIOVd3REszb2lDcXhzQXJNSzFU?=
 =?utf-8?B?L215Q0hlZW5wS3MxdkQ5eXJ2cmE5U2FrclY2UGE2TXZTc3hHRXlRc0FNY2Z5?=
 =?utf-8?B?NUtERWNRd2tvaS9nNjJhek41alZxUXVINkVaU0N4VzFxWFlkNXJlSDdNRXFO?=
 =?utf-8?B?ZmF1cDMzZlVOY2tuUWw2ZWpzbXkvODM0ZEdMUmExQXVjZERocmtqYTI4WEFD?=
 =?utf-8?B?T25ybjFLdFFlNG04bm9Md2JvS1JKcVlxUitBT3BBWVpyQlBQSE5wOTc1dTdT?=
 =?utf-8?B?MVJ3Z0hKbEg5bkxMS3FjMjdVdHZxU1VpOFNyTWNZeExiUnQvUHpFNGlvYnkr?=
 =?utf-8?B?Q0t6d0lGNWZ4b1V3YS90U0p2UXh0UmsySWV3czVxdFUvbU95RnNCN3hxWC9X?=
 =?utf-8?B?cVBVUEY5VTArUGJJbnQvd1h6dXBXNVZsdWpadmxZZEZPS1VkNVNaM25XaGhD?=
 =?utf-8?B?UDJ2bStyc0Fxa2tBd1UzR3BEZGx3Yi8rSGQzUXdiY0lRQmgveGYwalBpOFQ0?=
 =?utf-8?Q?yXVl1hzl9KygF?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2e684a4-e59b-447a-f8d9-08df61b21c93
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:36:12.4324
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB3139

test_probe() arms rtd->alarm via devm-managed resources but never stops
it when the device is unbound or the module is unloaded. If an alarm is
still pending, the timer fires after rtd has been freed:

  BUG: KASAN: slab-use-after-free in __run_timer_base+0x280/0x750
  Write of size 8 at addr ffff00000bdb9b98 by task swapper/0/0
  Call trace:
   __run_timer_base+0x280/0x750
   run_timer_softirq+0x38/0x68

Register a devm action to call timer_shutdown_sync(&rtd->alarm) before
devm_rtc_register_device(), so the RTC device is unregistered first and
the timer is stopped and cannot be re-armed before rtd is freed.

Fixes: 8be090299402 ("rtc: test: emulate alarms using timers")
Signed-off-by: arifbalik <arifbalik@outlook.com>
---
 drivers/rtc/rtc-test.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/rtc/rtc-test.c b/drivers/rtc/rtc-test.c
index 94f995feb..8bb297437 100644
--- a/drivers/rtc/rtc-test.c
+++ b/drivers/rtc/rtc-test.c
@@ -112,9 +112,15 @@ static void test_rtc_alarm_handler(struct timer_list *t)
 	rtc_update_irq(rtd->rtc, 1, RTC_AF | RTC_IRQF);
 }
 
+static void test_rtc_timer_shutdown(void *data)
+{
+	timer_shutdown_sync(data);
+}
+
 static int test_probe(struct platform_device *plat_dev)
 {
 	struct rtc_test_data *rtd;
+	int ret;
 
 	rtd = devm_kzalloc(&plat_dev->dev, sizeof(*rtd), GFP_KERNEL);
 	if (!rtd)
@@ -138,6 +144,11 @@ static int test_probe(struct platform_device *plat_dev)
 	timer_setup(&rtd->alarm, test_rtc_alarm_handler, 0);
 	rtd->alarm.expires = 0;
 
+	ret = devm_add_action_or_reset(&plat_dev->dev, test_rtc_timer_shutdown,
+				       &rtd->alarm);
+	if (ret)
+		return ret;
+
 	return devm_rtc_register_device(rtd->rtc);
 }
 

-- 
2.98.0

