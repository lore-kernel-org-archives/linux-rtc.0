Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979053;
	b=h+Mi0/C8zaKQMonLKandsibb7exGbbs38NXcRTAY5TfrfsR2RlfNyxTpJc9mSw44wLao
	 MODXdS4KK2Hk9Ggvgp52DGE4bx9A55nvpnpIDUxrXaq5270eDUu2Xt20rQ0eWt2MHiEJA
	 7+q55QP/Fl+uTZgjr4mZ1NRKRbLQ4YfE/3YdBd4X0wFghKZG+YsKWKQdTa5e8f74iNVov
	 efHnFmlHSKeANyUnTpOnfq456zPjwixK1pDzhDtF2WIeWRCFCjQE7lRoBDmJnrSGUF6xc
	 k13wWjnRomcQtCBeX9Yiolm8yXrcFMJXMbj3n8l90TmDGyH9+7j1jDW3hkbIK/kokaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979053;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=9VGKpx2EQAralMOTG7em0vktfafpL/9Dkf8YQWx8ghI=;
	b=a21E22Xl1lWcJoYh8bH0uaEy+/jTZX8Pzwl9QnpkBp704SBSl4/fJs6fVP+a8TlDUQMa
	 x2eoGreNW+guEX01xbT8mULtl0XUKBPkxxKfmaRWaSMMf7FOqwkgPyWzPylLQjpIYJJs7
	 7YJbFgJyZqjkARH4KiNu1KSGR9G8cd5pVNhHqZ9ZXD0yLZ5wqtR8w10QGx9zCwRKdvtgO
	 155In4S9CdoqkGKygX/tQxbth6PtzmX3oIAryy/ka5i38vPm6hl1DXQQUqewLxMFEirP5
	 nL1aaKzVVTF0t7I4+39qEddOS71ODB1bh5SZz+YCtkkXX9U3S87tKubqWWt1FTz9XlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="BDdml/v0";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E9F6606A68B;
	Fri, 11 Dec 2026 08:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E9F6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BDdml/v0
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7094fcf69;
	Fri, 11 Dec 2026 16:50:48 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vincent Shih <vincent.sunplus@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rtc: sunplus: fix IRQ setup ordering in sp_rtc_probe
Date: Fri, 11 Dec 2026 16:50:46 +0800
Message-ID: <20261211085046.453621-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2644c3e7703a1kunm4741bf45cdbb3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHk5LVkkZTU1DSB1IShoZQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=BDdml/v0t0l+5V4sDf7xggKl0FgAo5dXYLb7ZKEAhlawWtXf3GYUVo5BQYZfgD0GpzDm/iPYkKBxVYTZp7UgE77FmJJwNgRNA+b41oeODWMYQLg4HeJAM4JwDHOrUQUV8dRYPe3keF8NYSMq4cmqyfHJ+PDdx8XQepldF6I3cXQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9VGKpx2EQAralMOTG7em0vktfafpL/9Dkf8YQWx8ghI=;
	h=date:mime-version:subject:message-id:from;

sp_rtc_probe() requests the RTC interrupt before the driver data and
the RTC device are set up.  The line is live as soon as request_irq()
returns, and sp_rtc_irq_handler() reads dev_get_drvdata() and
dereferences sp_rtc->rtc without a NULL check, so an interrupt in the
window oopses.

Allocate the RTC device and store it as driver data before requesting
the IRQ.  The allocation failure path reuses free_reset_assert; the
clock and reset pointers are still NULL there and both release helpers
accept NULL.

Fixes: fad6cbe9b2b4 ("rtc: Add driver for RTC in Sunplus SP7021")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (c03c1a14507d, KASAN + lockdep, x86_64 QEMU, driver
built out of tree against that kernel, virtual platform device with a
named "rtc" MMIO resource and a synthetic IRQ): with the probing CPU
held for 3 s after request_threaded_irq(), the unmodified driver hit
BUG: KASAN: null-ptr-deref in sp_rtc_irq_handler in 3 of 3 runs; with
this change the same trigger produced no splat in 1 of 1 run.  Builds
without new warnings (default and W=1) and checkpatch --strict is
clean.  Reproducer available on request.

 drivers/rtc/rtc-sunplus.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
index aeff6f1d259f..3444a37c9206 100644
--- a/drivers/rtc/rtc-sunplus.c
+++ b/drivers/rtc/rtc-sunplus.c
@@ -246,6 +246,14 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 	if (sp_rtc->irq < 0)
 		return sp_rtc->irq;
 
+	sp_rtc->rtc = devm_rtc_allocate_device(&plat_dev->dev);
+	if (IS_ERR(sp_rtc->rtc)) {
+		ret = PTR_ERR(sp_rtc->rtc);
+		goto free_reset_assert;
+	}
+
+	dev_set_drvdata(&plat_dev->dev, sp_rtc);
+
 	ret = devm_request_irq(&plat_dev->dev, sp_rtc->irq, sp_rtc_irq_handler,
 			       IRQF_TRIGGER_RISING, "rtc irq", plat_dev);
 	if (ret)
@@ -270,13 +278,6 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 		goto free_reset_assert;
 
 	device_init_wakeup(&plat_dev->dev, true);
-	dev_set_drvdata(&plat_dev->dev, sp_rtc);
-
-	sp_rtc->rtc = devm_rtc_allocate_device(&plat_dev->dev);
-	if (IS_ERR(sp_rtc->rtc)) {
-		ret = PTR_ERR(sp_rtc->rtc);
-		goto free_reset_assert;
-	}
 
 	sp_rtc->rtc->range_max = U32_MAX;
 	sp_rtc->rtc->range_min = 0;
-- 
2.43.0

