Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516538;
	b=l4qz2srwQceo0NBIczzyZ9I5HsSQG+FztMipMcOkIUqECimXqztyuEPN6d2ABMD4UfPU
	 17RslWC+/n27yHlPpyHfMzeKZRc5Ent1gF6TWgphPs0+y1VixQbEyDKauH4LuTvrh4M1v
	 nPB+9jkebhQn/755obcvE7shGvQN8R3/KiPAKqmmyXxQLPN91OAHxuAcOfnG/Nhy9WcY0
	 5WDfwAkQNZthCN3RK/MjFJLGPTPuq4AFkxTtgbwJXvsSC69HAdFCYSon2JGlMKMCArVoe
	 /SG1XC5bU9CAPFDBCyjT0jhk8UfGDURPl3MgxoJ6tenkW08I6Nozy2EqpdD0R3fFJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
	b=JIcr6iprP6dCoIOTEFJKp8FIbyTHehqvVrhmQIcXF/W3DtBUcQEWNr+JjO8xX+Q127Tp
	 mvPftxCE9RyqKxgKAJdfrGO0QzJcqR6Xg4Dulm2K1srzGuYWA1Y9Lz8p353LwcpgmjFDD
	 t0opnYFH1YheLzHGZEa9zocxPAHEi6p3EKXSAwVld5/BOUZOlvcdUgI8THO5rmGH68RZ/
	 AyewPaZtuJv1/5RJA/sxt5UusTktxfcG08QXBGd7LUfkQvFD8oelAqzo4SEI/JbJhT9Le
	 f/mSs6A2NkTYiSdk/LY8JrGsPqOikoIi7BY+N5rAb6fgAwVF2lPOP0pcOPdW9jRn3Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwmVBLmj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F506606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 14:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F506606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iplBlMpu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwmVBLmj
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQRKJ109688
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 14:08:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=; b=iplBlMpueSoajLon
	Xz6Q7AIkCCfy9UIYoiJAi+sm3UI59FJ2M8LovoRPWhbDmNko7qqeO3Mu+cvThUfl
	NfDVp1wBpIX5dv4C2PsbVDlj/APu9EK/ghU0JK62jIdQXq96T88Dx74xG03+kWd5
	JqTLc53PkpFa64TpLAeXMRlum9r1UJq8IJeOVewAgJ/bv4R3X33rWreH9lHEjV2k
	tbcc1D8CFiapZhpAwWN6MFwRqeNi35Dq48XnUEgZpFn1ik1U5esh+AwkILJHOTdH
	rD6dW+1KzH2qVQxXpLNbOZn2Jbpww8dtxDyWvAt6mzhZNAm5LBqKsyBUc+201NOt
	t3/efw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0r3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 14:08:47 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so2251661cf.3
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 06:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797516526; x=1798121326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=RwmVBLmjo+N7Aa228WWJmwE1CU4ndh7Dc47Cs3ZfyfLKXkMijqJwgUHvU4vaBHZZSx
         tt0x1CAdCL4WqU9HyH7wT5/Y4ALnEyzQOyhht8O656kh1ng0JdLv9MkwQ0Ea+fth+nTb
         iNrdVHu4z8zlnnglTbfDJPgIArTiiAOKcZB+Y+wmq8ZrNZzIYFeCpoT46lLLMLfTocl+
         KVOb39GBq9SCt/ICCpedEg+b35gIAFgZIrjl3vPHdyvTS+8JxAu3BS4LxxDwrBEreIGB
         UUHccy3FH6BplZhfrKd2t4UMn70disJQl1uZXN4lJeE3v+UZUk6jZkinrdoF3jvaTUaW
         F0HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516526; x=1798121326;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQs4FLphT1rKys/F8+lYEBBSBvawE1cGDm0mRgu61fQ=;
        b=p57urRFZ+8KnutYvEmmphMEIiETBu2NlxAKKiER41x0BxjH9mxMsqlM2IzTMs6/cQa
         OCRGMtEfOeUe7mhl8+MQ8X1XzRL8wEdWgQSHvZH9smg/WjAjM1UvTHH1E6qrYrh/nkON
         xPZeE8uE0wLp90pbi6dLLLm8aAmC9GElsIDecPW1DPDb++ETeraGIRfmJ2kQIzGW4eHd
         fVsVVsc6yw0k13COa0frTwMd31VHb90ebMtX/CbNOuABNgF+ST1NNbZ1GsTqVm8Ukmwl
         Pwv1lNpHGQmpRy+tVCeEhePLByXyEeGrgAEbJiW9Eli38TIy5dmlSmYv0rTgT6bOW5Sw
         dyrw==
X-Forwarded-Encrypted: i=1; AL+hErFzA9vxSu4IAbGtfKWL+d4cuE2ecDdiHZgy78cZZDhHXBllk9/uPpkE9CktSqHP1nsvoJuK1fy3IXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0CpxYl/X3c3RvBrodR3G5Pr6S/qfRLua6G40yCkM6wfbh2yHO
	RjBXitg6nkMp+YJ/brBlWprlglKJDaV27t264pnIvUEpTLBK+4ABDo58CChgwc+0LnAh5Hoezv/
	lX5YB/nDP4gAnEHDfJN9neOZ1m+CwbnsDX7Q+ne9vokEykoEnqDXclaMyWXK00Og=
X-Gm-Gg: AZFdTZdCT82J/58A70bMvkkj6ksW0C+Ol+b4l66izHoGB9zXXI4ugs9PTXoqM74LQAc
	LM9BrQarhuE73JExEQAJFRZKy2JboT1nTab/PRR6LxZIHQdlQxXCjFOGU5w850fxkx9faMqqArx
	8h0NQLndeGCC+NQCanS0nvQoz/8Ok2rQVFVxumpBNfjpuoE4PVHf9GQkZiHj8cOwZiGIHmDinLL
	s0DoVTpqZJHqvtgheBgA2Jg+f3l7BovTos/X/BwynzXxMOuBGjsG39lwzoW4LIJC/jS6i3YyBbI
	tnGMTv8FKsHTpX/QnSfpy7hos4+XPmlolVFk9nRhyd/xAwpAFllJ7n/4Q2aimdpxLocdPcGpyBo
	pG3HxOwjRPAZTop2RvfJ593DfjJqDppMjxDZwRjrD8khy77mfGMBDCdWQHieiX1NmQx2shvn6VM
	tCwYOEDg==
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21200381cf.4.1797516526586;
        Thu, 17 Dec 2026 06:08:46 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:560:52f3:48a7 with SMTP id d75a77b69052e-56052f36353mr21199611cf.4.1797516525887;
        Thu, 17 Dec 2026 06:08:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5eacsm176351166b.71.2026.12.17.06.08.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 06:08:44 -0800 (PST)
Message-ID: <1acaee0c-48a9-4a99-918a-c988a46c4e36@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:08:42 +0100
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
Subject: Re: [PATCH v4 3/4] rtc: Add Qualcomm GIO RTC driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-3-0de36b8ff895@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: da9EWobaVrf9zKxxqMonMBStG9c_XpG4
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23ecef cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=a-3wY1TRyN_1xzP8-Y4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: da9EWobaVrf9zKxxqMonMBStG9c_XpG4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX4cOKRyfwgs1g
 C2CESQtvYsWMuOhRCVsJC01bvGblrKBfMYqG79/BwzFxh1cST0p6VYgevuVxdlMuASu5czOYYAl
 uBtI+5I8lF6K3UQtIxxhBI3KYfi9lubysBAMKTQ3zKKkvhQ4Zd2haYSP357fY2/ZClMxao4IGdq
 IslnJJQTH4fC5jtk09G9fwMlHXU+IU8WtE9NM0LPiG5CqEbL9r5VW/5fvlXor36tWfBQ+OhV5D0
 InhFp/rDwqUGrn/3pcUhRnGb8mCo7K75/FYpRCAjloRsah6yiIMRUzMEosCK+Jg/8KNxooD86n9
 8cJo19QnRiuYCP5Wjg367Zbf/pxhS59BZgioklTE5smfJ4Pxx3VoFfb+Vtbk1tLkuDgOPSbvKhi
 tJHM+UNRWEnUB5xmioAui5LM8CPJ6+yidlsthea7mGgdGHlihyuvzWvFBw9X9tl6O4fQtyu5Yxr
 Sy9RScO+UZb1xU5zjyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX5cEAn8vQMGBk
 bQjgHDny6SJNmtZUUj2y2hO6XSl6gqk9m05oZ4FgFvlTzn5Pto5X9g2/cLFB8sksjdl/X3r3CGT
 WeIYNISEcbqNTxbDhIBl89RHzPO/IEE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170056

On 12/14/26 5:13 AM, Fenglin Wu wrote:
> On the Glymur platform, the GIO (General I/O) interface communicates
> with the SoCCP battery-management firmware and provides a set of TAD
> (Time-Alarm-Device) registers for reading and writing RTC time. The
> platform also includes registers for configuring an alarm timer and
> initiating device boot-up into different power stages, such as:
> charging only or fully powered-on system, based on the applied power
> source (AC/DC). However, repurposing this alarm timer has very limited
> value for an RTC driver because it does not expose an interrupt when
> the timer expires.
> 
> Add an auxiliary RTC driver that corresponds to the auxiliary device
> created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
> by accessing to the TAD real-time register block through the regmap
> interface exposed by the GIO device.
> 
> Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
> +			      const struct auxiliary_device_id *id)
> +{
> +	struct device *dev = &adev->dev;
> +	struct rtc_qcom_gio *rtc;
> +
> +	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
> +	if (!rtc)
> +		return -ENOMEM;
> +
> +	rtc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!rtc->regmap)
> +		return -ENODEV;
> +
> +	dev_set_drvdata(dev, rtc);
> +
> +	rtc->rtc = devm_rtc_allocate_device(dev);
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> +
> +	rtc->rtc->ops = &rtc_qcom_gio_ops;
> +	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
> +	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
> +
> +	return devm_rtc_register_device(rtc->rtc);

Sashiko demands:

clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);

otherwise:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
