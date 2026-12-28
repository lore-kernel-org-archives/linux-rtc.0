Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479111;
	b=YMWE/jSYLMl2vx4f97EvLZUfI83cSgqRuCTfO+atc+X2Q+ZyxcQJnPhT9VkSzy1SKQ0M
	 YRidkRtWo+oVcFUZ5GzIrc1+SVHgs8hpXqBxmSmMgEpT/AjhH3W86gG+eceHd2SXfwu8V
	 Fb3ANYz6ORPrKxGIZfm1/bCbOHSIUAPXsYSsUZgb6WkhInl817Liyf4M5t7jmNEUJ4+SW
	 cII69DPNFfz0oeGLDUtDrceYbz3QjLkpOvNoDNXjjyn8ZGWELSX7iaIoVyTDWTu0Qdpbh
	 bBgqwMd1XDYamnF1MQiH5IErHI4XbiwLmOvHpN8H25Pi5CvRnC6qz5xEIVGqfqJlgQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479111;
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
	bh=v7nE+5UwwJbEZHh/8lhHnhrIuUwHB0GuRfaoWwKHkZs=;
	b=rd+5MqIItidXrPhgNhoH5fpadVgZ4fxoL9AJc98TodvYUTYAk4ZmGi49SpRdMtqkxUUk
	 hWCU3pY+qzSM32OrMXyhIZiTWNdUbeZpzTwfkgo2DyiSOfPAXxAQLh4yYRJWBFZ3Uu704
	 WWInf6XRA7GYfQQqmaMoKmP1nxQpVd8IWwXVgq8T6ARiuATfh1lbxIr+e/r2CQnAsZ6R7
	 fyQaPRhC5Eezb9JN9IJn2fM/rW9Uxxu6JoE3IdWG1I5h8IwSv44SMbFxSO4QqYIze0Cb7
	 PtQmfAvDVi5G99WTDU2V9Uf8J9p+O8y8SiVw28ACQLc3ca9YkXs4BDZk/3MvtQ1sudg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=C4laJlvr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.33
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010033.outbound.protection.outlook.com [52.101.229.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B23606A683;
	Mon, 28 Dec 2026 17:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B23606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=C4laJlvr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GT9ecYClXfJLQhxs/StryTBJqNfxg3tMPum5utplkLAn19t1AJ88IViwSS7/a7mBkdufLWM6NQ3Hl5MxOzoT0WvpHZhSC8T4XhXGymp+Tam3ikf4wCKJHxGAFOhoPh2mq8Pcd60Pbrlcx5NSZlJ5EktNRYN2FY0GI3Yzx0RKDsV2Nc0ujqOP38C9tFbWt0+a0cGHLZOEEGmYam079RM/JnpEjjFLkp5Kqy9+KyI+GiXvwFna61P46f0/m91pkdPVNoR9LFdXTMqtpDItQ6rqCHu/FiErzK2dEsaaopE5Zc4j7ROHTZEdtscbi2sKweVE+WcIc3iCcRoIgJjO3a3YDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v7nE+5UwwJbEZHh/8lhHnhrIuUwHB0GuRfaoWwKHkZs=;
 b=mWj7AVloMN60qlfXJj8OFy1G1mHZY7p5lEe8lgMuWfu7i4HSYMOjWbj1o6nRIHkzTPJ2Cn91rHqca2kjOkyyx8/rvFPFYaOslcj9e2eBYbew5SXuTwUI9xSLfwRIDoXSFXXamCUESUQ8/7Y8exwvwg+uuN5VXFkNpP3iNot0zo0QkYJIBray7p6RotWtRhwxHpKvpKOrp81HOX6mrMT/cghKtFNS2AUkr98r3ukvQHajeYnrwByIuC09eLAg/OIW5r0Jvw9ZMRZB3VKMIuMh91CX7RnZoYFJGKLuXn+OHrq2u9G6hOA0qUidjf41GSwn+7p4phN+33do+Kre4k+4lg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v7nE+5UwwJbEZHh/8lhHnhrIuUwHB0GuRfaoWwKHkZs=;
 b=C4laJlvrXGfp1RZqeEYok09irybtMyXVD/LYg9Zut4P7eWuRiOmQVJF62wX4QfgWSd0oysfdBg2ylN/YvIKsZTAYHvCG3NIg8g+SYYlOraGzXkVcOBdnph5tDfv9bw2wtbBsYvCTim8kfZKjbTqbqn03dFGCmCwJrFplYYylQBA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB8541.jpnprd01.prod.outlook.com
 (2603:1096:400:172::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:31:50 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:31:50 +0000
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
Date: Mon, 28 Dec 2026 18:31:32 +0100
Subject: [PATCH 1/3] rtc: isl1208: Do not advertise alarm feature if no
 interrupt specified
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-1-6fe48ae248db@bp.renesas.com>
References: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
In-Reply-To: <20261228-tm-ssgrlpcsrc-3234-rtc-selftest-v1-0-6fe48ae248db@bp.renesas.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com, 
 tomm.merciai@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798479104; l=850;
 i=tommaso.merciai.xr@bp.renesas.com; s=20251006; h=from:subject:message-id;
 bh=AwIj7Hh+eKWkqT7ihUsGWM70DG3idm5f+QZz8j5OA10=;
 b=8ylS1MPjNqNRc/kXruNo6M+AG6j+rT5YJQqSB8+7kewHA3huUaxxKM9cJjDnpO85n/NeshIJs
 r5oax+tO0oiAC/RYZszjbkxpCXqiHHbOYPiiTYUeOM8BTU/cHiK39A2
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
X-MS-Office365-Filtering-Correlation-Id: ceca0a51-e03a-47a5-a999-08df65087494
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|22082099003|18002099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	bWR1kiLgwdiqludpRvnaBYAzYzLGk1DfFCnI59HcgesZxcG+XywAxkJM0QXb/Vw3F3v/y7bke3hx0wkAaOKlk9hTfpbVwj70OuxJ+D5g3einhn0XaOKHdvLTXJvyMqLXoyP2dVbeCDRkwfe1Dga0dbLw0fw3dZx8Jv5e1O17AUEUltzHl7pIKYHcJwib4xcHpp2JbfvTsfz/XxWuGMUWqZ/+nS+ZjNGp30QPMPPrXhIt1hm0V1FIoQ/VGUFk6881BNkOuZP9uKbLhxdpuWREyHepbE1rlm9zaq+dy7AEjiqKJBNmu2kxJPNdmikJOVkWQTJuPWCbQwbYqA+ZhcJsRaYBcfzJy/dI3C7W5vw0z2i/87arxK1oUre02KUrdhofY1dyrNMgqIJIaU6/p+qviqh/3r/tap9nWrFg+9+usFh493yXMgrIiveeMyNH17fXU5tOoYrk8+6Gpr2riX81XPY4Pp4+eV1ZjVGM9zO6U+GBFp0nHRdk+iILNLlzUw6e6DaNh4J2gPYZKkkE/9XK5fgAfMfNEIlSHjFzhGGWafy8D7FUJRMDmRzw9Xm8GyuDjI7dA1qdmEAWzoKyRKt+3hbhBi66RHolilGgEY317T6vVQi889VzORc++8zeqkSXecCgNZOI1rQ/KRoXRjgASVEtR6awtkTn47Qz3prRb82ApBawXY1kz0tD+B24OtlZ39ZpmUuZjsdwGjytlj9NkXXlAeSxVxl9Va0UDLQfnwo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(38350700014)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SXFwRHE1dXduemt0SjlhU2FobTRYTHQyRlVOb1NpRmNWcUhDTmdkMWU2VTQ4?=
 =?utf-8?B?MnM3ZytPYVYxemxNRU1RRWlQQ0ZBMmFWZnIxbm9hbDJmYmphWURJbU9ncWx0?=
 =?utf-8?B?ck9UcjFUR1FzTmJuRTh3NzZaSkRjV2w2YUZMVVBqZ05pNlJ4R0MrRFZiZGo5?=
 =?utf-8?B?OGhybHBvT1JPbGkwK203L3hEY2Y2b3VGa0hsZ1pWOWU4MEJ0TmxhUWNVTThq?=
 =?utf-8?B?Nk5FYVZ2SFpiVFZ0dVJSdHRMeTRXWFRaSzc0M2laN1BYQ3BxNThoMHhyZXZX?=
 =?utf-8?B?c1BMakQxNC95NzNlUi9OOUdLVGY2QTl3aUpyaWtlV1dmMzZzTGk0cnR3RTVt?=
 =?utf-8?B?SjFjUlc5Sy9lZjlQbmhUS2FCdmNWKzcxazN6UFpZYTZQa0UvVGFuQWhvbm9q?=
 =?utf-8?B?dGZPdnRybStwaEh3aUM1Q0NHTGJNTDRQanczVHE1YWxJVm9FWEgzK2JqVGt2?=
 =?utf-8?B?cnR3R1hJTENKUkVPLzdyT1VtTGF3U1ZKdVE0ZFp5VjYxaTlQcnE2UmFINVFm?=
 =?utf-8?B?VHpSSXZHYjhHWUVLb25tRmVBS3hucXJkUSticnExT0t4RkZFemtnRFptckFj?=
 =?utf-8?B?bmpRUjI0L0RCOXVhdUdqTFBJeDNPZ3RCd1FsSUU2QkloNEtjdWlyNVdxbFVM?=
 =?utf-8?B?ZFJyTUVvUG1jMkIzWFNabVl2eE41SUxiVDRQbk9QeDNzb0VEaGtJVDBUNUVC?=
 =?utf-8?B?T3RSQm5yalhrbzRMc3piTzJIWG5wM2luUkhzZVdJcHE2Wk9HTURBdDYvWWZr?=
 =?utf-8?B?T0hHaXA1RG9GNFAzMzZCbFNlbnpqOEw4VEJiMm8xMUF0M3J0ZkcySnJxcWlB?=
 =?utf-8?B?SlJXSTdoRHMwMmEwbzVzK1lSOUNOL3BEYkhnNFh5VG44TFFYd2VmYm1uSkl2?=
 =?utf-8?B?ZldNYTJlWFhnaGhJWTZLREl5VnMrUVlCQWNqeXZzS3lKbFp6TUVSRHl3alVO?=
 =?utf-8?B?cVFtcjNVNWUyWlAxL0tDbU8vMHhzVndwM2JWVG5aYm1ueGdnRTRRY0lIcWhE?=
 =?utf-8?B?N3lEZ2h5NVZVSXR4ZERqTmNnZFc5cDNyTmluV2pWVCtHQWhjNUxMNU9sYnMx?=
 =?utf-8?B?Q1BqdU1GVFBTWnh5WTNLSnBrVDhHVmduU1JLTDdYUXliU1VoN21Ra09iS1ZX?=
 =?utf-8?B?ejUybWp1b1JTNnNDZkMzWnNSeldGS1N5Y2xqMlpVSjhvUFg0VEorTjlVWU91?=
 =?utf-8?B?U29MaEFhQ2xydjRWSGtuRE5RNFE4dE5NWTNQV3NZamRURERYSFhXdXM2Z0lL?=
 =?utf-8?B?T0lxbG5XdWd5ZkZLeHlqQ0J4RDlqQk9GcjE2RW9YKzlteERheUdQOSt5OTBM?=
 =?utf-8?B?SnMvbGc1ZkYyZm1meUIybDJkMWtSTDJTeVV1ZEtid3J2M05XN2xtclAzNlpr?=
 =?utf-8?B?clFhbWtKb2hmY1NRT2xuTE5QTFRCT2JzMk1PcFRSZTJlNk1xb0RwMVdud1lO?=
 =?utf-8?B?dUJsL0xPM2tobHZZMm5Yclpzc29wek45b0xRZDl0YUttWjR2VjByM2xBQUtv?=
 =?utf-8?B?aVo4Y0NXZzV5cXFWMU5sT0JoWVZpL3JQNnVaTzFad3VyOWhBL0wzTHViaXBr?=
 =?utf-8?B?d3hVLzRLc1dNOTZVZGhCdGtTWUJjS1h2STZFN2pRcGRaNi9qWEs2SUIrcC9n?=
 =?utf-8?B?a2tBWXRqZUI5UzJBQUk3SEI3dmRLYWIvUW5TT3B0c3NTNWFQam5DcmNkb3My?=
 =?utf-8?B?S0drcDlMYnI3UjA1ZGdFVkhldC84Nk9MWktYdGJhTzhkNDB3N21QdWM2ems4?=
 =?utf-8?B?SWIvdTJjTXIwL1REOEVyVCsrazJzRnEzZDNKendSbnpOWFJTdXo2T0h5SnlQ?=
 =?utf-8?B?QlFNeENmNDRaZzFGcDdrQW9vZG82NFpPNFoybElnSjFDbW9MQlEwN0x6Rk1Q?=
 =?utf-8?B?VVpMTThsM21JR0NQUzRzaHdGbUowcUFyd2o0N1FWcEM2TE81c2R1ck9MQVVy?=
 =?utf-8?B?RWx6dllZTGUxUyswaUYzOHhlZGVkS1dPU2ZhOWJYRGo2VlRzMno0QVdOWmds?=
 =?utf-8?B?c2gzMnNka0MyRXJVUThjci93eGQzNjV2eERBemZnQUlxVTdzV2t3cHdFaHps?=
 =?utf-8?B?aks0ZDBSWEwreW0xNVNEL2cycEtBZkx2WWF2SW9TR0JzUkxQbmQyYUNGVkEx?=
 =?utf-8?B?TzFZa0VWbjFEZU5kZVVXcTIxYzlWTzZHaDhsb3gxaVNvenBLdmZkUkRQaVQ4?=
 =?utf-8?B?TjZWUWQvcXY0ZlF4b1VTY0x0VlpZb3QzYnJBK1hqYnBJdWpuSStlbjV5eFVZ?=
 =?utf-8?B?cWYvTEl2elppWi9UMXRmQVVzT29zYmhNQ0lkczJTY0puRmJvVmNoZXFrQ0JO?=
 =?utf-8?B?NGhXbURyeEFuK2VvenBmajJscmJPMlhWejVWc0JSWCsxSUhSK0dHTlFCQXVr?=
 =?utf-8?Q?HvngX01+wh2aDjhxi8Ua3NdEPbghoN5BOM1nT?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ceca0a51-e03a-47a5-a999-08df65087494
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 17:31:50.0470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cAwm3PlKyCai222paR+yQJvq/w+qBA3Sy3KyZHTI/wJsnzFbvNvY0RjxBsUTtq/NIImNM9gzCiSCLotkn8WldCF5+T28q6LVaEQ18fcr2LyE4gVR+3AznUUsdnDvcKrY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8541

Without an interrupt, the RTC core never gets notified of alarm events,
but RTC_FEATURE_ALARM is still advertised, so userspace (e.g. rtctest)
waits for alarms that never arrive.

Clear RTC_FEATURE_ALARM when no interrupt is specified.

Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
---
 drivers/rtc/rtc-isl1208.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-isl1208.c b/drivers/rtc/rtc-isl1208.c
index 5150a1051e01..c017c8c78d15 100644
--- a/drivers/rtc/rtc-isl1208.c
+++ b/drivers/rtc/rtc-isl1208.c
@@ -971,6 +971,7 @@ isl1208_probe(struct i2c_client *client)
 			return rc;
 	} else {
 		clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, isl1208->rtc->features);
+		clear_bit(RTC_FEATURE_ALARM, isl1208->rtc->features);
 	}
 
 	if (evdet_irq > 0 && evdet_irq != client->irq)

-- 
2.54.0

