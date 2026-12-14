Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263042;
	b=3LGZ0CZw4w56LVIgXePLOo39ELYohDbipO/o/tfakQD72XGmZMmHWagjlfLm5Sp7xYh0
	 b5Ag1f1cJn4/7F2IJAezwMrqndhXSR8UnO596UaiZldREXsfuteMN7ipLQzfRCwk1Gaiu
	 H1yXQ8qL0Vs6cT9+Gt67Ecp3vioGjq+LWWhNSg9zbkpDH4Mkse7v8e7zn7i9Fac/thErD
	 J4ptuabmLUdO4yd0kUhJf+vES0+0jF6+QEJq7YHcZBY+0V/AaxUZR9NU0TJXKezd0x+CI
	 COPtQb2cdEt/iF7he6ep2tL4Wug+5aN183g9wlv+YgZwfnhsgyjhcPL8id0TCWE8C6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
	b=GFgIDq6i93OqNNficSy2XVFRu9yZZ4x+sPNmbjmJBCMCeebqrggoUSVDWZk6HoaNGq1f
	 F3Ui5ELQWEiZXS/vGYKHuzuG0NBmJ9kmZWOxyxaXcqaVzWeQWnUEz9lZ+5WR4QM03uCfI
	 ps3Em0ZCh2b4pPH4YrcFDTptCUkFippAncpeAl0BJDxYxtthqz2Ws1tMHH/yAgzrtn07U
	 2K68H7X3zSl4uVuw94n5EOGymw9EUWfywX+ZtdTdlyZHONcqYTAIFD2J7pe1FgJR/7kRz
	 kWFMrnLl48j9Hl+T7S3tXQW80QI2ZjMBOmtuP4DgKqr+9E/ii9C3incbprJRzyKpCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ge32Qbk6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JUAjpbd/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E86B606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 15:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E86B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ge32Qbk6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUAjpbd/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjxjB2297550
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 15:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=; b=ge32Qbk6Y16iAHyj
	Dr1D7rsy5EptNba41ebTPbk6RG6kR/eM4azUEcqwwufq7A0QAI/Q4ER73yvWwlLY
	be7tA8i04SeSezrWGufDcGvUj2aOjiL+vJEbyMJKgo2SKh1eDEHTdyfUxCqkvpql
	zJHwSOV1XaixvVXQ5f9pz+nyRiEbpMntAbYyz9SVmLcvHeqrqc6IscrFlImf85nS
	gBSe6G/BmCUw8w13SCYyEaITndEsYkGLPwYD2AcDS3K++I/oo/NugcJ+igahyVrP
	eRorQ12IAYonnabpz+hBup1SNMu5BgwmcTHkFHvla/Ucd6/LNHoI1Jqb+Ve2CR/u
	p8MjNw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9gn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 15:44:01 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4dfa4b9d6so8405855ad.1
        for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 07:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263040; x=1797867840; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
        b=JUAjpbd/5o80ULACg90KUFgn8t1FijN/aiuWseC3YM3f16s6jC5zXRvEARYtl4BSWA
         A+vSbI2JpcF4P4agDIk0znGR1wmHAJ4D2386ro8dOyrc6LahvE122K+G7PumxpXfylIF
         8IhFHHx820bcrJ5QWr7DO4IEAI1vSpi1WYk1g2sMu5PYBNm+PD+8Co9JTQ9LK5PuFF7l
         wRGj+YGEj4fd2UCKtwNSmiLiAvoa42nC0OZ2rb+lGGdyom2klh4oGGAyi5QmJ30GIqn0
         NL/JKVKRtNkZThsEHEJ+LY3UUNpeRx/MB35u26gL8yKUENBm3Rf15tKzmP71q/C5EU/6
         Km0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263040; x=1797867840;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iifCinxmAGZVsBefXb+46VDrxCNTJK+hjsdhI4ALflI=;
        b=dgg04+1Jz0WWwvATyacbr5TzGSZ++iLXiAM74S6Y75fDYHuowYY1rtrFNdx/dm6ncI
         sDbFOrpQRtRWVYQknm7/le7qrqezl0Ge91VQUdU7z6PUQUTkmJ9IAOj2WCItDkluFU1C
         b9gNJ5ShN3/Ivw7R2S4aEEO6LsFIu8ohLDHIpIUJpNT7z+p9uQePwIdMksW9dPeyjZXh
         xeP0ESvjN8ySROi3Gj+tLL7OwQNPEstCVw8iTbPVa9gwErEcAif3g8zSjTaYXK7ejhRI
         Djc1PjTGO8yOIDIkGqq+jmWgxQZblT3mFmrFAi0DW52GwxipRgj3frEI0DrXAfHcu/tW
         MB9A==
X-Gm-Message-State: AB4q+uGIS0VzP6CotFnG3ucyRpFmOwubr9piXnWLkyYFmf8+TNaQzw5M
	O+lZ6Ryh6zyhQxXfdwvrzLn3CGGfFxi1+IJjrRIAI38nBlMVndIrLjsJOhk4cayYSDziWizNWaZ
	uYM0KSzk5QERDJ+jsCkAJFtujE0c0mUZ62PdCKGLm1VXb+Wdwsn09UhI8qYw31Zk=
X-Gm-Gg: AZFdTZdO5iMoeu8C6TRyOJgl1jNBy7eGokOgito4a2bmURNCLTcbmuSXqYGiu6wZQXn
	5Ef2UOgNpwfHgMNCZxShwkXCFOK6/qqZ+yp8zDnsi1aeOWLzvlG+028Fy9Zse0UelJyl3ny2f68
	VOj5bKHqPKHi6pnDGpDSelWN6p1sUlIchbtlUo5w7/Qyld+eNSH9dCT+EfE8zPQb46c8qkhHNnY
	lmR63jYDuQvF3uoGYSRxGXUVzQ6fxGuYR8US+1swxB+XRtzznBPgvRi1H5UV9wt/P3V1PrDO6E4
	5JRdZ49RcgSRyT7Talx8g6XVu03iG54vxYUDi0FTNb4NYn6CxJZZdbYU9YlkyRKDQOV9FjoDdHd
	YSaPJ4GAoP188qr3XPeTiwOcEcYRuda4Itotd7ok3QX9ZR2dQA1uRE2ntC7RuxA8b0uJMil5xsl
	Z4tce3xyjje1iYdKGuuN/0n2heieFv
X-Received: by 2002:a17:903:18c:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f49f389e47mr56455325ad.3.1797263040082;
        Mon, 14 Dec 2026 07:44:00 -0800 (PST)
X-Received: by 2002:a17:903:18c:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f49f389e47mr56455105ad.3.1797263039447;
        Mon, 14 Dec 2026 07:43:59 -0800 (PST)
Received: from [10.133.33.43] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm49507395ad.25.2026.12.14.07.43.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:43:59 -0800 (PST)
Message-ID: <22f9e072-bde8-461e-b997-15daa1d80f4d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 23:43:56 +0800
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
Subject: Re: [PATCH v4 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink instance
To: sashiko-reviews@lists.linux.dev
Cc: linux-rtc@vger.kernel.org,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-2-0de36b8ff895@oss.qualcomm.com>
 <sashiko-outbox-267793@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-267793@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX5TyiHNsR63sb
 PruAYLT+ECKx9hZ5NjhcRRgW4Lap4db7AfOg3a/hPcbvRkC2IEYYiYzzT0n41H4QElmQHpb+vaS
 v/P73EEmnssAa7CewJ1gM9NhXaOnzlGdDXkBXLoHLLQ78C0l1dsfPGLppPAN7Yus2xHxF6wmXpe
 5BvfkmYCVsivIvj82hVBWRtlz0whHa8zcb6wF0xkCybRePm6jaWVoBpah4W4c9Bgr1yXDGmwKSk
 vzf4axKiw2IO0FObyc12zpb4/ndpIcNthr+eM0Zdjaz7PpvMyl7GrCeo1yKRFXzXzceWA/8PR5d
 GJdTBvu9T1hO2Xq6GNsO/NufK9HpHl0Qtiemx6xCfAVgS2ictkz2liGHOGtbF6qnCj/NZ0B+5qt
 2e1fvTI4y6BknMkRMswnxQPx+cQ3vp8P3CjrLGnu0WOQULvtNhfRYodSgFaa6aM7k74dGMvjP6n
 jwQS0BrWwDJYFMMVsXQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200ec1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BS3yry8h4jeDpEB8kd0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: vC8vr92q8PTRIOGVckeK0SUHndG29wV9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX1gMECvbqicX2
 ww8J0b6jFi5+KJu/0UefiTW+GY6ED8NKkxZBSMRNkJ25FPu1YBH6uLm1ybJAOCiNfsh1MbXLt7W
 4s4FRKUKeLwc6JWC/62DisYpw/8QDD4=
X-Proofpoint-GUID: vC8vr92q8PTRIOGVckeK0SUHndG29wV9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062



On 12/14/2026 12:25 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] soc: qcom: unscoped __free(kfree) in switch in
>   pmic_glink_gio_callback()
> - [Low] soc: qcom: timeout-completion race in pmic_glink_gio_wait_ack()
> --
> 
> commit 149ffc5df73b06299e194bf1e8fd1507d4301013
> Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> 
> soc: qcom: pmic_glink: Add GIO pmic_glink instance
> 
> This commit adds the pmic_glink.gio auxiliary driver to expose SoCCP GIO
> register reads, writes, and alerts over PMIC GLINK, and enables the GIO
> auxiliary device on Glymur.
> 
>> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
>> new file mode 100644
>> index 0000000000000..ccc0b9a54ca2f
>> --- /dev/null
>> +++ b/drivers/soc/qcom/pmic_glink_gio.c
>> @@ -0,0 +1,523 @@
> 
> [ ... ]
> 
>> +static int pmic_glink_gio_wait_ack(struct pmic_glink_gio *pgio)
>> +{
>> +	unsigned long left;
>> +	int ret;
>> +
>> +	left = wait_for_completion_timeout(&pgio->ack, PMIC_GLINK_SEND_TIMEOUT);
>> +
>> +	scoped_guard(spinlock_irqsave, &pgio->lock) {
>> +		ret = pgio->ack_error;
>> +		pmic_glink_gio_reset_transaction(pgio);
>> +	}
> 
> [ ... ]
> 
>> +	if (!left) {
>> +		dev_err(pgio->dev,
>> +			"GIO transaction timed out, response may still be in flight\n");
>> +		return -ETIMEDOUT;
>> +	}
>> +
>> +	return ret;
>> +}
> 
> [Severity: Low]
> Can pmic_glink_gio_wait_ack() return -ETIMEDOUT even after the transaction
> has already completed?
> 
> CPU0                                CPU1
> pmic_glink_gio_wait_ack()
>   wait_for_completion_timeout() -> 0
>                                     pmic_glink_gio_callback()
>                                       spin_lock_irqsave(&pgio->lock)
>                                       memcpy(pgio->buf, rx_resp->data, ...)
>                                       pmic_glink_gio_complete_transaction()
>                                         pgio->pending = false
>                                       spin_unlock_irqrestore(&pgio->lock)
>   spin_lock_irqsave(&pgio->lock)
>   ret = pgio->ack_error
>   pmic_glink_gio_reset_transaction()
>   spin_unlock_irqrestore(&pgio->lock)
>   if (!left)
>     return -ETIMEDOUT  <-- discards completed result
> 
> When wait_for_completion_timeout() returns 0, pgio->pending stays true until
> pgio->lock is acquired, so a racing callback can still copy the response
> into pgio->buf and clear pgio->pending.  Checking only !left then logs a
> timeout and returns -ETIMEDOUT instead of the completion result.
> 
> Recording timed_out = !left && pgio->pending under pgio->lock before
> resetting the transaction and testing timed_out would report the actual
> outcome.
> 
> [ ... ]
> 
>> +	switch (opcode) {
> 
> [ ... ]
> 
>> +	case GIO_OPCODE_ALERT_IND:
> 
> [ ... ]
> 
>> +		struct gio_alert_work *alert_work __free(kfree) =
>> +				kmalloc_obj(*alert_work, GFP_ATOMIC);
>> +		if (!alert_work)
>> +			return;
> 
> [ ... ]
> 
>> +		break;
>> +	default:
>> +		break;
>> +	}
> 
> [Severity: High]
> Does declaring alert_work with __free(kfree) directly inside the switch
> block break the default: branch?
> 
> Because case GIO_OPCODE_ALERT_IND: has no enclosing braces, default: falls
> inside alert_work's scope and jumps past its initialization.  This fails to
> compile under Clang, and under GCC calls kfree() on an uninitialized stack
> pointer when an unrecognized opcode arrives.
> 
> Wrapping the GIO_OPCODE_ALERT_IND case body in braces (or moving alert
> handling into a helper) confines alert_work to that case.
> 
I will fix this HIGH severity comment, as well as other LOW severity
comments in the other patches

Thanks
Fenglin
