Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798112173;
	b=e4TcCrflsWSrYZxMvgyhOHG3FWltWBX/NPzaBhqUQ9V2AC1zv2pVjLwuvgAzICf/+TsT
	 xeow8VLWVNhgWCnHaTO8WEhy7jUyb84EF281hMaJXl+7aOCO8Gj3dVfIoXnzTOp4+F0Fm
	 TBz2+D6g9McsWK91BdEK7hnSvV3pVyCW/VjAD99NxLU+SHhQH0wAECgAlbNzK1FDhzxE4
	 7nUJO1fQ8fxmjG0r+tZWbDnzLbotMu6aUGqHzX2x42RqssugviS5bPlO//Io+SGlwmW2s
	 vdfRIhBpoAoU0MZr3E0k8oMcwJR5I6LCSgC8q8VDJQrryhNQOz5ir6q3QTRE16DV+cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112173;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=7LOZC1P2AX4jSbzsh102AN1je1wI0feSNDF4BOnWd8A=;
	b=q20qTembUlYw6GbIJ6AqZZ35yE9Mk9onr4xrbQpBl+SBHlOlAc3CQMfJmbbYIfy00l67
	 aOkUBelCPnpW8GN4HSpymntwnvb7OiVzOOQJInnrRGq+Aia6sBJN+5uUl26o6q9ABgGu5
	 /hjtiUjqRVNOtH6GIbkFi7WouvQwm8v0AYpJwI3bQAvfANGomei8IMrazkd8Fa+43t1lg
	 ZqSj0FKYd3xKHkxlryI4Jf5XspA6FrWjXJ2MmlEP1ielPm30fFOcaCu6EiDf9COCaZd7J
	 HrHKe5aY+mTJ99RNLWP87XFHd+m9C2a0NOGGNMVfs9ontRpynoIWtLQdKLZ4tLZTMvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ktzTd2mC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.72
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013072.outbound.protection.outlook.com [52.103.35.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137EC606A31A;
	Thu, 24 Dec 2026 11:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ktzTd2mC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vTnLsVIjCsz180WsZIdPOuLqPoxeqbWWNy7YUZ2S/9ucE6BUX0RJ87VWpDa2QovKthHrw7myVzOfKmdoNvJ0vcyBf9hfp1CCs4hrfQmJTbExastTLEt10t/hyHGrKBtDVxOW4nkoLZjxoqUm3upbVpUDWQaMVlf0tud5arJXordx9BB7gzRxgRN871iQ7y+fPmJElJMifaRUXgibEnoTFJ84J7VRrpvCFXSSG1ca0HCMOAluUubGZMRFTKiPSKRFCUCUwMKlBz++FKXa+3bR7fHE87pz5RTTLtiuh5N6ZgkvMDpApR06BLzh+kLrtvnZE7FfzVF8Owa5viXp+3c55g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LOZC1P2AX4jSbzsh102AN1je1wI0feSNDF4BOnWd8A=;
 b=ivk9FAMl8e2h+xnMae5ueZVWIJFrwJtyV7lnosrhL9J+sDy3WNIU+5k/boT0vp20662Spbdsg3KtjoH9N4ETp+xS4nDg6Rg/nFaeYI/NqMldUzQoj4cOwvWfjANuuiwFpdXQz6YESjOVCTMg6T3ya0o/kCicAq8nJn83Y81SN9CQ+lZMf3hRultDfSh8aFkoC95VwUSp6RkPmhLLdQQSZmqgm7PCEQwZtwDS23v7fEUwgrprgACrFAIiwxEd6OCplQ6wfKxTD2SCPvWdKHR7okxzwwuUr3AKAAFWeM5MY6ctnH5BIY1PrrhloeYSbRlVmETqDlbf/xwtTi8aGdEtHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LOZC1P2AX4jSbzsh102AN1je1wI0feSNDF4BOnWd8A=;
 b=ktzTd2mC2ZzFp8MuG6zpjIIIHXqQMhObPQTj+UffJC88eOm4jCeyZBhnOq1b6isS9r/aiZlBwXMEknZi9GccNzH+0ozg+Jrr2Q31AWaRo1tTDziWrwt+5yI74fPNbuov+UvseFTEf5NIiBtTOF3Gy+ktg8fmg/8YMAz66/Q5HSY36AtwU6y5zxUcMHUwdboa7tnrjGKaU9v07qyJaN6q9q07KlOlcM6tfi4fhuRu6QFut2B35dJapyACHCgVpMixiywZRwKAdh8xlmlOYe+Yx8I3ucQ6C7XCv/SmCb9EUUimJLpISIiNOoG0Nw1+akvrk4WfGIgUQ4i4dTnKdN0Lhw==
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM (2603:10a6:150:267::9)
 by VI0P189MB2700.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 11:36:10 +0000
Received: from GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9]) by GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 ([fe80::5258:1925:5f1b:43e9%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 11:36:10 +0000
From: arifbalik <arifbalik@outlook.com>
Subject: [PATCH 0/2] rtc: test: fix alarm timer teardown and re-arming
Date: Thu, 24 Dec 2026 14:35:37 +0300
Message-ID:
 <GV2P189MB3078CB7651867CAAF347EFACAD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QqCQBDF8VeRuW6gXcyPXiW8yO1YI2gxM4Ygv
 ntbXf44/M9GBhUYnYuNFG8xec4Z4VBQelznO1hu2RSPsQoxlqye2GHOLhOUB1lhPFRNXTepDWV
 7opy+FL8hl5fub1v6Ecm/X7TvHz3U9UF4AAAA
X-Change-ID: 20261224-rtc-test-timer-fixes-f68778c91495
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 arifbalik <arifbalik@outlook.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112168; l=895;
 i=arifbalik@outlook.com; h=from:subject:message-id;
 bh=osXtbUdWPNb8AqGQMaJ2YSW1Hi7DDX0EM3bR0h8Eez8=;
 b=RouXeHTEZn2OCmr5p2cm6HjWTwP4e3O8tSlrn3yiTc4US5lCA0E9HPr0GeA6Mw4qxdSc23X93
 9E3c4IYwQgjBKNBMPW7B1hJKPN4muBkJh964WatfP+Ns91Cy8PX4EMH
X-Developer-Key: i=arifbalik@outlook.com; a=ed25519;
 pk=WKhJyl796LukGx0IXmaSF88yzBYBz7J7sJUIwTRDHzY=
X-ClientProxiedBy: VIUP296CA0155.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::9) To GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:150:267::9)
X-Microsoft-Original-Message-ID:
 <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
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
X-MS-TrafficTypeDiagnostic: GV2P189MB3078:EE_|VI0P189MB2700:EE_
X-MS-PublicTrafficType: Email
client-request-id: ffca94ce-ae24-4d2f-8458-fa43fbf86e7d
request-id: 7e460058-d0a2-46e6-7ffe-08df61b21b87
X-MS-Office365-Filtering-Correlation-Id: 7e460058-d0a2-46e6-7ffe-08df61b21b87
X-MS-Exchange-SLBlob-MailProps:
	EgT5Wr3QDKyfJ5ctroE+AnoJKQNH7uyZdPaZI7xSopB/KdLz2lfpviCleGa4hSYwnU4aRzTJB/uEwUJxfN2U2sSU4MzF2bcR2uq787IXxnhrZrTvT8K+5lRQxNW7fjogB536AJsabEYOQuU+QUxBtz9Sc3QGvQWSk+0nj/Xo1tjatEo09PX6/0RSgQtFEdZC6ErXU3lIlJ3n7FlYXk4HMOGZGQh1t4557WCbEkK2FvDeqLWwLUNf8aaymsgx/GsOP+0eKaQw8X3NyYqi4adP6CtEpjkkpClU8OVoqqxctXiXvm8P6o01jfpaUlSCKjkU5XhYoqpTiuFHqfz+VcJEmWmijRzM/6Qu4uYorCqFJJ/NJQKL3RiIweGNonc3GPm+Mj6aks8Zp/Xoa0JITmvT1PR2hLKICt+Gqnoa7UE2aXpIq05QKpi3cLiK2Hg5WiPmmP3VgSHvsjnq/gzBLYP59DFCFteII4j3qR6dgpyqpo3Tlp+CrDuKvZFtLuRDJ2Pm6gYMlCjLTDnz024WQ9dEY8K+0yW9JG9oaZi6P6UC2BKstD3rzOZJKPpocfoLucY9O7I003jWXvJWWRqPO8lbqhJE4bGZ+JMY+0mywhkYUHsVfpuKhq/2XayHQ0Fdo52GTqb2RA4ma3YWovmHNkO6x4V7dkS8BvwHWhBroEVO11n6s5vXWAuVswjaP77MpXeM2CsLN3cyTZUmmRcNA+isOSsJcMsdlrQshCEaThwFdk0=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|5072599009|5062599005|6090799003|39105399006|261223233016899003|24021099003|23021999003|15080799012|260925184616899003|25010399006|22121099003|4140399003|440099028|3412199025|40105399003|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TFozRDJINDZJelNBQkJIVlBVZGRYRndjSmxYb2NLdisxeDZCU2ZTR1dYbTRL?=
 =?utf-8?B?U01CZDhHbGo0Sm1RaVQ1L3MreDk2VnhuOGdTc0ZmU0ZFNUx4TkwrelpCU09u?=
 =?utf-8?B?WE5BejVIREN5Sk1Fd1pBblR4TUFpWGVIdnBUZVAxRlliLzRHKzNGaEVpTnM2?=
 =?utf-8?B?YWlsekUwa0ZqSHJIL2V0emE5TUl1QnlZNVV4QzZpWmxrVXp4OEY3UUxhUFp2?=
 =?utf-8?B?YW9vRlFhUFlCWEVkL2F6ZGxUZldWOUYzc2d3eHFkdGRLM1RtOEJFbEx4LzQ1?=
 =?utf-8?B?cmdBOWJDNDdBUUpPK3FRNXRuSWdYdXk4RUU1dlJJeEU5YXVOK0N1NWhxWXlP?=
 =?utf-8?B?ME9WYWx4TzhxaFF4dkI0eEhQY0J6Y09PazBFb3ZRN1JCbWVRNTkxUnVUMjEx?=
 =?utf-8?B?T2piYWozbFIrbEZ0SHRFUnlPcER1Qm9kby8zOUp5NDk0V1R5UkVOdmtqS0hS?=
 =?utf-8?B?enF6cU4vdEhLYzVHSElNOE53Q1paTUpMaFVXakJkTmhrUExmZUJic0JwVkVE?=
 =?utf-8?B?bXFMYUNlUTBjdTAxM2JlN3ZMOGdlRlBuanpuNE5CSlJ0Z3R3QWtmWHhxUkxK?=
 =?utf-8?B?bWZBd2xhbnlJdDhtTE1lVWorZldBcDg5VUVQWjlJSlRsbHN3U3BLck5OYnZF?=
 =?utf-8?B?ZDg5WGt3T1FVVmtxdzJLNnhBeVB1MWVPV2t4ZVF1dW1uc2tuUlZ0OHM3TUla?=
 =?utf-8?B?Q1JrZDZOUmlEUTRJSjdVdG80Qk5HemNjWWNsQlZaOXdjeEZIMFR6QnI0c2FZ?=
 =?utf-8?B?RDlyaWpVQ1l0L2U0NG1YQWx0VnpLcENvWGQ2cnIrUVFnbm9WOVNVWFF0U2JM?=
 =?utf-8?B?LzVKWTlCMk5aU1l5RW1IaExwQ3BZVVF2Zk5OcXAxRUsyY042UGZCR2lBTjc1?=
 =?utf-8?B?WDFCNHR2MkR1d0doMlJIb2UrRkJZNE9FUm9HOHArbHNTbStlaitCLzhJaHcr?=
 =?utf-8?B?ZFdhWGN0VlZqQUp2YVNmUGcvWjdFMXVpSkZkVzV5U0oyY2pRMkpSemg5YVZ0?=
 =?utf-8?B?bGs2K0lCbTRzTldtZDF0OHM0aHZ3LzVpZ2V1MW1RSGI0cWw4NDhpcXcrQXNL?=
 =?utf-8?B?UGxVZm9HaTZqeGlnZGhTcFNGbkJLRHYrSHpwcjJTUG1QcTUzKys3ZGI5Nmlm?=
 =?utf-8?B?TXFjTnYzUTlKUnJxV1BYL3ZWaVM1S0FtSVp4ZjVKdnhjOGc5RHp1SXc5d2t2?=
 =?utf-8?B?NlVBUloxZE1uczBIUTJOdW96Mk1BQ1lrcnN6NjdHQkcrdTJaVVZUZHpSN0hL?=
 =?utf-8?B?bHBTaUNVcFcrUFlNZkZhaXN1b0JWSC9BY0p3YzVmRUMxbzAwRE1mdy9KamxO?=
 =?utf-8?B?MitQMWE3ZERxVzkrVG5iWFFFODlYUTU3ZUF3YWlXWDhFK3h0MDl1SGM3S3h0?=
 =?utf-8?B?RGIzTWY4b3M0b2taMHZMWXFOeE9FVGN1amluelhmM0U2U1oveERsbWE1cUxw?=
 =?utf-8?Q?3K79KcM2?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bmFjVGtESjRGS0pVOGJjK205cy9mRHY1ZTBSMXgwOFQxR2JGUk5xWUtScENT?=
 =?utf-8?B?NGk3Q2FJRTdxSDlMN25ESUxyVE5ndnJxc2l4TllnUzlrSGcyUnlzaVdEaGZp?=
 =?utf-8?B?RVZDaVZISExJRE1wRE9GMGtsVXc0ZFJCb0ZRdkN0eElYM3NJT3hXajhBZEdW?=
 =?utf-8?B?allSamlna2pxNjJTRFNVWXJpS24yZnBDYTMwcnN2ZGRTSU1xQWNZUUpGdGNo?=
 =?utf-8?B?N0w2dWhlMDJtbW0wcENDdW0vam01cGF0Q0hEVjBrNzZtbVpDZzZ5eE53SWJH?=
 =?utf-8?B?cHdJSkhBQ0lFd2p0K2M5WUNjNi9qeFBlUVl2TmVGWTMwV2hpRHcvRTZJbEJo?=
 =?utf-8?B?NXN6NEZ6LzZubTBIQVBVazhCZEhoR1BiRDJmTVhuV3lnYW9xSkVucVhzS0Jl?=
 =?utf-8?B?elN1NGMxSDdiVUtVVjY2NlVudk1TZjd1TGRnQm9xUm82dmhvRkV2bUVwbndu?=
 =?utf-8?B?cGdQWVcvSDhvZTNEMDNORGJkTEdOazJobmtoSUdrSjlQSk5KK3R3eERSV0hN?=
 =?utf-8?B?YTdFaVhiU0s1WThPSThZM3VXQkhkMmNSL09nOFFnOUQzSmp5NWNRUlI5Vnhv?=
 =?utf-8?B?R1BNcnNyNUF4V2N5NDBidElRMjBFVWZqb1RSbVFNbTB2ME5OZEFHVlV4RGNy?=
 =?utf-8?B?TE0ySzFWcEE5Sk5uc3ZpendiOWhORndSUi9RMlBBdWJ3dlI5cURSLytpVFpu?=
 =?utf-8?B?K20xY2FZazc0YmpDODlybjB6cUtQR2t3dStEUVREQUdmdFYrMzJRaGxpSGhX?=
 =?utf-8?B?Q0IwTCtnQ2FNK3IzOWhRR21aMzdEUkZncHBiZVFLbm1XUXlqbExQVWZuY0xB?=
 =?utf-8?B?OGZWVGdWbmd0NVJYOFJ2MytHdXBLY21LcW1Pa2c2V2pUZmxiaE1pL1I1S21T?=
 =?utf-8?B?enhpVDRISTU0WlpYbm5PS0orVk5JLzMxWjZMSkRIZVBUMUNOV1NJWWVnQUFM?=
 =?utf-8?B?TWttS01OQkQrdG5YZWZLQmo3TjgzdEp3bjlyRTRpYjEwd1lKaExMenVHRlJO?=
 =?utf-8?B?M3N5eFVUN0FHZjhsYVYvWkNhTlIvTkFJMjVLR1h5bUZKUUx1M3cvVmordHg2?=
 =?utf-8?B?NU5zRTlMR2luZlZwZFYxcU1NR2JwdE9LWmlxZm55aWVhdGJUcXpjbk1MNGRs?=
 =?utf-8?B?OXpobjZmandhVFNoYW1xbzZWNTAzZUtVUGpwUE44MHdyTExIWXZ5VFlmeUxQ?=
 =?utf-8?B?OXFJZ1ZCSjFJeTNjSVpIZllGQ0d2UjJ6amlJSWpoWVArMVVidzFEejFUTnlM?=
 =?utf-8?B?UWV6bSthUkxzeDdTM0NKbkVUS2tibFYvWXNXeUIxMTB1ZHBsWXhKdVZ3NmFo?=
 =?utf-8?B?YVlZa2tMd0VBdlM0RWltdVZ5Q2ZZcmkvWjhvZ0I1QXNwbCs0dUxKcFpKWjJD?=
 =?utf-8?B?UndFelE1Mi9RYzRQWURDZUFLUHFHZTV3SEFMaS9xQ200b0l1ZVlUUmU1T0sz?=
 =?utf-8?B?dG8ra2lzQld3TDZUdEpjTWFOYitMOHl6aHRuWWU5bVo1dnc3OTN4VUJLSzRx?=
 =?utf-8?B?N3M4czh3RXpnZ2JJYlduSnJkNkJ1bmFlWGFNZlRxRmZkV2lOZVBNb1N6dVpX?=
 =?utf-8?B?Y09LT0EzcFNMRzJFS3NHQkhVaVNmOHZGWEsxZXdLQzR5NVo2Tm1QaWZrR3JR?=
 =?utf-8?B?NDhQMThkYUI4MWFDU0JSWHRQdnhvNVdUOCtkcW5kamFIcjVvbDYzbThjTEpN?=
 =?utf-8?B?bmNGRUZ0MHEvVVE3UHJCRzdQc3gwblQ4RFZqZmxkQWJiazZMbjNqQWdJUTRY?=
 =?utf-8?B?SmxDNWZPdGpEbFFqcDd5RlRFY0tnR1BiOU45NDYzMnNxZ0lnMDJtQjRzQXRh?=
 =?utf-8?B?bHprVEJhYTdDaXoyVlZlcUxUWGozTEk2dW5TUzJkdWRmSTNuS3pYWmg3cC93?=
 =?utf-8?Q?cwvEsID/RHd1C?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e460058-d0a2-46e6-7ffe-08df61b21b87
X-MS-Exchange-CrossTenant-AuthSource: GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 11:36:10.7005
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0P189MB2700

Two timer-handling fixes for rtc-test:

- Patch 1 shuts down rtd->alarm synchronously on device detach so an
  armed alarm cannot fire after rtd has been freed.
- Patch 2 switches test_rtc_alarm_irq_enable() to mod_timer() and
  timer_delete_sync() so enabling an already-pending alarm via
  RTC_AIE_ON does not warn in add_timer().

Reproduced with KASAN under qemu-system-aarch64 on v7.3.9 and verified
after both patches.

Signed-off-by: arifbalik <arifbalik@outlook.com>
---
arifbalik (2):
      rtc: test: shut down alarm timer on detach
      rtc: test: use mod_timer() in test_rtc_alarm_irq_enable()

 drivers/rtc/rtc-test.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)
---
base-commit: d88db0afbbce4f1e9d73fcd16ec4ed872b6a5bc5
change-id: 20261224-rtc-test-timer-fixes-f68778c91495

Best regards,
--  
arifbalik <arifbalik@outlook.com>

