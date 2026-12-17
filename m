Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539288;
	b=U1dpbEdvm3VCzJyi94QzbOxDO+ltw+5p5hmghRXT8GsDz/u23N74AOxkd64gOZcHqF/G
	 F7QPERVxhxeXaph5kAsuot8mwAABpjEH3dhOJjdnPRPrxJYhe18Dq4y541AVnPbs06yfn
	 fDdhlCiYWZV93G78Eb4MLm6z73clMQV1JgAQHP6sdWVzD3+m52pvSEi6Ufty7TBYxE8Xz
	 gPWNC08Kuti0/1y5RDrFeg1XGc1NRPcjJZOdQP3VUZUiSjPr2eNmGKc5AerKFm5/rqkzn
	 H3IqiyxHZsJ9HbZO04PFTtVU0QfamT+Qut9u0PqPZR+/cnslPlbOv1Hfic0I4OWD9vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qAcZ4VpPO3o1t1I5y8TUB/1yS0tiE9psqAIHwTw+E80=;
	b=Kr/3bmsmsMAccd/UlidpNmtEmQb+ZtBzKmG2uD486B2+xT2wuWkmz+G5a+UcEmRhX+/0
	 NT9Ggvnf6TsI+CbDZ6I9F2BdLMmVqb6yj8AXu8hfI/rKHqtDbG4T46AqGnpt58b3XFMS+
	 JVr200F882IAcpyLU0MCf+eoruiurpRcueJdm6dWYEhkPnMBfeYhtQ0fa6GqmKOItO3U1
	 eZ4siTfZipEY/zupmYTF8olx9DqTENajXxDYxcmWkO6eYD0V44xgsRd7RWOPGAgOk3So0
	 qf64kl263sTBf09xcrDLapilcxlVgqKLGyftbhUIu/dVwtKHgQgCDs+PWlyJm0nw4kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+rc+g+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D20606A323;
	Thu, 17 Dec 2026 20:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+rc+g+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20B051F000DD;
	Thu, 17 Dec 2026 20:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539288;
	bh=qAcZ4VpPO3o1t1I5y8TUB/1yS0tiE9psqAIHwTw+E80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+rc+g+QRl3xek/XBQaE3trkWX8TD43vnxycr9C13mheGxWMhszi44Wc2gTk2AZbd
	 e2Njn8bjXxCP+VIs2xri32pqv0TrpidoRZYPT/uReBqXy4RSwsk1kHNhfW+xlvtBM0
	 Qdo3iGZo5UpF5V5cNKWeDYEF0pzLuUGiUrWOFVeezDdlX2NP5SJPCsGgn6jkvaPAdz
	 Ja8fOHQP1C0rrWahS4K1yZrJGOtTcCgkWfPo6G2AvnDOGbNdIDLdJfyFl+6sN4Ndek
	 a5HK40minp6Iz6timZU1I1SL21zYX6EuZUglV0eWsAxHvM9NHmfdB6aRszU0tk+vly
	 wwU2zBtJmTq7A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Domen Puncer <domen.puncer@telargo.com>,
	John Rigby <jcrigby@gmail.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 04/10] rtc: mpc5121: get interrupts via platform_get_irq()
Date: Thu, 17 Dec 2026 20:26:27 +0000
Message-ID: <20261217202727.3810229-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217202727.3810229-1-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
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

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-mpc5121.c | 41 ++++++++++++++-------------------------
 1 file changed, 15 insertions(+), 26 deletions(-)

diff --git a/drivers/rtc/rtc-mpc5121.c b/drivers/rtc/rtc-mpc5121.c
index e1cef77c1a0e..331851378e8a 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

