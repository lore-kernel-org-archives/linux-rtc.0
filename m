Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242979;
	b=xDkUU0GzIkRbgvDjcJ12y0S3iyqoyFtWSGvDsM937BzN78rf18h4ZrG9kVeuwGxKnMl4
	 sjxM8HXpoAA/6iYamWALzQScdMmg3Uvm8Zm1aA1+paNrBgtv32PFP+byJd9wmbW0JDDK7
	 +x83eoRk2Yu6IT2MOAB5n2wVuJZFCwQkq4eiFO1yuPQIYtMs5OrbdFwKFUHkFcVN6Cq6R
	 PS3PVkygbjv6tHzP4uSH/IPFOcH+1H1zJ1y3up5s+BuOoANLKwkMUVuAH0nOIB2+9OWrX
	 w7NSkWSaadTt0XL8wge40qE2kYtFLpQrI+nS+lfZdEuXg8rYU6hjCN2gKmBnGadCx1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Pu2FH2lO2O9pGrStt9ZK7Y7U7E9SElITrLGkmRtb1LE=;
	b=2BXNYPVZ3JzbLcIZiBjVr2VKuSb61uz0ww1lGRwnKWo3hwMB+yb3pvlyMjzhVsmQRbSH
	 J6vEjurv25j5gjrPzxcPu+HAEVr21wnPyuBOlsa1ahr9jetz7dHBAA6f4z9GzMEWfT0Cr
	 qpbEBe5F+acUFbFayPw1jyuAFq8bOwsK+0YlJOoKQd1Kzo+F4NcS0GM1ZhuXSQb1+T/eK
	 VUha5Ce3AjzR9CpN30+ZWtJD5D0gUuSxLOLAHDXop3x2O4tA4ErLsvB5pc7ywDlkbx+Au
	 eQGggdg5bQN9Rhyn5IjgCyL08EVXfucVSptyxVCThjdlRvAaHacBLJ3sEjzkFMkV+hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgCbcBDl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9726C606A334;
	Wed,  2 Dec 2026 20:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgCbcBDl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8F71F00A02;
	Wed,  2 Dec 2026 20:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242978;
	bh=Pu2FH2lO2O9pGrStt9ZK7Y7U7E9SElITrLGkmRtb1LE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jgCbcBDlslIIhQJjAWt7koShRo1cK2VQY98pn9LcfM0nWOUdCUET7QP4hK0ao6Awp
	 oiOctxDelBGk90Ru5qZ0jk2+O+YYWeVdYYsO7QvxwEGUtw+lbBq6SideQUoLdbN/LC
	 Azz3JJSRHC/gFYt/W/5EtkMm9AbBJQePbPArqHaVHnqwZEitApmeKct+Dqre8w3CqK
	 ZAfu3Mpl1mo8k9DCJM5zhgUc0u1KrmKTL2HcmIvvWGzbaB6stFi4qqleWJGGSbQ1x4
	 UCXfFT9LcQFADPbG2eLv8jk3keqcn2MhhM1pCDLXuPOsmRiE8+WYuH9SZ2vqLdRIw1
	 pTtcCFAYR2j8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Domen Puncer <domen.puncer@telargo.com>,
	John Rigby <jcrigby@gmail.com>,
	linux-rtc@vger.kernel.org
Subject: [PATCH v2 04/10] rtc: mpc5121: get interrupts via platform_get_irq()
Date: Wed,  2 Dec 2026 20:22:33 +0000
Message-ID: <911dbebfec7fc28b8d5c100918ec43e47d0e51d4.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpc5121_rtc_probe() maps its interrupts with irq_of_parse_and_map() and
requests them via devm_request_irq(), while the probe error paths and
mpc5121_rtc_remove() explicitly call irq_dispose_mapping().  This tears
down and frees the IRQ descriptors before devres runs free_irq(),
operating on destroyed IRQ descriptors and leaking irqaction entries.
It also passes IRQ 0 to devm_request_irq() when irq_of_parse_and_map()
fails.

Obtain both interrupts via platform_get_irq(), propagate negative error
codes directly, and drop the manual irq_dispose_mapping() calls.

Fixes: d53d4ae981d0 ("rtc: mpc5121: simplify probe")
Closes: https://sashiko.dev/#/bug/linux-3fc27b53-f5d6-493d-a3c3-2af748b44f7e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Domen Puncer <domen.puncer@telargo.com>
Cc: John Rigby <jcrigby@gmail.com>
Cc: linux-rtc@vger.kernel.org

 drivers/rtc/rtc-mpc5121.c | 41 ++++++++++++++-------------------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/drivers/rtc/rtc-mpc5121.c b/drivers/rtc/rtc-mpc5121.c
index b90f8337a7e6..9116f0a2b352 100644
--- a/drivers/rtc/rtc-mpc5121.c
+++ b/drivers/rtc/rtc-mpc5121.c
@@ -11,7 +11,6 @@
 #include <linux/module.h>
 #include <linux/rtc.h>
 #include <linux/of.h>
-#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/io.h>
 #include <linux/slab.h>
@@ -72,8 +71,8 @@ struct mpc5121_rtc_regs {
 };
 
 struct mpc5121_rtc_data {
-	unsigned irq;
-	unsigned irq_periodic;
+	int irq;
+	int irq_periodic;
 	struct mpc5121_rtc_regs __iomem *regs;
 	struct rtc_device *rtc;
 	struct rtc_wkalrm wkalarm;
@@ -307,30 +306,34 @@ static int mpc5121_rtc_probe(struct platform_device *op)
 
 	platform_set_drvdata(op, rtc);
 
-	rtc->irq = irq_of_parse_and_map(op->dev.of_node, 1);
+	rtc->irq = platform_get_irq(op, 1);
+	if (rtc->irq < 0)
+		return rtc->irq;
+
 	err = devm_request_irq(&op->dev, rtc->irq, mpc5121_rtc_handler, 0,
 			       "mpc5121-rtc", &op->dev);
 	if (err) {
 		dev_err(&op->dev, "%s: could not request irq: %i\n",
 							__func__, rtc->irq);
-		goto out_dispose;
+		return err;
 	}
 
-	rtc->irq_periodic = irq_of_parse_and_map(op->dev.of_node, 0);
+	rtc->irq_periodic = platform_get_irq(op, 0);
+	if (rtc->irq_periodic < 0)
+		return rtc->irq_periodic;
+
 	err = devm_request_irq(&op->dev, rtc->irq_periodic,
 			       mpc5121_rtc_handler_upd, 0, "mpc5121-rtc_upd",
 			       &op->dev);
 	if (err) {
 		dev_err(&op->dev, "%s: could not request irq: %i\n",
 						__func__, rtc->irq_periodic);
-		goto out_dispose2;
+		return err;
 	}
 
 	rtc->rtc = devm_rtc_allocate_device(&op->dev);
-	if (IS_ERR(rtc->rtc)) {
-		err = PTR_ERR(rtc->rtc);
-		goto out_dispose2;
-	}
+	if (IS_ERR(rtc->rtc))
+		return PTR_ERR(rtc->rtc);
 
 	rtc->rtc->ops = &mpc5200_rtc_ops;
 	set_bit(RTC_FEATURE_ALARM_RES_MINUTE, rtc->rtc->features);
@@ -356,18 +359,7 @@ static int mpc5121_rtc_probe(struct platform_device *op)
 		rtc->rtc->range_max = U32_MAX;
 	}
 
-	err = devm_rtc_register_device(rtc->rtc);
-	if (err)
-		goto out_dispose2;
-
-	return 0;
-
-out_dispose2:
-	irq_dispose_mapping(rtc->irq_periodic);
-out_dispose:
-	irq_dispose_mapping(rtc->irq);
-
-	return err;
+	return devm_rtc_register_device(rtc->rtc);
 }
 
 static void mpc5121_rtc_remove(struct platform_device *op)
@@ -378,9 +370,6 @@ static void mpc5121_rtc_remove(struct platform_device *op)
 	/* disable interrupt, so there are no nasty surprises */
 	out_8(&regs->alm_enable, 0);
 	out_8(&regs->int_enable, in_8(&regs->int_enable) & ~0x1);
-
-	irq_dispose_mapping(rtc->irq);
-	irq_dispose_mapping(rtc->irq_periodic);
 }
 
 #ifdef CONFIG_OF
-- 
2.56.1.911.g883d8bcb20-goog

