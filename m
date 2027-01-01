Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790351;
	b=XNNkumqcNGERNKc678VOviz13uXsdOxEeMLWuH1qwSVfwwLs4HgfzLLOuSI0Gr9R9Qgd
	 8zEv6A+1vfZp39VBjpszCirw4IRJx7ab/evPa+XiEnbiSY5hXiTIRtD4g0cdXR0TSCb9I
	 Olu1xoaggKBXbCh3uOJLNQVCPK4tMHZX8fKeqTq2SGX47LiKgyyE0CJHvk6+tm4JaN7gT
	 +8liGjxweR6+NfCdNkeJYY5tVTZzlsWMIOUB1umip20ZhUDjeDiCPZXPPjBtOuFtOyRUo
	 cojhMtuUd52j5Lk2LMmvPo/OO4lfu2PRvDUKzAXfkF2Avpjh4ooBLDw9jelRimGqROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=C+MZRlKK339QCn/XPFxH+wY92eKlBWy4vM6g4a5toGg=;
	b=pXIKN4iaR2+8aHFUrserc0y7jGLVbWIxgXPgRl9iPAUnFIrk+o+TtIMZA1jOTCVErXCG
	 SrODMInxY3dEi/UBJ7SrRhFtz1xylNM/LHXJjxTlikHNKPzlGQ7u7SunbW/MwIN+IU2/f
	 HtIiOEHwzOtHM+ID+qf/mVIwaXxRGClfSahTCwbrzOAGfsXmhhMmyRcfMqlOH8TwR/1HL
	 mg6u1QNChNbc4KIf85YpUj34hbjA8cIErjbmG6Dr50DOySydnNuTRvTdoPe86hFkIHUnz
	 BJ+6S5jiJFiu/5Y/zRnIwWFD03w2EwTiV+t4Szv0CIcdHXuXvQsMgezfJ7W4VK5VL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ar7SUkx9;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441FA606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ar7SUkx9
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so60812681fa.2
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790349; x=1799395149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C+MZRlKK339QCn/XPFxH+wY92eKlBWy4vM6g4a5toGg=;
        b=ar7SUkx913coTMx3tmwEjgrmupYGMYojVi9g3D0HMilJ/w7fJirejcnqVk4kktFw6Y
         drA5kE0rlJ5xny2vDUYQRQ+xyMD/9WeumwO2Ru2ZoP9RANr7//ybm2qynA6kC49tN2nO
         YHBWKWzbHK7u0RNZ3Sjg/hbDEh8/OB/uynlctOX6WZEUCWquZ4jEtr3uK34FZR1uvtBk
         +X0KDuO5R0GZ92e0zCn4sn4q0xQ43fQd3eAS6yHQ/t6zrzxEnPwBv2N2zP2+5q15h7SI
         SMIiE5cmrE2gxDTDbvuaw+3qqH32XBIZ9zhS7nd5A6JbFJStKVhZ+kAN56kQQzpd5Ask
         nSxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790349; x=1799395149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+MZRlKK339QCn/XPFxH+wY92eKlBWy4vM6g4a5toGg=;
        b=bXwUqb2hXY0GpjZ7N/n8XGcZoBeCRGYLQpijMai8KZVdFY1xzYgppTGtWTLPRpbRTK
         OMEos+RTHsx2zUwADI9fL6dDpXV1F8jfhh+087PeCE9yslQ8vFPiYS1jwImB2ycy9lyK
         gKmUBhYwnPY1/7XTnt+0kpAF1X2X44cK4R1yzqTt/YpHJt7Ah3FOFzb5kfu71SQn7Lhs
         FIqd7tvdkbDIicXgUxyDnALZkAKfwIgOIDf0nvxnLDVHSN0YJqbTKGQDoYJ8CTtgyRIW
         Mm0oghSnyE62zelFSrxpBkgqKLMd/EPKYf3hi93CFmbjcaeNnlVxVP3mVceA6ytaJ7Hb
         l13g==
X-Gm-Message-State: AB4q+uFacKQ2t9aX5VTNPEKg1lrqyQkKYlGKB7yBKInPNsdzoC5cgPp0
	06VVPVylFzIP0QtNnDqer6aiDQolZqtdU6qlCh5zQA25DKN4j6TbnKmd
X-Gm-Gg: AZFdTZeY1L/J63lFsCVWd05XRlPOYkIpWMOPDcwrTFpyuaojtansDhKqCWSf8n5dDhL
	NBzrjMMGJLygAJailKrOdPqe+DR1OEB3pFMlKi1g1IIix3e+Ir5P41qi1NwRFTvj3A+i6jrpRax
	fI6N2bgMAeYlovj772qjubRhpHSNhTvU8flhpf3UaLIQ7Dg/1wOKzvHoxSoMhnPvdCKf/kQP0OV
	4qn6RujscmPvglKrIKZS2jM7k4dCJUDwG2vLauwJQNMFytvGZRxMqPEIZx216L/9TVqIvsilSv+
	J9lL0oHcL9P8ox65+R2oWc2qq1ktB4y9w8QY1qMx+kz40kHo0ULyRQPvtzq5ZDjjPZIIuHO6N8e
	FuTZYjZ9jKSau3rpEhX5T4frf+uZKDcdJiA0Ph0VveXSiy4H/F96G60xKWCZUnHJ4m82SQAMwkz
	gO9SnNe9O9yhSZdXE7OmkZjVpD4V4Hj2+KCyiP46wl2rON549ExNq1Ms/O79PvfQrZZmL+vYYYU
	slCviSGCOpZ1jSgbGu1uqQ1AvSr0n1G1+6DRQOg9gLlrlGa5mArhyD5jM456jrtONKI6lgs7KZC
	bnJn/45bFd6YG1pR6tFdb5zg/af6E9Y2FKeqpgDFBANJR26cL4I=
X-Received: by 2002:a05:6512:2381:b0:5c5:cee9:34bf with SMTP id 2adb3069b0e04-5c5cee937a9mr5105994e87.44.1798790349351;
        Thu, 31 Dec 2026 23:59:09 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:08 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Support Opensource <support.opensource@diasemi.com>
Subject: [PATCH] rtc: da9063: fail probe if the alarm IRQ cannot be requested
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.282-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When DA9063 exposes an ALARM IRQ but its request fails, probe still
registers the RTC and enables wakeup without an alarm handler. The 2019
range conversion dropped the earlier error return.

Return the IRQ request error before wakeup setup. A platform without an
ALARM IRQ can still register an RTC without alarm support.

AI helped review and draft the changes. A targeted QEMU/KUnit test
injected a failing IRQ request into the probe callback; no DA9063
hardware was tested.

Fixes: 5ff404d1496e ("rtc: da9063: set range")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-da9063.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-da9063.c b/drivers/rtc/rtc-da9063.c
index b56b9d9..76abdc0 100644
--- a/drivers/rtc/rtc-da9063.c
+++ b/drivers/rtc/rtc-da9063.c
@@ -461,10 +461,12 @@ static int da9063_rtc_probe(struct platform_device *pdev)
 						da9063_alarm_event,
 						IRQF_TRIGGER_LOW | IRQF_ONESHOT,
 						"ALARM", rtc);
-		if (ret)
+		if (ret) {
 			dev_err(&pdev->dev,
 				"Failed to request ALARM IRQ %d: %d\n",
 				irq_alarm, ret);
+			return ret;
+		}
 
 		ret = dev_pm_set_wake_irq(&pdev->dev, irq_alarm);
 		if (ret)

