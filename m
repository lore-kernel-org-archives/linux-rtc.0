Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895669;
	b=quD5PQz3xw9UMEsYdr4J+2n7qbtCS64sMCO3rM2Afc9BEwI/ZAcDs/u9geIXsOArLpNt
	 yBQM5nVoAYcudL5Ppe4cXzSshu8PwmJIkMapwEEFmBUDpM8rcw0vhHcpff2nNi/291Iwx
	 Kzz+mocJqoRBvhRBethW4fOd7s4a2oKeydfHuXs7jWX/nCLeDOlQtkhRZBTgerthJzCbM
	 4+uWqpDmD6RUHHeq6TLrrPPzooPS0YErOniYXV0E6UmgxZganaZ5fmScARSwM4fIwmsUB
	 LPaGWcf8F1OP06ykganLAyb2l9PU5j9un7E7n4f1w3RYspWHvlr+HiuWL8G2JX0fR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
	b=izHj7p+rKu9OeE3LGNwvgH0ZRoSSCCCRUa93OJs62naI38qUA04nV5f4oV1Szl6L66IW
	 CNL+bkyC+Ahzg1odD/xbvKyzU5YcYr/CnuHufagbtMcZP8RFO2K9KPOY5QRKXJ4wXFRkn
	 oudJVUqDc/VLasXUec48gBZt+kvi4mQcv3BEDqbD6/ZHUiK+Y3u5B+DbMngDkGkF81+Yq
	 HKdDUo2iT2G4llven8fG3hxZciccMNH79+UrrrZx/Szjq2AhZo7FZVJT/pCGVA2MBJCoh
	 TLk0gYdBLFhv0hfs4lXHRzqHXgJEYh18kxQVlEdRyTgbJXxQz/bNkUJ4LZJ1i5lahEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UhuFGUnH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A733606A33C
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A733606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXdirPVC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UhuFGUnH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9Jg3178419
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:41:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=; b=UXdirPVC4ol89kaE
	3RMY4/sLeII/WbeZLVrQWG59ghrHBQAEJLh8RQD7t/MVO9zA27R1bQeuXHYsSeq4
	vibOoCFaEm8X4j2duyQl4VJn9/qt6IzcFb71p4Mt4XWtTiyipiN0U2dv+SHkAHtX
	uKp3B/VQ0rhahmXecQz7mNN7mzUx0+mAiEtOMhUagRtvgz5UHYs8am1NG2+9Cb/o
	Le1uASv6rv4V03Im6KpJhnrtHquEgiN2zxfbQ4k1zOwozSneQOC6eS4ZhhuvAyz6
	9dK7iL0SDwQpM229Mh376HwuaArYc18gTUISB1TBWWy2M4BceWyUFVUNeQ6Y4d1x
	QBKJxg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ggw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:41:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so3801941cf.0
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 01:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895668; x=1797500468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=UhuFGUnHnmidbDDb7kHAl1MJZNwxzAhrRrhNJ4IWAeEV7Yahcndk/lBf6RTDAGAaV9
         jF8IX3GP+d89TU5ihkskH3iqqu3jjRm6+nSsghwPPQtkqY9sPjS5Sw4N/2C7OCvBjtUN
         3x7PVjL+Wr6JxwOoMZZKccYLd4YAJIDQUm7c3Wh9R8cuSnsR/WfchYMsL9qGuCPtPBoV
         CBqPW6as2ag6B9dX5LDHCAapglpvw/GJ07YaturnTIr2cfSDaT18pgjNi4Bk9wP4mvfK
         fh36dh0L21KI1XI5YAStA+rObYLdhyK9t3Hz3eQVXzZMn1mEVn6FhPkLnN1h9WkE0n6M
         2jVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895668; x=1797500468;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQwD6IAxXdKzJ7qkl0Q7qcqGZtGoq/vO0XWsj0gEL4Q=;
        b=1lQQ32OVvW6R+kls+mEofp/uRS6tbevtiHJhvs57a2Ii/dTXfF9jXtmBzVsq3l1jLC
         M7bA6abIYRcbe9QHpgNC7sKj1C41FGwqhnYLD3nQeBi/u+TvmfLgbZtuseVSTA3iRCHT
         +D+yKfJp5Ldt8WcFKw7B0e6mvkUP40TUjmXxzaLM6DLBew0K7it/cxaGClk+pucy4+2A
         /BZ39oTP19J6ruad5FkPwbqg8nEo98Jno+rQYwPzUL88VcE3SsFS0SzOLR5YCPemFPD3
         LKBFEu1UIpy0/4Gw7VHmf3ePfQDU+oySAF7q/bZzFT4uwoDkd3qx0oQwEZ3sH2rSw8XK
         Afhw==
X-Forwarded-Encrypted: i=1; AL+hErHRE2N3lziIuBCxGp4cwEMr5P739sg2OChAzs2FiUOmS7UXytpleSOQNd7+v/0ek/vsM86iLHDGWI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LyHCaelmNmga7aMb+/UrVyQeh9WOC0nULBAAfOWRB8FHMu1A3
	5TIRw1KqVs8bUxgZmzgVR1IxLWWNQJa4MGgl1dLN9dkDZpw0mhi8wvr0/ntZfHFrFiNCHXWWmvz
	ek6iLbnbpsAORlMCBcxP6fwxLjsAwnV+793v/kk85PSI/EiCi5Bhiur9uWYdSOIM=
X-Gm-Gg: AZFdTZfyq/i0SykswQbwR/qGvd1fDTgb+51dJfWHjFnWp6v04U/JXegPUwsVr/HORoM
	oF+Sxtzh5wsOT7TOTASMWw62sKhvRK20dy+Pwj7ee1Q5l/LZwW4rKGJT2Mfbbiod2cITDGM2Var
	FBX+K0LlUysxJspVkmuQDXNhJFYshmGLWk7VznJR/9LEJJJk/4Tda1QaWZ/p6deIH+TgkizDiz4
	qnq4qbFMpeV7Y7URe2/NFmUK2FqeZ4v+oRUo908yuF0+IYhKDButBBjFO9FOdigkq1ztSDVyjdL
	mKz6TScXLMwZ3cREUVn1zlZrbT8njp3J6q4VQzhU/y2S74HVmg9Rp73QjAsNhX3YH5fzHUZGxXM
	Kdbepvhkr1QdRIWRAiJ2L3QAiOng/VN1zKYAMFppqUv05L77KwmoqXH444NDlQW4imCG8UAI=
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273681cf.1.1796895667554;
        Thu, 10 Dec 2026 01:41:07 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr63273381cf.1.1796895666886;
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm173410666b.4.2026.12.10.01.41.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:41:06 -0800 (PST)
Message-ID: <26eec715-823c-48fb-b27c-73c240bca646@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:41:04 +0100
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
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a73b4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=yMhMjlubAAAA:8 a=EUspDBNiAAAA:8 a=tOZQrBwpRYuF2ubywHgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: Nex25Jhdz69W-hBHD3VKCyB3IfD2Ed7z
X-Proofpoint-ORIG-GUID: Nex25Jhdz69W-hBHD3VKCyB3IfD2Ed7z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX9zr8NypNUDNr
 cgSCC1KenR8U8KaFPJG6ykp1oqsqsY8lNOz7aiQH+8UJFBj6crlXDgtgaLpTsfRk627FOuJIq7q
 4bhuFPIjDABKzXQn8ocANWAEAUp7RetsLT20tME2AB9SYiP4iIyZpGsKzZQr2UgU91p2KMn7yQE
 UkdQunqFasQG6au2ZPGL1PNtpxuk0Ieb/P7EaNB+HfHZ8EEtGnmEUHxCgJp5U/mPZJGyul0u+Z9
 xNH6sn/rqcdyEGoHC1NmEpbpbFAWS9JcVIDjJ4eJtV7sSbXmRXtgJf0M8CWmoPFWTKNzCSe/5Yj
 4b7LREEaqJK4dKA85RSdklI9uWbuSvSI297ZJtTCHyvoW4Av7ohP11MIMRANO02S6wp6Ak8I9kr
 938jdkTLF2xfA7DbzWw9X8n5e22l3G4c/fl6ezerv5g+Ff6I451RSc2ESlyv0fCWIixZp4OCa46
 bQuotrqh90V43nGIakg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX/DMcwms2DgEk
 N87sXjVOAnXKYhx7oLFhPa1V1jIG5ViAN4iIIDqF8yOC4AJwEM9JPNvFcCVSBDN6+wUWEZI53Pn
 Smt4uPGq6uTWC+Y7LfhdNB9cUDTRbyQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].
> 
> TAD feature is a standard feature on Microsoft Windows OS based devices.
> Since Glymur and Hamoa were originally launched on Windows OS, unlike the other
> Qualcomm targets which were launched with Android/Linux OS, rtc-pm8xxx.c can
> not provide alarm support on these targets due to the design change in the
> RTC's SPMI IRQ routing.
> 
> In order to make the RTC alarm IRQ available on the Linux kernel, the PMIC RTC
> Alarm IRQ is also relayed to APPS by the remote firmware via Glink interface.
> 
> To receive the relayed alarms on APPS and also to support normal time
> read/write operations for RTC, add a new auxiliary driver `rtc-qcom-glink.c`
> under the existing `pmic_glink` base driver, which will register an RTC device
> and under the hood will handle the communication with the remote firmware for
> RTC related operations via the pmic_glink interface driver.
> 
> Note - On the Qualcomm targets, pmic_glink driver is currently used for
> communicating with the remote firmware by 3 clients i.e. qcom_battmgr,
> ucsi_glink, altmode_glink aux client drivers. RTC glink will be the 4th aux
> client to this pmic_glink driver.
> 
> [1] See "Control method time and alarm device" in the specification:
> Link: https://learn.microsoft.com/en-us/windows-hardware/drivers/bringup/acpi-defined-devices
> 
> Assisted-by: Claude:claude-sonnet-5

Please drop this tag for the next submission, it's deprecated now

> Signed-off-by: Raj Aryan <raryan@qti.qualcomm.com>

Either authorship is wrong or you're missing a Co-developed-by
(which signifies pair programming)

Konrad
