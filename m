Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191129;
	b=xslSV/tNmFp/bzYlupHY3pqaI5UHYgp+NQyjPPcAatPUIH3BSRm2tbOB4giY1FUtmn7u
	 xFN8x/lpPWkch1eXmRl7xxV8sc83Yn7+Xndmda071ERMdsPU1ycQjzB3J1CbBmuIwRgH9
	 VdvyssKEe1gMoChTsjchJK+Bwb5C9fSMJm2OMskxlAR8DtaSBzhp8WpJB+ZYqjmLW6Uk0
	 Tj0qUt+1STSQoaSBh4jawwPUc3zcIe4oDRrD8jLE54V1IoPLDctEhAsC+HnT4SeaVx9Gf
	 MGcYRh0qILX9Xdh0TdHsOUU5ulbvvHmJc2iBQdPofFwuNqzwEzbub/codXbNxp0/sgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
	b=oCRy115V5zueiDNvtWYDF8JIi0fOteJqKODLb3UFuNYMjcMf26/2rzE7Nrd1fxdyVj9R
	 Tk37VH+NxCSEnFSqc09gLsXz0PyZtLF9uqTYsMooGYpKHgG+t4ozDB4gqPqV4CCPkqdih
	 RPypnqpKyNl34uZAuyIkjnamKJDL63GgM82Wp2Llrv6ZEjkg6NOdnZFHoMJgmii/jyiR6
	 sFA+pFerPJIp+Nfge+b1GZzLw3VB3Mtm6zBhJjMtZSiPbTgQF39i9tFSP3zkcbg3ScWvr
	 +8uVs52l8FnmqyidtAgMkAP//OHDp99YtdyPiqNFYhEmld59nhHK/aRB+ViNL+nZyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MvvDbpm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jxplADGq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59822606A31F
	for <linux-rtc@vger.kernel.org>; Fri, 25 Dec 2026 09:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59822606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MvvDbpm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jxplADGq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP879VA939428
	for <linux-rtc@vger.kernel.org>; Fri, 25 Dec 2026 09:32:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=; b=MvvDbpm+KxBf2JxQ
	TMFWhJz76JYhNvl3Kyf8xACwG90jpDsTCHYtqU6uspnlJXX3RdvTtRrj1UHGYnkZ
	I/9InxJsjVto8iKeHDCAmo2xxL0TV3cUZGTfdHi+nToeoyJRyjVVJ7mGHxXXqCnU
	3YidZVnrUtH4DvbGPu4g+rQ8N3PWLEViyiBGRsyUhXogvA8qK8p1k5sEbpwAZLTg
	1wrKfjZh1q6zovuGUy2WulsnvL5FXNv3XgL5jAnWpHWqYcVYB67hDpK3hdqjMwJo
	br2aYfm2upR4C3Luc/zv9D3HhOhAqnOHUOC0T9iY0FSunBMZNbbeWk+iYnOq640z
	wb3VPA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1ndk0q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Fri, 25 Dec 2026 09:32:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so1365437eec.1
        for <linux-rtc@vger.kernel.org>; Fri, 25 Dec 2026 01:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191125; x=1798795925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
        b=jxplADGqeJeGLwRI6IusJOWCpv/ck/TfbIXI+d5HbuKRzg8iqjwlPKdP4D6GCnBUDb
         oaOrB3BgG8/EicemAH0ttIjfUzG2OCtc/bW0+b+OOWCZRqoxNt2mIXf2XtXWHrHEvIE5
         wtDQmVCG2OyIO79pTXWuad/tER5J1ipHp8Ev8nrzzgCZ/KXFowkqPofYxhAM0aEN/J14
         L0F9uniuQW0YDPLRcZN9pPaNV9u7+oFxAzQunrUVLTHUDUoolds+DoQnQb80PJqMHnVv
         k9hKu7Xnz6FLjGyTo5hZ+c7s0iqOvApjo6WxJntqquPLMIQYB9CT5YGYANjHoTz8cq2t
         QcbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191125; x=1798795925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
        b=ziDUJf4iotG+ZmXUI309FIKwdhxGx7BPUwjzaZLs+OJzYCiWs0lsSyBorklGOzLVCY
         7wIOarWHpCTikLb6AeQWvuyWmDYqd3/+DVWfZSvfzmM7fHgnvqGgHfTCtfNC29Pgbfo3
         dL4ZuZZrjRQChm/X6mbdzU8zcGygwt7/jnd0PAlaSi6b3DrI+zy+exoknlI+dTMUQ8Xu
         eYLc9boJ9xddAMZkfNcuxvxuS/nHjdokZhTtld1j85vxDQzooMNDKqXCN3MvtIx1PhSE
         sVEyz+PXxryu3AdLAYgZMjdjd2Itzt843QsF+VjptiEmyX+3U1eNYL9rUqEQcZTnR21x
         mtgg==
X-Forwarded-Encrypted: i=1; AL+hErGCKEzVlsT6jzMonlBiaGWTlerQjyuW3UIc8kv6Sn3lFHOk2bm/WFCMoVSQbp+yfwKz6G+pZwkvev4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjyTXUKvF8r5/+X8oaO9tpUwB6GJsozCsk0EazqGtmvKyUHXJB
	zyac9z4Qa513oo+GgbQo3SW7+pzac6PRYdbyDysDoAc/MLKY/qlf8NswGSzeJQi/w5wMfJVhXH0
	YImZWaDsv+7MpB3SH2QRudgL0d/+mGp2PQehQZn+YPkcaCl5gN5K/amBRvsN61/k=
X-Gm-Gg: AZFdTZf7Dly/Vb8OETZOkMCYDYU+KyQgz5pblGR324uasG53HwjedJwgSTKa7JEIUIg
	bVGdB41Hb79eY4RA4s/MZvdlRK9Ww5Fp4Bqnh29U6LD7ZcQPeUCt4Z9gVrsVRbbgwmtyqOK1PVx
	qfLaC2WCJanjOcDSVlIuKY4jYufRNcIzZ15R4odugXFImU1xsmyenR1h1Q/wq6S9NMfRt89jGez
	YFQH/8+oyhVgVfAiz2XGR0ARV1rvGhNawx9osy0pslzLoX9MD059SCVAb/D2W6qSxTkGexZazor
	wh+7KOn51vM0aw/8Gud29s0x3cXlmwEOyEvaInI9Q4a6Zjb06O1av/1xxzeoNKMP6lqrUT7v2xg
	82iDTQAgqDhzWuwLx2ZtEUtW3xHwB1l3fkFi4JNrRgBJP2EuoGJIiED6awnT1vSa7jVm//aJwT5
	s7sjJ3FmGJ/rZeh9HRkqEmDeLRfF4axPjURz7g
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id 5a478bee46e88-38d0a314168mr11869829eec.18.1798191124663;
        Fri, 25 Dec 2026 01:32:04 -0800 (PST)
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id 5a478bee46e88-38d0a314168mr11869805eec.18.1798191124113;
        Fri, 25 Dec 2026 01:32:04 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm56020039eec.4.2026.12.25.01.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:32:03 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:32:01 -0800
Subject: [PATCH v7 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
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
Message-Id: <20261225-gio-framework-rtc-driver-2026-10-12-v7-4-732b31944ba9@oss.qualcomm.com>
References: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
In-Reply-To: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798191118; l=6106;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=swCTJJL51QY1TOhXyJcPlWKJhoP9lRrPQPgsDz2f5jo=;
 b=TuaScQTTuqot2ULe86eSxLYZbrxqAX24a3c6kUeqPo2xWkh1kq+JKKlgscYtDkXp6VwjxJRNa
 QLO0zhA9mCdAVWGz3m66ZSuyuw158SoG79AH9x8zXlb5gvvdEqiwQJS
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX2GIE2JL9hYtd
 H7O0dzc61UCpItwTcEZil/5pBPKjsHT7K4Xii7zNdEh7wSbKqCHzBe0gJJkYNncyWr5xKMl8SV/
 AerkxPp9rJSs3HpjJs4hgw7pQxy9PS4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX0EHJ77RhVaV7
 TPP5c/M3L9Yi7ujb6dIr1zh1fceItGxi94sXTAAlFhinGUwlbdprT5X9A3dDkcp5s9b20qZdcEd
 aeKCS1hrrWw+IdGxcNWlVvEzfw+f5OQNEQ8E4bgRlhIGX7Ps4FFX/pyPkv/p68YE54XfzwWhaEP
 zLBtcLXvUT1esm2+cyBitlKHeW5p6ux6WjGceEKpciNCJiUTte3oXN0cSi1Mt6dQMbDhYye447Z
 xCLiKut00wEYti9j4C+s01S1bRO/HvUKsciWGMKPlY1uADWIC68zwdenPXoHXx8BwkkrH1uMBr7
 bZyNBh1BJTRs6mnrbCPc8qfbZlTzA6v9qA9oVQUrxmbrJssbTv866B/NbzmLQyieCgyO1Im2QEM
 8r57a9RL7EsfAGYmjTNZvs9C5ofhEjOfBWWaACXvsL3NNWDDYSHQUPiwOsGrAnPh3D4w2mLSlEh
 ejhesPSOU5Xj3beySZw==
X-Proofpoint-GUID: 210Y2D3DQoLSQnMozMfhMI8u_x23tqQw
X-Authority-Analysis: v=2.4 cv=ePqGH3p1 c=1 sm=1 tr=0 ts=6b2e3815 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: 210Y2D3DQoLSQnMozMfhMI8u_x23tqQw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250037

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
 drivers/soc/qcom/pmic_glink_gio.c | 81 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 542d0edbac81..ae931e10c76d 100644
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
@@ -328,13 +332,67 @@ static void pmic_glink_gio_pdr_notify(void *priv, int state)
 static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
+	struct auxiliary_device *aux;
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
 
-	if (pgio->removing || !pgio->service_up)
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
+
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (IS_ERR(aux)) {
+		dev_err(pgio->dev, "failed to add RTC consumer: %pe\n", aux);
+		return;
+	}
+
+	pgio->rtc_aux = aux;
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -469,6 +527,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -498,14 +557,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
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

