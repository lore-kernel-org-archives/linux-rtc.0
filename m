Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593741;
	b=sUEZaXY1p6DBNLIkPmfE7Wj+JCkcXeLAsfKC4BEMqTnnRwJhGnW4xi7sAty0mgyOLTTG
	 viJ/3TnYtRaEP72PoJdd+FIWaBfuolCahA57Uj2ylwnktoVVkotR7IbrucyniSdGKXtyX
	 UYMwnlc28UGesXiCtLvAt8ipefPoOP5wcpaJN+trIKbH7e+LN616jKhRSLZqSOT802a3j
	 +q5cSlg1xWj7Tf3iXsN3CxqUMCCOPBGtgkaH5uXqGmnAk3n+ISBdKhjUlY1IOxi2K+hzw
	 qmUIwV+E8ouiA3nwRPdNzAZfnmurUdTol7GID7Hi1iXFsCLumAPnrr3TC+F2EY+RmKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
	b=YyNNkxCnfTj7cy7FOVfY9DIGKZw5DYPDIdRiYmltlmZoAxoo2Y63L6tVZDzv5zHL/KIc
	 ONiE0u2qRjDYUuKxJBs89N2Z8QmSEmwr21HerNstHQ8iBc82qigL7svEjU+IyflB4Q8UA
	 vtpS289kW/iPTTb1osVY4/hlNauawmcbe4Ly5oU9c04T2ikghsl4k75u3WcaJFcixzz1D
	 keJmXHujgB/yEY35Do5gOP7crPtVw1roxdv8Jc7IhESZ6GwvSi6fC2xv+y8EY7ltE4rM+
	 1AgDkYIrqrWwPEpdldsZXECKxT7V+XgYZInPEtVdKIpmAhDEuPeOf40TPK80Nw07gsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBlLEikV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=katggien;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550C8606A685
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550C8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBlLEikV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=katggien
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5233189080
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=; b=ZBlLEikVSqhLnVXP
	GkPyTntj/Es67TqQuFSVwX8nGSh2KFRyh8WZzTv0GQzNAoFoRD6v0Cok7/IoWD1c
	BrG6g9BYtzaOiCJD9rJavlA/ov7qWHDJ3RXni3l5V8qkEGyfTcxP7/+kJROuIY47
	YEwybOke+94uQWFzxSpIkZWcF9KQKu+yhxQoeS2dLfCxdEAm0uXRab1S8TMV/HMW
	4jnMjcM+Fyljlh9ac/jI3GNn/fb0Q35ksAitQX6EY1mRp4SxlBvDuMBht3KwwIVw
	iwo0zhxvWx6gIYv20U2WOZGCmg9Wscl9uMKiahttmUBUNuvWnL1EoBJOBtvlQXYc
	ma4r9g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3140vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:35:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2479215eec.0
        for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 03:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593738; x=1798198538; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=katggienFGu+Qf64ZeFfXSnwago/UkeD27DS3ZTTJ3a6x1D2sJcGpsj/TT5zK8AdW9
         p27LI02fhkZ37xMHSIAv3bjJj+Z+FF5lBFW5ecvVYafxNcfCFkYpk7sCEAHFwCm7m34U
         2sHir71cIImMppgbjzqyN+sgdmWsWdaX0ztVlmj2OokK3mzrV2j9Lk1Z+I2/HiV6KYlW
         M7XtzjQYpm+Z/m4TJbWTV6ijHqhDRizvHOBXjH6hhzHgMvKsAH3T6ftwBL63AeNu1LSc
         Q/OxUeArtqrB/zgXz9nGjIstj3EC+Gfs/Iahc9ZUUzeKsg073j6xHYfaO4NITfzjjDFH
         kWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593738; x=1798198538;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqkloyCA6FGYx2CdVcrCDL/Ncz4RxQ4rLMTwy4UJC38=;
        b=JWE7V288qOod2hLyVugpqw7AVkLaHTvJd8GGDF08THxs5RKmB2FSzWn5Fsb2T0Yf6L
         dbML2Lsnkidw7EAY648aqr3CW3i4lV54ZhKNxCH0fjwpP3vCQ7TSBidMbBLchGbqnrVv
         KQYF1En3M/lry1IC1k42rPlrcuFLUh4piOIdWrXfHSQe0/GFNBqh0o66K+IBqYZaz2eZ
         +W69yA7FrHwmwvGOZuInq0xhluvgVxN+t+l+I3ysLci4PHQ61zW6Ua9BEasD+2KC+y5s
         CuQtL4xuXYKgivkHrLa9fRTmYBbmTjMwj+A8y9XAXDxBo8UkrsGVmS7ttqmtrQDsuSkV
         u/6g==
X-Forwarded-Encrypted: i=1; AL+hErFZkAG6rbgaYkssq/LRUra94We6rgP9crQ91rbk5vQfIn4cQPrXZbww7ru5DQxWjS75g6wtX6QAGIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPIsC/1A0hHdbronyk3BQ4ZjL1XA4DV2qBd5CpnQW+gGCGMoFE
	uRX1Y0KmJ4YNg2/uHxmeChnky+Ym9PcLPzfUjP9zuWu6hbP5w9hFsSh49VbzZxsDr66O1R9/QZJ
	zsv8G+QMPk2lM5xbmUdkfjr3FAXGcvqP2QrI+AAbd9DWW7dynFP/NGtsLDK7sNKE=
X-Gm-Gg: AZFdTZez16oNc50rC3PvQAaqbnN3WO//RbWx6ZVEMK609y7MiW+hGL0CEsUnkk1ftZ9
	BK/SJGnu7pUw8MyUYtJ1ankq7Z5iyDMtYiNf42ChJYo/0nPv8wnKUZlAtfiY3xey/iDvLlJ8I6R
	V7oJs/Yw9/O+rIiy/DZdUGHVEoXKnCIjF0YuLn58TloR3hxMg/+8MLw6ETc9cfvSttRRklOh6n/
	pVjX9yV1UNzp5yilZzo9l3L7Jc8Fqy4PLF9xJkeeMH5gSvGq8GG+litiiy5tq/1OJudRPkgOO/x
	et65QkVUwFqtjHKwgAzILeIkVp78orFNLmVHRfMrSji6hPtiIx4zjfigS4AX631Qq+qn/xoEiv2
	tjidFps5fvZyXK53w6O1tRyhpjHNRTj7dQt98Fxa9GiqZO9wS4WVqmokRIMMubJpLi5UNw3dmyI
	Vgs0DBGHlzRMSSSXZ7Bj4Xmj8rQgyMMgC3jWc=
X-Received: by 2002:a05:7300:d4c3:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-38a726a817cmr6360392eec.26.1797593738048;
        Fri, 18 Dec 2026 03:35:38 -0800 (PST)
X-Received: by 2002:a05:7300:d4c3:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-38a726a817cmr6360349eec.26.1797593737422;
        Fri, 18 Dec 2026 03:35:37 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a7cb3c919sm8231556eec.6.2026.12.18.03.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:35:37 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 03:35:30 -0800
Subject: [PATCH v6 3/4] rtc: Add Qualcomm GIO RTC driver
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
Message-Id: <20261218-gio-framework-rtc-driver-2026-10-12-v6-3-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593732; l=7185;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=ZhmCyb9V8aHlDgZhutgzpYo13EOIXkEMig72sIqXCfo=;
 b=T4iMhn2/IN/KoWeAsP187LnOZ2WygKsMJMNZkAXmdNK1zlDi2U5ZbUMoWWMUPWZaeiMgvO6iv
 95cOaVYfbqTCqlLKxDKCoRYAXb9LR40B3vjLK4OG0xbd1XhRKfQcgC5
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX+xn32gNKp01d
 oMce6aKxXICgH2TB69aqvNcnbpBI2fbbJah5fguwafQkcYC9x5LE8i7DdbdgH7F4tRQY7Gi2gcI
 NdR7LvXwv56/e5q7VEV3/7CW+6R8CHQ=
X-Proofpoint-GUID: TbNVS0pzL44ZXUwWLmXoBnpAfBpV91G_
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251a8b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ZQGgO5RXrHoI7YDIf3sA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX29f1vg1s/VWq
 Lyn9nPZlY4N/tMWYyBkN81LPCdmJsviNmiJVSQOCktKEo+4Ol6IX4JL20AnYv8xvxJ86wnl34Z+
 WM2U6BoQZHLIuTogOIGqB3NcBbyQMuG43wO1cbZXw5pf9AhKW6Crr/gmDgDgUZYRa7A4h5+1gBz
 RfsapLvSWGJ32QNBr+bwy3d0Zfzq3UjYkjMkgyB61VInH+qEu5If/xNUszl5j6kiKSpGM2IiiXc
 q/CaYCCPBq6dVWH2TUgNCYXTTyc4GHF8uQYre3aYQdPwM/Dz4e8YSFsv37NouGRYBh5VcCF+QN/
 nPch9tCYEjssOfOakckJjuk8bEqQ6QYezNtpz4fLgkIt4EvzxI384e2hUrqjdD7bbkQY/YrCTrZ
 5MuAjJ4BQ76wnp1kTQpcOY5oPH2GU+/plGmafkNKclBPizB3ns8pnBVxqcVsWgK8B5/DJN6RkZW
 0VsUbpeDpYopeAPcTeQ==
X-Proofpoint-ORIG-GUID: TbNVS0pzL44ZXUwWLmXoBnpAfBpV91G_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180045

On the Glymur platform, the GIO (General I/O) interface communicates
with the SoCCP battery-management firmware and provides a set of TAD
(Time-Alarm-Device) registers for reading and writing RTC time. The
platform also includes registers for configuring an alarm timer and
initiating device boot-up into different power stages, such as:
charging only or fully powered-on system, based on the applied power
source (AC/DC). However, repurposing this alarm timer has very limited
value for an RTC driver because it does not expose an interrupt when
the timer expires.

Add an auxiliary RTC driver that corresponds to the auxiliary device
created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
by accessing to the TAD real-time register block through the regmap
interface exposed by the GIO device.

Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/rtc/Kconfig        |  11 ++++
 drivers/rtc/Makefile       |   1 +
 drivers/rtc/rtc-qcom-gio.c | 144 +++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 156 insertions(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..3fc264a4ff45 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1863,6 +1863,17 @@ config RTC_DRV_PM8XXX
 	  To compile this driver as a module, choose M here: the
 	  module will be called rtc-pm8xxx.
 
+config RTC_DRV_QCOM_GIO
+	tristate "Qualcomm GIO RTC driver"
+	depends on QCOM_PMIC_GIO
+	help
+	  Say y here to support the real-time clock exposed in Qualcomm
+	  SoCCP battery management firmware through the GIO (General I/O)
+	  interface.
+
+	  This driver can also be built as a module. If so, the module will
+	  be called rtc-qcom-gio.
+
 config RTC_DRV_TEGRA
 	tristate "NVIDIA Tegra Internal RTC driver"
 	depends on ARCH_TEGRA || COMPILE_TEST
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0fc2416..9cb76aac7897 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -142,6 +142,7 @@ obj-$(CONFIG_RTC_DRV_PM8XXX)	+= rtc-pm8xxx.o
 obj-$(CONFIG_RTC_DRV_POLARFIRE_SOC)	+= rtc-mpfs.o
 obj-$(CONFIG_RTC_DRV_PS3)	+= rtc-ps3.o
 obj-$(CONFIG_RTC_DRV_PXA)	+= rtc-pxa.o
+obj-$(CONFIG_RTC_DRV_QCOM_GIO)	+= rtc-qcom-gio.o
 obj-$(CONFIG_RTC_DRV_R7301)	+= rtc-r7301.o
 obj-$(CONFIG_RTC_DRV_R9701)	+= rtc-r9701.o
 obj-$(CONFIG_RTC_DRV_RPI)	+= rtc-raspberrypi.o
diff --git a/drivers/rtc/rtc-qcom-gio.c b/drivers/rtc/rtc-qcom-gio.c
new file mode 100644
index 000000000000..91326d0c64c2
--- /dev/null
+++ b/drivers/rtc/rtc-qcom-gio.c
@@ -0,0 +1,144 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/device.h>
+#include <linux/module.h>
+#include <linux/regmap.h>
+#include <linux/rtc.h>
+#include <linux/soc/qcom/pmic_gio.h>
+#include <linux/soc/qcom/pmic_gio_regs.h>
+
+struct tad_rt {
+	u32 ymd;
+#define RT_YMD_DAY		GENMASK(31, 24)
+#define RT_YMD_MONTH		GENMASK(23, 16)
+#define RT_YMD_YEAR		GENMASK(15, 0)
+
+	u32 hms;
+#define RT_HMS_VALID		GENMASK(31, 24)
+#define RT_HMS_SEC		GENMASK(23, 16)
+#define RT_HMS_MINUTE		GENMASK(15, 8)
+#define RT_HMS_HOUR		GENMASK(7, 0)
+
+	u32 ms_tz;
+	u32 daylight;
+} __packed;
+
+static_assert(sizeof(struct tad_rt) == GIO_SVC_TAD_RT_SIZE);
+
+struct rtc_qcom_gio {
+	struct regmap *regmap;
+	struct rtc_device *rtc;
+};
+
+static int rtc_qcom_gio_read_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt;
+	int ret;
+
+	ret = regmap_bulk_read(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+			       sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+	if (ret)
+		return ret;
+
+	/*
+	 * VALID is set by the firmware once the RTC time has been programmed.
+	 * However, the firmware can be configured (via the
+	 * force-time-valid-flag-false devicetree property) to always report
+	 * VALID as cleared, as a workaround to make Windows resynchronize the
+	 * time after a BIOS to OS handover. A cleared VALID bit therefore does
+	 * not mean the time was never set or that the returned values are
+	 * wrong, so don't fail the read; only dump the registers for debugging.
+	 */
+	if (!FIELD_GET(RT_HMS_VALID, rt.hms))
+		dev_dbg(dev, "RTC registers: ymd=%#010x hms=%#010x\n", rt.ymd, rt.hms);
+
+	tm->tm_year = FIELD_GET(RT_YMD_YEAR, rt.ymd) - 1900;
+	tm->tm_mon = FIELD_GET(RT_YMD_MONTH, rt.ymd) - 1;
+	tm->tm_mday = FIELD_GET(RT_YMD_DAY, rt.ymd);
+	tm->tm_hour = FIELD_GET(RT_HMS_HOUR, rt.hms);
+	tm->tm_min = FIELD_GET(RT_HMS_MINUTE, rt.hms);
+	tm->tm_sec = FIELD_GET(RT_HMS_SEC, rt.hms);
+
+	return 0;
+}
+
+static int rtc_qcom_gio_set_time(struct device *dev, struct rtc_time *tm)
+{
+	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
+	struct tad_rt rt = {};
+
+	/*
+	 * The firmware requires the whole TAD_RT block to be written in a
+	 * single transaction. Leave ms_tz and daylight zeroed, which
+	 * represents a UTC time without any daylight saving adjustment, as
+	 * the RTC time is always kept in UTC.
+	 */
+	rt.ymd = FIELD_PREP(RT_YMD_DAY, tm->tm_mday) |
+		 FIELD_PREP(RT_YMD_MONTH, tm->tm_mon + 1) |
+		 FIELD_PREP(RT_YMD_YEAR, tm->tm_year + 1900);
+
+	rt.hms = FIELD_PREP(RT_HMS_VALID, 1) |
+		 FIELD_PREP(RT_HMS_SEC, tm->tm_sec) |
+		 FIELD_PREP(RT_HMS_MINUTE, tm->tm_min) |
+		 FIELD_PREP(RT_HMS_HOUR, tm->tm_hour);
+
+	return regmap_bulk_write(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
+				 sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
+}
+
+static const struct rtc_class_ops rtc_qcom_gio_ops = {
+	.read_time = rtc_qcom_gio_read_time,
+	.set_time = rtc_qcom_gio_set_time,
+};
+
+static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
+			      const struct auxiliary_device_id *id)
+{
+	struct device *dev = &adev->dev;
+	struct rtc_qcom_gio *rtc;
+
+	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
+	if (!rtc)
+		return -ENOMEM;
+
+	rtc->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!rtc->regmap)
+		return -ENODEV;
+
+	dev_set_drvdata(dev, rtc);
+
+	rtc->rtc = devm_rtc_allocate_device(dev);
+	if (IS_ERR(rtc->rtc))
+		return PTR_ERR(rtc->rtc);
+
+	rtc->rtc->ops = &rtc_qcom_gio_ops;
+	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
+	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
+	clear_bit(RTC_FEATURE_UPDATE_INTERRUPT, rtc->rtc->features);
+
+	return devm_rtc_register_device(rtc->rtc);
+}
+
+static const struct auxiliary_device_id rtc_qcom_gio_id_table[] = {
+	{ .name = "pmic_gio.rtc", },
+	{},
+};
+MODULE_DEVICE_TABLE(auxiliary, rtc_qcom_gio_id_table);
+
+static struct auxiliary_driver rtc_qcom_gio_driver = {
+	.name = "rtc_qcom_gio",
+	.probe = rtc_qcom_gio_probe,
+	.id_table = rtc_qcom_gio_id_table,
+};
+
+module_auxiliary_driver(rtc_qcom_gio_driver);
+
+MODULE_DESCRIPTION("Qualcomm GIO RTC driver");
+MODULE_LICENSE("GPL");

-- 
2.43.0

