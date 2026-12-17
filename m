Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508338;
	b=t+E59ltBm28fvn0ba4LooEyE2b8DSdd3Gl/45Hc1lTJxia1NaTqUYXLv8h48oz5npQLS
	 85XYoh0FPGxMKzyHIim4b2ZCHX4UseQDxJ0fKfYiO9jOI9GKHFw322jaWIWzkQyydyaLX
	 m9q8WGo/YWdxJsyQG/3O8Lk3H2ol2WlKMuBQsjBOVhd4fgNToAKrkpQCcQke9yMuyhu64
	 Hu1AXuBIL9eBoVmUH0btBhoe7s1zRmEPRs4L/gnwf1TE45P4u0slmazuZv6u+AhmmylGo
	 qnN1KTrrSVOssqWg8Ruscroi3zgn5+zkcuqU4oIXK350lZaPEd9Ss7y2fo9ePQCxjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
	b=oLithti1d2Nu7vZG19XpXXeoziXCo+piezX02eekYC19JTTB1Jfs20h4m2Ff6kc+3/DS
	 HLp1QkIMoox68FGHKPcK+wQjDjAwRAZDr2UnMkRAEro5G1VjaVoyGbH9u/fRzh68OM54a
	 LANU9ineEBeQpAZikBjQfyIXCBe1QmD+cLTYGmSJX0Srg16/L2CT67XjPAOJdhKPsuB2L
	 v3hsN4Mp6M9Y91VFH+LQk+sF7Gb0hC2g0tMxoaj/gFxZf8GRGXBqZoh3vEQ5PYu0v2zed
	 XVlruMBU4sLdX/AL+d0Q6l6WgHPOGH+/7IR3XqF/Di31vV6H2LcMxqiwBERVY+zI8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lTicy0Rx;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678C0606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 11:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lTicy0Rx
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com [209.85.208.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 51E463F937
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 11:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797508329;
	bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=lTicy0RxVKL/fKaeEBMDmAm1GGhLDSRQEIyae4VGehGyioFxry1IfwLtFL5ZwLE1g
	 daNU0NdyrmtGELeXQVGZjDU4ZMtpVo5ryXT1o+StiK8lB4SDR9XJdfPgMK4+8o1eBw
	 tWlZO/uweqJoB1rkDPwXU4p7E65OgHzRKO1tSC84febY1WGIBoN2mgfvvurWrnekfx
	 V1LaqnNbfTTs5za2Eh4fDiQc+bJQo5094qUHAuII8RxsGCtpPlAtDuaqAhGJcdGz8x
	 pQbN9hbXWbf0Od9ai0xdw0lnmaEZEidHO8t2BpTNInrFtrleEIiAVuREFmL8uc8hqU
	 TNAVOd9Da5FGDIpRoXXVlrvun0QJrRroZMszsMZF2zaNy3SXNdBlNA7SpEYR4+tZyB
	 Ep8mXn2cJFzgANXdIpNmpNsZGMoJTc2nZDAZ4pUlm/mR/UWXZZcEQOu9zyZ1AbUdgs
	 uAVYJdLa+V9uO6fX63RzU+BTr204laFY7cc8q/4UTiwrM19QWaG20kOyqb1Wd/IfJ9
	 nk1Dw5gnneFfxKle99mTrzeU/Ws69/17fmd+BWkXcInDpn4RVVIldewcJdmCInGmFQ
	 zL/+qubMvuxCS7+ql9OjrCHhyAwr6tAD5jY3udYB0fVQOx7/zp97LDyczzss5yjRZa
	 BQHNWKQKSbYmX8dy6E32dKYI=
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3afee43bd48so3011321fa.3
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 03:52:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508328; x=1798113128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3wVcGGhlhStcRL0Du6JRzbauPa0XBn2nuhxm5UOT1fg=;
        b=s6qQyZ1cg8koJkmvrdruHQNHzotZwDkiyKfYBBFvKieAGDAHL+KU8HGzSWZSa6FP20
         T1ZcY0bGuy9spBG9NwgrCKLGFsrCobgAiTdwq7tTxFfgsgtJcDWPyzFXFQSk7sEbDct7
         i4eDfAG3W/K8QzhPswiHDt1iX3RD/lhFNWlVXS9/yxiKs8Zsp1u2g3tFdDkQ260lfp9m
         2csCpD0KS+5zHwKUQD1yQkuE0AGD5HWRB0vJq+eVh8NOpyC7tJSzvn7mxu6FyGqSDvCR
         FcLxerbl3+UERf+Iir7g+TcKS9Lr/dEOIu4h8mZmIQhSOuCeTAgBsWBHOuMhk6pQa4CI
         Zcwg==
X-Forwarded-Encrypted: i=1; AL+hErHupyybVC+OSxrn3c7d2xJ/u+czdo7svLiQu5vZAT8leCl106SQrMQqSYfrbPl3Z6BWoz1NWYhDOxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH785lpB1CJH4tHzxcTx/U70ynyAmXjQBym4OpIAT+HxdGhXjdb
	iHwPV00jh93jzZxUNDLmU9c+zNztQphi3e9wnkazXvRDRHa0pkGqK1RAVzUk6T3/hL1k/3s17e7
	R/FlTTAkLSJyp7PJfo8MxnK3S5CzCc6IoVZTQbbS90lRW4YUC/GtsXehyukW018HBcWdXaVBR+s
	XFYQ==
X-Gm-Gg: AZFdTZdCz9x4qoCrXC2BqQsg7t9yBuf+1JEmpZAEwxEZsp4DKfi3M3z7qjp/bcE62TW
	CcRfe6+TVTFAfU5infiXgdbQZiXlBoRlZsn0L3ex0Q1n2gIaAHRUMBYOvLgzUq8La8PdGYwH+5+
	Y0kJUVxE91n6osJBhUEnBUmaD+lB3wo76Ag+ZEtYB8IeN8Dxc5mhIDpSKUxMZMbpRE0LB4ufUhE
	16paIQ7M4eW9x2zB3SWICQIp7jyDhtSV1No2SyVnr78Dl3cFWiSeU/ZO5dhGHO+Vsek9BjhpxY5
	qQZRyfm86fHHT3DwVEjr+gM3uO39VLqnzwzyO1dQLv47Y9kSi71tOJ2ZIAOwjOfGzecyhXjzHqY
	w6ITqiiqxlA8prjci9shvttZF/JgWoIA8KIKL6yrR3XakfW6aiRXPurb0VmGkiJiT+kDp9HJoZy
	ZFI1Hzt4QlFMhhvwN5joFNITIo5SNjWl+tROOgZIzG1wCWDErO9J9GmiXbc/htqUz7wjLCvrBkt
	RB15qOWpFmf
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514701fa.2.1797508328633;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
X-Received: by 2002:a05:651c:a32c:b0:3ac:429f:6d99 with SMTP id 38308e7fff4ca-3bba1c52ff7mr4514641fa.2.1797508328150;
        Thu, 17 Dec 2026 03:52:08 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc43bd1281sm351711fa.31.2026.12.17.03.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:52:07 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krystian Kaniewski <krystian.kaniewski@canonical.com>
Subject: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 12:52:04 +0100
Message-ID: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On boards without an RTC battery, RTC_CALIB_RD holds an arbitrary value
after a cold power-on instead of the reset value 0 given in the Xilinx
RTC driver headers. On KV260, 0x001fffff and 0x001fffbf were read, i.e.
max_tick close to 0xffff. Since commit 07dcc6f9c762 ("rtc: zynqmp: Add
calibration set and get support") probe programs the calibration only
when the register reads 0, so such a value is kept. The RTC then
increments its seconds counter about every 65536 cycles of the 32768 Hz
oscillator instead of every 32768 cycles and runs at about half speed.

Keep a retained calibration only when its max_tick is within 1% of the
nominal value, derived from the rtc clock or the calibration property,
which is far beyond crystal compensation, and program the nominal value
otherwise. A calibration set through set_offset within that range is
still preserved across reboots.

Fixes: 07dcc6f9c762 ("rtc: zynqmp: Add calibration set and get support")
Signed-off-by: Krystian Kaniewski <krystian.kaniewski@canonical.com>
---

Notes:
    Tested on KV260 with this change backported to a 6.8-based kernel: after
    a cold power-on without a battery, probe reported "Invalid calibration
    0x1fffbf, setting 0x7fff" and the RTC advanced 60 s per minute instead
    of 30 s. The mainline version is build-tested only.
    
    The 1% limit is a judgement call: set_offset accepts any max_tick from 1
    to 0xffff, so a deliberate offset beyond 1% would no longer survive a
    reboot. Crystal tolerances are in the ppm range, so 1% leaves a wide
    margin while rejecting the observed values.

 drivers/rtc/rtc-zynqmp.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-zynqmp.c b/drivers/rtc/rtc-zynqmp.c
index 5bcb7536e973..9d063b9c1fa9 100644
--- a/drivers/rtc/rtc-zynqmp.c
+++ b/drivers/rtc/rtc-zynqmp.c
@@ -44,6 +44,8 @@
 #define RTC_FR_MASK		0xF0000
 #define RTC_FR_MAX_TICKS	16
 #define RTC_PPB			1000000000
+/* A retained max_tick may differ from the nominal one by up to 1% */
+#define RTC_CALIB_TOLERANCE_DIV	100
 
 struct xlnx_rtc_dev {
 	struct rtc_device	*rtc;
@@ -273,6 +275,23 @@ static irqreturn_t xlnx_rtc_interrupt(int irq, void *id)
 	return IRQ_HANDLED;
 }
 
+/*
+ * The calibration register is kept across reboots and, with a battery, across
+ * power cycles, so a value set through set_offset survives. Without a battery
+ * it can come up with an arbitrary value instead of the reset value 0. Keep a
+ * retained value only if its max_tick is close to the nominal value.
+ */
+static bool xlnx_rtc_calib_valid(struct xlnx_rtc_dev *xrtcdev, u32 calibval)
+{
+	int max_tick = calibval & RTC_TICK_MASK;
+	int freq = xrtcdev->freq;
+
+	if (calibval & ~RTC_CALIB_MASK)
+		return false;
+
+	return abs(max_tick - freq) <= freq / RTC_CALIB_TOLERANCE_DIV;
+}
+
 static int xlnx_rtc_probe(struct platform_device *pdev)
 {
 	struct xlnx_rtc_dev *xrtcdev;
@@ -280,6 +299,7 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 	u32 pending_alrm_irq;
 	u32 current_time;
 	u32 alarm_time;
+	u32 calibval;
 	int ret;
 
 	xrtcdev = devm_kzalloc(&pdev->dev, sizeof(*xrtcdev), GFP_KERNEL);
@@ -352,9 +372,14 @@ static int xlnx_rtc_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = readl(xrtcdev->reg_base + RTC_CALIB_RD);
-	if (!ret)
+	calibval = readl(xrtcdev->reg_base + RTC_CALIB_RD);
+	if (!xlnx_rtc_calib_valid(xrtcdev, calibval)) {
+		if (calibval)
+			dev_warn(&pdev->dev,
+				 "Invalid calibration 0x%x, setting 0x%x\n",
+				 calibval, xrtcdev->freq);
 		writel(xrtcdev->freq, (xrtcdev->reg_base + RTC_CALIB_WR));
+	}
 
 	xlnx_init_rtc(xrtcdev);
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.53.0

