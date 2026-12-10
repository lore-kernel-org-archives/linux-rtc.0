Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895633;
	b=iI9HcROm0IaC1OTW2U7rRNDlpIcwRf95KqBNysrsuI/hd/QyxtRPk1g1cruuTBiIJmGX
	 RyRdYJDBFYoTBtRIvheh5gqpTWGXaWqp3l0H1Fm1hdwZk+0BB6MD7LUzk/9utXQXvftEy
	 PK6rvh386qRUgcu1B0yJTF4y7JSDgSM8IFk2d61X/yGTKQmL8hh/79De2F1W3GMJqV0Ae
	 emAsAJijHrQInzjnE2pjsdsATzuks0DqazmDsPbVZTrQafuPfV6wpLVgOGhJRJTT1G0wR
	 u1kTs/HkLv4LAr4L8XnPqFzPLgnMdt52wx6Dlpssdeb/E4K4PoLZLJUX+5r7FPtxmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
	b=0qm1BKWDyeIA5PY67g/dATBv46AMFMB3vk04tiGL34uaRgzCHQeCHcVQ4fhsTqUVxXQU
	 NoKl7OfgCmGyiCh7gY3pBiuEbJRDuUzl2cCaAqhE7zJ7xNXq51IgsEfTsbD39sdS0cu0m
	 HkGjfCE4eGrGLzMQEQcQ0edDpzaoXCDHcsn1i1ROB/fcskifASHPHseKZnH2yjuaqTdbz
	 xKXEZP00xVIZZ7bDKcOAIAyHCjoiQBTJrljEqVStE4n7dHpN8xJYmmEYQvSVPemxJlQXM
	 MUUrWkYgHUg+0ayWVhrrwngQHHT8S2bXLNWW+ZNCZ12let+yLYqe4V/ILGB0uo4Y8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB57606A323
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB57606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBErvU+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQUUhGIS
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCdT3749396
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:40:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=; b=ZBErvU+phpkFjrxD
	OA4i17rlk/AqoVRN7g9vQXylNUxHMVvJu1P8KBtBKshsLJtbkU67f622RKCrvKPr
	O7CiuwtHxoHAMybc6vxL6pciYKDEpm9LJQpESxCBI8/hZ1V5w4a0kFxWByv0y5KP
	4eZU/X4hU2TYtOKlcw3zLw/Sy8Fe5ON9T+INaxQHOQYGi5r12zS0BHDDEn2Jjt98
	HtvLJbe5mDYGFUVWRrEfzFWBZ45NlwtQxuLYnCiePNuz5ilrllGvA9B+10RkgeS+
	erb336s7YjJ2k+DU7CA/om6X+jwtCFoTL8xt7fdLS6K/CluFl5Yfbmm5LX5+pj3B
	pJjCFw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgh9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 09:40:31 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d2d54356fso4836701cf.1
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 01:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895631; x=1797500431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=AQUUhGISLP/PqXslwQYtShTWB39SIcUJn1lF4I2V2QID9in/jqyjJ9eSaLLWXxJhfd
         9LTij/JmzUrtQ4xx3Nf5ovFitwUivA4Q7+eqh+rQ9GoASy4UvHPr1tIuhp7c0lPgEOeM
         zlZDbdMdaSTtcsdjN1ApFY8mH1osxZX2sTFFfqanmju1zaWW5R8RTUkVS1f1W2Qwacy0
         g5WPskk69psRKbqES1ibnIxwctxtg7T7NaMdDn3ZjrNBwpjRzz7Px0aKPlBqY8D93xXv
         xmtmtVzja2gw/r49cawNaQmO2acvX7CIrK+uksu6CV3mMzMkOZ4/7a/VjB8Hz87DlqnY
         Ia9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895631; x=1797500431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EboQxxBMDpuSGiEp+wekxZ26gb5VKxNCS0TVzpOiDzU=;
        b=YJsJcwLusTkrubdIT5t5eaCTZZQtg+bsrL5HTdAnC6ENOG7dj4dEjjdh5goM5hX+DB
         tDvbXQVRTGxEf260NU6Hz1ftHSd27vtrJTbcILdVMERxUquycBM7Lf7ZfE4c6Oc72WbR
         kq6gEKzyvFjQcuLPmmfec1nZt6i1/IaIvFg9qfUxoz7OhH2VysvTyZjAFVi5MjwgkuXb
         DoClCXY5B3Tve/l3RfdChPoCvAk0qfQpr6GRxcVGRMdY3wFmre+jtqVqiR6LTgVxghRN
         IT90MsDIu1p/E6OI8Ufwo2D+jc1jQhUh+LP/CywX9UQcXwbMo3Jpm/aYYAqVw47Tq9pa
         Ci5w==
X-Forwarded-Encrypted: i=1; AL+hErHIULEKPmq8PNuS8Y6DH16k7+sm9DO24JlH0o9gOS4iiktte4/Id/Us6dryJpr30AiLA8170yYd3/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xg3MMgFU+KrLvFB58RPV1Y7qXsF/H9+P6mai9HgeWZIWiKEx+
	yrwWAnDO6cjbC5PWfcEd0CFAobI04tDFGrLEnvS4buUVYJJ6zp95dvJRRSXutyGWdN+IwS7f7ri
	rahJqtMKnqxlXy6IX29m0CHWvxrIkHYMTGHzpST36Jb7OyQRa2gsZfo2wg1lPgwE=
X-Gm-Gg: AZFdTZdqP5fhNZjdyyBVN6NBLphspVSh1I0XwhKhaCxVUGObWHZyabxIL/gW186E4EV
	UDcvGFV9MgAuLTX0ubWyyUi46+2rzHJkQuOtflPVYcMcvYwErTtFQxDSutsI53hvr9aK5k3yfRW
	ljudyiZUm52+s989hprnZcjYUxrGHZJ9xRX9Hsu1c0dpNTYW+F6LteojTM1kx/jhZKun2GyY155
	EQYH3reY/yY2wb391OuhNxf65mhaQzshmEJPYziNMqDH94ZU+fk7uXlsptSux/5yakVaMNcwtrv
	//1C6BCEoqYGeWTybaQBnBQSvu4krr0oRc1fjhOj5g/9xMrA31azSvI3oxJbAz26bpg0V1h8rp4
	mIRSFS2v+ejAoTl/SgGqm6kU+o+uJdUr/MXeLoRBPCZ6nLl+03Wij62pVfvone5Kht1KLrTs=
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513791cf.1.1796895631152;
        Thu, 10 Dec 2026 01:40:31 -0800 (PST)
X-Received: by 2002:a05:622a:e116:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e7d93bc91mr75513611cf.1.1796895630678;
        Thu, 10 Dec 2026 01:40:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d97csm171064266b.69.2026.12.10.01.40.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:40:29 -0800 (PST)
Message-ID: <baaead1e-c56e-4a4c-a393-29b0beaed4b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:40:27 +0100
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
Subject: Re: [PATCH v2 2/2] rtc: qcom: rtc-glink: Add new driver to support
 alarms on Glymur & Hamoa boards
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-2-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX9I2/UkxKv3EH
 8qPknf2uV74Kh/I0by8TpCqujMfy8dui7O0ZBM6duQG7n77Vdp4ANQTeBxGsTJ31UIB6eqyY+Vu
 zt9fBhu/wazj2ZTDWr5+2inFI+sLqrcQfIcMkyJE2g/ZZsOcXdnTaFfbp3hkY4KRCEIrGyrYD4N
 DQZ+M9+xeOquZ/FdGfhjasHNz+QN/T2HEvRa+n+f6uAQbghW8c84kqG8t2/QjoMbVi2fDh/tSTK
 xvfmdLcsIJlkJFdes+WPvBBVKI9XOPS7k6pA3U0NWuNb/tlQRca3NkqNG6wJaH0r/ZT6r7mkff6
 +zTUVXgdKoWX/V3cVVGzRQugduTY62JBGd7G7dn15Mw2MwECaYdx5P+iN0js5x2KUzadotJx6BO
 rHKykbBl4m/Euuna9vFW8P3l0jyzypIAqpj8Za6uXjixSN5drAYbUM/Vr40ChpDJqjAI0uEFnU4
 bdWuIXAY3SW7ZHxRxtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX2MyVUtYMKqLn
 m6O7Um1k06o+KC/91nEtElYGcJRS2jGoHi1VjU4WHitaVARK64B50SWAGH9+YgJxXdQrCL8N8x/
 ErUtyhGxh774HfPIfPy5Oy38Wx1WGL0=
X-Proofpoint-ORIG-GUID: jqIcxmYly45S665nR3eYvzjtnOpvCIAu
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a738f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=v21BGWq_LUSgqmJj3aYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: jqIcxmYly45S665nR3eYvzjtnOpvCIAu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Glymur & Hamoa, the SPMI based rtc-pm8xxx.c
> driver is unable to receive alarm IRQs. This happens because the SPMI IRQ
> permission for receiving the RTC alarms is routed to remote firmware that
> implements the TAD feature [1].

[...]

> +#define PMIC_GLINK_OWNER_RTC		32784
> +
> +#define RTC_GLINK_SET_TIMER_VALUE	0x63
> +#define RTC_GLINK_GET_TIMER_VALUE	0x65
> +#define RTC_GLINK_GET_REAL_TIME		0x68
> +#define RTC_GLINK_SET_REAL_TIME		0x69
> +#define RTC_GLINK_ALARM_EXPIRED		0x6A

Please use lowercase hex

[...]

> +	spin_lock_irqsave(&rtc_glink->state_lock, flags);
> +	rtc_glink->request_pending = false;
> +	rtc_glink->timed_out |= timed_out;
> +	spin_unlock_irqrestore(&rtc_glink->state_lock, flags);
> +
> +	return ret < 0 ? ret : rtc_glink->error;

This mixes linux-errno and pmic_glink-errno, I'm assuming they're not
quite the same

[...]


> +static void qcom_rtc_glink_pdr_notify(void *priv, int state)
> +{
> +	struct qcom_rtc_glink *rtc_glink = priv;
> +	unsigned long flags;
> +	bool up = (state == SERVREG_SERVICE_STATE_UP);

nit: try to keep reverse-Christmas-tree order

Konrad
