Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514296;
	b=oy+FcWAtmy8eipmMb3Rvs94m9dAwXDBnQr3Y1PTOO10ge90DpXorq9Y/BF+XKOkN8lpn
	 WCdl02p5v3fUHkQzfOSsEp/q9Zk9gWmB//3PrZ5fEsJmewlqeKzVQ2oEkAz925f3fHTpY
	 A4I5wXa5IvwGXe+jm4krafAwcKH4hKfOQMJTagsvkPWtZykLKyRaflA3/jIBkplL5TA8I
	 6btkHlec+FpL3XZ3Jhb8XNOXvIO1/SvGt0PX2hhZXeng5mTJzs98RaJ7u8HUATrpLnx/k
	 C68FKPThMuqE6nTLdIWFEeJxxPaB2e+HA6XLw4FGzKg2WjgtWz1OIIg0UEgp3preAFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514296;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=jpkw2GkJcQ9NDFWOguHgrqi4QkEQMyKpC6qvGHjLrSc=;
	b=GNXLKAJsNCyt75m8ECKIwnRNKErqO1Efl6poAa19Fh/SrT3ebHSGCNeU4byr98yFxMzc
	 MN8mm1B7cxNFkKnB/JEjtWgU6jDhyDrnKpulwGqdOtxtxCbzM/jqhdqKbkEXrr5jU0F+1
	 /W4paW1bqfDbEOqqEvJPiE/+oemXowcO3VPM3Cad1RYGVsSD/QlSVi431OBJB9vh/8rCG
	 8ndmZ9GKPH58OppYe+mOgI7yTlxtHrirr1XMYgyDE6RD8FiGjUir5FxubdcSiRkNZHF1E
	 JqbJWrGky6dsM3yCeYJPDZjzhLUwfeuyMfILYaDMsgWrN2VRSuu68IXOMLkwkrooWUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EBYs9QRl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.8
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011008.outbound.protection.outlook.com [40.107.130.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42656606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 13:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42656606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EBYs9QRl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HnmYIpu5EN8wiq4QSIETChSZ7Z3Ll9XFz0e5ovNkT8fCdhDTrN+054zD2Lr/ehNIwIu54zev0iXNV7C3ES7ra1lC5WL3ULmjq2JTuCVYsTjtB9lxgAPdBojPQgpta01D+qgwrjErN+5fkln6F4Z2JjsxM0/QXyuDGWPwsAgzg9O5A9y6xidAUDh9r0FctUF6vhdy6R3VmKX02F7DON+C/Q7QtlVwpb33eSq+I/uQi4mNNWvLM5pZ9a84Ax8wL+5OSeQN5bNijhyG12OlcY4y4iiSn1wbCLHGl/CrI9p+Bxe7ZhxGjXKmA5KByTH4rmNZercaPoc8KGXN1bv3Zs9npg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jpkw2GkJcQ9NDFWOguHgrqi4QkEQMyKpC6qvGHjLrSc=;
 b=a2njN2WZ3RyQQNbxqBFuNGsTc+8urytxihTvyeuCextgNMsrSV1deAaI30KmiXCaDRm1cpmCYOp6JY/kDTBzEwM99vev0IZLeYuYYF61ulpTXsdWLbKBpEKxMVgLHILHfDrOfW4B5hufvk5dBILBPBnpFPvTWSWTv9HYsXytMc/2Umpo8gkFWHVgZNeGmmcK3BaS/9eqhh/I63PrZLnHCQwfCYrrzrvHUhtsHheD147YDom/BnsFaE7B6uUq07ioBJx4Ir0mViDfvYGtkzpwfZ2QJEDNzYqmAMN/DFz0aLmkKtkNS4BNgyt4A/29r/ToZUtQXg/oJdBJuv3LQIXtrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jpkw2GkJcQ9NDFWOguHgrqi4QkEQMyKpC6qvGHjLrSc=;
 b=EBYs9QRl92zyy/HowONNHqxmhtqBnQKSZglvR2AjGw0JwcKNRoQAIEFCo782qW0qK4AcO/THmnUB47Cjbv+RLAqMWDoYbx33xZFGUIabH/uaFDhnHEj2sSUDG3Ki6DwafwL+BDDAk/GNKlr1r14k6TCzlIgSJ6XKpH8S4/8qnTeV48tMBwqdp4/fvasc/rwbx+ENFwHXCNp/YqI7zmepBPTsjquE2lf0ol3ic6GjQLpcFWhMvI+KtDVxVJJhG2DEzCtNX/p41n++200UdqZTjeQcF21iZBX0uzZZKs3vv9yGWXbzEu1CvfGISJTr/t3avkup3MIgsQCrLB9iE2fYCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB6915.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 13:31:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:31:31 +0000
Date: Thu, 17 Dec 2026 07:31:23 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm
 interrupt
Message-ID: <ayPkK95SOBU1TTsR@SMW015318>
References: <20261217130431.2742015-1-sashal@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217130431.2742015-1-sashal@kernel.org>
X-ClientProxiedBy: PH7P220CA0153.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:33b::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB6915:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9f3f74dc-0816-4558-b458-bc263834b24a
request-id: 84180cf9-bf0b-490f-38d3-08df5c420fd1
X-MS-Office365-Filtering-Correlation-Id: 84180cf9-bf0b-490f-38d3-08df5c420fd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|19092799006|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|260925021911599003|260925021311599003|261021123027099003|261022105027099003|260925022911599003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	tCVvLW1RqqK/O5nC9J6JpWnvbmZD8FswYFOTZuQXixIbKhGZGGv+c9LSwnNlN3XCZfUU1PprNhNt/C3hseucYP/OOKfh1SbMauKwXU6YI3iN38XAkezQdqmy7hW3rH+3WoNyTKyRB1oCGuSk3h/qrsvcbkHbgXHEWdJaUyS+PEX5JU9CO1E96I70kkN/F//JwHNDOmGPQmPrXgW0HC45Ao+Y+kPa7JqW1NBpXLGufJdRxF8+ssCeG/1wWzGfRL+NNg3w7PHt2sjEjrbaUFmcHil5VhpS5g940sejdi9iF024HEnImc0MmTUI5wy5oYyDoMhIJ8g5OYb0FziBY0ExCidwvNYRyUOM9exOpSBT+HpKxrO+W4Ua/l1WX1pkzdbtvXH3A9C2Hp6rEbuM+Vw44GFOT0Et3LW6qJLCMx70iHQTAY6GUiDSaQOnfM+lqrwIwhnTS1g10bmXIqEBHzUOdxLEidh4b7pdPwrBQYRJJAELoNpSO9yKAO6fAVKw1Dpb7vbQ1ixbtAIQGRVL4byRjnB7zccDVFOCozTKFc4SlUigdWpWMS13L5UxuGNwa/MjY3kBh/MdM02cAR3rbZKG/vxac7S5HtpDdFETu9unJbFuYWJ13UKOyL60Admdop2mLFH9czU2HlFfIFudrZ77fII7Xp7D3wnrRzfO3c2o2/A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(19092799006)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(260925021911599003)(260925021311599003)(261021123027099003)(261022105027099003)(260925022911599003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qNnnbfm1Zxc+l1jrOhg7OerMl9cH7IwXoue619AvsIuONdFg39fgl6be94kN?=
 =?us-ascii?Q?JB0IF5VK1vojMeNeTkJmxQ6CggZ8CUZ5D+I7yakmcpgLrch02YTqR0FrHq40?=
 =?us-ascii?Q?on5XVsHDxzfOh8iErH3Ci6Ur886kDo5w4YnO9MPPbgY5yjPRYoJ6fyievK02?=
 =?us-ascii?Q?O0Xx1Ne7Omk8tBWCkm20flGixUnzXbpQI3oWD8V2PJ9kXjAE+gjmI29yE8Ao?=
 =?us-ascii?Q?v7i6EYc68gOK3pzAnDGY8kxBPlKeIQn7gN0ERKCjRFI8AsxCL263CIOI6ac2?=
 =?us-ascii?Q?C4Y/zpF0jpnuA0YQdnsYWCvLCbL6CAv/MJZyAPCqErN7Zm/GQj3hvKubcqip?=
 =?us-ascii?Q?jtVPDfvCBoLwqxyORUCd+2qjx/l4Bm7ZCXoe6ccF8+v9pKOeufyfUE3+DELx?=
 =?us-ascii?Q?L38z0IUWL9BH6fH5POSh3io/w05fbSAt0xEmcB4DlsnIrt/ypFhP6eXCc06u?=
 =?us-ascii?Q?tRq5asvcavfNjdueHKWGwQYF5+so7LqRYY6HSQeeEwd7IB9bay6REp9WfYm5?=
 =?us-ascii?Q?yCPxrrD6zXu+LWE2CRCusbEk+V5iZ4wofZp7BMeR4Qg1/atFw0Qg0gGGXjud?=
 =?us-ascii?Q?z9pLtmdwZNYcYGecB8ssvT9VMD+hnVcf3S/Ps5U+qVqdZPL7Tlgv6N9EKMqK?=
 =?us-ascii?Q?ucEDO2olfaHXyAmIKmifVpeFNJ/n16w0z7zrJ5DT4dF2ockVyNYY95a8cosV?=
 =?us-ascii?Q?/0Tm73to5P5F2ur4y8DG2wGFoA6KIXR3Cl/Ftfg8ARgPzMZPNOutitK3RV3o?=
 =?us-ascii?Q?mflI6vxWsZHg3HnaFa/oLNcOv3h2klBBrm63aVCdekRw2KmWgG4PyLXMMmnE?=
 =?us-ascii?Q?zZsrd/409Uph+84WfCXKFAMYepH6LZp3ydHI11zf/74P/tkAN8zoaMCJHiuV?=
 =?us-ascii?Q?JI6WsInRODEVKTq9INRC1UWIGEmbRZmUhCnKJjarx0krr+6c8ERnSQp8yLZ8?=
 =?us-ascii?Q?E2RI/XOOmNMpVjBXsNf6ZlaZUSkfkvUSqvNnU1FVHzahJsyz/Lbw9n135hwa?=
 =?us-ascii?Q?Mb9FbXJgm9Qw3VggDw4+kq9I4xruH0Dabzl3VBxAbbNc9W9U+C5aYeGHfyQD?=
 =?us-ascii?Q?+/5fVbDm39o+8B9Y5VBd4SpL9xfTcSOFi8djTt1+2XVqCxjyY4JhnKmrXtXU?=
 =?us-ascii?Q?SIhqXSxradjHdqqb4xHJjdZNQUcIW6aeZRyibpXTrYnx3KstZcBNKl4AMf6e?=
 =?us-ascii?Q?qua2AhF7Ry9mmauxmWc5VKDBqjEFEfkUgD+ZaVnOSEsHlOrNSFuuj88dc4ur?=
 =?us-ascii?Q?nwARg2mI47jUWcQjKyVLnTtTS61KaLddmZ3AWcVYvrTHuDBy82EmoVs0WbZJ?=
 =?us-ascii?Q?m/BG9rwusB5/3L+/hj7n1fPK582gKPyjGkH2wrFQ6TYiFqyh2RCTtxEyPRQ3?=
 =?us-ascii?Q?FjFQBSBZThuyp+K3oSjiYnISyvAmAOaEk3v7wD9AF/U5H09HhbO3IOHFV0eT?=
 =?us-ascii?Q?2bZYY0UqMclXSwrWgkunp+nZ/qxQfCtXtlMZOI8YK3wNpgiq2vjS9tTcdopF?=
 =?us-ascii?Q?sLKG3wukVqObowfHxgPzSvm9V82vLHtR28lkSfDmCKekPzJoUD1qlnZk0a1a?=
 =?us-ascii?Q?yH0PxMLMZyCnACsJM0I/V+AGjtRQz0GopNllZs7zJL76w6+OJ855bgvtwzbc?=
 =?us-ascii?Q?86pJYiRaSWpPM1LG0PFnYZL/RQvqzG5s6MeCa3kEbbUCI5PA00Qr8qQWoKG0?=
 =?us-ascii?Q?IEOm8Mhf3dCwFEtPAsMzavtxgPQhEDxE1J4ikQoNR5rzgD5y0P1UFUMClHdO?=
 =?us-ascii?Q?xnI8kfB7hTCBsYU2QCBv8gGHnAjHePFO6PlcrmaU/z2UySnaLsv+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84180cf9-bf0b-490f-38d3-08df5c420fd1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:31:31.5237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bTZJ+/79zaWy7S9wyOPJwiWHu5nazBClw6GPBuELv5yRSTTVpmVl4dH9brXzvlEHg+ybPKL57umRFCj1FAC4cy6PYEzSrNeCtG+OiGKmZBDaniIMArWmBwMbKn7sEqko
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6915

On Thu, Dec 17, 2026 at 08:04:31AM -0500, Sasha Levin wrote:
> The interrupt handler takes rtc->irq_lock and, when the alarm has fired,
> calls mxc_rtc_irq_enable() to turn the alarm interrupt off.
> mxc_rtc_irq_enable() takes rtc->irq_lock again. This happens on every
> alarm interrupt, which also covers the update interrupts the RTC core
> emulates with the alarm, so setting a wake alarm or running hwclock is
> enough to get there.
>
> On PREEMPT_RT the handler runs in a thread and irq_lock is a sleeping
> lock, so the irq thread blocks forever on a lock it holds itself. The
> RTC interrupt is never handled again and every later user of irq_lock,
> such as a read of /dev/rtc0 or arming an alarm, hangs. On other kernels
> the SoCs that use this driver (i.MX27, i.MX31) are uniprocessor, so it
> does not hang, but lockdep reports recursive locking, or DEBUG_SPINLOCK
> reports spinlock recursion when lockdep is off.
>
> Clear the alarm interrupt enable bit directly in the handler, under the
> lock it already holds.
>
> Found with slockdep.
>
> Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/rtc/rtc-mxc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/rtc/rtc-mxc.c b/drivers/rtc/rtc-mxc.c
> index f91b0994b715f..c4654678774d9 100644
> --- a/drivers/rtc/rtc-mxc.c
> +++ b/drivers/rtc/rtc-mxc.c
> @@ -200,7 +200,8 @@ static irqreturn_t mxc_rtc_interrupt(int irq, void *dev_id)
>  	if (status & RTC_ALM_BIT) {
>  		events |= (RTC_AF | RTC_IRQF);
>  		/* RTC alarm should be one-shot */
> -		mxc_rtc_irq_enable(&pdev->dev, RTC_ALM_BIT, 0);
> +		writew(readw(ioaddr + RTC_RTCIENR) & ~RTC_ALM_BIT,
> +		       ioaddr + RTC_RTCIENR);
>  	}
>
>  	if (status & PIT_ALL_ON)
> --
> 2.53.0
>
>
