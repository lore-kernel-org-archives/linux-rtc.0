Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898730;
	b=iR3o2PbIVqW2O64AlTE6YFWDLm8uhAa/bcTpc6xrshJFc/TdyWm6u0vsCU8SiZ5LGOKv
	 6/dbYd6O7ZWQ5CnG5ld9NwpVDBItmpw34ajKnD/krqH7t6CcFhGQAanHcA4SFup7D/K0Y
	 LJ7ZL2A5yy4ndmCXd7Wg43eLRtYFPnC43vzTO7gUBePeLM8jOyC34uEqwLIhBHe3lI0rp
	 NoG0FlMFlls7mc+kPSN+aDJnngMOcLX3ap21MYNRCmLYs3LN7Fx1dDbYASN10uD+3Uogb
	 tTnlQmfh6/0r0bg9SJoeVHcVbvn2AJWdz3Az4KTQ32izPF5vYlx8z3/IoMqmkx9lmKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898730;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
	b=vC47NQMic3p2wjXnoWQzC6DUuU82UxpTZM9ERB6ubTW4anEKXBMsrK9KSH7/ipoijn1q
	 2Nf6OI+ld3XMyPRZQssKLZ8SZ6TUe79SOaxREwbwUuviWMm7witzMe+XFWNL+tTQg40/a
	 0AcSPcuiVeB4U4KBBe2gRZuXJSefDngUY8S6l1U6PxBavDPz67MojbR4Dm3m9GQsfsb1H
	 I17HCGOp+F1uwu3+aoX4qItWwehEJeFKoogwlIpTN/+n+xWW170QBjcGmmQMMjTPYT0r9
	 gwL97OOB7C25If/jMfJAl1ByH8PztASVMp0+Ek70Zz+uFY86iQn/C++V3prMXjEAlyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Suwkm80S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6137606A330
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6137606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsVZ3E0D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Suwkm80S
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8weFw008457
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 10:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=; b=FsVZ3E0DLjilbb2M
	4dvTXADUVA/V5ZALucIoNSVb9R3SCutm7oqN20IfP1tnEJK3zQ2iIlyKV4fVG9sE
	xqWeFrCMkzgG2amEX0GKYuhB0JunhNUv/IdgcdAlWjH3LYiV/8XsWv3VCLivmbCu
	31sIRQmZRh7v8XwREOuf3rpXASaFU6+6nBxUxXHhVSovwITs0bkmbEuqLPcm09e4
	sNZNq9IgJVb07KUE/CFrHw3PSHSwvuYtXm2me1yGScoDIK0ixYrYIklRX+G83RZ/
	KIiByhGNe0QaayLkr7xueFQxlNyrEEx0P+YIcNTsZ7zkPaCVa1W/3HT3UiY1kQIk
	7JM6qQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg034wa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 10:32:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f17334f36fso20018875ad.3
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 02:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898728; x=1797503528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=Suwkm80SHUVGvmaXPYIZAV+iuflHqWenYMsG6e4mEcHoUbLs9bubwos2fGwkuLsout
         nvlA2oChKxDsgb/USijeHQJ4KIobG5pQSfQywETUnodZM3KcCwU36VE9b/ArJpNgcfXg
         vRM5aYUcJmoyWdne6zBFu1t8nZyrVzLg/rmwvHQhqbNUHRo5JGAYHn4hIIwT7vriVmiq
         /zSt4etVECIQDfE1lRcSfpsLhjXq542xosleP3g260mtezTWncxoe12saDGIZFQUNrCP
         e2C25EQvpdl5J2ozVsHzPfTr6pGuS6b+wwuLc2AhvuFb0Kq+oQENX7N8bsOPz8FZGHSi
         fc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898728; x=1797503528;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TfXd9L3I8rMRzg2BCJL3y1EDsTYFDbV6+F3AchP1YUg=;
        b=bprpu1WGZzImhbDNaUIKedt3FcMWjAoRDBhO9m/BIvmTSml2O6AWGloFEStzf9VqIE
         2pmzu8ytuPMxs7fDnjjGiPlXPDN4izjzjNmNYHG41zNMdlO19GaI0b/Jya7HSM31Y27q
         4P7VErR9yJb2LffDSG2421O2wpNZo5B8P9Qo0Hk6OF+O9FRKGaEga77jnlgLlpL1dvMy
         4qGYhr8zAjESVmSlUTf7c3wgfWFEo6E6zgvox8VDY9fD5MHpCz8hnkDhrP6faKjOzVTV
         xLewZqqiYFCdfAi6V3U/Aki3T8hFs77UUcubsF/KdtmO3tUzF20yGsu8y48V92K9WLe9
         rBWw==
X-Forwarded-Encrypted: i=1; AL+hErGaDLwrUHcphGI+56UtEpCJPwD3R9Wio2/QEq52gLn/b+W07zuB86Sgu3FV9kWpp0fmgffyNKUesck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8nxU+F52o7vXrBBwAHgXLpEEqeUdNo3WlWSRWe1dEPReCh9q
	MwNXLAHfegpRQe5EG7EcwfGNk2+5Y7fp9IrLEqiqZiJdFY7k3r5ACEd3qnYOXx6mSuKTG+fWm9l
	zekqEYz9vfgnyCNUTgzbPFuQRMo7M5C/rLIMO4vKuYPUgKtNiumiWyHzl06R85EE=
X-Gm-Gg: AZFdTZeDKJlyyWiim57AdFII5DRW7WXbHJzGHqSPcSyxmW2A5wY3y70YJgNZbS8ZY0V
	1+orkxdIVOD1vAlMUZaYem7kJuyyP5Lm3OTcVbc3YdkIoiTjJCVYIep4Y4D87oGoaxZ8PuDLbaB
	1jd96Dqr8IpA03+mjOIRR1SmiCVJRFxZ1wCGfWyT92JrNnQ+bJqPWj+dnylFeI7Mhe+GrZvpT2f
	lkiBgPDt/9n5m0oLZ2OIYQkjC9tVKzt1CDD+3PS+9hLiO1N9kV6wfqrA1MGbFqfhz+DwlhwqLL3
	qQX6NTbs1eMsPsrOWaWlhSXe+tj4bhRG2fyipMPmJRzjT9NI03GY32LQmC5HWDHYDRyPE1W0j5n
	yELETKHyL2z+lUxvPTeMKyT1yd285aaez46RfCp5Mf3oiiOjJKNyNs5jQqlLwi5Oen7jLqa1ZhS
	Zd
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941585ad.31.1796898727549;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
X-Received: by 2002:a17:902:d546:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f42c536593mr56941335ad.31.1796898727053;
        Thu, 10 Dec 2026 02:32:07 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm36925525ad.53.2026.12.10.02.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:32:06 -0800 (PST)
Message-ID: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:32:00 +0800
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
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
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zjHe4kyITpAY8qjm2qOaIx1XEL5KCOv5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX+G7fHZfJo7v2
 ZFbKJdniYSDnK38GGLGJX43N1FDdcF7IO/IbwzZ7h23lIPd11edo4Hb5xvCxgD+5oHvvR2VdmVg
 69Y2XMsRgFA3TA0korzGo/9hbqTvBmD/dgm+5ZWr1ETrdHYsshrm4YfMgtzN793Q7An6RV/VCk4
 3pC5iedhfarNbXXCdzn63naudtTHAJcxb1xvqBZ9zttZOSeaScHXn2LfInsEExQoVxtt9yq3XRR
 mkZQJonBmP8TLj0xCINYJ+lh7au3KV+HEIrORJ++lJCBa8eV2Pfyx+nggAhKQ4Fv9SA+ZA8bjxE
 HjVuCgX3HZ9vXneT8CSCBnte2ef0KZc2/Bwr890fZlnqzMIXyGze1kK5xT06yDIO5ZjCaq2EXV6
 sVPehp/a6Eilp9fSqIJ7FjBR5gSnVcUXGDiAk5NelwEy/l2WlWv2SV6gkXvEO5JrbLPKNA8c5iy
 Ldd1h5r8rZR1RE/cyBg==
X-Proofpoint-ORIG-GUID: zjHe4kyITpAY8qjm2qOaIx1XEL5KCOv5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX79+jhAeCjVIE
 sTOZv+60xYKBz/fhzQhHG7PMh9NbnjeycU90sQK+Ipg4B5RvC6MMtm1cFqYI3Fwhfb9hQwGk9/t
 6tmzR+JQfOcXPkXemXSaM2XKntsbAfs=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a7fa8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=-QaCX00PdDTNXrwGeXoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100041



On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>> +					u8 peripheral_id, u8 alert_id,
>> +					const void *payload)
>> +{
>> +	dev_dbg(gio->dev,
>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>> +
>> +	return false;
>> +}
> If this isn't going to be more useful, we can just move this print to
> the caller of >handle_alert()

At this point, it has only added a debug print. The IRQ handlers in each
consumer driver are expected to handle the alerts respectively. I wasn’t
sure whether any alert messages would need preprocessing before dispatch
them in future, so I added this default handler, which returns false by
default, to add the debug prints and allow to dispatch the alerts
through the IRQ system.

I expect I can keep it if there are no strong concerns.

Thanks
Fenglin
