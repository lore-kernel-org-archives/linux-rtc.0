Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995265;
	b=POf+LSkF54I8SP1AvzYFGKQzcB8jEYIIDPLBYs7JW8cK+8daHMCR5oS/R2skvZTu0A9q
	 n3hGUAcI0tHGtmWIIAMAb1WYLJZMQmDLrpp/fRdDj0Nyc+2R7+DtZF/Whza/Vr0mX4X0G
	 Mtp67bWacBunxShVIVf5F7VrCFCCEzo9ZXdTejrqfJJkBS4N4FZT/Z9XPvqNKFXDI+Rhw
	 /z1vFYsv0Bxeg+TzNED37dA/Hzd2YITdY7fhtsNmYXsg+MTpuPe0STCSIVUyzOMD4D5b5
	 3tMYqTGoHkm4RSe0GsODFnj22wdJgc0CinSr2hgSx1JrBE/24m78cUS1QbQowKAHgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995265;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=rq89kJYV7b0fXdIQ/Wf8ERjSMaSSMgxKb6/8o9wlROI=;
	b=NHoh7Bmvbm9tFokI1xLpy4J9JwJ90sswO9RzlCElTO0fPargz83aUbPFIsUzGxouhM9W
	 qp9XMm4bnXWUAJ3Sw/F2ZOvcBf9DhECpdBvzQ6b0suJ2DwQsCU57isxwyk4DpG5DcDWrH
	 GNyYW/NQ+vk5APKKOpd2Ua2HAR45CrJ69yKmpK2JyiXvgMk1LE6BWKFXOkzrfjVfPxTrs
	 QecVr7mc+hQ1mHZghpF9nuPS68yNTe8aAETcK2zRGYPpgaalTllMX6ikERXUiinmi4NO1
	 gP+GvCzIBEv6z2bezZE61rLGtF7m3UJe50FieZOIrfJZHnlyfiNtcVwXli5yzr0kQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eKesjOBK;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9826F606A31A;
	Fri, 11 Dec 2026 13:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9826F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eKesjOBK
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709ce2223;
	Fri, 11 Dec 2026 21:20:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vincent Shih <vincent.sunplus@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Date: Fri, 11 Dec 2026 21:20:54 +0800
Message-ID: <20261211132054.1354835-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263123@kernel.org>
References: <sashiko-outbox-263123@kernel.org>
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
X-HM-Tid: 0aa2654391cd03a1kunm393ef494de9a6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHx5KVh0fGk5ISR9JSx5MGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=eKesjOBKiyCZSXuXSs0mdryUIkNK/uOhe94OqkLGsCqxGlLOOGA/ZLx20E8uVnRmMiGTad9a2ONycvr4kCbivj4BkD4TzC1p4zajTkDlO4OY5/+l4242BzMPbuNFNioiBez6r8U73cJLkhZbqhmxcUVjycpipSzvq7kLUNuMjTI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=rq89kJYV7b0fXdIQ/Wf8ERjSMaSSMgxKb6/8o9wlROI=;
	h=date:mime-version:subject:message-id:from;

sp_rtc_probe() requests the RTC interrupt before the clock and reset
are enabled, before device_init_wakeup(), dev_set_drvdata() and
sp_rtc->rtc->ops are set, and before the RTC device is registered.  The
line is live as soon as request_irq() returns, so an interrupt in that
window enters sp_rtc_irq_handler() with the driver data still NULL and
oopses.  With rtc->ops still NULL, rtc_timer_do_work() also returns
early without calling pm_relax(), leaving the wakeup source active.

Move devm_request_irq() after devm_rtc_register_device() so the
interrupt is only enabled once the device is fully initialized.  Because
devm_rtc_register_device() exposes /dev/rtcN immediately and defers
unregistering to devres, manage the clock, reset and wakeup with devres
as well and drop the manual error labels and sp_rtc_remove(); otherwise
a failed devm_request_irq() or driver unbind tears down the reset and
clock while the RTC device is still live, and the probe error path
leaves the wakeup source enabled.

Fixes: fad6cbe9b2b4 ("rtc: Add driver for RTC in Sunplus SP7021")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/rtc/rtc-sunplus.c | 48 ++++++++++-----------------------------
 1 file changed, 12 insertions(+), 36 deletions(-)

V2 -> V3: Manage the clock, reset and wakeup with devres and drop the
    manual teardown and sp_rtc_remove(), so that unwinding unregisters
    the RTC before the reset and clock are torn down when
    devm_request_irq() fails, as suggested by the sashiko review of v2.
V1 -> V2: Move devm_request_irq() after devm_rtc_register_device(), as
    suggested by the sashiko review, so the interrupt is only enabled
    once the clock, reset, wakeup and rtc->ops are initialized and the
    RTC device is registered.

Link: https://lore.kernel.org/r/20261211101227.687542-1-yuanfuxie@stu.pku.edu.cn

Builds are warning-free with W=1 and default options against 7.4.0-rc6
(292ac9b693fa) and checkpatch --strict is clean.  On 7.4.0-rc6
(292ac9b693fa, KASAN + lockdep, x86_64 QEMU, driver built out of tree
with a test software-node reset controller and a fixed clock): with the
probing CPU held for 3 s after request_threaded_irq() and an alarm
interrupt injected in that window, the unmodified driver hit
BUG: KASAN: null-ptr-deref in sp_rtc_irq_handler (1/1, and 3/3 on v7.3
c03c1a14507d); with this v3 module the RTC registered as rtc1, no KASAN
report or warning was produced (1/1), and the guest powered off
cleanly.  Reproducer available on request.

diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
index aeff6f1d259f..0c81edc83199 100644
--- a/drivers/rtc/rtc-sunplus.c
+++ b/drivers/rtc/rtc-sunplus.c
@@ -246,37 +246,25 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 	if (sp_rtc->irq < 0)
 		return sp_rtc->irq;
 
-	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
-			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
-	if (ret)
-		return dev_err_probe(&plat_dev->dev, ret, "devm_request_irq failed:\n");
-
-	sp_rtc->rtcclk = devm_clk_get(&plat_dev->dev, NULL);
+	sp_rtc->rtcclk = devm_clk_get_enabled(&plat_dev->dev, NULL);
 	if (IS_ERR(sp_rtc->rtcclk))
 		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->rtcclk),
 					    "devm_clk_get fail\n");
 
-	sp_rtc->rstc = devm_reset_control_get_exclusive(&plat_dev->dev, NULL);
+	sp_rtc->rstc = devm_reset_control_get_exclusive_deasserted(&plat_dev->dev, NULL);
 	if (IS_ERR(sp_rtc->rstc))
 		return dev_err_probe(&plat_dev->dev, PTR_ERR(sp_rtc->rstc),
 					    "failed to retrieve reset controller\n");
 
-	ret = clk_prepare_enable(sp_rtc->rtcclk);
+	ret = devm_device_init_wakeup(&plat_dev->dev);
 	if (ret)
-		goto free_clk;
+		return ret;
 
-	ret = reset_control_deassert(sp_rtc->rstc);
-	if (ret)
-		goto free_reset_assert;
-
-	device_init_wakeup(&plat_dev->dev, true);
 	dev_set_drvdata(&plat_dev->dev, sp_rtc);
 
 	sp_rtc->rtc = devm_rtc_allocate_device(&plat_dev->dev);
-	if (IS_ERR(sp_rtc->rtc)) {
-		ret = PTR_ERR(sp_rtc->rtc);
-		goto free_reset_assert;
-	}
+	if (IS_ERR(sp_rtc->rtc))
+		return PTR_ERR(sp_rtc->rtc);
 
 	sp_rtc->rtc->range_max = U32_MAX;
 	sp_rtc->rtc->range_min = 0;
@@ -284,7 +272,12 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 
 	ret = devm_rtc_register_device(sp_rtc->rtc);
 	if (ret)
-		goto free_reset_assert;
+		return ret;
+
+	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
+			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
+	if (ret)
+		return dev_err_probe(&plat_dev->dev, ret, "devm_request_irq failed:\n");
 
 	/* Setup trickle charger */
 	if (plat_dev->dev.of_node)
@@ -294,22 +287,6 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 	writel(DIS_SYS_RST_RTC_MASK_BIT | DIS_SYS_RST_RTC, sp_rtc->reg_base + RTC_CTRL);
 
 	return 0;
-
-free_reset_assert:
-	reset_control_assert(sp_rtc->rstc);
-free_clk:
-	clk_disable_unprepare(sp_rtc->rtcclk);
-
-	return ret;
-}
-
-static void sp_rtc_remove(struct platform_device *plat_dev)
-{
-	struct sunplus_rtc *sp_rtc = dev_get_drvdata(&plat_dev->dev);
-
-	device_init_wakeup(&plat_dev->dev, false);
-	reset_control_assert(sp_rtc->rstc);
-	clk_disable_unprepare(sp_rtc->rtcclk);
 }
 
 #ifdef CONFIG_PM_SLEEP
@@ -344,7 +321,6 @@ static SIMPLE_DEV_PM_OPS(sp_rtc_pm_ops, sp_rtc_suspend, sp_rtc_resume);
 
 static struct platform_driver sp_rtc_driver = {
 	.probe   = sp_rtc_probe,
-	.remove = sp_rtc_remove,
 	.driver  = {
 		.name	= "sp7021-rtc",
 		.of_match_table = sp_rtc_of_match,
-- 
2.43.0

