Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983956;
	b=H6o0d+VThh+ZBg4ACHPwtUi4wLXtTijPxTM3EElhEnc2uKQBYAznZ78yL6QkWR+bVGb8
	 V/4S01s2alt8aG59/LARefzdeWLSssFpR3SzYjAU0uWTWDbiJwU3aST+ZGzZQmTAtNGKw
	 HR8GLejVLBUjymHWWgwdwX8vGYbqBzhNoq9a0gqfQ1ypZntBA3XDU9XYsFk1s3AFQhKPU
	 g+a7Cgq7NcryvjjXc1OzlL+exPDBCvjmyFHdK0FVtVZW4HeAM9K5PATfHGjD3FcAgHUjD
	 T5F52aP8ScRajVqNRnjIcG+tf41jdpswe1nl0NQvmH4TPzcsH4RbovpSoE1tg3nLKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=DZVyXcQfbSqWO1u4Op8C+hszUrs/UELENiKdwW312VQ=;
	b=wRgPncqlRdiybCbmvWcTQ3yL/U9+B6QMmHc9aQpAmIE0slBHBrmcaODJYTtdwzngwf6d
	 YZHurt7fqi9gs4Xp/UG8vGYKN5vf1QigskC1sntUgvVBHM7VA+Zz1ZIxjj5b4sbX1k/c7
	 jYcKchPOx9LkK1w7BQKw61eLCnrBf31qWCB43R1aQiqEJ6McijklgyTAiQc94Q5Uho1WO
	 3UDAcaysT+2Oo6YUY8rfgjWj4wjvqI7syraa+8qtakX/SMMKYBCIEa33KaheHIKCKDftB
	 vPxgbvjnvU8clLUn+6mb9mSZK7TDRz5s5lDruC4hbO1ZtiXbiJBNRY0dOqsuYrb1SCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QBo7GsLm;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ECC606A31A;
	Fri, 11 Dec 2026 10:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32ECC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QBo7GsLm
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70986b78c;
	Fri, 11 Dec 2026 18:12:29 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vincent Shih <vincent.sunplus@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Date: Fri, 11 Dec 2026 18:12:26 +0800
Message-ID: <20261211101227.687542-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-262948@kernel.org>
References: <sashiko-outbox-262948@kernel.org>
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
X-HM-Tid: 0aa26497095003a1kunm4bacae37d4b38
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ08aVkkYSktNHx4aTE0YTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=QBo7GsLmL0OMHw7gKy5pO08V5U+0HqXznGfSRjR7OB2E2mTC1dP9YcpX2XzLnXLGv+hppEy39+UhudFDE6hpfh8W7yS1jIac0nfXCWXUMpsesv5Lwsm+82SUjUI/XBNiSglic2HsRR79OAc7XX8vocUDg75dlnWriVrJ6zgmKKo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=DZVyXcQfbSqWO1u4Op8C+hszUrs/UELENiKdwW312VQ=;
	h=date:mime-version:subject:message-id:from;

sp_rtc_probe() requests the RTC interrupt before the clock and reset
are enabled, before device_init_wakeup() and sp_rtc->rtc->ops are set,
and before the RTC device is registered.  The line is live as soon as
request_irq() returns, so an interrupt in that window enters
sp_rtc_irq_handler() with the driver data still NULL and oopses.  With
rtc->ops still NULL, rtc_timer_do_work() also returns early without
calling pm_relax(), leaving the wakeup source active.

Move devm_request_irq() after devm_rtc_register_device() so the
interrupt is only enabled once the device is fully initialized.

Fixes: fad6cbe9b2b4 ("rtc: Add driver for RTC in Sunplus SP7021")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/rtc/rtc-sunplus.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)


V1 -> V2: Move devm_request_irq() after devm_rtc_register_device(), as
    suggested by the sashiko review, so the interrupt is only enabled once
    the clock, reset, wakeup and rtc->ops are initialized and the RTC
    device is registered.

Link: https://lore.kernel.org/r/20261211085046.453621-1-yuanfuxie@stu.pku.edu.cn

Builds are warning-free with W=1 and default options on v7.3 and
checkpatch --strict is clean.  On 7.4.0-rc6 (292ac9b693fa, KASAN +
lockdep), where the reordered probe can reach the new request_irq()
site with a test reset controller and a fixed clock: with the probing
CPU held for 3 s after request_threaded_irq(), the unmodified driver
oopsed in sp_rtc_irq_handler() in the window (1/1); this version
produced no report with the same trigger (1/1) and the RTC device
registered.  The unmodified driver oopsed in the same window 3/3 on
v7.3 as well.  Reproducer available on request.

diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
index aeff6f1d259f..0a02bb169aa0 100644
--- a/drivers/rtc/rtc-sunplus.c
+++ b/drivers/rtc/rtc-sunplus.c
@@ -246,11 +246,6 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 	if (sp_rtc->irq < 0)
 		return sp_rtc->irq;
 
-	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
-			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
-	if (ret)
-		return dev_err_probe(&plat_dev->dev, ret, "devm_request_irq failed:\n");
-
 	sp_rtc->rtcclk = devm_clk_get(&plat_dev->dev, NULL);
 	if (IS_ERR(sp_rtc->rtcclk))
 		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->rtcclk),
@@ -286,6 +281,11 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 	if (ret)
 		goto free_reset_assert;
 
+	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
+			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
+	if (ret)
+		goto free_reset_assert;
+
 	/* Setup trickle charger */
 	if (plat_dev->dev.of_node)
 		sp_rtc_set_trickle_charger(plat_dev->dev);
-- 
2.43.0

