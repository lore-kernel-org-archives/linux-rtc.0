Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302637;
	b=GdsPgItlVsyNcjRADkYH6fvflpdbexK8KDWAlP6JhIRcpXa9pGoS9et7tsReG2tw0G1c
	 gsNJulXbnycbKLbgpvYUTXUQx8eOufylZIbkELfEoU/2bhfkyD6E79lYd1k7dnlwCSI04
	 KCe/qXf+gVMq0IUuRBcbmN4x+RSYaezHMIiHYYcBF7bB3g8drRlv9qVC+zhCk16hfkelp
	 WHtFV3D151/URZn6pFrYulh4uWzCgBDInu9Q/LufXMpyWLmqOqX3vJFypN9cAro2h8bMJ
	 itzOyJy/QqOwT4gAfm5Uw/VJ4As+50/n/cDO604InULDaIpGY10QEtWiZilzAAMFc1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
	b=Ia14Ov+IhpJ9nN9xFCxXAFIW/LQQDZZ5s9ODFqxXH+/S+/0QdwyVdKKUd1VdsPbNnSb5
	 PGXyii5RRMXUuu2j7yI1NZ7Ml5AA5f4yvCl8iztpI+iD4IVA7D1h8k6NYvvDCRpttlmgm
	 IFUgGupGPdE8VCdxyiN04YJqCj1zObPUwbXrwXxwVksvzqX+eol+ZPbXeZoz5zMJQqHES
	 mGTUM15D7rameIhnu/UYS/B0QZ1o154nvMW9arLkt1URP8pGyOEEADthBMjg10/DnRAbJ
	 Y7gmfydohPz9f1EuX9/ZQZ3YTmt2KwOwhkuF2WXZIBYRN58sWIA4XYxOmu0TTBdp68Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fY//BYMj";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32545606A32C
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 12:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32545606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P7FCN+oT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fY//BYMj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG9U63965878
	for <linux-rtc@vger.kernel.org>; Thu, 3 Dec 2026 12:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=; b=P7FCN+oTfhlSnOY4
	YsLETY9MNgNLLpZ8D9zY7c5EZccY3tmO13Z/gev5v0gkhiopsmAseipIO8vBQ4ST
	XCPVEiyksWmWsddLkd26aj7uQQmOarlLMWOU80u1CbQnAIKC+lhjtouI9ooTDtzM
	fGWLYeOUfsnleyJECfGUgc7lAMVowqNsN15wa0KviBTYw4JLEACPrn05P4axSCmx
	wxUYCm0wUncefJ4rEdtYCpoMs8Tg0v7WRxaC35mKnQsxY12KGN6XISIqrbvziZCs
	hdjmSwQR+UbG5Z18OVGFJzlejWTrbIgWhiXVyaflp1bU4JeljmcPli54NVcHFE7q
	tQlFpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hke6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 12:57:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949664eec1fso203488085a.0
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 04:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302635; x=1796907435; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=fY//BYMjP24TBub+G2Av9jIqllfEyLvo4EVNztKkZhp3gmRCbvbVZCTvzIUcOLjmMC
         U/bjj/ckW/eDO8QlaPu9Hhp+YQieL9IiqckEQNdF6m5abGsC+UjBHi+Ez1cjeJM77g/+
         XsrcKrtxk41mNEcKpCcupPG4Ic+LTM8LoIyy7zNmLba4CntbMKEPLEAGDHh1VUuaTAbs
         knVAjung8YhjJwbKmghHnUtQLYG+n7La0oSVqPHqUJRnemz4BnAcss0ovY0wzVpbIDaZ
         lZW0kJ2TyqKx33saUSmM+r1RzF7/6iG+S8x52E7BSZbTDweBoJhJRij5dbH5CqqgWpC/
         gPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302635; x=1796907435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UlNFp1/WRg8fBN34xljPblWJc9sUbGub1ldzf9yNVog=;
        b=0Mt15jYzo+fDxYre9cLbp16DtPIXPUrZlDnLdpeNuvrZ8V1vbt0oQzI1DbwwD+KlnZ
         4vAV/HVgRAZkQ9lR5Y/bop+Ka/ZR0KX7Hahq5npvAA0T4y7ADOhaAwMv95od8j32qoLt
         4JuOvmhiHlYU2J1+D8uL1ZdsEx2S38j69MCYpdOXJu+ifV0lNCricYoeVqlBzGXl0f3b
         jmDtpNRlVLUvv/JKiOqa0uKk5Es41MLxB0ejt9mFJdv7BAjYINOGPRBwUYg8bIrG0pn6
         eWo9L/fzWT455Pov7EUS9sfTyWciieO0OxyMR4M3FB31H1pkVFWsVFZe28U0NOIQTtW6
         0/Ug==
X-Forwarded-Encrypted: i=1; AL+hErEU0pT5aa6GNyu9XzbwA08+bZF5ntHvHj7+DIAje64G4YzZJWomTHXOebeRNUdWkv+6zYjV5zr1DHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DWNnIPT45wDjcuSXRUv5btKT60yc9f2HJeY5+7irUSPAPjP3J
	WEHLWmUcU4M04HEzkwirVMGNS+JaA2uv/5wN0SQhyeHlQELrrmwGKUAwA0hP6FPbWeu4h7pfQqB
	4oqCqYS5ytvTU/XdwB0RCBtoiPTwbolQhIbWB//25oYXJ0klTv9dBAx63Z4b/0GM=
X-Gm-Gg: AZFdTZeVuI5/4zOVw/ijkPwUn407+lth0AHOkeyE9575ZQZNX+zR99x8id+7AvVeWu+
	UfoOuQyGVXMwpwJwFiBnY7JpY07AVAnnH6tz6+01C6zNhOlSPkS3gE3LRDbK27O/yECixPXNDxT
	pvHf0gmiGxkeglhwk4o5ZZCgED8yelmHNAtriEK/Iu5+DLmQilUdpnB5Mnj1QNLMyJArQRYuwfo
	iYhdhOFgoemfi/Whm78dsiCVqM6BYOXovzDyBPqmlfpynsNmkJIlni2kPgJbURquGwyHo5VebsS
	NTaaUYolvpJ6sETKp7rBC/37wJnTY1QTfSZiYzPCyUJLGJhKfpwz/+5zeS+EkQ4fjT7xZiGBtzD
	/cJS/XoXnuBql46VQv/XukZ4v39XGqdLxT3bOKtPqW+/N19n3U3r64HnQ47nRva5HYFf4og==
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241678285a.3.1796302635415;
        Thu, 03 Dec 2026 04:57:15 -0800 (PST)
X-Received: by 2002:a05:620a:e03:b0:94a:26da:35aa with SMTP id af79cd13be357-94a746b6ee5mr241675285a.3.1796302634928;
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6663esm1460046166b.21.2026.12.03.04.57.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:57:14 -0800 (PST)
Message-ID: <a538146a-b72d-4930-b223-3a9d470738f6@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:57:11 +0100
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
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b11672c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=HUBsdQqwCrYbS5pXLCAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX1k/zug09CD3G
 o536ImptGBv9zLmb+c3q34vwM9cN2j3bR+1xZMav7EfwDJQ45SudxjUmUaxIKvjSPU47lV5iw9m
 M1mjH9V0qu2Nyttjamfu1buaJ0KpUObUoXcUYPncNzcwARXbltGL8gRdeluwsYwowstHPOQhYpC
 pbo/E8eSPpZAOrAZbhz4wjTqkGeRHPxhE/1/AQEjAJkTFmfStBVktJjgDfE6ZWpg2V6+md/1PSR
 k8KlpfOZN9kP6JnLhHrBt2MQnsl4w8mdozMb7Nu8MRKewH0eDlqASAS3LLX5jm1SlXfkCEKe3+Z
 htPJXLf6PH14RjbtXJEkPCan70NWeGDpbBnMH5B9Lk8KD2XR0fj7UBVYmwqEFrT481LCEN1XKfF
 DablbUz+5GBAB/TmcqyeIVCZPtknf5UIaTSA7s5a28GgXUeJnrhAb3Ruly0VkRcN/eAS40Dfmp0
 Fup1skZ9/IWSXeaxr5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXy0ops/+Ioy0H
 C+h0VTHviGuZHlrASSpifX8pVEzdZxawBxf6NFYM5gJADIIgkUNIDt38Oz14hBw8dvwtw2T++cm
 mtWEwZCcPYv0S5u7LL/e4BAJ0K/eVU0=
X-Proofpoint-ORIG-GUID: opWzkyfPBwzHvUhMS8JwUfFib0kb5kgs
X-Proofpoint-GUID: opWzkyfPBwzHvUhMS8JwUfFib0kb5kgs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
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


> +struct pmic_gio_irq {
> +	u8 peripheral_id;
> +	u8 alert_id;
> +};
> +
> +struct pmic_gio_irq_chip {
> +	const struct pmic_gio_irq *irqs;
> +	int num_irqs;
> +};

These can be private

Konrad
