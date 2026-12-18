Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567323;
	b=XJP0XYfvNDQq70SeLKwWUx1VegXEw/DOhD/EB6WMHZUDS1Qn48Jjxc5u+1gI6mwtgdRv
	 z8iL1/+l8NYDmH9sx5LXvB8jxHecnlf9imAnEWz6qHtsUV2Xn9F3jmrbIUzauDrMOGbGX
	 QSDrpHpT8RMWazaT+z7UUD7Jut6ZxgVrkCoo817hnz2lVJ53BLd7H9ugDoivxTVhMrEap
	 HsF2w007MFUzUjvDtKpDpb9M01diUuy1IGsWSO3vya+Lh+NTyRRHDJwzM1ABwqdV7Pykd
	 o0w0L+EVbrceO8RFDs4bbXIdxQ+9SRuLM6ZPX+rPlBvIQupHJ1zldrP1jEuSC0Cnhjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
	b=RpSib5RncHiTD9NOtGnRKJwwZmRzOlLCFTvibOGd9OUXUvVZLJ+qHfFlO9wtiBmmfhH0
	 hj/rY2rnHePtiDPQTfybz6kiGvLvZr5CHI2tOkV2lpwZ9denvokmUKH0HTVFecLcUrkot
	 iF02Em2/kxfcKsRLFk+LGQoWuNJ18qIOCc7u96NVTCus/26xIEGR8v8Uqr2nJL7yJvjK9
	 QIV1vJuaLRDrrGm0Vp6I8p23GduTL4EC7yRbSnBQMrSMAEhsUrK+t1g4rm7EQ26cNiHAR
	 mSfHp0+oeM9Wnhf9cAwNMTpIp6e6WEPfHBM88+47Tkvsa2MKY1XZP+zcyevZsHI3ZyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g1iPWQTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f6u/kdFs";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4673606A31D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4673606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g1iPWQTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6u/kdFs
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bO602597907
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=; b=g1iPWQTEbnuMP3xK
	bwLCb/m1nomscMVpgd31UxB6FImx1QgZ9QK/Ft7343rnx/G+kwSy/nSnYdmGPIW4
	Qzsu00WtddGdNAlGrX+WiK1/5KJFz1IcMUW4Tr8flvIVqxHgRKF8nTlEffs1JPG7
	4qxH2wyewVFFr7WAKUHaI2os8KbbKPtbr0gVKgiSvvfNL2Wtg0abHe5gxvB6VgPc
	5Fk/V1rCx6D4TWfHKYj2KQwpQKSn1phgB2qGBOsodQ0g9hCYrWx0SKbAWjkJClyh
	s6LG08j3Gtf6YJUCpv8GBPYLBETRjCaePaYSQ9Qt7NKRMlCNz9p4g3g/CRm8bU/K
	09l6RQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunuxbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:15:22 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3580487c88.1
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567321; x=1798172121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
        b=f6u/kdFsA2yd8KjwuoRVcv7JCUYDJOLhbASzR+9xr36xWGUEJn4ZkrpPtc81P7oh9D
         XQ2HdE8+iOA3HaZC/zbp+0nW7T4+MeLGXPUZO5I/4YK3Uy3pSAK8KZr26fnEwm9AnxRF
         8NFt5yIlRMTJ+BMlnwzAak3QfIY0Fzu2lDyhCYY2FN7/DnBYI3mETwCDse+mZhuswH/B
         lehFD25+R+5fE7jzuJzEXKiZ8r/PZ3tH5cLqH3k0MHQUG7kSJLQHqzFBRyV80JncWvQi
         n7xyxxh/JzXj3rmDOVdJ6Im/tO+jXQkU2englTQm6hZz0nV+z2hh0Pu0GvzE9Hml5vkT
         jmBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567321; x=1798172121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
        b=h+aoESR5s0yfhmUbn/vduK/bMhVlz6iDcjjXCR+l0ipyuKF5gCDAQkp4a93PcAqYd0
         hzimpiOOgVKEYm4TJkJyqghZoFd7wbmriZY8wym2gwJHm/WnIkfa5T+V4ogUhj4L5TrO
         C6KrW1cMnmhpIO2tK5eETiewH7iiqra45dFthJVS7rFakYAK8tXPVYFeYy5xnXBlXjDB
         +ifZ6F6AZ1j4WiBoBSJhaJSFtrcxjANn2m0G4YAgQyYeSl2u/F5m9/nklAjvCLRfYnJ3
         O2hV+ceorfk0gKJ80BzhyjrZU6XvGCZ+JDt12VZNNWdWPFsMn/PhdnNeuTo8Uq0sYexv
         fwKQ==
X-Forwarded-Encrypted: i=1; AL+hErE8sFYXpiOIRo4nedTqiPI5J29hew3n1A6ZFti0YfkUqxn4bH5r4ZFrGbn9CIEViIxvNMbKPexjBj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA9tRR+7HwJ7+xTqJGfp0BJdKsHjOY990hNSNlbNr6pT13jjmf
	fhvXfH3UmMbNFo/8eAcMSER1B85lwsZe7bEfFaGWp0yCGNj8d66/O2nazgr7vUFW+PgL9AZvefr
	SHQtOYU7yJ5FqiDBDaOpseheIcI8UpYEyQWhsHiXNt51SYwAVYl0oyozBONZ4e64=
X-Gm-Gg: AZFdTZd8QuEnYgAsIa0j4v1gmgUi2YO64G13qFrUggj7fTG+3uXDwvyYKyPosHUxYzf
	KOmpbcEvZvPQJWKT1/fNdUYnXq+BzhAW6PkoH0MIDpxnAbeWwgVUqFM3E6lee8+cIKeF2AIeJmp
	Wg20xAVwvUM1rlBYfc83Tnnl1O51CnaDjLSDnmeTIpbYZLHmr/ptkOCifdVI8wBlUchxAWUfPFk
	esrgDfH9zCap83TkhRYN7+bl/9wAjM0OWRxD1kwBvMJ/5YFvCIMSaj/Jg25sIkyh7hrLCcqA3CQ
	gLHd21QaPWhgKNPLafaN4J1T2ojbWG8Y8fCoIv4GAk7RqxMSxl255yrx2M4elIRS8K7pN7ooofG
	d3a0C+d+uJhD6KrE1tZtfrmaJriNlFnKfZEkcKtenwOg7aadNDIUy3U76MmhlNVeCbAjq39ZcK8
	7xHMdQEdCEKNtXqB5MdFUrgFNPlhT5KuqQGnu6
X-Received: by 2002:a05:701a:cc1a:10b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1bc0c202c2cmr3803654c88.29.1797567321288;
        Thu, 17 Dec 2026 20:15:21 -0800 (PST)
X-Received: by 2002:a05:701a:cc1a:10b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1bc0c202c2cmr3803606c88.29.1797567320311;
        Thu, 17 Dec 2026 20:15:20 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm138587c88.13.2026.12.17.20.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:15:20 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 20:15:14 -0800
Subject: [PATCH v5 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
 the service is up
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-gio-framework-rtc-driver-2026-10-12-v5-4-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797567313; l=5967;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=SGk2oEPBTpKyeHxXJ2Wd1k95+oyi4vyPhEEIKGx+jaE=;
 b=t6FWOF36pDDlheF6wxccAYGWYAQaM8qmNXzoKUe0KrFpqvttqhh5w6UCcnkOtty1vRWjCWWb6
 yzQEgFUN8PWBVKwvXlGWWbE0odlP3H0IHBE+23DEgYEyLDve77B+n+d
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX6d44Y1qnjSLA
 Tj9oZ05bxfGuV1KNlw6zZxKBKnhG4FK2bnMX0dvd243csWH4EZ7/Au40uHMUP58txWbIHnsZVrh
 gbi5tJgdy3ZsyUIcc/wuuEAfvPKJ8qs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX2QzA6eZ3o0b8
 r/prJDns9XZ2/N5CTQVjWVMpvefLK4h9J5VnOMiRvMOSqlYbT2OO0hZ8ctTWPAbHIB/Hb77T9m0
 BSoQ7XU9UeFsEpKvdQZPm27rWoynpougIE1FZTL3qMsQCQd1eJ3mMOBunElHRQCxs/x/nxkwnj4
 faf4Y/Ry3CoRVm576d8aVMpiwHYEXKa3R9QM8aCQL2FpgOidzdWPbw4UFUWa5cIeAcq82Vm45cL
 2fqJWNqJ5sGo4yltiCN1Idyj/H6NtYakkUF15HoPfqFSILJ3NZxJXvK8jgi6580fiFyDbz7JNe7
 GRmhowAohZO6M9KpAt+vV1NZm4SyYVvO1hgw9VS+dfsMc2NXuSDQTkxes1+2bJWJwc051ZnW6Zz
 kl6hLckDjjEbcf1TtbfeF8JzdS8pqqk0ES5oLSHFSNnEEFlQOKpGCbcEPrsSwfJQqaBK24dVmip
 c0o9KShoD0IGfUzYoTw==
X-Proofpoint-GUID: tsXo8i6D-l7RC1FomzrLZQZvtGRW9hTH
X-Proofpoint-ORIG-GUID: tsXo8i6D-l7RC1FomzrLZQZvtGRW9hTH
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24b35a cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016

The GIO RTC is exposed as the "pmic_gio.rtc" auxiliary consumer device
of the GIO framework device. Create it from the init work after the
PDR service comes up, so the transport is ready before the consumer
driver probes and accesses the GIO regmap.

Since the consumer creation may sleep and runs outside pgio->lock,
serialize it against pmic_glink_gio_remove() with a mutex that remove()
holds while setting @removing, and re-check @removing under it.
Otherwise the init work could pass its first check, let remove() bring
the GIO state down, and then still create and probe the consumer while
the parent is being removed and the transport is already down.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_gio.c | 76 +++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 50aaf87c0087..0dcc8ec20062 100644
--- a/drivers/soc/qcom/pmic_glink_gio.c
+++ b/drivers/soc/qcom/pmic_glink_gio.c
@@ -11,6 +11,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
@@ -103,6 +104,7 @@ struct pmic_glink_gio {
 	struct completion ack;
 	atomic_t alert_pending;
 
+	struct mutex consumer_lock;	/* serializes consumer creation against removal */
 	spinlock_t lock;	/* protects the transaction state and flags */
 	bool pending;
 	u16 pending_opcode;
@@ -113,6 +115,8 @@ struct pmic_glink_gio {
 	bool service_up;
 
 	struct gio_write_req write_req;
+
+	struct auxiliary_device *rtc_aux;
 };
 
 /* Must be called with pgio->lock held. */
@@ -316,12 +320,61 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
+
+	/*
+	 * Create GIO consumers after PDR to ensure the transport
+	 * is up before consumers use the GIO regmap device. Hold
+	 * consumer_lock and re-check @removing, which remove() sets
+	 * under the same lock, so no consumer is created once the
+	 * transport has been torn down.
+	 *
+	 * Known limitations:
+	 *
+	 * - remove() takes consumer_lock before it sets @removing and aborts
+	 *   the pending transaction, so it waits for a consumer probe already
+	 *   in progress, and that probe cannot be aborted in the meantime. If
+	 *   the transport is removed without a PDR down notification while
+	 *   the probe has a GIO access outstanding, the firmware never
+	 *   answers and the access only fails after PMIC_GLINK_SEND_TIMEOUT,
+	 *   which delays remove() by the same amount (more if the probe makes
+	 *   several accesses). Nothing else is affected, the removal just
+	 *   stalls.
+	 *
+	 *   This could be avoided by setting @removing and aborting the
+	 *   transaction under pgio->lock before taking consumer_lock. That
+	 *   would, however, allow a consumer probe that already passed the
+	 *   @removing check to run while remove() marks the transport DOWN,
+	 *   so the consumer could be created with the transport down. The
+	 *   stall is accepted instead, as it needs remove() to race with the
+	 *   consumer creation, which is rare, and it is harmless, whereas
+	 *   creating a consumer after teardown has started is not.
+	 *
+	 * - A PDR down is not serialized against the consumer creation, as
+	 *   pdr_notify() runs in atomic context and cannot wait for a probe.
+	 *   This only matters when the service goes UP, which queues this
+	 *   work, and goes DOWN again before the consumer probe is done, for
+	 *   example when the remote processor crashes right after it came up.
+	 *   The consumer is then probed with the transport down and its
+	 *   initial GIO accesses fail with -ENETRESET (the pending one) or
+	 *   -ENOTCONN. The consumer is kept, as @rtc_aux is already set, and
+	 *   works once the service is back up. The race is considered rare
+	 *   enough to accept. Consumers must handle the transport going down
+	 *   at any time anyway, through the GIO state notifier.
+	 */
+	guard(mutex)(&pgio->consumer_lock);
 
-	if (pgio->removing || !pgio->service_up)
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (!pgio->rtc_aux)
+		dev_err(pgio->dev, "failed to add RTC consumer\n");
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -464,6 +517,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -497,14 +551,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
 {
 	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
 
-	scoped_guard(spinlock_irqsave, &pgio->lock) {
-		pgio->removing = true;
-		pgio->service_up = false;
-		if (pgio->pending) {
-			pgio->ack_error = -ENODEV;
-			pmic_glink_gio_complete_transaction(pgio);
+	scoped_guard(mutex, &pgio->consumer_lock) {
+		scoped_guard(spinlock_irqsave, &pgio->lock) {
+			pgio->removing = true;
+			pgio->service_up = false;
+			if (pgio->pending) {
+				pgio->ack_error = -ENODEV;
+				pmic_glink_gio_complete_transaction(pgio);
+			}
+			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 		}
-		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 	}
 
 	cancel_work_sync(&pgio->init_work);

-- 
2.43.0

