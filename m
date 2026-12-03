Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302502;
	b=rnHzH4PaqmUhSn4I5FN7LrAtamZoxd7VLxTUWx9/rDylossL5b0+CLVeHQerUrv76loM
	 I3+1e8bsk9GWZNkxQpgOCylBNEUPPhAPpSZZPoQ1ZNMEdY7CtMBBSPlncdew8Ri8Hs8sn
	 jy4XLA3Bvv7Zlv8L6Rvv81GWa61k4Ul8CnAS/qgavOY96+CDPqyh5xPEMkh0yrShiHqAO
	 o9KKFD5JYMQ0UaplXNrF3ITsid6hbIBcm/uIgifLaq4CnCBNaEi7v7HI7oACKgQDyWjr4
	 j1M0zuKGpFgV+4VVoG2YPRx2FEwwBf4GJhgQqD6MZR/+bvlljw3Opibh39ckY6oiTxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
	b=MiMtbDkwFt8UvLD3OWjTjLJjD3FQsCtJQKCTDLsNQ6ND6KZvbZQtxEbxH19ZZIPJt2s7
	 DFbQHw/JjkF4d2pSB9KK+RND6uoK5wn7SxB5rQZRe7aIYAfQPyWUGRv133QrDzptJGxUQ
	 vNxLreinDVRBLbEVmXIIz7G0z36jL5prhTjKokzws5Bu33EyUAX/mvRN8AfUB6LRDqYoa
	 QbtjSCy+MYbs2qGP1uvK3LeuDZFy4iXj5aijm1ayGX1oZrcbIU+Piq7U+pR6NmfEJqgeT
	 Xake/o/ou2w48YKuEUsw6W25xErLtjGdD4W8XMAwDg0vhJett5AW2svCflzqwPBZCow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv2Iuug2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG3rks3Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D8B606A32F
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 12:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D8B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kv2Iuug2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MG3rks3Y
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG1hm346119
	for <linux-rtc@vger.kernel.org>; Thu, 3 Dec 2026 12:55:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=; b=Kv2Iuug2dxglEsn+
	p41Qs5wzGHhhjmNdbfe9X8d6EZSIhbnprkRt5N29XYuRDTGE94ugE6fxYpmTYmFP
	GMz6+vYFNvuO62/Bq0UxU5YVZihWtloJnMUcadfaf7wT6f+J5O+seRgoB4dvXILL
	AkjqHr+XyS2tCBLBNxkVY1caZY3Y5AilqMDcxfBQnevBpEanbCaUsloqDOxlGQYg
	JtrPilZ9IARgFFt/NPNrw+BAxjkNtkjlrUqcawxoaSnEy0wl1cWom3MNe3blkUvn
	2ezavt6S55aqlaOEs3iRxceyMcdlD9pxjJVUELIlFr5FPjzFFJEYfJkbBl3ucmLk
	tyhPQQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhq9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 12:55:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc6fc65ebso18967101cf.3
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 04:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796302499; x=1796907299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
        b=MG3rks3YyYZYtzf7zX91bgn2f4EFF/bUt2o3pCsfwDBPmypwcknCWk5XqWkSbls/8x
         XNsVT7ZLH0B64xDi6oU1Dv5ARluBWza8LYu3PB3/JVCBEEYE81lVOPhjFUhCj55q7Nur
         L7DDYz1pxhKNkfnYMJhGYoH9EKXazedZyw0Xz5XV4uSJQND+mR3qRzhVyn6pbOiTX2bf
         k4uCNP+Tf73+VC5eBvhtwshyzjsHgLqhZ/iJPR8useFykd8H3la2poQx2r28OXkpRLt5
         NrLB5PDTq91n2zri+1apTIIX1KCWy0OZb6GVlfjYgAp14aPQrBn/iEY4/vzwMRRELazQ
         ixCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302499; x=1796907299;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3ZSP68w4u6DkoUJ3zzELhbGBCprQNhDWUeCjHzJXM0=;
        b=JDGakNEYZzey/IcosHICvaYVjsRsSs/ioqvpRBFzDzRywQDHg065xZKSPyNIMmjvie
         fJgGyHFUklFH/U+2Uk5m8y7/X5iu6VAmjbErbk9wqfg2B7hUZg0ounVH4xbAPq1vp1di
         PI8pGocAYiNBNUejaN7KBmBERutMkg55e5i78GRllJRD+ppLKnxYBNwmLs2+MvPWZ11J
         2SFAg287jhnqUI/EEtUwlHUUCY8cMM9zf832CJkGx1WmlbCyKGigS9F6EfGTj9MUJ1zj
         qbQ2X3DMxL5Rcs4Gc3zA5X46eetym7CYB25z7EFPJXsPQtkZUwyGIonxMVuxQUDSeDgu
         SBZA==
X-Forwarded-Encrypted: i=1; AL+hErG0+V/EwB1iFvx0i0M1SOMfjTlzBxUHJ+JYHjdUyS0MCCEU/9u6dpfKdqiHYVXQY4N4lTc1PzqsGpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d8tJuWG2IWrkzrqkctm8ol9PX4zxfhKD8V6qqzVwaKrl24wNy
	RIwPHo+elFQSI6yNMxfBuNuIID9q+FLRLged3MwuGEhFlfpQQlippUp+lzB5a+gd1xlLJtHgRou
	rMgQcsfUIEGVH2SxSUGuraMf8tClLYrdjXRDwYvwDNifZWCAZjv/Uw0fXQpcJz4c=
X-Gm-Gg: AZFdTZe+YW9JgwPqBRQbf+04e6Yb5E5XPC7CcRX4zQeMNwd9GDgLo2oIhDKCxe39Nz0
	JAyhqIyF0WRvjYoNSg8fBQ30BSt69Z6oeRmWxQh8Fx69MEV5pcbw1z8728cPAzMv0cBIpWWjbWb
	I35INh2TWTsUMmPt7u2apJ7gzYwoGEvfx/EhgVY/mPAXPVQtdkeX7m6euulSjVzCcpgoNdxCi8l
	uX3pP6GdhAZUCb38KwZlMASVI6DeXxmddtXbUT8LuZ9/016GdwoHJuHsZkk6TKU8Aqwy7zfG1hg
	i6xnzmdXsxo7RgLgl9979tbFbYY2RcrY17S2yX4F1kfGzOxMZwzEq1G4E4JjdY7vaskifqL8kZu
	ZkZ02MqKXfThFvElcLWeStR6ThRJGgY9Mo4+U+rqhjkPHNWWWs+H95B3LvQU1hSeym0Baxw==
X-Received: by 2002:a05:622a:a6c9:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e2a9d28f9mr25883251cf.5.1796302499107;
        Thu, 03 Dec 2026 04:54:59 -0800 (PST)
X-Received: by 2002:a05:622a:a6c9:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e2a9d28f9mr25882601cf.5.1796302498396;
        Thu, 03 Dec 2026 04:54:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1441909166b.59.2026.12.03.04.54.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:54:57 -0800 (PST)
Message-ID: <33925458-dca5-4bd8-bd2d-0663cd18b11d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:54:54 +0100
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
Subject: Re: [PATCH v3 1/3] soc: qcom: Add pmic-gio GIO framework driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-1-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX5iLS5XAWQP97
 6O0aZb1TcuLEn86ubY5/lekY6AA+DBYp2V01KUBG4q/84viwfqn65fsAEsZtMaeK3xdZVZH/6FJ
 PJ7mYG/vQhcZfMov3WI9bdcBR8pQcwL+5cmg1wiIKlc8gxgUhcj5pqiTwyAeKwH3OuqsiVfYJHJ
 dM2vZ6uvuJRjahuv7QUDdLgOpfsdHavFBPjblRSx3Y98aR1oqCW9CEKlJPJsttWNhvXCygjBm2q
 d852PjSBlork/A+Q/w9MI3TELQ7RtIvixbr+7QcBAc+MLYnKx41WAVPr/TznULcoxNIQTQAEFCS
 D1G6Mji9CLrHJ8Bj9BagjXCTtYtdvB4TYkBWkAUWAla7ssBcsONyNb241xKlaE9UrqYygMjFXAI
 g7kjsJV7tQUP3HV2uCsqSo2DXqaW5T6VBlKhTRCzvj4giX0T8bCEYpw7+Ru1t0PGiG702Q9cwHy
 jDwMr1mCf0B0lDXt37g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MSBTYWx0ZWRfX84dlEn4koUeN
 7sm1inkXv+VMMi4QYJTpcU76eoKmeUpxV3m/r9CjWalxx8Nw5yxcU3nLNOJ7sj1qksmdy2Fg2UI
 8L2QLU+Qmvwifg9Iv7CCm0uzDMZ1jEw=
X-Proofpoint-GUID: sPoyaCkIN2Ldmh9zUeyIwfMfEPkvmaAs
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1166a4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=YKf3b3oSeGsKM-ocnpoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: sPoyaCkIN2Ldmh9zUeyIwfMfEPkvmaAs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030051

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> Qualcomm SoCCP battery-management firmware on Glymur platform
> introduces a new interface which is called General I/O (GIO).
> It exposes functions through fixed-size register blocks grouped
> into virtual peripherals such as core, battery, USB-C, service,
> settings, debug, and OEM, etc. The data blocks must be accessed
> using block-aligned transactions. It also generates alert
> notifications which could be identified by a pair of peripheral
> and alert ID.
> 
> Add a transport-agnostic PMIC GIO framework that validates register
> accesses against the common GIO register definitions, and exposes the
> firmware register space through regmap using transport-provided read
> and write operations. The framework tracks transport availability
> and notify consumers when its state changes, and route alerts through
> a virtual IRQ domain while retaining their payload data. It also
> provides a group of managed helpers for registering GIO transports,
> state notifiers, IRQ mappings, and auxiliary consumer devices required
> by the transport and the consumer drivers.
> 
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---

[...]

> +#include <linux/auxiliary_bus.h>
> +#include <linux/device.h>

Also need cleanup.h

[...]

> +static const struct pmic_gio_reg_block *pmic_gio_validate_access(unsigned int reg,
> +								 size_t len)
> +{
> +	const struct pmic_gio_reg_block *block = pmic_gio_find_reg_block(reg);
> +
> +	if (!block || !len)
> +		return NULL;
> +
> +	if (reg != block->base || len != block->size)
> +		return NULL;

The reg != block->base check will never hit since _reg_block()
returning non-null already guarantees that

> +
> +	return block;
> +}
> +
> +static bool pmic_gio_readable_reg(struct device *dev, unsigned int reg)
> +{
> +	const struct pmic_gio_reg_block *block = pmic_gio_find_reg_block(reg);
> +
> +	return block ? true : false;
> +}

This could be just `return !!pmic_gio_find_reg_block(reg);`

[...]


> +++ b/include/linux/soc/qcom/pmic_gio.h
> @@ -0,0 +1,153 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +#ifndef __SOC_QCOM_PMIC_GIO_H__
> +#define __SOC_QCOM_PMIC_GIO_H__
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/err.h>
> +#include <linux/kconfig.h>
> +#include <linux/notifier.h>
> +#include <linux/types.h>
> +
> +/* Native access granularity of the GIO regmap: bytes per register. */
> +#define PMIC_GIO_REG_GRANULARITY	4
> +#define PMIC_GIO_ALERT_PAYLOAD_SIZE	16
> +
> +/* GIO peripherals id */
> +#define GIO_CORE_PERIPHERAL_ID	0x00
> +#define GIO_BATT_PERIPHERAL_ID	0x01
> +#define GIO_USBC_PERIPHERAL_ID	0x02
> +#define GIO_SVC_PERIPHERAL_ID	0x03
> +#define GIO_OEM_PERIPHERAL_ID	0x0C

nit: lowercase hex is preferred


> +
> +/* GIO Alert IDs in each peripherals */
> +#define GIO_ALERT_BATT_STATUS_CHANGE			0x80
> +#define GIO_ALERT_BATT_INFO_CHANGE			0x81
> +#define GIO_ALERT_BATT_MAINTENANCE_STATUS_CHANGE	0x82
> +#define GIO_ALERT_BATT_POWER_STATE_CHANGE		0x83
> +#define GIO_ALERT_BATT_POWER_SOURCE_INFO_CHANGE		0x90
> +
> +#define GIO_ALERT_USBC_UCSI_CCI				0x80
> +#define GIO_ALERT_USBC_PAN				0x40
> +
> +#define GIO_ALERT_SVC_POWER_OK_CHANGED			0x01
> +#define GIO_ALERT_SVC_SHUTDOWN				0x02
> +#define GIO_ALERT_SVC_RESET				0x03
> +
> +#define GIO_ALERT_OEM_OP_NOTIFY				0x80
> +
> +struct device;
> +struct regmap;
> +
> +struct pmic_gio_device;

Don't need these, we only have pointers to these, and the sizes of
pointers are always known, regardless of type

[...]

> +/* USBC */
> +#define GIO_USBC_IF_VERSION_ADDR		0x20000
> +#define GIO_USBC_IF_VERSION_SIZE		4
> +#define GIO_USBC_ALERT_STATUS_ADDR		0x20010
> +#define GIO_USBC_ALERT_STATUS_SIZE		4
> +#define GIO_USBC_LAST_ALERT_ADDR		0x20014
> +#define GIO_USBC_LAST_ALERT_SIZE		20
> +#define GIO_USBC_UCSI_VERSION_REG		0x20100
> +#define GIO_USBC_UCSI_VERSION_SIZE		4
> +#define GIO_USBC_UCSI_CCI_REG			0x20104
> +#define GIO_USBC_UCSI_CCI_SIZE			4
> +#define GIO_USBC_UCSI_CONTROL_REG		0x20108
> +#define GIO_USBC_UCSI_CONTROL_SIZE		8
> +#define GIO_USBC_UCSI_MESSAGE_IN_REG		0x20200
> +#define GIO_USBC_UCSI_MESSAGE_IN_SIZE		64
> +#define GIO_USBC_UCSI_MSGINX_REG		0x20240
> +#define GIO_USBC_UCSI_MSGINX_SIZE		192
> +#define GIO_USBC_UCSI_MESSAGE_OUT_REG		0x20300
> +#define GIO_USBC_UCSI_MESSAGE_OUT_SIZE		64
> +#define GIO_USBC_UCSI_MSGOUTX_ADDR		0x20340
> +#define GIO_USBC_UCSI_MSGOUTX_SIZE		192
> +#define GIO_USBC_UCSI_PAN_ADDR			0x20400
> +#define GIO_USBC_UCSI_PAN_SIZE			64
> +#define GIO_USBC_PAN_CMD_ADDR			0x20440
> +#define GIO_USBC_PAN_CMD_SIZE			0x08

Sizes should be dec

Konrad
