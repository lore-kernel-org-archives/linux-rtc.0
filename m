Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984960;
	b=N522YCwIUxueM80OT+/kvaW6D01lov6JfHwMfvY2zHfrPR2vbvGl4lyQHJkksUAR6Oew
	 xH/P06X+XVN5WT4izWCq9RatPfgp5hvcVPCKH/rplxHFONlPJ5fMXvBPFvqIT+wPu+OA8
	 woPDBkqrqQ3unG/Y6+EtS0fOYf8wshuYV+BOsZh1fSuuasWpXVTd/3NxPRAn/fIZ0wh4i
	 ZOkyT9OzBndIZPpArQW8bNGAPF7ITq1tihNk9A9LKMzXEvVo9zsRTh/u/a0tM0WJ4dncm
	 f1IEilQYghQHiSpwtH2ITKBiagm1Klp5oMTNyqQ27o4hQtpNf7n9+MyBpBCzq8/WS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984960;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=VZYkc8czOoLxIzQo7zGPCNZX1zkyjxO8v9ROql4WuZk=;
	b=NdVGK8fXXhBuD1SpNykE8w13xGGbCr8Q9p/TJcmRG66jVB0P5NVFGHxNk/Nqc+c88bGv
	 sPrZssayPS4Fnu68Bn/JLcSvnbRCamD3fClQnGAR2E4Z12ICxcTDHPJfStLLVrwlFfpAW
	 +WUH3Vvmeej3DxesJcuJEBrdMQ5g0GtRI+vZGkRNCwn7avrP5pV+8T3yyBw0LF64+9EJJ
	 MjCjsDaOvSOu7HACyEhCLVv3SUBOORfMpmZOtqQGPRYX86xv85Jtyl8rY9m9orkGezwDu
	 +5zroHD4CP16pym7aBYLGlAnbSQ1e8Rf4nKyQJo+P9+L4Q4Wd20Io689PJqwSAJhmOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=T6Jlscq6;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80B5606A31A;
	Fri, 11 Dec 2026 10:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=T6Jlscq6
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7098eed34;
	Fri, 11 Dec 2026 18:29:15 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: CL Wang <cl634@andestech.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] rtc: atcrtc100: cancel the alarm work on teardown
Date: Fri, 11 Dec 2026 18:29:08 +0800
Message-ID: <20261211102909.714942-3-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa264a6643c03a1kunm6ca818cfd594d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHxofVhkaTUxLTkMaGR8ZHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=T6Jlscq6cH/G1qOkxg5qy37olx5JGGlwFuwVqipUZq9BUwHUNAhNv87aOhFOJg6SLSSvgBl6XAkQvnuWt1lvXHHYkQ0QxAjwDyra+ZiWoGzVgcn6Ye1OY5RBV3yK6xxKopxXf4qHFil3+JmWUZ3wr8dpqwFZ3QHnKfAdIK0KIBs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=VZYkc8czOoLxIzQo7zGPCNZX1zkyjxO8v9ROql4WuZk=;
	h=date:mime-version:subject:message-id:from;

atcrtc_probe() initializes rtc_work, but nothing cancels it: the driver
has no remove callback, and probe failures after devm_request_irq() only
free the IRQ.  An alarm interrupt that queues the work just before the
device is torn down leaves it running after rtc_device_release() and
devm_kfree() freed the objects it uses.

Register the work with devm_work_autocancel() so it is cancelled on
teardown, before the RTC device and the driver data are freed.

Fixes: 7adca706fe16 ("rtc: atcrtc100: Add ATCRTC100 RTC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/rtc/rtc-atcrtc100.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)


Tested on v7.3 (c03c1a14507d, KASAN + lockdep): the window trigger from
1/2 produces no report with this version (1/1), and the build is
warning-free with W=1 and default options; checkpatch --strict is
clean.  The teardown race itself was not reproduced.
Reproducer available on request.

diff --git a/drivers/rtc/rtc-atcrtc100.c b/drivers/rtc/rtc-atcrtc100.c
index a91a069c8bb8..5eed906ff15a 100644
--- a/drivers/rtc/rtc-atcrtc100.c
+++ b/drivers/rtc/rtc-atcrtc100.c
@@ -7,6 +7,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/interrupt.h>
 #include <linux/math64.h>
 #include <linux/module.h>
@@ -308,7 +309,11 @@ static int atcrtc_probe(struct platform_device *pdev)
 
 	set_bit(RTC_FEATURE_ALARM, atcrtc_dev->rtc_dev->features);
 	atcrtc_dev->rtc_dev->ops = &rtc_ops;
-	INIT_WORK(&atcrtc_dev->rtc_work, atcrtc_alarm_clear);
+	ret = devm_work_autocancel(&pdev->dev, &atcrtc_dev->rtc_work,
+				   atcrtc_alarm_clear);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret,
+				     "Failed to initialize alarm work\n");
 
 	ret = devm_request_irq(&pdev->dev,
 			       atcrtc_dev->alarm_irq,
-- 
2.43.0

