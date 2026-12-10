Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901634;
	b=FCDlSr2GsUOlqWYwAuS4/RZPLcDq4Y/G+z5bSIx4ApwBI0Zi1dxNrft37YGPAyBtIvq2
	 89pcyZVMSg7l9mXrZ44q+oMoeCYSafnmqe6wU6+6Gj5A5I5lN8iFwOsebzNH2fqY3l/XI
	 uUmbl9HPYLl+2o1zL13x9fll1KaN9SbA6gfjJecCXWc5d4+EsLUGTFlVmgPjDwPc9F2yR
	 UOMnhJADrx4jVhUFeJ6kqiSeAEjCzZF3Bh6MIUR74qeUtds1tnXEtbgksmcj6ZRMMDJeU
	 B8vCPJbYxfNmLRG6ktIwp+32N1C8DLD5elqiIsl3//PLXDjBNIh3/nn38ONlrONKNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901634;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
	b=mOxaAZ3rNWOUhcbKAp755Zbez4+VWkVGqtc1GEyyfge2tpIYuSUQtjm3hCnKyJCNeOXv
	 K9IbDYQmHmoy0Q5ismeFkswacE6QHlakNu0pG2/sCjOaTB2aDYgX1lTDXXKjR4VGZ2wVg
	 wM+ylZDZRrckCdUffKQaWvR+A0M1iObpnh4h/QbG+9UDbX2oOK3GoZmIO3Y4L9fjnn+K6
	 NkSq+WCXG9hElP/TYKDXdymyOHqLW/mzAUPfpA9PXls0Eb4TvvmHg1pwDrhNMUGXfYh1g
	 CXthyDB6sVBTsArVoZVWOOKzjIVOEbeQQkgxNtg03G5UdfFN3O1emkOyjM0se4JqclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE824606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE824606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIgGEFLi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAZlzvlP
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6ocOo2749104
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 11:20:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=; b=UIgGEFLibYRjr8bW
	pQHV8bgXGznC7rYiOr0+QFiWTgUyET+7Epshtpl4+mDzg5JMIookK3xXIy1Bg/D/
	+IQD2CuobP6dwUgEPhjTJlpFG6F+Z0wxAm8qZzYvyLjEyFVu+YYH5Z3o7r1qKR3u
	4WZGa4wonJwn7ZyC4Juux/Sn6IN0+VyrWhLkni1MtXkz22Q7ZrDHxEVCBy8FP9LS
	O9HEiiVG8S/OPiTLLk7yX4YVy5kY/BB7n5b4fMBZekjCkJEjfaKY1XmILoubETF0
	fNSmrfVP+E3Oc2a73AE2GO7E2UcG3nw9jHFeeM4veZf0jM65fBDm5581aemkHEe7
	m9tpxA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbx12-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 11:20:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so3987551cf.0
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901632; x=1797506432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=VAZlzvlPdsR+GZNES+zwMowjnFHjumZWU7EWvgg2s8Ul1wJa8huhyKW0Btp8decMng
         YtR5cKpkRRVVeK5qBovmOorDTHegjMhRCOB93eha1b4MXdUUWxmPT0cxlBTb9cZTjcz2
         MN2tx1WGH0vNapLendp7QGgKiA94yxitfjUNnIjL4OVDP5/hf5LNy/DWOUkJdNWGx8GV
         fWXjjeD9ZeTyA1qw08fpvy6g7Cg8RFkIYIkMvtU+w3fesxNNRpr8Dq+/TQlJs6EvM+bX
         RkhCD1BZ7l4dRTXuOSwifg2yXlgzoPrz8qX/rDEIL8L600tVuHThB7gcOfDjsoUbRCZ8
         QsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901632; x=1797506432;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5x3E9dyggciz8MYbHkn2Bifh37POEYFR7gZ0rmskW0=;
        b=KLmPuZY1RnoETJW4kS3xTH7YvzAaPCXyQsk4hWzEQ2npyyBzSAo9fgWbQCuXkNWh4R
         aJfHiznX5X2FpGxtctUlbU2eCVu4Yc5OFZJRzbQXhHdfG1VkdPX0usjT+LAaSZudh4Yp
         LAzTQjE3W4qrPgHkbm5ArsixdpdHHyXV9OaOa1D9tlVHRkBJqfaNXzrcGy885a5tkgxo
         Z4ejpC919J1NlNtWMNK+Wq/C9WSxsNZXF5A98w8S9reqKQmfs31MHT5njJ1rG7yd6uoq
         buEJBAfAkR6zD2h8A7NbAPh7v/mL8KlcUGBq3NAhZotyWNwEVDFNM1WcsNvm8XU5FfnE
         7C2w==
X-Forwarded-Encrypted: i=1; AL+hErGV5lp7NcehCEA9EgMRMwA3GxFM/18hp8E6kyr9IVkASGLPLZl2/qmeuJeGzNa8PE/nHEQebazhpQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HP/PYZ+x8AttdlUuU7T8ZSJVcYkd8yv0nf3HNozvD5qNa3tAS
	Ny4LNoGSrEkQ4UsBKSk7jkxLKZKzQJqC4l/Yo3wV8ZlM6AxSJIqd3z8HTTy+MTnKcI6K1SzvEOe
	BwnspCShwedSNVybRDGAu+UYkHbrv2K/zYsUb7ceRsIs2NGcB/5LktnhRoQXtRkY=
X-Gm-Gg: AZFdTZfaw+3399D3RIU2U+Tk00pRvKWdywJi0DpcTEYQWUn8QwRj3ZKIxdSYjpj643y
	T8QN7ooWHVkfyTLUNvco6jkc2Yv/je+4/Sv7eGYtdyxFwbuKrYDko+Nb+VDefFceB8er158+V11
	BoSkJ6vcghLwRHJCFzQKHcH94MJy9p7hhHVK4ED8IjA2WUIxk5ue6LG99bYY+1MMSCW+teVNSXM
	mXZAiLPXRtdVqodS0Kjacq4Bp6tVVphybdsMAIZB1WnZrFwcRTxyFH50FvR49Uq5ewpFXud+ah/
	K5kYw4QIcZNu3GzSKdl/4Lw0L9iwBMQYKBx8IrjD88sjvvJd5SgzQiKrtHnKAgeNkRrrOmxfGQe
	oaUh5ui+u7Bt4cJmxy18nnFvyZ1UoeUA0Qbxs1JaJZFegMwrUe+zvb+U+e+MMmpLEkrh1ewU=
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59819001cf.4.1796901631822;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
X-Received: by 2002:a05:622a:e4dc:20b0:54b:5752:cd94 with SMTP id d75a77b69052e-55e850776c3mr59818671cf.4.1796901631356;
        Thu, 10 Dec 2026 03:20:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55979839d2sm182391366b.4.2026.12.10.03.20.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:20:30 -0800 (PST)
Message-ID: <30d5a682-ee80-464e-9047-1056425088c8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:20:27 +0100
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
 <7355bb85-1219-4f0a-89d4-a656e0046ad1@oss.qualcomm.com>
 <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d0e8fa85-69df-42e9-8db4-42d50c6cda85@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX5ncNhgcq957l
 eI6LrJzZAvW52HYNyGRmyIQVHoBwhsR8su2KkKcV30JjOqGvDBdajqo5n0iVoh8JQRYf+5rEGlD
 WXe+WbQikiQcr54WQDINxxkaknP8OQo=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a8b00 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=dbF9DJgcRSu8YSJjJAsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: _TMsQpvcH3LdwyaYjyLGV8EfEv5KQ86P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX6XtKrryjyQ0J
 RzCqU7/k666njF+aWtwtECn+EH1w848pHFe6w0FJz28vQ/pZWfHzmU56rc3lrGUflbRFsW++kWw
 PsJqBfK6jelnQMijBXqfA0oZ8Bf0S00+cNBXS0b0AyPrF/jnXNiVNDY2ep3rVT73xNWuxegUGnc
 2KDIdyYhDYnZQZpFlnhMJz12FjaLF/QmhXrVMykYD9Dah2/Y6kr2O7G4sR7O7EBxGOpj96uDCyB
 CvGbxjD33Plql+IN78RSPwm5tXkGy5509Fxh7/Pa5vweijPyL4Logi7Qk92vjcvyQAQRbTe808d
 +R20Q+qPuS73DmX5FUoDzh3TcMz6LM6XjwZebWzZKFMv1YNpn46aRdkC3msi+uklVEcmSxP9C0Y
 M+U7GrSQMPwh69j155e1kZBl/Fa1OgVXpKDkoWSz+imLq/5boEVVRkAisZ3jKuP8C2SK0ZVNlFL
 58cQgfTWWU+8ztzQBOA==
X-Proofpoint-ORIG-GUID: _TMsQpvcH3LdwyaYjyLGV8EfEv5KQ86P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044

On 12/10/26 11:32 AM, Fenglin Wu wrote:
> 
> 
> On 12/3/2026 9:01 PM, Konrad Dybcio wrote:
>>> +static bool pmic_glink_gio_handle_alert(struct pmic_gio_device *gio,
>>> +					u8 peripheral_id, u8 alert_id,
>>> +					const void *payload)
>>> +{
>>> +	dev_dbg(gio->dev,
>>> +		"GIO alert: peripheral_id=0x%02x alert_id=0x%02x payload=%*ph\n",
>>> +		peripheral_id, alert_id, PMIC_GIO_ALERT_PAYLOAD_SIZE, payload);
>>> +
>>> +	return false;
>>> +}
>> If this isn't going to be more useful, we can just move this print to
>> the caller of >handle_alert()
> 
> At this point, it has only added a debug print. The IRQ handlers in each
> consumer driver are expected to handle the alerts respectively. I wasn’t
> sure whether any alert messages would need preprocessing before dispatch
> them in future, so I added this default handler, which returns false by
> default, to add the debug prints and allow to dispatch the alerts
> through the IRQ system.

Right, what I'm saying is that this seems to be transport-layer-generic
(and while at it - are we going to support transports other than glink
in the near future?), so we should be able to move it to
pmic_gio_handle_alert() and remove this currently-dummy function that's
specific to the pmic_glink flavor of GIO

Konrad
