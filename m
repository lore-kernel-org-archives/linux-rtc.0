Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302799;
	b=xwDssFITrFIBjx1v6Krl60jxAsjhSPkyfgzsvD0VIdNNUq9JpYSeRy9FR4EARn/GTD67
	 tKNdIeYdAzZ4o6noi1p0hNj++nAJVZUNfFP33E8lIE+Hvxgkx/F+3O2CEm1g1QhFOWrdq
	 pvhWffJRXjfaKD4vQGVsXH4Pv6Xf4/uPALJh0tzYlbwQ9Wtbrqs8Xd3fmJ+S+yWL9sFi0
	 7np6Ih/2OIGPkX/qhegg4k/EGipUsTVtpx+kfx7yxe0UQnNXyMyzw7qcHbsGs/guYGm5R
	 b70XawGmKX8FjwjN+s/CCP0bcPYmrLhBFlFYOuAfc+Utmj1Q3yLeoHHcl0cMpDODRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
	b=0WgpzEeVeohc5OYdqT1KEMnBR0PvqYvcAr6dFfdImZdpNbqDcN+G4OSTKNx0Qj5ewOVh
	 UqlCRElR8hRYne7gC++XnyBtVebv7yE3YjzC4CyDGqgpmnYOrtHb6Na2AlEXj17VegqEk
	 v1koTWalrsKnL2w1xnswMiZtmzY3rqimq78ENmI5LGH/obf/0J4cMBypZSlI6OBcJlBK7
	 NOaS4UNwoF5yuoIKO3m/Tp2t6htQ0XbdRB+33/wKhXOKOJUYNj9jvlV8zBZlzcyjgiFEd
	 KjuQ9Pz9dQfXyg6gdTsMPIuId1dKXv4PXryu2xIXJQOwzs5vN+HvVqdsWDR9I07ZCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkPrUoU4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+5XQo+C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3455F606A330
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 12:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3455F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZkPrUoU4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+5XQo+C
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGd1h3324077
	for <linux-rtc@vger.kernel.org>; Thu, 3 Dec 2026 12:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=; b=ZkPrUoU4XSlVOjK0
	MqzpP2Z4MFycaXnzabSQYdi+b+XqUmBIp5p76XKomEvq4y2KWFKJIop5NTAEnJQN
	nBupbsdiY8niL74wEr4D9VLQLhW6PN+SQwh1bN1dFqWP1u6S5SJnXqaaEE1VO1eL
	hVvq+nO4qJDMIEUOhM1TIOQRyTBBsx3lH7ccatI2kzIEw31b/KYBl/Cy1Y2Kh1tH
	PY96DrPNehERl3ITt5xFlVIUVn+EjO4q0oTvtfrTGYuV8yMcAdrtAx10fdgRmVgF
	xk7HVFOkl/y7YnPx6Lzsr4c/kFY639viaeTlpCm6aarHPOFT+gKHGtlTiuMuqcwN
	Z2I1Yw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79xq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 12:59:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso37632011cf.2
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 04:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302797; x=1796907597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
        b=A+5XQo+C9anTl0EFhwv/YT6XY6NxIKa6JxV7ArLvZGjKKLpXt7Lk2dIkwZ4d+PtcbP
         tR2UvvVo3hKdRoSSB7AKIWc1J3l9xu8m5DmdpIJZImYyen2mYGVXfwGM0mM0OMMJU+sL
         j7kBMC+WKWHcZvlNXv5OpWOxVDJaXLYZ857MexJefwmUOmMtemqlZj9Pc2znMkuROfia
         z+5wvEqG2+JbyXVDh/ix3Mamc57Hawio3eG/lE8sqFENdfphhzuaDjt5Lokn8vP5ya13
         N2wC1RiYmF+jJJQx7xO8DymTB8hUedIxGG8fWZbKan5RzYS1N7Fa3emgu9OnqkZL73+2
         K4wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302797; x=1796907597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jlf4/MpU89BU6CGBJyStYztp4hzY/ngSvqcimvVhyC0=;
        b=ULnrNwB6TCZUjQXKK4mep1XVI9Kmo9zCyL77KOvOVOnCiIpp957ZJAhgeS5MMYx3Lm
         3hBqmFedvjQepTwNmVF7Z5yttZKX2V62MNxUmlXLSnY3trmykaHJs7h6cLEXSinNWSL/
         vXgcTkHloRouNlvdN7QFGt4MwyWsrU9mHOmBNjDh/gJL1A7UkG2iGvFLgwWi2PXCMWZJ
         b+El3U3QiSatdsE/26d+oC1nt4AfSnIaZGS7vnzWg3nmdNzAd0xF9KuK8Ksjt8gK34qO
         ucFf98lfjavXAm5Xr/e71yvOkZ7z0YmtfG1MV1XKIxW5PM9WxhQPg+Iuuqs2EjEfsOup
         zbHw==
X-Forwarded-Encrypted: i=1; AL+hErEttZmRBQ9gyJ4tZ9fFJdqmxAH9k9kxvnDTSEKINs3fS9WQpUTZ2unvhPo3mfTLa3aZiNAKye211Ug=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MeQ5vZY3kfgSlzMFm1zyrcYpIhJDW5o/bEPkK3eqJtTBsE85e
	NM+bVm6ljQEGrL5t6GGcSGbH9AGLsRoeiJdpSVwPRGbbhCyy3gE44kx9UP5XE2LZv14D4ZR95Vd
	z9CuwroXnOEUseaTZs+XF+sr9lZTpXm2/vw9prqLP+j+kiWnVZoyDKaSpo6p4LZs=
X-Gm-Gg: AZFdTZeF6nZWpJn5w74cvPWLxhfV3LGRz6DkWLvBDCvIz1jz/gGzS9uxXI24LhKyMO1
	Ih+A5wXpmj0lVPr0auAKUXqRkC4HFegktHtWgQouHebaCvmsPR5KqQTOk9Ip44cy5uLo9LHF5c9
	izx5x/kNpUzTmxQJrz22IgAud6xybhT2MUcufNC6wJM5ZdMBkniaiItNvitrHZFan9FwV/lmyP3
	Ju5bSk00gIFPpcRJJHExWcolg+IwTtkOy9/KDzoCu2PYBqtDlaFQp/8z94IbHnhQkr2J4j/rwKz
	DJsZybkANOK+yLCB0KrVsv0R+Y2S/AnDNdiE00v/KagHjM8gD/d7iiBNb+dwgbJ3jJ3wv8dp3/j
	hDOzRQuil7LrEeqYCuPEy5+y89aQIiMoNQ7maVtiFfvL8XBETaKdIiQ8Rb/FxhcbjpnLgTQ==
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr21303451cf.1.1796302797456;
        Thu, 03 Dec 2026 04:59:57 -0800 (PST)
X-Received: by 2002:a05:622a:6f1c:10b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e2a7af03emr21303141cf.1.1796302796977;
        Thu, 03 Dec 2026 04:59:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm539285766b.52.2026.12.03.04.59.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:59:55 -0800 (PST)
Message-ID: <2d9225dc-161e-4efd-b8f8-0ce33c5c0137@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:59:53 +0100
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXxjNB3m/j8L+S
 U3SiodOXH/LvM+5f/V8FlxldWQZKrdD1iJZBhSsYN2CKx6li9xPocOOgTElr+eexaPCP9WWdG4C
 uIxTBClKYOWXO7OULV1nydryX9J02rWUPmfCFsToPgAWs622R/BNcExJlaoDlzRExwC6jKxXluL
 bk8HIj7hcdMCuX3tdAvRJgMWKmZ/rKRXNFtn/fGksmgfpn6SLzYBjg7kkLbK+HjBQtB83q0VpP3
 ZS4PJgqOcPlobkY5sFcd8nACN+NyW/AQ5oTRBFAErYm9rOHsUZcgPvgn//j0dVA3czBzgUnkUje
 v9RiPtq2YCPwpam/Tj2xPaWUhrGYhh1OZ4kAbW2LnSPzXoFLIlEqTKDlEmSONg5j+dJWkMvPsi0
 gRTNk3oLra7cDRHO5395pePZH5wMsBZ9fl6qesVCIelKrFO4az0PmwfoJ55//h8WKBWfGNePQiF
 j2AW56EFmXvKmlbPX5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfXw2RsCZZpvLSo
 aK6yWelcBNv665nPajqL1H3DUOoHaGQJWkV9r7TTn4cIPfB3UWuydmxeSAD14FVxVhmVNg7jhH8
 JqmhZAmp2/RtS+nkrmd5xGQBa0jZEbo=
X-Proofpoint-ORIG-GUID: fZNwBrYGlePkFxl7nl0E0sdtdvhWPoq4
X-Proofpoint-GUID: fZNwBrYGlePkFxl7nl0E0sdtdvhWPoq4
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1167ce cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Z6V4XK7dVeOJASsImWgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030051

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

Fold into pmic_glink_gio_write, its only caller 

[...]

> +static void pmic_glink_gio_init_work(struct work_struct *work)
> +{
> +	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
> +
> +	if (!READ_ONCE(pgio->service_up))
> +		return;

We check for this, under a lock, couple lines below

[...]

> +	case GIO_OPCODE_ALERT_IND:

no 'default' case below this

Konrad
