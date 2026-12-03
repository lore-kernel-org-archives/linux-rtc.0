Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302589;
	b=EeAQ0b3yoBI2Y/u5qdzsRrrVckCaG9hfwaE/5pcHaDm4GenmCIFM1rwH4dOH1AjHHxhG
	 oKZrqPUQOgW0t6RJusp3V+47j6xmlxSSHvWnXLnEaOFQkpGvGBIESD7jq1HhfJ9aSoMAJ
	 o+/Q2USgF9KQQ780bkeuOanZ/lQJ6hlvMxuCHIw7gvn88AJbtgyiFqcjec63Xp12B/5z3
	 wLd2Cq7DfYP95KQA7YT1/Pj1VvhhTVA8q842q2Cf/PXgCYEVmrnYkO14b3O/kJtTGzdHW
	 uXc++rlWfZNK6D95F+vQXxbLCtc3+SQyGZIcMm+ABP4X0DUCQKSWpU8UHCQ5y2GxRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
	b=dbCVztc9QJwZtOCyPGxPvXr+7J266XGdZCQ3gUpHNQ0nQMI8GV/PtMh14RfbJdHRqfTh
	 Db0O0tb2PsQwl97E+9V75vUxUq6XDDcUo72uGZdv4qgGsCJjBMLM2k4CokB8ysjYO6aTa
	 cLNJWGB2kocwO7n3qeDO7zSwBw1cy/V448h/+lQ/BNp92tXjVyKWf7RFkCFJKdJTQ6I97
	 9NKG0I7IIAc4SebUtm4/1G3G3IL6Q80EBUx3mIptO2SI8fy+SEQdLBRW1qxRhzq3R8aFu
	 oFCITXKF5twUsTveYVbDKxb+j/KFwlbPXtri1iZ11ZlMu/yHveM7pu25eFLTdc4KP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D46606A332
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D46606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkyHF8vm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j93atkQx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVbL192064
	for <linux-rtc@vger.kernel.org>; Thu, 3 Dec 2026 12:56:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=; b=XkyHF8vmWaXa4JHI
	X5qevXWDkOsZmKMoD2MB1/1nLCNX3KyxeIy+4d7hiR9aPQC0z3WmegIPvKo1m0fX
	Flkjyy/VZ3fpCRZuCdNUrKXVeS5RI1NjuTpgVr4hv3qx+wVlTrqBjPCi+RE95eGs
	2geY2Vl6iE2hbuQza2Dsuh2lMlzMURDuKTAdEUx6wd4QQafU1gG3+t0OMQlfYAcx
	4NWHkh7muK7oxNq9ncIuYQ+fB17wd/ePsORDeoz9B+/xFTVqC47gdZiORp9V1QuF
	ReAgsnGxNz/wkdtxI46jp0NHf7LLfO8JR933Modx14XRkODnI9QYH+WLGW0PCte8
	MvPi2Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrnws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a39a014daso52388685a.1
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302587; x=1796907387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=j93atkQx6PE473/qdWVKubx+6LovEHh9Vo2+Y6phSL2JmKPsK5n/vXkzu03bVgIg4R
         4nTWfr8ibfs6uBk6Gq572hW4175+pFr6amGL+chVxkPcrqHmMwWrkdmY13LfYmH9AOvG
         axhFeTMsr8sfDRxOdlu2w3ZuzERsRILshQbKuQB14+tINon/N19EAyAT/lFlwnf5kwyv
         Q0P1ZIOLfzA2PmZAZUPXjYMVMJhlNTwWG6OppPrs9qjaqdPhgZyjbUvwszK+j0XT7qMy
         bcRJWlcD/2yqj5NlfJEJpQTx/ymf1HdqOD9BHmLQK5HeY3NFpF1dp57R0qPZRiGF7TW0
         oP8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302587; x=1796907387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJnyBApGA43GGAZmzXpwbsZZ5uZ5X3BcL1ISLrsXLv8=;
        b=S+wlmmCIMJHHIog+S5s3fjHCIo9CQkkFwciDD9mPfr5xiCmSmda6QbgVfdCULG28DX
         RNEYPlPGBfRTirckxJP+5eNYzb8UGqR+NgyZ07sJX7am+QRARSdIN1Q4OHvzg8dlEYMq
         nkBuYfkDc7F/69dLaSO/siECUXXWx6u/D31nZa3BIuQKrHsGZgVdmxWsRWapZcxQwT9V
         p4YCPAbgc2dbmu69ay/JE7TsEsK4CqcFd3q4ZjOGlYJ5wqhYrGDlqpR8Jy7ET8uZ4Pfk
         V+Vi4XpX0bPWVjXKToYDgPe8Swikx/fIEnqVDnv9N3mwpNfXhFzh8ElMrTc9c6UfSUGp
         HzXA==
X-Forwarded-Encrypted: i=1; AL+hErGNPpqc+udydyXhCBaqQXZv0Wh4dQpxsbZ01crY1/35ukd8xAzEzjzVaMgv0Ip7mEB+p6DWK3Ywo/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9K8Ti5cTFiFTw9GtX2BtFg3+a4X9MwoxTwEmV76asOdqxdO3ge
	OM2OpseHqr6HkKR8Aor9QNDmgrZp9PEa97OMwDJoa95ZqGnvgm0pp7NmaLOGkIHczRZ68h03iun
	IIG6NTPeXKBsQW82uGLPsfzKHY3LCSSpK+XfYhZY93zQeHyBOq/Do545bfK81lzY=
X-Gm-Gg: AZFdTZfkMknrNKEtHILo5NPu11cWwho9MYYXB172RSWoV4AyZdSUeT1S+wSUi4BPehA
	IJZ0g9MApXzR7LSgExT6ynPMx6PdI4GTnHA4ZJKhmdjprNmvjKE5YpDJk2Kgt7OuC5wGvDvsnMz
	1t1/AaVaM0U3kYuLm65n4QHMtif17xissMYmLojeYQhCL8HpPkYQvvgb9dTYka6REneO1XS2cIv
	Os8ZJwjRXmk2JouF+cGGsU75bxawPi4lwRnWzCt99lg8PBhOA5mz0p5bvaYhKTHPHaC+WXMnaRB
	fq1aecG+3WALB1k9mLDjiHCjog9it1qOuGS5d2uTBLnYIZuwFTaVuzXsRvlCJi/vyQ5xudzXMd1
	YdREcGKlCjdeAaH/hCOpmw93ZMq+b9ffPHeiLJarUgJN4vohRstDswPon/a2tANjMhgGrtA==
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362854585a.0.1796302586903;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
X-Received: by 2002:a05:620a:4728:b0:949:436e:45f1 with SMTP id af79cd13be357-94a74197409mr362849885a.0.1796302586429;
        Thu, 03 Dec 2026 04:56:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8d0dbsm1464941766b.31.2026.12.03.04.56.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:56:25 -0800 (PST)
Message-ID: <40596762-0304-488f-b7bd-8efccdab527d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:56:23 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: CzD3ZX4JfAg6tRHwxlDyz3msynvbSR0i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXyRg7OJf6jxj4
 EI9QDeG4B9OraRe7PiCc1yOCeiXTDGhexf+qMVevng1xTbwnYWUV51ZUlGw+12tw4kmI1i0l/cD
 y0gOGcRghB/W09anuJaLhhM9E99h1VY=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b1166fb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX8nv51If6IllD
 erpPoM7J9uFVW66qPYh4T325fk7mwWJKowQ2W3Xu15gRQ1WscIOz1Lx0Z5jX8sOrFMxZ+Ru33tH
 3QXzWtilM6pa8BFAxEYv9M7oTQIybXUbcMsRGZ3GSbQ49YYfILai1Mg9Dd26uLFJcZ+m7e8y8xX
 A02cAnTXlQZEEg4p8wIpoRhdDouOPL4lWLCO0kOfBMX1j50iSRrA6/Ku4cmLcJJB15dEFCzQ6lF
 AeHhXt3tVmaTPZ/eFAn4CzLykYYi3QfdwQ2ukuUmDErnLnizDAZgMjZVmFprh9Irt0y67pBlqyr
 TVG2Hs+497zBV2xhKGfL6Xla8JawYd2Mt82sSxDmGnJ4qwaMf+Ym8gqXwvT2A/+EpZ67Uy1aw0F
 9Cevw0yG8q5SwxOnyP8Un7hDlW1hoAyZoI6iQG9CP2OFRSa/NsqbM87doQV8O9w9rvV7nPsPSas
 izUir5cgF7o3ltS7EHg==
X-Proofpoint-GUID: CzD3ZX4JfAg6tRHwxlDyz3msynvbSR0i
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +struct pmic_gio_irq_chip_data {
> +	const struct pmic_gio_irq_chip	*chip;

Nit: odd tab


Konrad
