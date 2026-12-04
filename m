Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796359920;
	b=ITulw5eIjrkPypgJRIVwvsvZWhoJt+o9dZDSV1hR01pun41kdKz5u2wbJ8Sf6aaKw7TR
	 Z+pC1kMrf5TfGhVZEMThTXa2XHf0eOHaChGK2jP/PwjziQpmIaFxUPXgIQyWpDuwmTiuP
	 uouBqp+RIBDstUD2DSBjVy2pjwCUs0UGmo7r6Io7XY5bIiI+spvKIcoHB7RVjLKuu/Ohz
	 eQm9lGNXSAzleYC6HO5P0EozRWlapfrNCjWfJyH3jgva/pRILZmoT+9wQeyaf1rpvQuJO
	 a7r4IU6QXCXiMEz0fM2S6dm5qQPBJfvqhA50ht6STXamUcwVPF9BJbuz9A5mNWnYGdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359920;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=LCEWQ6r5XukvxiADiinE9EbBirQtlDa9mJTBtkxGZWE=;
	b=rwyTdo6ACBK5UoxfAJrv8eHvfsnxosPZdFEgsN67bXxII4SaXG4sM3UYO3GOkZxT+Cqp
	 j0d+7+umBhT2HH6hHOoL+Ts47gmFHdci+FOgmKbCYfXjXbr3X5j0ycVruH46AOaBSUIH7
	 UXgC0Npqot1uQ+wNlYlL5inXngI7riwYdYT1qLo6QSm1X2TfkJJr+RbmozkEJHqhx4Ogn
	 ykhWnqmicWzzIm+0pBq7g4dpaNdV2niCnXeyxhNmw4GcJgvGykKtOZpknfmp72JhN3kzq
	 9Ltw46KVJUrO0EcYv5HVfMsE22JC/RyScy93WyLDjHYrBWKc3xAx0S+POHhaVU6D8SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=duinSYcS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.48
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010048.outbound.protection.outlook.com [52.101.69.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC81606A32C;
	Fri,  4 Dec 2026 04:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=duinSYcS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LG45xlUigQX8Pfu6uhBmAtkw3L5iiCQEHMxUIBC9Cl0ORmEg3b/mNJsa0uclXY76zqO4vlkMhOw3c3NlZ95T3NjO0eE9m25pAbkZlfwT3E9eQRq20O8KJFIzHdiam2RvxcdUyio37Ixp/J/NJDBmzzP/NJm1HJQY99v0SlyUQHmcHcm9rZh8zEjBLDxJUbnzBz5+r1qIs3yxG6hDBBDjbapxmL/mCUr6qXSGK9ciB4bx44iSKgQ+510SPSYQ6r1CoG/7rj0BhC/YxccCztd8axkNss3Rto8Rb0QBroNY4cOoY0wIdhPCByYY6s9yn8xGmmWBNvYKA5e+eEa8D5BbjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LCEWQ6r5XukvxiADiinE9EbBirQtlDa9mJTBtkxGZWE=;
 b=nyc2/huA45OyI6EW0vfbjGoHxN9suSs/RkeeeH4PCbmeM/fZxQ2GhFiZRci8W6bg9o8yirvIlgpPJUGLowIeOwgH7wI9UaLYuRaDpk6cW6+p1Yg0ZgSpeiiPKW5jyqfgSw18FhkBfnNxB9u2J17AxW9rrUhePuY+hQwIX3HVLjY1q/grbByi6WmrSZFspafTWJsLJnWOPcXm8Unfvy8OnhBkZF/7r0Y/LYKOht6y7b0CFqwy7b8P9ZCGVPf1ZnkdtmFRY59Y0CapifLAP+SINweSY8NGURo2IrqRdpxE7GbS2FGhUTf0FMqa80ulRtYTyqIhFEpZzGtZbNY7dLiZaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LCEWQ6r5XukvxiADiinE9EbBirQtlDa9mJTBtkxGZWE=;
 b=duinSYcSmFRjDI2NOrdh34+64D4SVqa9MG5kRijcX+oD72II4pNB89T2T8ijZwh1CPP96U8q4rZPF2PRdUJ6OhabPzBGZn8bxH0C5KRKKvHsX6+dhizrOXSRsn3m5fwqJTbEZF9/cIPjDqKgV5AxMIqYWoXYoZcuRdQ90896ft5JNjX9pNuHTclUK/1yofnR4USy/ZFN0qbSjkalUYKvgs2plqBEr/Em51r10zr+sOWq1Hb1/ROKmKPR9lurWakx82aH6PcX3I07JBfqQw2XAd6XRbesI/F1s90GgvpjiRP1gtr6Da1PI7v1YoSjoeZSDWXAWDJujrWfB9OaNsmf9A==
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com (2603:10a6:20b:4e7::9)
 by BR2PR04MB612324.eurprd04.prod.outlook.com (2603:10a6:2c8:5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 04:51:56 +0000
Received: from AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0]) by AS4PR04MB9362.eurprd04.prod.outlook.com
 ([fe80::abe7:4a6e:a51:baf0%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:51:56 +0000
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: Potin Lai <potin.lai.pt@gmail.com>
CC: "alexandre.belloni@bootlin.com" <alexandre.belloni@bootlin.com>,
	"linux-rtc@vger.kernel.org" <linux-rtc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Pankit Garg
	<pankit.garg@nxp.com>, Vikash Bansal <vikash.bansal@nxp.com>, Priyanka Jain
	<priyanka.jain@nxp.com>, Daniel Aguirre <daniel.aguirre@nxp.com>
Subject: RE: [EXT] Re: [PATCH v11 2/2] rtc: Add NXP PCF85053 driver support
Thread-Topic: [EXT] Re: [PATCH v11 2/2] rtc: Add NXP PCF85053 driver support
Thread-Index: AQHdY6d/97QUVuD570ayX1Pj//AL2LdLfMKAgAERKyA=
Date: Fri, 4 Dec 2026 04:51:56 +0000
Message-ID:
 <AS4PR04MB93628A847F8537387996DA33FB4A2@AS4PR04MB9362.eurprd04.prod.outlook.com>
References: <20261024110437.2851275-1-lakshay.piplani@nxp.com>
 <20261024110437.2851275-2-lakshay.piplani@nxp.com>
 <CAGfYmwU85o1JWUKujGzCNDonv55w+5a6O9Y_QLarAzVWaz5WRg@mail.gmail.com>
In-Reply-To:
 <CAGfYmwU85o1JWUKujGzCNDonv55w+5a6O9Y_QLarAzVWaz5WRg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Enabled=True;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_SetDate=2026-12-04T04:48:20.0000000Z;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Name=NXP
 Public;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_ContentBits=3;MSIP_Label_f6375508-4f8d-4bf0-98ed-14865d40f2d8_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR04MB9362:EE_|BR2PR04MB612324:EE_
x-ms-office365-filtering-correlation-id: ed1820dc-e2db-43f3-f971-08df51c252a2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|4143699003|22082099003|18002099003|261022113327099003|56012099006|11063799006|261022105027099003|10067099003|261028144727099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 kxB3KW97I+XnMW0C6xBwN4uKwi+5LYpgYpITlykYW2V89TVNDPm0zJrKUjfZpOWCmIZTRxMt6lpqwAn/71pG091EMepug7aIVgq1c7IPtFhJit0wwGZUNUzM3W0PbHL4AY7JM8BBRZ+XCaDx0MxJOzBqkHhfKqWXq2KZygCm1zs5cUwJkzizRwsBd9JYTtWu/fHa85ykho9yqAzGvbiAtAPPo+0F0uPnIvVHGnudkOOb5h8fxNdoOkuD/SCt+nfqlcbglikFNJA7sr1su058GTOReSRL8JavQDDlzu1sAak2EasXTc4rBKFX5SmaNkj8wfriaHoinefxMZOPjpt2pIzfgTsmHHEccFw0Bwpn5Cn8I+6G4mu4TPIN6ON05dVq6tjRdnRya8cLgLDBovzE4TOVrYG1kfi6J7T+Aij4xDVYQFLL4EvkLcaDGxJahSwFEQmt9rTsxPwyVyAWv0iS38/dmBBcTZ1Se1C2NUi83yvrso6p0ZmoZGmzFWZhy2+5zbndO3Q2EfAYN+5eXAHrSP4CnuTQBURy3bIdlzVus0/zvrDDuiDsY680zBCoWGOxVRKNJj/cnQJOZh74OCms2oK57kbC3Vs8aNNl0kUv3uWR/TTNz4y9XaBfKUy42oubBIpLdh//P/t1Y6Bzzemh1R8rAfNg2SQSOKNZDBOXn+OZAizpe84gLRPpss11jd115KCyYInE7Oj/hrvUPYjToOT5S7K7fb4ZKFRH2Rz9tX0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9362.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(4143699003)(22082099003)(18002099003)(261022113327099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?THlDT2pEa1hyMUVCaXcvSThwN3ZydFNMZUhqbkU0SEQ0N3ZUbkZISjBIUEN1?=
 =?utf-8?B?Y0RhUFdWdXp0d3g0OS9xY0YzOWx3SUFlUVpoUUhwMGxxS0dJbHNNWUgyMXdu?=
 =?utf-8?B?UUNYY0NOWEtPdXF2Rzlnd2gxMU1ZY1ErdC9henlTY2RVSDhWbjdPUTNPeU5Y?=
 =?utf-8?B?UkozeUNDTXN4Z1k3TnZyYUc2MTQxaXYzQ0JZUzhmYjhtWlpUbFJHNGxoazRq?=
 =?utf-8?B?VFF6SjVydFNUWE9SVG91ZnltVmYvVXVHWUpUTTRuWWJ2cnorSlJpeGRzbXJ3?=
 =?utf-8?B?TTVuSU44OU01NUNESVdyUnNMOVNrc3BsSUVsM0tya2VSN1Y5MnN1bTRDb2d1?=
 =?utf-8?B?RFlyVHNnOHNyekcxaFU1amgwQktVRCtQOHk4aklGTW0vaWd4OUwrd0NZRGtw?=
 =?utf-8?B?V01TZWpLSlB5L2RjWDR1WUJOcWRGU25kcGZGdXh4aUpmVFdSUVpjSFlBV0xQ?=
 =?utf-8?B?TnBjR3ZTNDI2aTFWd0NFamo3L2E0U3NLWDkrd2YzSUJkaWJ5ZzdFeXJrVG5C?=
 =?utf-8?B?SnlPaVBIWUt1dnN3cmpRcW5Gbkk3OTl0QmlBcEdSbCsrZ3NPVkNxVCtXRitM?=
 =?utf-8?B?aVRwV0lJaGFPNTZ2MGdqd2RaaFI0S1JETEdCWmNXbXdKYjY2WW9TcVZqUFBo?=
 =?utf-8?B?VGVnU0FDblppRVBsa0RKZEtLL3ZLbVlxTG01WDlBdzdIWmdRMkp6S2tNMi9r?=
 =?utf-8?B?N1lLV2NmTEhkNHZSMzZrdE1MbEd3VkdFV2FCZHJEMnpBQVVhakpEblZYdU5H?=
 =?utf-8?B?Z25sSDhyWi80Ulp2c05ZOFIrbFI0azdISW9WUGtJWThndmxvcHlTWFgrcEhC?=
 =?utf-8?B?Z05wRGp3aExqTWRHbFB2dEJtZlRnMVEzQlhiYTBJVDVQTEhOemdWVjcwUnNL?=
 =?utf-8?B?bDFtVTM2aTNIdUZ3OFVyV0E4blNWSnVubGI1NDVkbmdmTFNaNFNGWkVWeUtm?=
 =?utf-8?B?TGtMVXMxc2JKK3E4QmVSNzRNMEVVMjBaYVd2cFNiZVRlWjJTcHlybVlRSk9G?=
 =?utf-8?B?TlBsUCtiT293NzB5bWNvVG1sZFU1dlJISEVDSGRwMHBTVkE2VFFkT0o1em1q?=
 =?utf-8?B?WWR1SEFKdmxCaTZZSlhiSDJpQ1pwTmJwUzB0T1RCODF6ZFAzcDdPRVZWNFM3?=
 =?utf-8?B?QU5zSEhISHF3Qko0bHRwbVAyWDZFSGUxVWlTYnFpZVBWQ0RYOGdaamg0Yzdp?=
 =?utf-8?B?Q1lTL3ZSdjgwS2JSUkhqMWFmNWNBYTNvcmdadWdod2pGdTNBdFByQXIvU3Zj?=
 =?utf-8?B?c05MUm9vYkJSd2xHOFdRTm03bG1HVmR3dGoxdUNlV1J3M3dwb0JrazBXaUVY?=
 =?utf-8?B?Z3JoSEc1SVFvbXd2dXZvd2VmYXVwYWJNQ3kvWTgvMGZVOUJsQThQbVRvaVZ2?=
 =?utf-8?B?Tlp0SDZXSUxkbkpxcUkyNSsyK21kZDlnY0VnYzRhRmxScWRsZUJVQ0VyQjQv?=
 =?utf-8?B?MjhORDFOMlFaR1V2RzQ4MzRUeUNWZmtRUUdaVmtFaG9XMVNkNWo1VGdQaThh?=
 =?utf-8?B?RGl2aiszRkh4dGtLSks5OVRMbmtVeU9kUjE2M3ZXZ3NVN2pNQjN3VjVVTnV2?=
 =?utf-8?B?ek1DdU45VGllZm5mY1lYQ1g5V0hTWm5HSXpPMVgwZWhobis4UzdQaFNvRnBw?=
 =?utf-8?B?RUd6dmpheUV4R2NwN1hCa1BIelgvbGRwRGhtaWhyVGhIOE9HWDJkQ0JYd1Ft?=
 =?utf-8?B?NGorR2orc29FRmNiTERDanNPc1FLU1l5NmZxZS84aEVCNFMyZWhMUXNlK016?=
 =?utf-8?B?QUtvNVZhZ25SMFZOWjZGblQ2VldNRTV4TDZPRkRiVFgwOGF2Y014Mm5wM2l3?=
 =?utf-8?B?YUxSc2FHOERKQWxlWWgzcEsydmZCN2JwNlFHTkE1WnE2MUxpVGh2ZnNJaGVE?=
 =?utf-8?B?MXlhaEdiRXA1aXFLUWRjb1MyQ0JxSldHNG1iUi9zY0hWZXJYTVdCNkJHUEJT?=
 =?utf-8?B?VUNpcmpBa2t3TEZ0OThvSW0wMklZTmdMT3FXaDZWTlUyVTVHS2xza1FzVnpl?=
 =?utf-8?B?RlJ5amRnSm51Yi9VSnJ3eWgxRGMvazRabGNrcWcycU9iUFg1dkM3SjJCMG1x?=
 =?utf-8?B?dFBON1FUUjEvaC9HSUZzazFSZUszMXhIRXRBNzhGS05jck9WZEhZSTlOV2xE?=
 =?utf-8?B?cVlBQkhhWXBuZVMzZU9wWi94eGd1R1MxSlJ4bTRiNUplaVUvVXZEdUwrL1lN?=
 =?utf-8?B?bXpGdXpsdkp0K3JCMmNsWEZNZGQrNGhLLzZQbDNxVHZRaXhBMW54NXR6S0dC?=
 =?utf-8?B?d1NXQ1FLLzVkRE9zcEdoSlgxNllocXJvdjVnZENHcElEYThpN1IyOHJpZFlC?=
 =?utf-8?B?b2JnSndaMnJOR3I3TmQwN3N3Wi8za2Z2RUpyYlkvUTlJVVNRZ0xJZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9362.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed1820dc-e2db-43f3-f971-08df51c252a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 04:51:56.1193
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BBIypBr3aWTEua/yq0zqqPtfOvJYm1u/lRznSgiUyvxMd3rdAn/dllh+P5zbygBsQEMOefkKJGn801OLAF4baQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR04MB612324

PiBTcGVjaWZpY2FsbHk6DQo+IC0gTGVhdmUgd3JpdGUgb3duZXJzaGlwIHRvIHRoZSBzZWNvbmRh
cnkgYnVzIChUV08gPSAwKSBieSBkZWZhdWx0Lg0KPiAtIFdoZW4gdGhlIHByaW1hcnkgYnVzIG5l
ZWRzIHRvIHVwZGF0ZSB0aGUgdGltZSBpbiBzZXRfdGltZSgpLCB0ZW1wb3JhcmlseQ0KPiBjbGFp
bSBvd25lcnNoaXAgKFRXTyA9IDEpLCB3cml0ZSB0aGUgdGltZSByZWdpc3RlcnMsIGFuZCByZXN0
b3JlIGl0IGJhY2sgdG8NCj4gVFdPID0gMCBvbmNlIHRoZSB1cGRhdGUgaXMgZmluaXNoZWQuDQo+
DQo+IFRoaXMgd2F5LCB0aGUgc2Vjb25kYXJ5IGJ1cyBjYW4gdXBkYXRlIHRoZSBSVEMgdGltZSBi
eSBkZWZhdWx0LCBhbmQgdGhlDQo+IHByaW1hcnkgYnVzIGNhbiBzdGlsbCB1cGRhdGUgaXQgd2hl
bmV2ZXIgbmVlZGVkIHdpdGhvdXQgcGVybWFuZW50bHkgYmxvY2tpbmcNCj4gdGhlIHNlY29uZGFy
eSBidXMuDQoNCkhpIFBvdGluLA0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcgYW5kIGZvciBleHBs
YWluaW5nIHlvdXIgdXNlIGNhc2UuDQoNCkkgYWdyZWUgdGhhdCBkeW5hbWljIHdyaXRlIG93bmVy
c2hpcCB3b3VsZCBhbGxvdyBib3RoIGludGVyZmFjZXMgdG8gdXBkYXRlIHRoZSBSVEMgdGltZSB3
aXRob3V0IHBlcm1hbmVudGx5IGJsb2NraW5nIHRoZSBzZWNvbmRhcnkgaW50ZXJmYWNlLg0KDQpJ
J2xsIGZvbGxvdyB0aGUgYXBwcm9hY2ggdXNlZCBpbiBydGMtbmN0MzAxOHkuYywga2VlcGluZyBU
V08gY2xlYXJlZCBieSBkZWZhdWx0IGFuZCB0ZW1wb3JhcmlseSBjbGFpbWluZyB3cml0ZSBvd25l
cnNoaXAgd2hlbiBzZXR0aW5nIHRoZSB0aW1lIHRocm91Z2ggdGhlIHByaW1hcnkgaW50ZXJmYWNl
LiBJJ2xsIGFsc28gZW5zdXJlIHRoYXQgb3duZXJzaGlwIGlzIHJlc3RvcmVkIG9uIGVycm9yIHBh
dGhzLg0KDQpJJ2xsIGluY29ycG9yYXRlIHRoZXNlIGNoYW5nZXMgaW4gdjEyLg0KDQpUaGFua3Ms
DQpMYWtzaGF5DQoNCk5YUCBQdWJsaWMNCg==
