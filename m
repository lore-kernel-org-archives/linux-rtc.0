Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895416;
	b=xG+tlufsqDvLF1hfhyMdU4PUCiaXXjc2VJzD+1YIZ7os7b/LHFni5zDeEAYJPW224Zaz
	 ji4BLwbFiEn5T85V5ouu4pp34t0l2Ot7DdbZTr4JLf15emkMVKCt4S2C24IB3+gz6PrDk
	 DKuiun11bT1tTrSKh5bXCiUXEuDrFQ3EQq1UWA2Y1XK2rxvQev/EvwYRGM8gyop8ZL69c
	 Fw2dFeABa/bhJqKJzbHFlKADG7Hll6yaE7k9lykCQTEoyymcgfUaC+41x6uHzoIYNMbcW
	 SszfsYgFB/z806ePwI/uOp2owYaId3jLjEYcy7bwjW+tBRZ2DVowHHGJXH1/G15r1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
	b=AuDQDEqbn9GmPqOIkwsSMprLjtpP99c+g10zDTgtxvlWiDioxlOKYKUIF77oMRkes2+9
	 xg+bbfweYd0tWNPfr0MVDpDGscIpxnFcJUwJ59s9IGZEtQC7nWe8tVm8OfFQxRphGiMup
	 H0pVitKQARJFsZUZ2s6vtNq6G4jvcNYCKmO5RdxSAGSyKATaG9Cf0ZFWCEbcKotAOzzXR
	 OturWHt0P8RqKuS+nxhF/20C4SDO5ca3bs3zp1xjLOvZ7cLq6BF57uLVdqppC/nUvocPq
	 +k0Lhfo8EaphoC3T67oNXOyHjl4QSnimLu5bqZECRod0tjwEMLqXMnSJs355tj03Bmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jo/qdCIH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E8B606A323
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E8B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo/qdCIH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7JBFc3178555
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=; b=I6TYM4SyMEg8aV2V
	Mc8s7cwZZNI8Te9KX9s3DJXi0oA9rRPP+QEiaNEWzY+oVKK81H3ZvRYFa9vJFIUQ
	cthRmTKcx5jZnuLGP83TFOAy+ElNaLYdkH75j63/KBYEeJqBFU5lqgoLgaui7338
	9sRRq0cNaK3sQE3PX8zYRq8IKtPXbY/98mbZJOxvbSyT0AICggFALmw+DUwgTN4c
	GDRZILcwV2Fq0DvnOu/wMXMfkkaO+gcoNR5oogX73KTlOOc0AVgWf02fzi41LPgc
	Uz7IMX6J/zC7dMaQHkIK6h/geSrFfedQzHGvCqay6SLWi2dNM9XRXWEhMnuCJbej
	3cV8Ug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ggfy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso4829451cf.1
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895414; x=1797500214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=jo/qdCIHkv6uNDFvplNMaNZs+J0YENdXkjGPSLRlmYQtemARfn1wgMflzM5fiUM5ht
         wqkrBrMzmo+aVP5rRNAmslSoD9VSAX85u5tlr8Mw7R+gLSICjriaxOZQNeneg2DiZ8pj
         pwUQ9GKx95h3Bo2hRVeeXy6lpS+PfsQbe6Rn18ZIJfprC7YsgZOrrcy/oKg1ARF9iPX4
         8JumDZsWMSgHLj/AwaK8JSng1xsqjc+QBOalTeHBqSe/R9+hIeN8OrfVdpC2Z414L/sw
         AbWGS7NN3rybs1Mo8/Lg+uBXI4ta05kpQhljxedQdut34I+1ahKWohTYSixUAVr0JoeM
         AJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895414; x=1797500214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=BlE4K58Yx8grmXsXDzkqnbUzrqbEjq1pkkNkuqaeisDiK0vcCWkJ3OZmqBJOPAmWyk
         ot00Ohm0NAvNkjLh1Mk92I6TfOu5eHBxxsZb7xIA+NBkOTY+N7Qz5X7cbVomuo1fk0FJ
         JfOIvH15ikScOFwB7X1WfATFAkjOvLRZQ4Edjtfez1gDtQ2zm/bCqBjTvKM9V+OiXm6j
         h3AilquTOq7nkHZc6DqDU6+CKoEugEuoiprJbP6ZMroqlJfbRQqH8uuOJQXgpML4qgPk
         UP9uaTBhQDB252ze1K2XQbxxy1UmxqSfPbR6YQPQk/ncaq3ymKoDE7XB9T2vAs8CBQhc
         VGSA==
X-Forwarded-Encrypted: i=1; AL+hErF98WceZeDB+tF0/x5igyZ6qegIzMRdpIpJELdEh4ia2MKjQhIXR+oyuBMnlHvTu+Ep2u93IErUtKU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xsnZwRIbeWQDPmEdrSsJC63jq40F520nyvPCN0cgvSLhL8M4V
	uipIgSEDFm+bvSHzSOP+kL+UTj1htOPWe+X4NeAtH+J6GDqmYJnbIlHkqlHRiVeJU5tDnS2+327
	19aH8bv6yX8jroikV7Z0E/8bTCx3rTmh6PwwEfd/6E66bWoSR09FrnLGjXDhxegc=
X-Gm-Gg: AZFdTZfarqYHiOk05XFTIp3MT59ORTJ0c5rmrvOUBLYaH/cxKWYMjhbrKa6DGaS1BKX
	Pg0SBJptx/sYG081TAr2CszGACpdIhEDEmVd2TZl5K/uFtUeb7ICm/L67SEADDW8ykCk7a1Sj8j
	ZbFJ1CZqXxHCVptwWCz0Xk0OTt00A82zx1aBpDeoUWb+BNjql6i3KwN0rzClCGn0ubJX++Ltuwl
	LrFWT1ZOZOLrNgAPGjguHGYNmTmp7/u4HtIoOih3QyO6KsjQYHaFjApVfszrHeE1/7u8DR5I0tJ
	5/NlKy3FjW0wMOZoPbtQ7Jh+kFSq50GiZLj9mzJWH7FxyfjavWEITwlGUPo9W6VttNPufWRFDsL
	xnMWpTlk9FowQ2y87G4L6B0UQEwwEp67ASiJmecawJbTTLEndeNiyi+hiVc6Ce+W43eNEIis=
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633771cf.4.1796895414235;
        Thu, 10 Dec 2026 01:36:54 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633501cf.4.1796895413743;
        Thu, 10 Dec 2026 01:36:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c93a61sm172172066b.77.2026.12.10.01.36.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:36:52 -0800 (PST)
Message-ID: <2a71f124-2102-4816-99cd-48383b403d5d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:36:50 +0100
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] soc: qcom: pmic_glink: Add RTC client support
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a72b7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=6XZrtWJXfm37MpJK6OwA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: w6mLCacA_QTnEdj0TPpr6eeb1b_3t582
X-Proofpoint-ORIG-GUID: w6mLCacA_QTnEdj0TPpr6eeb1b_3t582
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXxXF3zpAAXSoz
 55xNQCcVgNExu+40XdJGxmdl5/e3VJy+oiwnJ7/DrCI4awqwRhhHHaV2SzuCVvHpEp5OWrjy0q8
 +kFfCjJ3UVq/mTaAanEOHPwgmS3deIysNwRWJUHsekU3iG1SlCL99Z/lr5EBir/ij6s2Vufdpp0
 tYc8HKVrGdjHUlMu7mNIkN9pJBlKe2EDphjNer2Ge09+GFvmJ1RuszkxI71ZzpM0XzvMjUhDQ5S
 lWKpqVHGI2f6CdjaQIdmGpSVfttNQtYAeOwhs5asO5RC9X9u3BObPfFRhCllxw/hhAftXVj7a/f
 1v06MZ3225B+nHnjVpNKIH9rbI7B6DI5wwnrXSd8IojVIgyolNipAhVh8BnYYGZM1f15S8wqxj7
 GloAi527ILKr6aNn9Z652cMgbgDviQxoHnHTS1L3lllfs8gvJ/EGZogIVqOo+cTmbs4vhXcJkLy
 ldg+pCmH0yvdZ4nGsvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXxWreAu4AKKLl
 21CrARXUfo42CEbQOm7JahBuepEAuhYSOAN4zGDxyE5BH19N8nI8kXwVvmoZFGZJilfawk5dnS8
 WmhzQJZfSc6zZ5W2hFuyXwAeRjQjkto=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Hamoa and Glymur, PMIC RTC is only reachable over
> the GLINK interface, so add a new RTC auxiliary device ("rtc-glink") to let the
> new RTC glink driver bind against it, mirroring the existing
> altmode/UCSI/power-supply clients.

[...]


> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC)) {
> +		ret = pmic_glink_add_aux_device(pg, &pg->rtc_aux, "rtc-glink");
> +		if (ret)
> +			goto out_release_ps_aux;
> +	}

Can we probe the necessary opcode early to see if this driver
has a chance to probe successfully, given it needs a fw update?

Konrad
