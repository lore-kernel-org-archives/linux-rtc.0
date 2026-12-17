Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539281;
	b=Wa6h8H6YZ4QvWFI6aWcmtYbXtOkhyLU5OhtKY0Mh07f4t7EClFAYgGnmUcwk7TGAPkPH
	 ZGXKD9tx9t/X2OElnAzGMM59qtHZttzAo/URaKLUmzL1N6yfqceXBI4E3rFgf4mZ3T+Jz
	 /n9pxNRc2bx2eA6z0l1eiFYmWG0eOGifBJPjvDOnOTQNHrb+XR2J6ng707tZHLIN0t8C/
	 XKiJWLPg2RxGaTBkAZcsNeqPXTq+VPrJzmHpE6MhRoO5Txiu+YMU6w1EecEZQ93+LyV5Y
	 +csPDcXqeK9Wv4sGJYprRyV9bKCPl0kz3hfTsq0FkGsRwN6ODMf5DyQFpB3QbN8ygHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=20FW4AfPkwUcyKxbB6RyPsFV1VOb+NHtP1gqCneJ19c=;
	b=Hc/YzeYkCu277l7kNKru2hFWx//IOxObcXXTXjMnmVREw+JsKEh3fyGucc5U5GzwMy76
	 xpXrKTe53K+NhyxCDe0s+CnIb4f2qCFezUS9/rP8dtjoc4FbTo+ChVCxRj5U2JhM4NbpT
	 BfPylobn8QLjv2/qDEvR1uEJ56KgVen9Io7kwbXGKvm9BxAqWWGQjTuQQ7by3x5Ogv3wc
	 KSNMNk/JPqmdjApv+bG0BuPbeWwZmx2jgno4TNJAtmnDIwDBAJsn0Yn7/xDEinun8cwG1
	 Lk7IOI8hLRciC/L1CwM7JMpBGksFXXDDQci0po7NGp6bjRkcEnqTELAXz8FA25ww5nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIrNDMNQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD853606A31D;
	Thu, 17 Dec 2026 20:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIrNDMNQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD25C1F000D9;
	Thu, 17 Dec 2026 20:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539281;
	bh=20FW4AfPkwUcyKxbB6RyPsFV1VOb+NHtP1gqCneJ19c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NIrNDMNQ/At4TphsU4Ui0G397R5dK/8TsWlgGLm+uFNZJ4JOfOB9yN9QM4EFXwRxc
	 /sEWiLEx/T+1NZ6g1XCjlXORDj1zB/SWZgZO38beWLWsobww0ZFJTmsRN4Clk7AN3c
	 u/O7OEOKqDyXsBRuewES9oaWWdWRIuY4LzOldOgeM0es1vkbuehVjCnw5K7V9p9rYV
	 9qo6dAAPvomaV6XncxLMsN4fmAbNSTZl5ZiVA5rbPeF/uJbCT1UzErYkc/beNuK1FS
	 dBRGmQkUW/bfnZLmZMnS/LDDev+6yLtOhMtTBH8/C17cZJ2efG+4T+4cfAKUSBc2Qq
	 eFVn+PzAYTZ8w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming-Jen Chen <mjchen@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 03/10] rtc: ma35d1: allocate RTC device before requesting interrupt
Date: Thu, 17 Dec 2026 20:26:26 +0000
Message-ID: <20261217202727.3810229-4-lee@kernel.org>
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

ma35d1_rtc_probe() registers ma35d1_rtc_interrupt() via
devm_request_irq() before allocating rtc->rtcdev via
devm_rtc_allocate_device().  During driver unbind or if
devm_rtc_register_device() fails, devres unwinds in reverse order and
frees struct rtc_device in devm_rtc_release_device() before
devm_irq_release() unregisters the interrupt handler.  An RTC interrupt
arriving in that teardown window passes a dangling rtc->rtcdev pointer
to rtc_update_irq(), dereferencing freed memory and scheduling a freed
work_struct.

Allocate and initialise rtc->rtcdev before requesting the IRQ so that
devres frees the interrupt handler before releasing the RTC device.

Fixes: dc0684adf3b6 ("rtc: Add driver for Nuvoton ma35d1 rtc controller")
Closes: https://sashiko.dev/#/bug/linux-26674087-baed-4ef2-83a0-78888ea8d16a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-ma35d1.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-ma35d1.c b/drivers/rtc/rtc-ma35d1.c
index eb0da8b091dc..beeef6db92d9 100644
--- a/drivers/rtc/rtc-ma35d1.c
+++ b/drivers/rtc/rtc-ma35d1.c
@@ -235,13 +235,6 @@ static int ma35d1_rtc_probe(struct platform_device *pdev)
 			return dev_err_probe(&pdev->dev, ret, "rtc init failed\n");
 	}
 
-	rtc->irq_num = platform_get_irq(pdev, 0);
-
-	ret = devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
-			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");
-
 	platform_set_drvdata(pdev, rtc);
 
 	device_init_wakeup(&pdev->dev, true);
@@ -254,6 +247,13 @@ static int ma35d1_rtc_probe(struct platform_device *pdev)
 	rtc->rtcdev->range_min = RTC_TIMESTAMP_BEGIN_2000;
 	rtc->rtcdev->range_max = RTC_TIMESTAMP_END_2099;
 
+	rtc->irq_num = platform_get_irq(pdev, 0);
+
+	ret = devm_request_irq(&pdev->dev, rtc->irq_num, ma35d1_rtc_interrupt,
+			       IRQF_NO_SUSPEND, "ma35d1rtc", rtc);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to request rtc irq\n");
+
 	ret = devm_rtc_register_device(rtc->rtcdev);
 	if (ret)
 		return dev_err_probe(&pdev->dev, ret, "Failed to register rtc device\n");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

