Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984959;
	b=vw0+duqEx8oGUs+7/vMWMINnsiyhRQnYwcfuCGWax21Qv2agacJHXvK0ivKCdzTRdRCC
	 PgQVhWvzDTgiKS5w0zBoARdOebcWFLpDDe2C8jpQIgyMfQeDfFFLFaqEPnumZFLDZ77tL
	 oEZ7ZqUdJ0gn9LzeqYXGYOpoftVFm/MG5EeAStPSYZ6WoPN4q4Qq5vYT91zsgRMzKc3MI
	 hRWsNnPGry2VySTQW6xRcnKI2wL2ya3TykJr+w8r97USG6vOce+C0tuMCAj4mrS9n+5SU
	 53899JVvdFH6yaCUn0Zo2oDlBu/PoPOi2PA6kEfkeWxL67ELCvkmgiTcI61CP8VQLxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984959;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=53/4EDElBLSsWixV2IUOgKH8R6UmwndxTZsB5gors3U=;
	b=ovefDGHDa/ySIsF3/kdPJnyeMeYiuhLCG87KzwNnD2knHPCESRJo6jnd/uG+7270pqjb
	 ZEFeLOYTwYPR0u7KPt+3Oh9ZV07LEPWdun9eZNznCrQ5HlwqwsC/QzNSKj69ckgpIKrwk
	 lNbAxBCWRTW4f+pFM3VnKWkvJDbQT/4oct+IZxn28ZyRrg7Eyns9tZ2NvmSHLtPtH4xfd
	 CMn4WBwkM+LuIH1urIC6R4fx10HzCncw3vRyT6jrq3CsYgDRuAA7P8+NzLL0z4UFRoBvE
	 YWCC0wwRbtg03tt3ycKUNnzkvM8ohEdBJQuAbd2H531VRlaqAVRZT0s2vyW6j1t6F/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MOU81X5n;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CBD606A325;
	Fri, 11 Dec 2026 10:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CBD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=MOU81X5n
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7098f03f9;
	Fri, 11 Dec 2026 18:29:14 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: CL Wang <cl634@andestech.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] rtc: atcrtc100: initialize the alarm work and ops before requesting the IRQ
Date: Fri, 11 Dec 2026 18:29:07 +0800
Message-ID: <20261211102909.714942-2-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-262945@kernel.org>
 <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa264a65fa903a1kunm6ca818cfd5947
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHxpMVhkYGEIZGRpIT0lNHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=MOU81X5n31gCYCxaAru1VQ2OoJa1AFrIRQoXJqGDwlPAUapMxGnaierA6jvpLRyEBKPHImFvDxF3ptSjRI65ThM8ZMWSNVjVOctle3nnhEBn10fDu972CGdvwXGmqxwTpnT8PsXSYCoNX6jTMGN4ZgO5+gRsK9RLgJracN26h+o=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=53/4EDElBLSsWixV2IUOgKH8R6UmwndxTZsB5gors3U=;
	h=date:mime-version:subject:message-id:from;

atcrtc_probe() requests the alarm interrupt before rtc_dev is allocated,
before rtc_work is initialized and before rtc_dev->ops is assigned.  The
interrupt line is live as soon as request_irq() returns, so an alarm
status left pending (warm reboot, kexec, or a wakeup alarm) enters
atcrtc_alarm_isr() with rtc_work still zeroed and passes it to
schedule_work(), which warns in __queue_work() because the work list
entry is empty and drops the work.  rtc_update_irq() can also schedule
rtc_timer_do_work(), which reads rtc_dev->ops concurrently with the
assignment.

Allocate the RTC device, initialize the work and assign rtc_dev->ops
before requesting the IRQ.  rtc_dev is devres-managed, so the later
failure paths release it unchanged.

Fixes: 7adca706fe16 ("rtc: atcrtc100: Add ATCRTC100 RTC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/rtc/rtc-atcrtc100.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)


Tested on v7.3 (c03c1a14507d, KASAN + lockdep, x86_64 QEMU, driver
built against that tree, virtual platform device with a memmap-backed
register page and a synthetic alarm IRQ): with the probing CPU held for
3 s after request_threaded_irq(), the unmodified driver hit
WARNING: kernel/workqueue.c:2432 at __queue_work in 3 of 3 runs (the
call trace contains atcrtc_alarm_isr); with this version the same
trigger produced no warning in 1 of 1 run and the alarm-clear work ran.
Builds without new warnings (default and W=1) on v7.3 and
checkpatch --strict is clean.  Reproducer available on request.

diff --git a/drivers/rtc/rtc-atcrtc100.c b/drivers/rtc/rtc-atcrtc100.c
index 25183331a158..a91a069c8bb8 100644
--- a/drivers/rtc/rtc-atcrtc100.c
+++ b/drivers/rtc/rtc-atcrtc100.c
@@ -301,6 +301,15 @@ static int atcrtc_probe(struct platform_device *pdev)
 				     "Failed to get IRQ for alarm\n");
 	atcrtc_dev->alarm_irq = ret;
 
+	atcrtc_dev->rtc_dev = devm_rtc_allocate_device(&pdev->dev);
+	if (IS_ERR(atcrtc_dev->rtc_dev))
+		return dev_err_probe(&pdev->dev, PTR_ERR(atcrtc_dev->rtc_dev),
+				     "Failed to allocate RTC device\n");
+
+	set_bit(RTC_FEATURE_ALARM, atcrtc_dev->rtc_dev->features);
+	atcrtc_dev->rtc_dev->ops = &rtc_ops;
+	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
+
 	ret = devm_request_irq(&pdev->dev,
 			       atcrtc_dev->alarm_irq,
 			       atcrtc_alarm_isr,
@@ -312,12 +321,6 @@ static int atcrtc_probe(struct platform_device *pdev)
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
@@ -330,9 +333,6 @@ static int atcrtc_probe(struct platform_device *pdev)
 				     "Failed to set wake IRQ\n");
 	}
 
-	atcrtc_dev->rtc_dev->ops = &rtc_ops;
-
-	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
 	return devm_rtc_register_device(atcrtc_dev->rtc_dev);
 }
 
-- 
2.43.0

