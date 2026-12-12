Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083644;
	b=qRgU5JVK7WYchpxyWb30QQD/GD120ATIUBxPtg9Z1TENsSTZoFRmSVB7d9za5S8wUwUO
	 n4oiGI7nQxGgpzg16VCSX17Fkx51lS3GxJKWwgTOFw4nQ0kgbyegx1xe5OQGgEBNxN590
	 9QcUg+YfnXZVkY29uTCY65bDhYYjq1y/MpHM+Vclu38+VsyzBmCnXz7AKaoAZGMmZsRtb
	 RYwwJwFzjxawtjmh0noFn/prVMKk23ZwjAKyNbBCSGHXq62q/Hwd0cyUIX6gLWeym8/sd
	 3+b+mf36+GGtxScW0I+b3W9cTKuhC/XHjVMQr5O8PPx6+NUy8mOnzMPuKDdvQdjOkTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083644;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:In-Reply-To:
	 References:To:Cc:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=wdwmIvhgxfJEGJzQx6uX2MFIfXX3sZn8C2BQfbY4XRY=;
	b=rXT6/OghwRqm+WuVQrTed6wi8F93kmV6JuQ+6JV7LW3qvOW2f2WqVMRqfmZnx2wwTQox
	 oFEXiQmFuljMaLqzxiVYiGJhXAo6+YvyCbqCdAj4RMC6eZKj9H1GOlhjnhyT/cvmgiJ2m
	 qcmRhFkqcN5Gl/c3y/8VbjGR8NLTYOf9gKiCRbEE1h/mQ1Q3LGfZZ/V/LSeKIYPhwYxWP
	 +j4dFO5Qj5UYxecFStNYMcBcuQNY0+pfPizsNx8jIoRcZRJ56/Z2mV0tnyjB/R9Os+bec
	 tOCIh3SVRCfM1gU9t1DvSu9+BurrA4PcP3KSWnQcIbQ/BR24n68l2MJ6aR0WT/1DlWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L2ba3Mfq;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5301A606A327;
	Sat, 12 Dec 2026 13:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5301A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=L2ba3Mfq
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70afe7cb0;
	Sat, 12 Dec 2026 21:53:59 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sat, 12 Dec 2026 21:54:00 +0800
Subject: [PATCH v2] rtc: m48t59: request shared IRQ after rtc setup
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
Message-Id: <20261212-b145-v2-v2-1-e9a85d92e44b@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAPdRHWsC/z3MQQqDMBCF4avIrJtgxlRMV71HcaFxrEMhSmKCI
 t69qYsu/8fjOyCQZwrwKA7wlDjw7HLgrQA7de5NgofcgCXWChWKXum7SChsZTXZZuxNZyC/F08
 jb5f0anNPHNbZ7xec1G/9G6XWVVlLNFWDRgkl9ti5MW5Mz7BGuXyipCFK66A9z/MLKJAT/aMAA
 AA=
In-Reply-To: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26a882f3803a1kunm9746d0f611e184
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB5MVkJPSUMdGRgZTx9JQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=L2ba3MfqEaDua6dmWPrd2r+S/0V6o8SfFKPDM2eopqIbLxOI+4l/Bo+XrXj+US9ovZaDcND7pkp+eVVXgn8AA0Ik1j+JrdBjrL+hw6/Cip0ZMmlPoQ6LPSqAxgCBPnRZH9B8SuTI7Y3lU594PNcMAiJJirPuzYRpkjwkE+hzFLU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wdwmIvhgxfJEGJzQx6uX2MFIfXX3sZn8C2BQfbY4XRY=;
	h=date:mime-version:subject:message-id:from;

m48t59_rtc_probe() registers the shared interrupt handler
m48t59_rtc_interrupt() with devm_request_irq() before spin_lock_init()
and platform_set_drvdata() have run. The handler unconditionally calls
dev_get_drvdata() and spin_lock(&m48t59->lock), so any interrupt on the
shared line between devm_request_irq() returning and
platform_set_drvdata() completing runs the handler with
m48t59 == NULL in hard interrupt context. pdata->offset, which the
handler's M48T59_READ() uses, is likewise only set after that point.

Observed on a v7.3 kernel with KASAN and lockdep, with an unmodified
rtc_m48t59 module bound to a platform device that provides MMIO and a
shared IRQ (shared with the serial console, whose traffic triggered
it); a test module widened the probe window for 1.5 s:

 BUG: KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
 Oops: general protection fault, probably for non-canonical address 0xdffffc0000000006: 0000 [#1] SMP KASAN NOPTI
 CPU: 1 UID: 0 PID: 82 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <IRQ>
  __kasan_check_byte+0x14/0x50
  lock_acquire+0x106/0x2f0
  _raw_spin_lock+0x31/0x40
  m48t59_rtc_interrupt+0x3a/0xb0 [rtc_m48t59]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_edge_irq+0x1a1/0x360
  common_interrupt+0x79/0x90
  </IRQ>

0x30 is the offset of the lockdep dep_map of struct m48t59_private.lock
seen from a NULL m48t59 pointer; on a kernel without KASAN and lockdep
the first access is the qspinlock write at &NULL->lock (0x18).  The
kernel panics with "Fatal exception in interrupt".  Note that no
in-tree user of this driver passes an IRQ resource, so the request_irq
branch is only reachable on platforms that provide one.

Stopping at driver data and lock initialization is not enough: with
M48T59_FLAGS_AF already set in the battery-backed RTC, the handler can
still run before m48t59->rtc->ops and the timestamp range are assigned.
rtc_update_irq() then schedules rtc_timer_do_work(), whose
__rtc_read_time() sees rtc->ops == NULL, returns -ENODEV and skips
rtc_alarm_disable() and pm_relax(), leaving the alarm armed and the
wakeup count unbalanced.

Move devm_rtc_allocate_device(), the pdata->offset switch,
spin_lock_init(), platform_set_drvdata() and the rtc->ops/range setup
ahead of devm_request_irq(), and make the request after the NVRAM
registration, immediately before devm_rtc_register_device() publishes
the RTC.  All handler and RTC state is then in place before the
interrupt is published, and a stale alarm interrupt is handled
normally: rtc_timer_do_work() finds the timer queue empty and disables
the alarm.  Failure paths are unchanged: every resource taken before
the moved request is devm-managed and released by devres_release_all()
on probe failure.

Fixes: 2e774c7caf84 ("rtc: add support for the ST M48T59 RTC")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Changes in v2:
- Move devm_request_irq() after rtc->ops/range and NVRAM setup,
  immediately before devm_rtc_register_device(), so an early interrupt
  cannot race the remaining rtc state.
- Link to v1: https://lore.kernel.org/r/20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn

Testing: v1 was run in a QEMU guest on a v7.3 kernel with KASAN and
lockdep, with the rtc_m48t59 module built from unmodified v7.3 source and
bound to a synthetic platform device with a shared IRQ (serial console
traffic triggered it): the unmodified driver crashed 3/3, while the v1
patch gave no report in 1/1 run. v2 compile-tested with default and W=1;
v2 runtime negative control was not rerun.

A reproducer is available privately on request.
---
 drivers/rtc/rtc-m48t59.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/rtc/rtc-m48t59.c b/drivers/rtc/rtc-m48t59.c
index 4e608bc8bbd3..4c23a064c86c 100644
--- a/drivers/rtc/rtc-m48t59.c
+++ b/drivers/rtc/rtc-m48t59.c
@@ -407,14 +407,6 @@ static int m48t59_rtc_probe(struct platform_device *pdev)
 	if (m48t59->irq <= 0)
 		m48t59->irq = NO_IRQ;
 
-	if (m48t59->irq != NO_IRQ) {
-		ret = devm_request_irq(&pdev->dev, m48t59->irq,
-				m48t59_rtc_interrupt, IRQF_SHARED,
-				"rtc-m48t59", &pdev->dev);
-		if (ret)
-			return ret;
-	}
-
 	m48t59->rtc = devm_rtc_allocate_device(&pdev->dev);
 	if (IS_ERR(m48t59->rtc))
 		return PTR_ERR(m48t59->rtc);
@@ -448,6 +440,14 @@ static int m48t59_rtc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (m48t59->irq != NO_IRQ) {
+		ret = devm_request_irq(&pdev->dev, m48t59->irq,
+				       m48t59_rtc_interrupt, IRQF_SHARED,
+				       "rtc-m48t59", &pdev->dev);
+		if (ret)
+			return ret;
+	}
+
 	ret = devm_rtc_register_device(m48t59->rtc);
 	if (ret)
 		return ret;

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b145-v2-c3c4ec8fb9a9

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

