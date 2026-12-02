Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242976;
	b=S8wYKXBKArmYaPjd3/vxDySR6mw7lkkkaLueaXq8ya5xu1bfvZ0nxn3TQuCkfGeTk26z
	 yM4bUSsbxH7yz0grciPBYYa1AvlzTJq0svED+bfGxYMYbAnZddj0lOIVGzjdqL/RWsnQX
	 1mHZ05E3/KfZDl4p6D+A/i7HQOuT0HQLu99ZamiRy27klxB4kjgILvIEZApN1E6FskeSu
	 45PWY5VdnqV+1lHqQLdU4jkrxUW/dRjPDo6nmeWJPOfUlEHo1sFxBKyJ4oYa6QAqO0mMQ
	 J+4cgo1GVFRBZEQKVrAaQwPP9hcEEJ9zQ+mfyCFW2D+FV0EIvmfZsr+oOccpgUcDafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tax5pNAVOCg2FBYPuhpdT8b76W8hF/Xc89I9AdMbaGM=;
	b=wdAl9tlf49tE4TMMRlIdu9ZVx+Zc7KwCqpENt8rr7EM3N/5R70G9Jag6eppLzb1eNzLf
	 6n6RhOm1AuhNW9A1fN2+le6QmdW+og44ZObKf9nDk+bDuMdmEtYL8WdlmJVCeOiF39B8H
	 Ln8qhKceSGruFEwjW0bXBDQGInvKhKxnSWkHRgTwEqGy34pdlLz0PH98DYm2eDkB5LOtU
	 WGP8ZZ0tW0hdo/mZtHGz3icrJqd/umDcFmkFbyeXXnXbpeoRF8h6monnvPhRlBKt2fme3
	 6eWOwoSHq6bmiGyJucQa+eRStNjbrN0L0VWiV3Mjf0BjR7Hu7JHvLVKj+8GauIUR6UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRobsCEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF073606A336;
	Wed,  2 Dec 2026 20:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fRobsCEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018F51F00896;
	Wed,  2 Dec 2026 20:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242976;
	bh=tax5pNAVOCg2FBYPuhpdT8b76W8hF/Xc89I9AdMbaGM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fRobsCELz9Xk6NoGn5diBr52hU1Mor+yq7ueqspf/cK6YRCSHdfDdyAmqjmEqcJv2
	 K0m2tLxqhQyvnYVG6D7Ldc3lL8rjN05nzP/IfmO6C5DUXmNtxc78EHay3leiwcHf6/
	 G1ECcmJkNRIcU0jzpT33on5ctixSOOP6prm5q+IHta3vIRamzmioUxBSRO7oGXZjrV
	 deWDN2yhizcfs6Anxw6kiLXo5LxN9wUUMrl8QPA8s3Z7EhlcL9HkZhz7BYD9/qWjaa
	 uZBy7jGnsCc5KbNgipxbOBEl12RU8K0hJ2tjo8yEzpKyaE9UH9Gcq6RDWmG92kivKw
	 cK17+01whAxTg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Ming-Jen Chen <mjchen@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Subject: [PATCH v2 03/10] rtc: ma35d1: allocate RTC device before requesting interrupt
Date: Wed,  2 Dec 2026 20:22:32 +0000
Message-ID: <452e1316eff30ac08eefb3f92950f1e3f9d3e950.1796242916.git.lee@kernel.org>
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

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rtc@vger.kernel.org
Cc: Ming-Jen Chen <mjchen@nuvoton.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>

 drivers/rtc/rtc-ma35d1.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-ma35d1.c b/drivers/rtc/rtc-ma35d1.c
index cfcfc28060f6..f0a2e041b3a2 100644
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
2.56.1.911.g883d8bcb20-goog

