Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955502;
	b=1naqbZ20exvo9mfrm1NjFbNKK8/OOomh6inof+Qis9GHhu2wCkXpm+eAzdHkmSnjc6or
	 2jmquNo1Kh/wmNfwjSElBnyrwXDA2OJQ1hUwzbOzRXFky39rU1FNI8rXW3dZgjIk3E+0e
	 qEe3XKw4lsh0ZpeQ/cJ2dq/kwvTTeCPDxx3JUshRyuWv9JlxpDRXVH8lS7IwPwVH5U1Z+
	 wMOMlhCpf4QmBOErjTZELbTVMN6Bk3gAoy63xDN87UFhmNUgWoEorN9Za2N47SHdS9EJ1
	 ldpIKtBmHR2SNckkD9LiYGrMUFu6UitPirBEDzpY26qeI/pdXjiIj0Pfsw6Li1QCjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
	b=TvM0AFyfHNVc9AtskdIdRUEjgNsytXHxMJ8v1KmL9oOnNDE8/upPzmrUA1koaRySAC4D
	 pCife2z9rOLS8284Ixg7FsCBzQySGFDjYeOCOZ8JpqUpownty392t4KqWYBC3SM31G3ls
	 srpvXcRvW/77TuuLSxBWK2FCEQIey2TZDu0GKtSNfGgq/MYUFGdaJN6NojJV0hu+MXNgK
	 uuIghtDRMQL1PGqsQRsEe5lvS8sgDga4pBwU8ZaAFZ1PhGmhjxWihpPXjVmNcc1Yiq9ww
	 z4KWelutGV6H8IOkmFyqAOAKN2oa2QqmAKgLfZi2osbbeU+tpcZgL5TGNmZldiWR3Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LG101U46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJOCNwyw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FB9606A31D
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 02:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LG101U46;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJOCNwyw
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2C3951715442
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 02:18:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=; b=LG101U46HVGbc0Y7
	YolTuWs3Qpcup1G9nxKV3sXL01uQwBJ4wxOtv0GhpXoSn9rvum5UE/r9VDWLmmsV
	HkJczpNf/OvdXxPQZE9oXmXEY/mOCq6Mg4PxcR7447+HvxgrlCPHmbN4gwcsy++E
	lT1dIwpEnrNiCxvGcGl9i6bJsNkreoeVyH8Orlu3w5CPIrO91HG6Hj7hYgAxk+tX
	gSeDsDF73KgWF/atWQdcZEqtsFIVQkMJmOxnkL3oxeiLfVyQ3yjRHGl/AflzdFrU
	kbUIBI+4Duy9nyZvt5mduAUI44cO/kcrNCrm/JwccjU72m2hE1mJRDnCMdn3jItK
	VUXuow==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdb7a8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 02:18:16 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so421344a91.2
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796955495; x=1797560295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
        b=CJOCNwywE3Jn5dXQJz66s9CekKwkTcs+Jvx53nnCcbGbKCJFUQVh8Xqeth48jCBcXP
         yY0WsdOULmusBMNA2RgFpTUK7rieMTI5BzAScKuuNJYXAC6PhlXq3K8hNlE2ZJoCnMrh
         V+gIPx7MRRY4Fmy6FfuT0A7cmxSoDkZS1MUr8epOOSMTPD2GJZv28QZO8M/a38alQ5Eq
         nUee+jzvollZts8cpkbTUMsLwjHLZ3hyjISGuScw6AihJYv5KI+zdGSHcHBpNirIiHJO
         eC1tOQmoa7NHYEXQvOj+5jbavHe7aqlbPcfP24fbFqojyD+Juwi8y6W/1AX9KlAcUnrG
         ElIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955495; x=1797560295;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ci6sjgxKCZiF3P4qWIm7QqJXKp/2dQoBOvkyxuZ55A=;
        b=m0Mdhf5+mQGCX8XKlqCTY7RtZAECkq2zyFMohnB/6rgygwO45tCLyj34p/R2dNNgHp
         szul4wjcTtQa582gK3/yeH7d8KoeXGIS+zB/r+yPKvh+5ryadOVHxH/KdPL5oMC/QpWL
         ImLP4Pdz9cXhLkJvPDvI5TM002RbXKk75lMr5I/wn8R5c0SvdWXHk69AvYCY8h0GVerd
         T0R6uua4rl5J41aVsCeWXBYAx6FLiiVmBLabbzwZztcimG+Cv32a5yxVVGbbNunT1rcz
         QmDEGmDyI8YO58XhiOqnZD9SB8Id7n0oPScRP5V6ILhAJTy8EnWDvbuTODZw9+KUiNgP
         nX5A==
X-Forwarded-Encrypted: i=1; AL+hErG+cVHptkweNB4hmbITio4ayZJkjn/RJ9UhdP+mDluuAS/MtrwEpt060I9L/Ro4wtqK+KJjq1Cp/o4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSixfwSr4kTSjwijVVGfcWVR+Gklb5fAzvapvrISzmGjvDTKAn
	30YU0qh4x56phO3k0RjBxmWLtaAZCHLYDF7zaz+SbQ2caPQIhG668q0YFPE3jpDMuK4jyvt5S7e
	icO9IGiixeYj6ZfrufYIgZ9UPRQiuDJDxmP0QPycdMwo1qJTA7tStrdFcV47jEpo=
X-Gm-Gg: AZFdTZcbwZy2BDy9z8rAcfzHceB3w/40ZVAr7AGCVqmojBbZf6+9zFB81yolrJKnRuh
	Y6nWdy3N1nsRP9u8hNQReila74VovAA5ZqwvN3kPdeQRuabcSD4R6e7FfoZsqgrIhlwyw6p++Nc
	wWCa5vvQF6Vr1xfjI0AwQ5iy4uQcbmBWgL5RHciCYR+droDLlQ28aKHV1sNNlSgQIHpiTi3ogCY
	hXNN7jsAPEg9xCsex00EdOZQHvCtjkmDRrQiE7sg76tZlf+64sg0YKaRFlc67zfF4nxOrrwznUP
	hVxjRR4YIlxeiLARCauxdXrWI8FiT/KYylpgiQQvjy9muSNs1Mt/ZFaQuEiNVaJGEYucQtTmfJW
	CeJtB8ioCsw3uyqCcSSY20MqqMFItEK/jVAj+fyXYEE/e57n5TUQpERzcVV66Ut2UBDjj13iPCp
	EO
X-Received: by 2002:a17:90b:3c11:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b8ba6c039fmr837861a91.19.1796955494980;
        Thu, 10 Dec 2026 18:18:14 -0800 (PST)
X-Received: by 2002:a17:90b:3c11:b0:3ac:7556:8ee0 with SMTP id 98e67ed59e1d1-3b8ba6c039fmr837827a91.19.1796955494292;
        Thu, 10 Dec 2026 18:18:14 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm756320a91.12.2026.12.10.18.18.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:18:13 -0800 (PST)
Message-ID: <d410d285-85c1-47ab-80fc-5ef8d75b53b3@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:18:07 +0800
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
 <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
 <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: LwBVWr0q-9NwgYnDos84IdrF5K0ShSBa
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b5d68 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=XtvDSnUWYMp1Gsrrgi8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfX5qWCQYupx8GX
 CqfAxPioLiAbq0ay3EosyGxtLndZhQnsuAGwDG3d/vxshlGfgRq8QnGrJmPzLO0voM1tYV+V3kZ
 +OHmUCmVNhNzbbidwrvB2idfHCnGQwg=
X-Proofpoint-ORIG-GUID: LwBVWr0q-9NwgYnDos84IdrF5K0ShSBa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwOCBTYWx0ZWRfX6groK6FbFQAV
 3FuL8u601yiS1x5hvsk2AmFhC/JmJ7WprXbq015P6MiPV0OPUnYo2rozYLql+S8HuiJ5XPkb8ma
 0zxtVI9xtqiLTRoVcb/ol9ZB3bM9cqR+IFJxcWiD5xaTXZSJTBFW56F8Bi9O2GwO0WsdeAGRto3
 yUAO9QTv4JAErWn8j305fi80OtxJjlWc1LYVKb5OslU5epcLN+HBhAlL3hxz4vd4PV8m6E/wWSL
 LtqA2syW/tK7xQ0bPNE29JvpbkLUXb3fUzejLbSPfhbgrrxHmnCRE+LwNQcIbomz799EO89Inhp
 pCGZR/MvpAoX9030SHCIgo9Sjtd16iK95vCPlKuP/+ichOhkYtGHjOmFxZBfhdJx2ch404XxWP9
 Ao4gGH/8ByrHx+RDVd0O/DpQBlAQ+xJ9pXYmSAsTxBSoMz4c4wsYjpMquweFo4u8oqhvLfY2DaT
 U3voBukveb241rRH60Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110008



On 12/10/2026 7:20 PM, Konrad Dybcio wrote:
> On 12/10/26 11:32 AM, Fenglin Wu wrote:
>>
>>
>> On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>>>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>>>> +					u8 peripheral_id, u8 alert_id,
>>>> +					const void *payload)
>>>> +{
>>>> +	dev_dbg(gio->dev,
>>>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>>>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>>>> +
>>>> +	return false;
>>>> +}
>>> If this isn't going to be more useful, we can just move this print to
>>> the caller of >handle_alert()
>>
>> At this point, it has only added a debug print. The IRQ handlers in each
>> consumer driver are expected to handle the alerts respectively. I wasn’t
>> sure whether any alert messages would need preprocessing before dispatch
>> them in future, so I added this default handler, which returns false by
>> default, to add the debug prints and allow to dispatch the alerts
>> through the IRQ system.
> 
> Right, what I'm saying is that this seems to be transport-layer-generic
> (and while at it - are we going to support transports other than glink
> in the near future?), so we should be able to move it to
> pmic_gio_handle_alert() and remove this currently-dummy function that's
> specific to the pmic_glink flavor of GIO
> 
> Konrad
That's a good point! Thanks for the suggestion. I agree it could be
moved to the GIO common layer. Also, there is no transport other than
glink in the near future.

Thanks
Fenglin



