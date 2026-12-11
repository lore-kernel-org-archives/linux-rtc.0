Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979015;
	b=oWjczMxc7mU5JKXi2r58guRyE8lUrstGg42pyQwMlPMaUoHckzgWOGRP93oz2VT3ceZc
	 fmrjFBPjwA6C6+wWJ8uvQlWRwBcrw23/ShGh0J6F4eZyZe1NH/cAb/TKw7L0xGyDRd2MU
	 VojRx31oo0/hLoXFfrJeAmNodaXFQ+0g9RsCOeX0ULNIffV09DhyyVROB6GexKrqGXmRs
	 DijlJ2OUV2ILmLIhanqhVXqRrt39Hyzo9i8ljnuhQTKLyvSQmV07wrRR+C1mvTsjm2Dgc
	 Y3nHBeNobeJ6RuF/1mrhSu2ZY7RLN9bveFbLi4FvIQvUhmdIXAh3w3JGsAxp4ADC/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979015;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=hca1dyjbbea93tBs9bwnic8WbA3Idlei96ht21GAzO4=;
	b=3RV53jKLRPwSyP+WhU+wB7lXomw9Fj5XQ6BCdMPESUWe3RY6MI1gCSftx9QsXCB84kdQ
	 KN426QhyvS01yIeuNtVFH5IkOss/K4ljtuesB+LKvQF/uVkx+HUElFw5Kw4L/Z3H36pee
	 RDz4pBmKelh9/C0VYozlf7Ow65baDcV01bjV1UXubbh0a3IHel1f1sSdwhCFUDNM3Yd62
	 YAfHtRrntm0aP8Pxuu/DUmwnqBeOhNjTNlvxMNq8UaxIFN6nI/R5DH+6GExqjEkmIF524
	 XUmat+SlIPmx66/i3IVMdilUzZBOKMcnhhmODzr066pSSDMd9TrhVj92KJALz4boftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=JAZQhGxr;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D33D606A695;
	Fri, 11 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D33D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=JAZQhGxr
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7094f698d;
	Fri, 11 Dec 2026 16:50:09 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: CL Wang <cl634@andestech.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rtc: atcrtc100: initialize the alarm work before requesting the IRQ
Date: Fri, 11 Dec 2026 16:50:06 +0800
Message-ID: <20261211085006.452223-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2644ba93d03a1kunme5634c94cdb23
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkxMVktIGBlIGU0aGENIH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=JAZQhGxriVPYsoV5aOXch99Nd20edRAmTgZONqA8o0v28ciJIslG+DomE+6DayfyYZArEdU7bH5TA1QJQhqSWPIEjrenysnkXFoxDzXWq3PvgKZXMxFo0tXjhgWfIUjD3IAq1c544TOU95ti5JlgBIq/MKln8M7EXmbaKI+bgCI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=hca1dyjbbea93tBs9bwnic8WbA3Idlei96ht21GAzO4=;
	h=date:mime-version:subject:message-id:from;

atcrtc_probe() requests the alarm interrupt before rtc_dev is allocated
and before rtc_work is initialized.  The interrupt line is live as soon
as request_irq() returns, so an alarm status left pending (warm reboot,
kexec, or a wakeup alarm) enters atcrtc_alarm_isr() with rtc_work still
zeroed and passes it to schedule_work(), which warns in __queue_work()
because the work list entry is empty and drops the work.

Allocate the RTC device and initialize the work before requesting the
IRQ.  rtc_dev is devres-managed, so the later failure paths release it
unchanged.

Fixes: 7adca706fe16 ("rtc: atcrtc100: Add ATCRTC100 RTC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (c03c1a14507d, KASAN + lockdep, x86_64 QEMU, driver
built against that tree, virtual platform device with a memmap-backed
register page and a synthetic alarm IRQ): with the probing CPU held for
3 s after request_threaded_irq(), the unmodified driver hit
WARNING: kernel/workqueue.c:2432 at __queue_work in 3 of 3 runs (the
call trace contains atcrtc_alarm_isr); with this change the same
trigger produced no warning in 1 of 1 run and the alarm-clear work ran.
Builds without new warnings (default and W=1) on v7.3 and
checkpatch --strict is clean.  Reproducer available on request.

 drivers/rtc/rtc-atcrtc100.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-atcrtc100.c b/drivers/rtc/rtc-atcrtc100.c
index 25183331a158..2b77a945253c 100644
--- a/drivers/rtc/rtc-atcrtc100.c
+++ b/drivers/rtc/rtc-atcrtc100.c
@@ -301,6 +301,14 @@ static int atcrtc_probe(struct platform_device *pdev)
 				     "Failed to get IRQ for alarm\n");
 	atcrtc_dev->alarm_irq = ret;
 
+	atcrtc_dev->rtc_dev = devm_rtc_allocate_device(&pdev->dev);
+	if (IS_ERR(atcrtc_dev->rtc_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(atcrtc_dev->rtc_dev),
+				     "Failed to allocate RTC device\n");
+
+	set_bit(RTC_FEATURE_ALARM, atcrtc_dev->rtc_dev->features);
+	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
+
 	ret = devm_request_irq(&pdev->dev,
 			       atcrtc_dev->alarm_irq,
 			       atcrtc_alarm_isr,
@@ -312,12 +320,6 @@ static int atcrtc_probe(struct platform_device *pdev)
 				     "Failed to request IRQ %d for alarm\n",
 				     atcrtc_dev->alarm_irq);
 
-	atcrtc_dev->rtc_dev = devm_rtc_allocate_device(&pdev->dev);
-	if (IS_ERR(atcrtc_dev->rtc_dev))
-		return dev_err_probe(&pdev->dev, PTR_ERR(atcrtc_dev->rtc_dev),
-				     "Failed to allocate RTC device\n");
-
-	set_bit(RTC_FEATURE_ALARM, atcrtc_dev->rtc_dev->features);
 	ret = device_init_wakeup(&pdev->dev, true);
 	if (ret)
 		return dev_err_probe(&pdev->dev, ret,
@@ -332,7 +334,6 @@ static int atcrtc_probe(struct platform_device *pdev)
 
 	atcrtc_dev->rtc_dev->ops = &rtc_ops;
 
-	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
 	return devm_rtc_register_device(atcrtc_dev->rtc_dev);
 }
 
-- 
2.43.0

