Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021090;
	b=IF4+JVWtcL+Ij/5UA9o53kcAonrr4+dmnpWIXAiz35oFCtnZqrp7iMg8B0MsVqw77Dad
	 W0+75hiypLEvO6u5y+9JuVrgEk/XGMwpDAPHuxsvFta3+kMsKq4nfMBikeckKIjWwoi3B
	 7Kj0ChQAZZW7W+6+pkIibJwV9mPRP/d4pXOd5CbOrS841uLgKJbAs9kAKOTYAT8tdbMq6
	 EI16yyhDmDm6FwlK/eIMmVU41bMHqLpGOCkLvrsSRFUMBzE/Wjkm836RakffduxJ1Lua4
	 ShTGjCBa3KpV8z+iNz6We3UnokEmGYKayvRW2GnnF3CaKlbYGuRKdbELhbRy26BGQVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
	b=vRAAv0h1WsAL6GhJmkXmvpoiMP6JX3VvNflQ8s+MZn3kuNbIMBFvm36Q5hwuInowMy8q
	 jKFD1zvFYgryA4KaOuMgtWa0PaGbT2n8VKl9P8TY5dfRsnWa5XZdFCaLdG1LW35H3d95A
	 youBhJPmySq8qH9uSEAjumQrfqN/bgO9JHd/un3ZcK0gBw0kUt7sW1HEl5yysvYmwby79
	 O3O4Il/C9VYm6xvXMhzNKGYQaJGamL4f2YpDshE6dOyd2MUBzaW3N69KQBtbgp+C6NbUL
	 ukdkJmsBkDre0JHt1kE62Xn9k1avnCO0hMUE7gGL65t8R+mHuoxCf5v22XNSKMT++xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSF6hgWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgRv6Jjp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F06606A33E
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 06:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F06606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSF6hgWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgRv6Jjp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GZ5P2653940
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 06:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=; b=dSF6hgWCVm9UDTtV
	pSKB2UZ7QrimcdtLXRdKsA+XvkjYYPsaZYQT1VmqOxRBhPMVsG2WtEIYYP6n4NcO
	SGEX251jOETqFYxM7FKo/8oLOBIZOupKf5vsOvb/37xXA77xr4AJgDjfNkmqkZK7
	23h/gEgnhIfmPvxVYkukx1uHkBQhvcvJauNA8lO6C0XMy5wKFVEL7lOxH7P6TdlX
	Xz6KnZOQodXn3Jz1Cx2K4K8pNR3VoYW5A1uC5j5cckLGG0FvCbQF7POPa7n2N+wp
	10Cla451RVK/swiaoe9GFUpxLJewzZC2stmemyjA0+zxuc/ujFGlgEzgXefNxL+o
	33WknA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenakv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 06:44:48 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so56873455ad.0
        for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 22:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021088; x=1796625888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
        b=OgRv6JjpkahhLkGMqaCZEY+MoumkghzUFWU66LFLDN5VxjMs3eFS4MD/bDcBcaWZmm
         d5M+HvBBTciafnAva3UnAV3dPKNjRq8foohYcskxpfoZSiRGqFessf2xW/z7nVceDJTk
         lT6GLxRjCfHjZYuTwHfjpq7am0xFeq9LKQhWj41h1uH/RdkVrnERP+4qTXSj9X+8fbvQ
         Vrb84vqg8kVZ4S623ewb7D9lKtdRA7g98GKxbMxDWkfebY8dA77CO+59e8+SvKegwgOS
         49mWnH6tKuCOePtnLyvKA9mBGnqZ4l+kV/X6F8VmPEdN5aFKc8MMjfciFw5T0VB7rc7o
         +bzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021088; x=1796625888;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
        b=VjP2lle+lVf8WM/2r7Aw3rNawFtzeijQ0J6mvPYy6/cWtXTKxW1Lt83eRPzgP0pmcT
         hlaE1MvN6Vdc7HwWpWkT8bArAHVOsfyEDtvmO3idXm60y78SlS7sYdpgZO0MixfIQWRq
         jlr/uSYTHk24pjkrmrvfXBoabGKdzBOV2/Ypm6GusEo3qJJLFdAycX940oqzrJeRKg9M
         yLSHPrFN1lh3lDbqktw6nrfWVc+SQXaVS1iShkZztkx6kQKHXFbLMTTkTrBPNT2S/O+6
         HPMfu3WgSAicGnmlevEdderthF70T5TZAFBX4HmzMDwHTFh5MWgjyLpqppGTmNnea2cj
         66jw==
X-Forwarded-Encrypted: i=1; AL+hErE7BA6QxXKTNJRDYbJ/zKJnULy5tq9TkmdjniQq4gu3XzHXZoyaboOBEcDWElPCB2STykP0Wui8dek=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zFNft3irAgbU2eXkCJSrc40QOl415bObnsxQLqfjHeoMXiTpZ
	uVYkwIbTl5nr7OmgxpIi+42uPl/hGC/lVIkovEqiAfmmpw27x9ApqeXXiEfyxjDIZs8Msy8pDB3
	VlhUEo4SGg5x7xytEeLZD5ye7s/zkjxdJJ47wjtTgDrnSonOtOZVRmoBt7nN9b98=
X-Gm-Gg: AZFdTZd0oFV/bnGEvr3iq5dORGIOEEI3rIIAdVacWWcX7/GXsKRSQbL2y0bbs7N0dzd
	8D58neKy6/4r/uhtG0pLY4UZ3w1QkLKeu17+ciQ+Wp7vNKAQKN/uScPL6TcOEfaEglQOLnXZArj
	2+XjKD0kR/O3LAWiqhq13MdlGfsfAk6LExYVdulFiS+5VHaOV9O2iaaWEcFoxcVv8gMnmgSP8Kg
	zKirySqSxL6QTa9yJZTJ5so/z+vfRwshMtdKr4Q2ypWWX7wR44llTmB9cFJmYsR4uU2WA1c53g6
	PlfnyzLrY7F584Tie8QldiOI+BUfEG3G7ZQUjTP13INHpvc/cWaHpi5QyxhkkvfRi/awpL5umjf
	UUuz6ffuSJZRWY8FlU7mv0hqZ9dwiffY2gK3o7HL4bSU02N6gN4guuNPvqu9cXZ+pFAP+giUlxp
	YaBk1P2ji8KXq6vOuuEq7J8Pe5+G+KyiV1qjWn9CoNFExHiAqyXn2KpmjCJPc9FCVV2wXnFaSH/
	OA=
X-Received: by 2002:a17:903:2b0f:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f03ef3d695mr335549935ad.1.1796021088161;
        Sun, 29 Nov 2026 22:44:48 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f03ef3d695mr335549835ad.1.1796021087720;
        Sun, 29 Nov 2026 22:44:47 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07d6d4bddsm130954825ad.62.2026.11.29.22.44.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:44:47 -0800 (PST)
Message-ID: <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:14:42 +0530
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
Subject: Re: [PATCH] rtc: pm8xxx: Don't fail probe if the UEFI offset variable
 is missing
To: Johan Hovold <johan@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-rtc@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261126055009.758156-1-gopikrishna.garmidi@oss.qualcomm.com>
 <awfZQEs2PmbPtcHM@hovoldconsulting.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <awfZQEs2PmbPtcHM@hovoldconsulting.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: P4zWu32pAHUS8YHaCaW0tRTunj3P75Dr
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d1b61 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=Wt2uWBaybx5j3NciLOEA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfXwt0FSCDJ4uOC
 VU1fdRf6d9wrqHqhxxa9TVskjjPLOz7QjOX+ivNwXrY0zfuoynu07paiHg5xtGKNiTcSWBJoYRI
 EFTBGc9E/UsiFx0gOgSI1ZgCUgFBUH+j7yuNnnoOkX35cIB1Ff6qjP9cLNs/m2ReEFQ9PlH3Hwl
 V7dLmx3+aniMxrXaEeMO7qF9QgyNYXaBM+1AOW/QYo1LyVC1T7WPmn4Sr1Tixf1tE4JVA4aUfO7
 MAjTWIIcK9jBJGJy1Er1GmE3YQ3EWEupgzhXcGhy+FuZDbSD9DQZF/NtWj9L2wwb5acvQNJJSah
 uwT0lOjFh1E3Jhj3lIIQ2XPUPlJMDxHIlwoh+cSCORDNGeeKgZY099k8Wx8aYLAg1UePOvQMxQV
 f4A76EqpqzMvd5A/dpey/+JlWACPlKMY2erZB8Hhj6AYRcUn5gSSep7Jde9xiRtvJ474pfSy7l+
 7rHQs+V9/JkWPZLnbHg==
X-Proofpoint-GUID: P4zWu32pAHUS8YHaCaW0tRTunj3P75Dr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX+V050lknTfKv
 sYltXTtiHFo4AaNUKlKzI3Q8kkDKmmIAZfWMR1EZbtc+Ya4SOYRosJBDNGrw9SiNqWPkQcX/Xmt
 0NLQBJREU5IKwT5CtZ8FJifsavp9lc4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026



On 11/26/2026 12:31 PM, Johan Hovold wrote:
> On Wed, Nov 25, 2026 at 09:50:09PM -0800, Gopikrishna Garmidi wrote:
>> On boards that set qcom,uefi-rtc-info, the RTC offset is read from the
>> RTCInfo UEFI variable at probe time. Not every firmware creates this
>> variable. On the Microsoft Surface Laptop 8th Edition the variable store
>> is accessible but RTCInfo does not exist, so the read returns
>> EFI_NOT_FOUND and the probe fails:
>>
>>    rtc-pm8xxx c426000.spmi:pmic@0:rtc@6100: probe with driver
>>    rtc-pm8xxx failed with error -2
>>
>> As no RTC device is registered, the time can never be set and the
>> variable is never created.
> 
> No, this is working as intended and the driver should not create this
> variable.
> 
> If the firmware doesn't set this variable then this platform uses some
> other means to store the RTC time. Please add support for that so that
> the time is synchronised with UEFI setup (and any other OS).
> 
> The devicetree property in question describes how the platform works,
> it's not a configuration flag.
> 
> Also see:
> 
> 	https://lore.kernel.org/all/aoxrOaY7RIFEqVr2@hovoldconsulting.com/
> 
>> Treat a missing variable as a zero offset. It gets written the first
>> time the time is set, as for any other offset update.
>>
>> Fixes: bba38b874886 ("rtc: pm8xxx: add support for uefi offset")
> 
> This is clearly not a fix in any case.
> 
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> Johan

Understood, thanks. I'll drop this patch, and I won't set
qcom,uefi-rtc-info for this machine since the firmware doesn't create 
the RTCInfo variable.

I'll look into where the platform keeps the RTC offset (other UEFI 
variable or PMIC storage) and send support for that separately once I know.

Thanks,
Gopikrishna
