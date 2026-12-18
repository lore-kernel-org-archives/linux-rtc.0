Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593736;
	b=a0Vtn/c+LeNjwgYEt/ZF6U16ZIcVKJxWBtnSZKesaD46p1qnAOzHPGMV9ZTqGK5nToK1
	 kqhX/YgTHFBOt1DAXu7LMkAcRcNclR7WMar21lu+leK+kZ3xd1y4imuDG/Hssksi1VXM5
	 HnHzibiH6g9jpb0AqDGpp0q/h6nX1tFc7rbzalc0Ohh/wnxaWk33EsCPLuo3s1UJ3ZiMX
	 C3NrDEbPhC/Ht1KX0VKpgIn9uvp3QaltxTVb86K7xBmMabRVMmKSOQmVUmNAayBQtbH5m
	 Gk2dD0ySjMxeZGrFOptCijEXJ/pWhtmyEcqCVG3A47+kPWlbsbER1c6WVP4d3zH4nfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JkUhUNZfE5iHSkYKlWKXEpBx7Ip2wDZfiD9zcXHQ9Ac=;
	b=HGC3LKAOAkz6b/9TdqMQR4M1NZ734iA1lfQC70qKGdj4BjQvOl6dhxNF4HhMtkff9ERp
	 nmxpISyNhsIfx1tUjpq0/MCdkghhYGM1/jtEAIT17Ov9qVuL+wQmG1f6F9gUe5Q89jh48
	 otETXa+CxI3WW+vWAalkGLKV3TPkWFS233SP4iPm0XMhV51+uF7M1JA+3Yn9QEuwTadh/
	 oQ5c1mZ0UAp8sCMm6lJ0naxFK6d2lF9sIZNVIhRxHG+n/BTa2oPFRHK/UoLONUNvOS7dQ
	 Tl2CJkL9Uz8m3D6MPVKX65lQPOhz8SwmJW/p7GfgK67KxZZozbn2BFf/4zRb6NH5wtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="SqdcL8/Y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dDSw1kZY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDEF606A32D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDEF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SqdcL8/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dDSw1kZY
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5uF3189074
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JkUhUNZfE5iHSkYKlWKXEp
	Bx7Ip2wDZfiD9zcXHQ9Ac=; b=SqdcL8/YXxdRXQ3EabfTz8yk4bgPeUIlJWq6X3
	q3b0E4/jhjLqzUygO/thUQoDTNG58aKcfHaqDtTqHzkq70GCy8bSO2/MvvRUwfcG
	91MHA8QJRk96g0MbI4Q9qW4Pr5wsiyAYh2xcFsFr9NAenLif6z8Y9x/mapvkwu3e
	PC8ermekax6waGebPrM3PBsybVyNxGW0IoZu1082Ywu05H7oj6CBMe5THuyMVW4P
	sGrfO6rAPzlOsxc/PuCgp44h0CkTnwlp8WZR9X5QDJ+nXbEdkqW/K1yHBcgJpw2g
	5mEW3XFOX4SBs/mZt8MrdLk3y8yfkd9nr/7CJbkY9FbcFw3Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3140v0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so4425107eec.0
        for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 03:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593734; x=1798198534; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JkUhUNZfE5iHSkYKlWKXEpBx7Ip2wDZfiD9zcXHQ9Ac=;
        b=dDSw1kZYi3cXzX2iyRzsL/kU6pqsEwm27QfvI/SW2hRwrbwrdEEUIbGLrN1nDL5sAg
         0B2z5scv1SHkZafv8P1YIrwP2LwNlihmE4DkTORtjDOGDupxAtb3QFsIa+GGhNXBKT37
         fUEcJhmGKoVVCJ479ZbDdPH7ncjZuzt34lJUuSTWVJL47lnew1WOhnAlF5+WsdsQcLhD
         rvMyXWW6KfylRwC8W1G2n/1L7gN3oWXSPnGF7OuAw98U67sJXSm4rowwxO+Qrs58Y+Cg
         OnGqnBmYdDHu0aW4rQNbm1nCit3ydo1YFv7e7hkgTaKxM2nL9Ekad5V0TA2Du/SVianI
         iWNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593734; x=1798198534;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JkUhUNZfE5iHSkYKlWKXEpBx7Ip2wDZfiD9zcXHQ9Ac=;
        b=xUI2QMtFUv6YvuNJ+mvnqLMgZ+xsZDzKkce3w+gS6mZf7IT7NNSc6cVU9M/2MxI0ob
         GHornifRwBI+YSyd+symOGwB9I+g70zAEFqvBI+zSipscG7OEOhTdNAqHn99Zkx++qbT
         e6v4e08Wnsq2+50P3HMO4thkQb7OF4HWFylQCbYPOfC5guCkdvOQn3jDB4Ez+NQqbKJZ
         ExUo+NL0VLl9MPK0ZauRiwLFr06TmqMBmQD748ZGBz7UQYGNNoM/VkhjcORzC1iMxM7W
         jpiVZg40dxMyPQCs+PjQju2KYdLU69p6AHu1DLDjZ1Kd00/ih9QIloM84+5e1lZhRTli
         l/VA==
X-Forwarded-Encrypted: i=1; AL+hErGve/+cuAKf6QbLmZ8e1li8KWjsfYxrLmSIy3NPdZk0v4ODrEixBtevZpfUwxnc4w1fKQ16+0pK54M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5+nynzAPbkjJaboD4Ec0JpdvxC6ZAr0aNfh8R7nosCcGwrHXP
	j3R02Mu6O3aKBJOoJ2VZIVBek27JRXF85m44icS189hs4o8oDke1Fzfe3DTQ7UpVdx3LOwL5aEd
	FgEhvxjnjitKI+DW4um0xwiqEA9Ir3sp/Qm3V8jU+gG7gfeEOc/92xrJEww8pz0I=
X-Gm-Gg: AZFdTZeMdjXdGtM4uzF2Y9OTfs76MLAsbX6dPss1dHCA8ZSmKae+qvVQd3iSAzWNKWY
	Nfl+fh68iCniG6Ouwyj8zRpygofamKZ25fau1Q8KLd3KsWs2CIUBnoNmDiVDNo85kNltoANuS/R
	Zgg/QEO1VH+b8hBIXiQnqz8UVnafCp5QSMiQZrvTz1fuRIyRPPSKYjft4SN4BPyGLljWHebP/oH
	OOC6OpSoggZCCDqzyFwbcWtvyxcV+RqGV6K8Izsu9xzTQMMW3C+RWIbuhXf4sH3tA2TYx1bNp91
	g8k0/Dd8S4TF8QnsLXaUW+3AiRe2XhruoJmtTZuLnMLAqbFlRrqJVk3Ch25jBRRD/y7qsQe0v+b
	l4gZXVaIv5F0LmbOtpi564LruECe/3FpXLZtU8oF5GwZ8EQ8NGRuEkLbsEUYs1afLy4zugiNjmt
	Qa7LmT0XCmJAb43iuuxcRIm+PbVTKOPgTBu2I=
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a725f1a5cmr6436453eec.19.1797593733857;
        Fri, 18 Dec 2026 03:35:33 -0800 (PST)
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id 5a478bee46e88-38a725f1a5cmr6436414eec.19.1797593733205;
        Fri, 18 Dec 2026 03:35:33 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm8231556eec.6.2026.12.18.03.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:35:32 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v6 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and RTC
 driver using it
Date: Fri, 18 Dec 2026 03:35:27 -0800
Message-Id: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAH8aJWsC/43OTU7DMBAF4KtUXjOVx39xWXEPxCKJx62B1GCnB
 lTl7jjtgiyIlM1IT3r63lxZphQos8fdlSUqIYd4rsE87Fh/as9HguBqZoILgxwRjiGCT+1AXzG
 9QRp7cCkUSjA3ADmgAOuF6ZG0dKpjVfpI5MP3beX55Z7zpXulfpzpuXEKeYzp5/ZGwbl3X8QKb
 lksCBxIoVHYWLSyfYo57z8v7Xsfh2FfD5uHi1jSZhstKt0ZTsaTlFbiCi2XtN1Gy0pr4RrbWq8
 k0Qqt/miBchutKs0dSdNZ7+1Br9B6STfbaF1pYR235sA7o/+jp2n6BURdUgNbAgAA
X-Change-ID: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593732; l=8062;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=IoZT39RIkktY0VDD4dsLottUz2x7iof5KutJB7ftRS4=;
 b=Bk7srK5X/Nm/tQzslZQKFO1I8MWnIZHCev5/Unj/ki0Gkx0/EmP1AsnjHl41bw5H7+2oqZKzK
 3uS0MoGpnqXAd/d+rHO4yKlTAtw853dQS0p/Oro7CXS4MspE6uLz4KC
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX+YAAs6rjGByq
 cXxYnALVblzLWLH1WiSD4haswKre52PMTeRGIXkQHJr/BM3Fji/qdjYkjaSL0YVbX3pdgyQ5YN0
 E772shMY0PPcgHqFSphFU05nZfy/JWk=
X-Proofpoint-GUID: ZEZ_yjUKYBrFnIDpoLFRRxKXdWwTMOEr
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251a87 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=s7LWJuYP5g8Eo9VhVuAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX8CVpYcZ78GDH
 d4Dy8DR0nNJOzn/ydPq4uGZl/k5Go7YB0UsCXqbm6cEjA89ftf2FAONoNtqXsmznb26woks5jnU
 lQK7IkvOwgD2oUl7mYk1tEVlVAIzLqUo+wKAY/Be9VpvSy6MTSAPZYAJu7u/fia2yosDoMdEOoK
 xTca5wlyRhAdw+9Qk1AC+T2EMGRWcES65ZmsLfVBEOFFlATD42aph2eIYRJj0fAFlytF/CAFhtB
 y9KS39XgNEWQ4JIh9gOcTexgTQ6db49YynaEVOZuHFquXlVSVjuYWurCew94q0E22QM9Gq+8QVK
 ThXzFMUZvBVTQTFOJyal2n4isEiKVwpVGhPeh0Yfi6B9ocNU5W68Eqoxyi/KTZttoZbQLlGD6Au
 YQD1kd+yb5AUWqEREE3Dk7FtAye+gMtQwLB/38HY3BO8rcPMyGH6fOzSlHb+zDMxU6H2Benv7uG
 aWGwZrNmB5CBVL7LGMA==
X-Proofpoint-ORIG-GUID: ZEZ_yjUKYBrFnIDpoLFRRxKXdWwTMOEr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

Qualcomm SoCCP battery-management firmware on the Glymur platform
introduces a General I/O (GIO) interface. GIO exposes firmware
functionality through fixed-size register blocks grouped into
virtual peripherals, including core, battery, USB-C, service,
settings, debug, and OEM, etc. These blocks require block-aligned
transactions, while asynchronous firmware events are reported
as alerts identified by peripheral and alert IDs.

This series introduces a transport-agnostic PMIC GIO framework that
exposes the register space through regmap, tracks transport
availability, and routes alerts through a virtual IRQ domain.
It also provides managed interfaces for registering transports,
state notifiers, IRQ mappings, and auxiliary consumer devices.

It then adds a PMIC GLINK transport instance that converts GIO
block read/write transactions and alert notifications exchanged
over RPMSG into regmap accesses and IRQ delivery, and updated Glymur
to instantiate this GIO client while retaining the existing pmic_glink
clients.

Also, add a new RTC driver based on GIO interface to demonstrate
GIO usage, by accessing the firmware TAD real-time register block
for reading and setting the system time through the GIO regmap.

This also addresses a concern on the Glymur platform, where no
writable RTC device is available to retain the system time during
device reboot.

The battery manager, UCSI, and USB-C altmode functions currently
provided by dedicated PMIC GLINK clients can also be implemented
using the GIO interface. Changes have been made in qcom_battmgr/
ucsi_glink/pmic_glink_altmode drivers and tested on Glymur CRD
device by using the new GIO interface, including SSR scenarios.

This primarily helped validate the function and API sanity of
routing GIO alert messages through virtual interrupts, which
could not be done in the RTC driver because it does not need to
handle alert messages.

However, these client changes are not included in this series to
reduce the risk of introducing the GIO framework while migrating
all existing functionalities at the same time. They could be posted
to migrate these client drivers to their corresponding GIO auxiliary
devices and remove the legacy clients from Glymur once the GIO
implementations have been independently reviewed and accepted.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

---
Changes in v6:
- In the pmic_gio drivers:
  1. Added a state_lock to serialize the online state update, the state
     notifier calls and the notifier registration, so a consumer
     registering while the transport changes state cannot miss a
     transition and notifications are delivered in order. Documented that
     notifier callbacks run in atomic context, must not access GIO
     registers, and must be idempotent.
  2. Used devm_alloc_ordered_workqueue() in pmic_glink_gio instead of
     open-coding the workqueue allocation and its devres cleanup.
  3. Documented that a request may still be sent if remove() or a PDR
     down notification aborts a transaction after it is prepared but
     before it is sent, and why this is acceptable.
- Link to v5: https://patch.msgid.link/20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com

Changes in v5:
- In the pmic_gio drivers:
  1. Looked up the register block with bsearch() instead of a linear
     scan, and noted that pmic_gio_reg_blocks[] must be kept sorted by
     base address.
  2. Fixed a race in pmic_glink_gio_write(): if the response is handled
     after the wait timed out but before pgio->lock is taken, the
     transaction is now treated as completed instead of returning a
     timeout error for a valid result.
  3. Documented the known limitations of the RTC consumer creation in
     the new patch 4 (remove() waits for a consumer probe already in
     progress, and a PDR down is not serialized against the creation).

- In the RTC driver
  1. Cleared RTC_FEATURE_UPDATE_INTERRUPT since no update interrupt is
     available, so the UIE/AIE ioctls are rejected with -EINVAL.

- Link to v4: https://patch.msgid.link/20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com

Changes in v4:
- In the pmic_gio drivers:
  1. Reorganized and streamlined some struct declarations in pmic_gio.h.
  2. Made pmic_gio_irq and pmic_gio_irq_chip private and reordered some
     struct definitions.
  3. Removed pmic_glink_gio_handle_alert() and moved the alert message
     debug print into pmic_gio_handle_alert().
  4. Removed the pmic_glink_gio_write_sync() helper and incorporated it
     directly into pmic_glink_gio_write().
  5. Made minor cleanups to address other review comments from Konrad.

- In the RTC driver
  1. Changed Kconfig to depend on QCOM_PMIC_GIO.
  2. Revised the comment to explain when VALID is not set but the
     RTC time may still be valid.
  3. Set the "ms_tz" and "daylight" registers to 0 when
     setting the RTC time.
  4. Split the RTC consumer creation into a new patch and added
     a mutex lock to serialize consumer creation and GIO driver
     teardown, avoiding the race condition.

- Link to v3: https://patch.msgid.link/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com

Changes in v3:
- Fixed issue reported by Sashiko
  1. Queue pgio->init_work with pgio->lock protection to avoid queuing work
    after the workqueue is destroyed during the driver teardown.

- Link to v2: https://patch.msgid.link/20261116-gio-framework-rtc-driver-2026-10-12-v2-0-b60e6fe33831@oss.qualcomm.com

Changes in v2:

- Fixes issues reported by Sashiko
  1. Updated to use devm_auxiliary_device_create() for consumer creation
    to ensure the auxiliary device remains valid until its final device
    reference is released. Also, updated to use the API when creating the
    RTC auxiliary device.
  2. Marked the USB-C UCSI message-output register blocks as writable.
  3. Made transaction preparation atomic with service and removal state checks,
    preventing teardown from missing a newly armed transaction and causing a
    timeout.
  4. Clear pending transaction opcode and buffer state before signaling completion,
    preventing PDR teardown or duplicate firmware responses from corrupting a
    completed transaction’s result.
  5. Moved the GLINK client allocation ahead of GIO/regmap registration so
    regmap and debugfs users are drained before the client is released during
    unbind.

- Fixed an issue reported by Jeff Roach:
  1. PMIC Glink GIO alert enabling was removed, as it would switch all
    notifications to the GIO channel, and the clients are using PMIC Glink
    OPCODE would not be functional.

- Link to v1: https://patch.msgid.link/20261110-gio-framework-rtc-driver-2026-10-12-v1-0-e4164178183a@oss.qualcomm.com

---
Fenglin Wu (4):
      soc: qcom: Add pmic-gio GIO framework driver
      soc: qcom: pmic_glink: Add GIO pmic_glink instance
      rtc: Add Qualcomm GIO RTC driver
      soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up

 drivers/rtc/Kconfig                    |  11 +
 drivers/rtc/Makefile                   |   1 +
 drivers/rtc/rtc-qcom-gio.c             | 144 +++++++
 drivers/soc/qcom/Kconfig               |  29 ++
 drivers/soc/qcom/Makefile              |   2 +
 drivers/soc/qcom/pmic_gio.c            | 720 +++++++++++++++++++++++++++++++++
 drivers/soc/qcom/pmic_glink.c          |  25 +-
 drivers/soc/qcom/pmic_glink_gio.c      | 588 +++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_gio.h      | 138 +++++++
 include/linux/soc/qcom/pmic_gio_regs.h | 239 +++++++++++
 include/linux/soc/qcom/pmic_glink.h    |   1 +
 11 files changed, 1896 insertions(+), 2 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

