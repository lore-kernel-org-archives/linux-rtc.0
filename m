Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302887;
	b=bb8nKcBgju72fuElApQCb9d/YDkF+XSTj3q/Aym36HyDpjF/3dWu4fxeqljvfCODj3UK
	 EfnH9UAJnJbFec7Gx/F3V2NHXMrJqWl7H0cfVupwKW9hlHpklA+vL6YLNqttKocxyHYaG
	 1R2Xu38ZkjLko+nlYr62JXC4bw2E9U+5FKv5pgY5GUr6J0bZhYsMJP1W9RlwlQuhF6u3w
	 kLBeWntMuAlzS/5WQd+5/ryx21tJ/ERn8gxfHewrE0YrpJIq6BO7/R6VbbkggtkeREADf
	 uhc+l72hvYVKzklicUPic96HPBbyNjmdjAghW0xJKL8oj/jJS9kB8VWJKnrk7Ei3d7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
	b=cmKASIk5BFfZXZkeEQqCe4+F38bR9p9CEmlRbE9XxWZYQisj+JTJjKnH1QhdpMKhdJnt
	 9I1gnZhPr/QxfppxDBemH0GGCj4ngjieNlmvIwoYICQX8dB0UhPe4IH0VsmLfcsjaLpj9
	 v8mlOOUxnwmBW9O5qOLzPOOb2bxeLMCKRdpx9NN161wFIwMUrEpnNCMtCLZ/SdmnG6d/+
	 KJhSiv9g4u1L2qkfOFRl42F24wKS9iqF2yyXiey34NG0mmDf0ktNrNVIpeIOFzJ2DKM6J
	 PPPHuUYKB1rUA3d4AcQqlr4RfKFwc+s3lB2vAJEDcgcD9vzXQP+XvNSrls6It/l6uDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8XiPpeQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB70F606A322
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 13:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB70F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioUmG1P4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G8XiPpeQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSRq2692241
	for <linux-rtc@vger.kernel.org>; Thu, 3 Dec 2026 13:01:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=; b=ioUmG1P4NyUNr+yV
	ZeCRsQz3EHNazk7DwB8eQMTO9a04Okzu8p7RsrzV6OjJ2v7H9yhfufOHVWCbFPFi
	Yv+XNp4KX0yD4H15EQDlQl8rjjhLM5awam0WU2hpk0+kOgtzKIiZeb4/d7H3a+M/
	Cyul60/9EL4eW9q1h7BTNzT9KKvOc/DkOvzfo3uLarQxG0zveCDSLmx/EjHYViUT
	0wXdRNT9JH3+DvLr09JkUo+O3t4svMHUNYgPtnUZncAx/e48eDyGpdnHe9XPZMDT
	H5fK6maS+i1mYDjbGWEHn7z4Pcxi6R9kN/HODYVO3uRpLQTtwbEX0xLjepISEPW7
	KmcLGQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9vny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 13:01:26 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-77f133855b9so557967137.1
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 05:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302885; x=1796907685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=G8XiPpeQKEBqUa+Sqd9jqpQy+HnnOC4f+ovo/G1p3vHI3p6dIU7mQPlzbURWik/aWI
         pIyvV22SySAFpi3aMgqTJS8tVSE8nqhu8R9AQbaJCKvdErE+sacT/E+sbz7Tr75Gq0XL
         m9sx1/S0oViQTVxKo5JTpUVGu0fSyjxkJFQ2ltENTPFAKKBduA1svxTxEUM4312TMAsM
         tn21pm8RS6FPuGiCQioObrX6lV5JhPkY7+gtlRBEM9NCOHnspjiG2APZnjd28Zee1bFT
         GwVVAW+8ICsW1J5RpZEmZkluPTDVIoC0V48fbvKFgeahJjS/v3PfeHu84YysPnc93UIk
         kxfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302885; x=1796907685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=809YrP9E1JfdhMgNDMEfaD5+hugR70mWnY7e9opC9h8=;
        b=RPUKD3xMLFYNZstuGkRfVU2CGAGQZpn9/5s92PokUMtsWsMeoi9ByTpYKJHazgsaai
         87Q6TF9+Zz65TWW8UOGpsui+ZIzSVL8ULbJUd35ev0rAl6dLwknRRIn0hdB2ZLEN/lZU
         +cp0T/uHeZEttbr/aK3XR4FQEfS64I61F/ZqL9dXJ021cOROFm8qdkeHcQWRH8D8mpF5
         Bl2AfDgQbk8vB0gjdApA1uqnDdNBfnlFLTismf3FVDukte78HDPPOMmpagNcgC/U0OTw
         Yx/x7Uf4krEJXc0hSeRGFcGmKaWhpqsOLCsJqem7wLjwDNFKs0hLZBj/Yaummu/NRjlM
         DsTQ==
X-Forwarded-Encrypted: i=1; AL+hErGihXKraK5/PclS0iqBSjV8rrd1IjSj6KvEbN/Vlp8TN+tbq59zFXi8/g6aO0xTwIvVH9G27i9XX9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0eE9Q8bLujMsvxFSSS9znejb59lw2QWkWb8dpSuhnoym5lETZ
	P7AkkMH3hH1SBhFXz79Vb/f+peb4khy2BNn93YKdTQLDN2rj/GWC/V7coialCXDA6ATqGtxrwPc
	Mq3FAG0AeJHSUxjDr9w4htg/o02cQCpmfgW1aYe6HCR6BJ6b2OeDT5noOiG0shfo=
X-Gm-Gg: AZFdTZcQXy+O+9H4j4Uiy4Y4xTfcVRqNVBQPBTMOfOK7zWx8uc6xkKyV6RHLQ6nDt8v
	oXvSj1GzjkFsbcSkPS7iUNhP2IoM5HHLE9EJAHAH/zfrJEkkZWrgqgNia8to65EjRhrNoHl5KIp
	RbLbVhosYwvFRlqh1pXoccbx74LNWvxBCBONwqg0jIALbZZVewqn2UYyJhjg1SJCVsjVfuNAs8F
	7LQVrdIPkSkzq4C6oP5wKunQ2bIhVAbZm9MxTP2m74zLTHV5WUn5BEDlJs+CoijYWnQg9rL5SkK
	XeTr3Uk+HRUwh8e4oTdbLXsWvwYQ3omHMa53NfAOCuWDsPAeRVlPukcDWKtt/m+w2uUPk3Aqm03
	oFQmH/LaXk0Fa/r7GHeLNUBOPhSc2YSFhVoklMIn+/rnXRDr92oBlC30o+Gj5En7ICf+vPA==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1173084e0c.4.1796302876386;
        Thu, 03 Dec 2026 05:01:16 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1172884e0c.4.1796302874964;
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c52518a3c2bsm23809766b.1.2026.12.03.05.01.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:01:14 -0800 (PST)
Message-ID: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:01:11 +0100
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
Subject: Re: [PATCH v3 2/3] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-2-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: irXVpRyMwm7cvNLajJgguOk1FEjpL5XP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXz27OekV1aqio
 rbwlDQz5Sa5RuysutDciepQj8Q7BO1kPum1tKzaDOsOlJ/obGUq8zTex/VnyGNBp2FslspmvSXo
 wVOLzAFGBTBFOR9GJPcFfvRyjRE4fXoSWRWi7XmbjGlXZJWGmrCT/AYipEJA3VDo/203rI97Z5k
 xsP1rZ/KHPwM+MAORZgCp5c31+p1+aQihCv/LMf5mX3NG8Z1W+m2BtYzgbOzu2Po8oRGxq8KJjY
 c9DfuTklUH2t0Lejv3/Y17hZC8csyutBmrfcadWtFXUqBtNup8xVLr4YO4VWub+lN5u+7rX2zNA
 zWiBLk0Hh/O0BaZxJSA1rpfxAFbwHgLb/9SF+MMLxdpajjYo8CZhe43wKGphPjM9A2TwaCQlqGI
 m+8kgk3NVRS0dJJwA0BMyv5croxMp6pVfnyUy1K5us9mw1vfWSBr4dfM61kQD1krXk4aYk8k7+1
 lvY1zWE7Z7D50Xh4+5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXycSwghfKxAli
 GGad2nTZhRbbvF3uB1rgS7DH/o1EaUW2bIDLzrhiYXgl6TXJESgVl+pWDS0P0fLY7BDyQiklp+e
 ENqIkQ27v8HdjnYtd9qfasJ9hF/GJTU=
X-Proofpoint-GUID: irXVpRyMwm7cvNLajJgguOk1FEjpL5XP
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116826 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1n0vUEUMjG7EWCIgnYoA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Add a PMIC GLINK transport instance for GIO (General I/O) which is a
> new communication model used by the SoCCP battery-management firmware
> on some of the Qualcomm platforms (e.g. Glymur): it turns the
> GIO_OPCODE_BLOCK_READ/_WRITE requests and the GIO_OPCODE_ALERT_IND
> notification exchanged over the pmic-glink rpmsg channel into a regmap
> and per-alert IRQ delivery. It registers as a "pmic_glink.gio"
> auxiliary driver and bound to a new "gio" auxiliary device that's created
> on GIO-capable platforms.
> 
> Also, update the client_mask to additionally request the GIO client on
> Glymur, which is the 1st platform to support GIO. Even through the legacy
> clients (battmgr, ucsi, altmode) can also be supported using the new GIO
> interface, their per-client bits are still kept with the functionalities
> continue to be provided by the existing pmic_glink.* auxiliary devices
> using the pmic_glink interfaces, to minimize the risks associated with
> transitioning all of them to use the new GIO interface.
> 
> Co-developed-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
[...]


> +static int pmic_glink_gio_write_sync(struct pmic_glink_gio *pgio, u32 addr,
> +				     const u8 *data, size_t length)
> +{
> +	struct gio_write_req *req = &pgio->write_req;
> +	int ret;
> +
> +	if (!data || !length)
> +		return -EFAULT;

EINVAL

[...]
> +static int pmic_glink_gio_read(struct pmic_gio_device *gio, unsigned int reg,
> +			       void *val, size_t val_size)
> +{
> +	struct pmic_glink_gio *pgio = gio->drvdata;
> +	struct gio_read_req req = {};
> +	int ret;
> +
> +	if (!val || !val_size)
> +		return -EFAULT;

EINVAL


[...]

> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
> +					u8 peripheral_id, u8 alert_id,
> +					const void *payload)
> +{
> +	dev_dbg(gio->dev,
> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
> +
> +	return false;
> +}

If this isn't going to be more useful, we can just move this print to
the caller of >handle_alert()

Konrad
