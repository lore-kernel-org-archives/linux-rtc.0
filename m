Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050592;
	b=a3uBNkEjxLdt57rsKMq9DO/fmgnmkvpR3fhk7fTn4kqEDwBNmLLEXZJ+bYnbzqRslkBP
	 rfafuAQA8RRwGaxUbk0lpQbR59kqM/ZjQ3SRg/ZlEAHCKM2Dt1tRK6l8qugl4kW9KBy4R
	 Qqmj+JMMK4X6DlPgcifsBhbmtbYUxeN3inEmp8XgIcMbqwgL7IIgMLd0aJwVhVqzZxSZ+
	 fvk3riDdp8LMbnkBddIEchD0vfr807ZVIrq000vjZe26x4Pfzy0YiPynQ3So4ox8bmf8N
	 TK9zNE1V+mQGmGzHg8SOnltQL3fxxJiY1KZyit8V2nHMEgvoWcROcU4iXAM/w8nGcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050592;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=7cdE1YfvxEIMkqqxMrSvnCq5t+uhbRt0R45nrSzG5Fc=;
	b=dxS0b6veRBO3+I8cByOzUUhWcdjs0r5INYtMgFCnErp2ob+z0iAIXo21wfE65sKLYrAK
	 nXzrE5WI/N8znjq2kMlSTOngUMlzpcn6UbHgsiRlMtTWcvuwDbSA2k/n5B/MoACTGvocs
	 Ee/of7RA1k/iG+OsIY3vOu7Ss2bjqSqbeITgTrxdxEMOiZAM/xtXA+Ac+3RHCHt2dZ1jG
	 IVHgLpEtHipRTDTvM5aY3Qyiw8NkaVzDz7oeon57Q/p1WfbE2hDVRIXEYvYwfzCpx3Rjm
	 C5xAG0wNymryNDIqkkaZ0yFsMX8CLv25b8z579ckeLHxHdQ0++UHSmaSkwDqBKyCOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H548nUyb;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6CA606A31A;
	Sat, 12 Dec 2026 04:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB6CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=H548nUyb
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa24142;
	Sat, 12 Dec 2026 12:43:07 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rtc: m48t59: request shared IRQ after drvdata and lock init
Date: Sat, 12 Dec 2026 12:43:02 +0800
Message-ID: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688fdada03a1kunmcc70d9041035d6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkwaVhoZHh9PSUxDSE4eSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=H548nUybcM2XHfH3jGnRVh/L3B6X2HAQAeqLJYSfxd+QqthzgobgSs4pi5tumRvGZEVD3wdEy3qqnwvUtjQKDjnbW7QqdqH4yU5Hi8GV7W4B+XM03OkP54jMXk5jeppN2xdA9K+0AvLKEvedTx1hGQZ90P7Uoai23b/DE6ymRxo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=7cdE1YfvxEIMkqqxMrSvnCq5t+uhbRt0R45nrSzG5Fc=;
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

Move devm_rtc_allocate_device(), the pdata->offset switch,
spin_lock_init() and platform_set_drvdata() ahead of devm_request_irq()
so that all handler state is in place before the interrupt is
published.  Failure paths are unchanged: every resource taken before
the moved request is devm-managed and released by devres_release_all()
on probe failure.

Fixes: 2e774c7caf84 ("rtc: add support for the ST M48T59 RTC")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/rtc/rtc-m48t59.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
rtc_m48t59 module built from an unmodified v7.3 source and bound to a
synthetic platform device that provides MMIO and a shared IRQ (IRQ 4,
shared with the guest's serial console); a test module widened the probe
window for 1.5 s with a kretprobe on devm_request_threaded_irq() and the
guest wrote to /dev/ttyS0 to generate real interrupt traffic on the
shared line, producing the report above in 3/3 runs.  With this patch
applied the same test gave no report in 1/1 run; the probe completed and
the RTC registered normally.  An earlier version of the patch which did
not move the pdata->offset switch gave the same result in 1/1 run.
checkpatch --strict is clean.  The probe order is the same on master
b83b037f934e, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/rtc/rtc-m48t59.c b/drivers/rtc/rtc-m48t59.c
index 1208ebfc7a7f..355b40e5e5a1 100644
--- a/drivers/rtc/rtc-m48t59.c
+++ b/drivers/rtc/rtc-m48t59.c
@@ -406,14 +406,6 @@ static int m48t59_rtc_probe(struct platform_device *pdev)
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
@@ -438,6 +430,14 @@ static int m48t59_rtc_probe(struct platform_device *pdev)
 	spin_lock_init(&m48t59->lock);
 	platform_set_drvdata(pdev, m48t59);
 
+	if (m48t59->irq != NO_IRQ) {
+		ret = devm_request_irq(&pdev->dev, m48t59->irq,
+				       m48t59_rtc_interrupt, IRQF_SHARED,
+				       "rtc-m48t59", &pdev->dev);
+		if (ret)
+			return ret;
+	}
+
 	m48t59->rtc->ops = &m48t59_rtc_ops;
 	m48t59->rtc->range_min = RTC_TIMESTAMP_BEGIN_1900;
 	m48t59->rtc->range_max = RTC_TIMESTAMP_END_2099;
-- 
2.43.0

