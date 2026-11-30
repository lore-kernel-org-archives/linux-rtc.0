Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024251;
	b=3f9e8C+ebsZJ2HatOzfUDfwiE4IKD8ZKqYPhVYAOfWS5unVhfA/5kHnAyjdD8kSufBGV
	 2t7ari5tJrC318CzrYoq2L88PUeJ0d8zmHOY1dzBNVXRXh8P65t+aSftRsuE3/0n/M90p
	 1yryR2UdUcGgpXy951EErl8ZhebdWWKGe997sYgJUdbIkzw0Fw3kMUe21I4PaAjxeOiiw
	 l3wEZHHdFpFkCN0fANDI4526AJoctyld594xvplpQaFp55d2EnayxSpqVcbDYOIN/oi1n
	 3+Xy6JI8xFkKEK2mbHmna5jvm5euognwe+uMJSntchwwGq5HNcYgRhYv1o2HWaw022Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
	b=gm5jCQpd7egWqjxflavRAXbdN/va6PmDl2P+8OBvLjyVQrtUvUbBw5ILdOggQ2/s57h/
	 vkfK3fFjNPmw2PSCFAPRfwWrJtjqqOah3GGWIC/mWZ0rOafjBYoVWWkiQ7Htlumwd25sS
	 mWwo6IGhzLbj70/3V7a5BBndcN/WR4oQYB4/a4LYRMybDJ+yZDIiHdOqrk1JKlZxt+Np8
	 IlyEMuNFQQDrlgQ12Icpe3Fxv/ULB1SMDYS/ky+5bInfaCuHoXScDXSp8yUSjciafgjf3
	 p05CFwlCgnX1XDjaGAgJtG4tzdwOVFBktUnVPKqRZGzLin/cbur9iaGC9Kq6srz0JvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCTFUHU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O02hiYDB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA28A606A320
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 07:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA28A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCTFUHU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O02hiYDB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GcBH2449232
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 07:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=; b=NSCTFUHUFd9x2sZf
	oDyvbBwczb3Sk3Pbk2Os+6tYYEJoU4ndD4olbcnapGnFdgPFyz6bq6ToGCBle1Z/
	dH4rGK2JQyYfKFYAS2/Uw0LAeM3JyNxNFwP9wyEMTHaQn6wH4d4ciO600bz0tZjs
	QeRD7ixDoEnXCYZNFeUNzAa/RNpoRtpoiqnCXncd+jeRQRhT2Ig0/QzjL6+Z4oxp
	2gd8Pvv5KjoHsXK/UPJPk13mPr356i69SLIEkXtJH370C682kUTcnScFdzLMMyzP
	YYhWmCM4X0w2K/G/TrIWGmeUjhWGNixGpaQFujRyTiuSdRZe8m0i2VXb0Saa9DQq
	jBkmzg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgg11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 07:37:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso75943385a.0
        for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 23:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796024249; x=1796629049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
        b=O02hiYDB6A4Z0HN2r8C81dy2bmfjuZNyAejCvG9aFvof2dNhrO0k/XKa2+d+JdTQRh
         orGG1qGc2/8Pil72Ls0AY1h2TJX23DyJB19hOw0YUhOu6jQi6vTBwMzf3vOJg7ALCUjK
         bM0FFO3FXMaeP3ldR5qLFus6GF0duFBKtkeNzjEsdhONmzqIvIhHOTM31ibYeMuqC3/C
         ifja+4/eInUvognixqw/g+o2+eNWzPmCk1Xbr4Sy0iO5waARlJssWtwQtgUqU0/VGXGo
         WMuwIlGx5pWAN6AuQ5ww8i4gmwaYjKk8Q9Ux0FyQGYBn6Sa+eFtLi9EWzpN0Co/i/vHo
         j2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024249; x=1796629049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
        b=JYCop/cUR8d72Dz4G6oufs/gdvi5eVwlxQKAoNO3y3K3h+Yzwx9RcgV+r4H4aB+p5V
         vI1ryqfsoBOqroleY/n0EVn35fZAG0AkAgaWZGv1KbVTy2Oh0UGHIHpfsXXPYUxTOyrq
         +HeFeTEu7U/UaRkEcKAIwaWNNSdDK4BtaczR9UIF1j4SKkHGO/96OLGQBHh+2lcEHMf8
         i8LGhx3tYxkK7labSlXDrtcUZ5yPBkU1474+U8YH8wVdHfjE0O2p7+fXuCFdY29IgZRE
         tj4m4pikJsGpGq8LtSMxCcHq046ivMqD53kP/M30fYtmYzXpBBJTVI7bv73mGyP+tW7A
         5P6w==
X-Forwarded-Encrypted: i=1; AL+hErHt0ld8KRxdK/58AyaaWlFpmUIf6ZH5MCm81pQwJMApGcazdfThxnboj8ZQ/NGlaWeU8NP8WPF7+m4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tAKgjU9r2xSV2COmWOqNxViH1PJIf0/id7rkU+d9Relf1VN3m
	MKHFxAX6WEdnzBjPSx+wv0o9G/DYIr2RMAMWtu/fm7BPn/06610dNM65427RLoWcyShMMbFPoR1
	ZFmS62ewnCQpkvbAUOM3uHC5qqZt8NYRAZqdNBG1Q1bkwvDlGa+L7vGzFVfjrvRo=
X-Gm-Gg: AZFdTZdLGYFKJmgQOWUKGd6fikmzFTK5DwEdhSIqTOc1Wbo1zQrMXnTv6XArQW8S8Nw
	07FIC4sco83v6TXX2bXPuZpx/8qlKQQW3oGPR6XemLKZ3P72RXdHb79TszM0b0wfVs/d1jIwyQQ
	pgGjBXxZPYkMT663HcUWRsoeYZMRHtOU5hg96FPb9UpF5iy6Ac1WAALoNGESj5WeFNr8lZvdpha
	EJVeDc5tGYYSHndSSg9VqtmA0OFrg8B12IVkQOjJ6JzlG7/VZ92AA+7PIFNjjzQqcM0Vh/lJgFt
	U8rmm9tqMylQXI3xhHwZ+WhIrZhgLonf8vkUVf8kUqcbhdAwSUwX5I6fBussg9VhL8mY1uNCJ85
	Jxetg6UUk+3szCyOPM0qwnfGivqzF/IEkdHr9T4howtYgnyr0359h0zOUTkdMmbsnawRRA0c=
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5076509685a.5.1796024249031;
        Sun, 29 Nov 2026 23:37:29 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5076508285a.5.1796024248637;
        Sun, 29 Nov 2026 23:37:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cbeb0sm14139385a12.10.2026.11.29.23.37.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:37:27 -0800 (PST)
Message-ID: <38425b42-04c7-4d2b-af07-9484ed164540@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:37:25 +0100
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
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Johan Hovold <johan@kernel.org>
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
 <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: d0zlvC52Sb0MxjkvhvgQHZHou8nq2yea
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d27b9 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=knzyTbK4vNdvsvMA0SEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfXxKnNm92xx4tU
 PFzWfcoA6jWRoWA5e19RRbZ6+wF/M4/TDeh0ZzU6mcLlPQwtI+u4KpnPyMibsBkqEAR9kDoafs2
 qp8+Og2v5iPuxSjYunLudiJHp769Clg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX3d8tXvqqU+QR
 uI4D+ylGv8J4hw4UiDNVLZAfwqf6FkwzXQU1mlLwGu92KvnrACjyIJlBnXddhOF1xTBYYaN679r
 qzwRrhe5Y19Yh4ZYICBBe0rIN+u6cnw/pep5Mv7ahWfa+91bO2XILv07eThtgOg/af1/pXy41YT
 Yt/EcucSH7ILXGCTiaKA3v3yTGlT3jtLbSmv7HVvnQIkEbsIlNMXDRXSxmP3Z9C39u03i5xr6hy
 Sni/FyOSjuckfUU8dAwXA/vVky87x1g/sQKSwrVWJmLVQ7afdk6MoJmMglrAveRdSZhyAMShaVX
 5I0qFPcH/tvhMzmm13WL1rBA6UpNmSxtItG9vp6pBvR/S0maKLGuDwlmp6dkwk5btS5HTraKwqI
 /BZWb8IlRFTdJExMPDTg706h+qcpfCQihQH7nSPlGsTQty9XZf/2AAz54GCfAftF26egcpR3/z+
 rC8irM/iPfMOYSaCrmw==
X-Proofpoint-GUID: d0zlvC52Sb0MxjkvhvgQHZHou8nq2yea
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300030

On 11/30/26 7:44 AM, Gopikrishna Garmidi wrote:
> 
> 
> On 11/26/2026 12:31 PM, Johan Hovold wrote:
>> On Wed, Nov 25, 2026 at 09:50:09PM -0800, Gopikrishna Garmidi wrote:
>>> On boards that set qcom,uefi-rtc-info, the RTC offset is read from the
>>> RTCInfo UEFI variable at probe time. Not every firmware creates this
>>> variable. On the Microsoft Surface Laptop 8th Edition the variable store
>>> is accessible but RTCInfo does not exist, so the read returns
>>> EFI_NOT_FOUND and the probe fails:
>>>
>>>    rtc-pm8xxx c426000.spmi:pmic@0:rtc@6100: probe with driver
>>>    rtc-pm8xxx failed with error -2
>>>
>>> As no RTC device is registered, the time can never be set and the
>>> variable is never created.
>>
>> No, this is working as intended and the driver should not create this
>> variable.
>>
>> If the firmware doesn't set this variable then this platform uses some
>> other means to store the RTC time. Please add support for that so that
>> the time is synchronised with UEFI setup (and any other OS).
>>
>> The devicetree property in question describes how the platform works,
>> it's not a configuration flag.
>>
>> Also see:
>>
>>     https://lore.kernel.org/all/aoxrOaY7RIFEqVr2@hovoldconsulting.com/
>>
>>> Treat a missing variable as a zero offset. It gets written the first
>>> time the time is set, as for any other offset update.
>>>
>>> Fixes: bba38b874886 ("rtc: pm8xxx: add support for uefi offset")
>>
>> This is clearly not a fix in any case.
>>
>>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>>
>> Johan
> 
> Understood, thanks. I'll drop this patch, and I won't set
> qcom,uefi-rtc-info for this machine since the firmware doesn't create the RTCInfo variable.
> 
> I'll look into where the platform keeps the RTC offset (other UEFI variable or PMIC storage) and send support for that separately once I know.


https://lore.kernel.org/linux-arm-msm/20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com/

Konrad
