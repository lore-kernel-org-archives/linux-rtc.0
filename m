Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657612;
	b=TaxXjV9E61GnhONcADKbPO+65wKcct5vVbfWuCnKWwCEGgs400bCXvdMRA5CizsyhcNF
	 Z78aMjsRTwTPzK8QDfiG/b0CKL+AXszMnBj4CqUvFzzZjtOhH+Csb9JKCsia/zdv2WsB0
	 RkjM+p+d0k9iPr/Jvm+GjY96J1fCsD7lsHG9glSv9w0+YW/xcQQ9bncPWzBbbgkRsIkCt
	 3uiAgFYlAyZAqLWkVABu1SNEc3VeInyM946+COCd5h7rymtzr+oJtzvLxt7uSSUo9ci5j
	 bJFNuciRwk8kkDC7p3M0sry69Eea/0uP3BxVaLlQfO+ykjWaydhVkjnO09et+elvwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657612;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HaId8WnTNzIuLRio+R00MWQcwVfnCp0Bu6RCBxwRjm4=;
	b=Nz5eTHCTjbR7QyAqbzIhPBQyF41PAaQz+j2JWMyRaXdNMv8gXFw+4ILfyyT8hbHFFEP6
	 7Ku0HAX8GmDfjsaT7B/+LmjuC+/UEyW9MvccNl8sNBmIuUNqljHXgkGDqD8e6qkTzLZaY
	 f+4jFfvXP/Yomk4e/1QVnvnj3WiF+hE0gJLKByEtYoKNqmpbK01FHzfZuXa8BoVYcYek4
	 BpQ7j3GVCo9rCq6DBQfYhAYHeY+ddZ9YDgz+IetzGDdT4rYdYftwnT3HdKWtKcwvEE0gF
	 v0ONhwb9I0N1fHLkao6vbnohd4BfigSz29V6LWHkSoYHn7TrXUueZSgNLJqQ5s3OCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XQi+mvAY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94770606A33D;
	Mon,  7 Dec 2026 15:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94770606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XQi+mvAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ha
	Id8WnTNzIuLRio+R00MWQcwVfnCp0Bu6RCBxwRjm4=; b=XQi+mvAYGt2nA9y8sW
	ddNQZ3sO5kb2S7O+iG283dE0To4Wghr6ohc+mjh32dh8DNv5qjJCSro90SXrvyF/
	z60Wyw/uxnYkk9Uv72ls/rNFrGX+p/RnFNjnK9DP0ofRLo7XrDLK4atEGT/bGmq1
	NMST4HTHKQM1O62qMdWRupaOk=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P+eh0RZr0rUzOA--.26969S4;
	Mon, 07 Dec 2026 23:33:05 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <bgolaszewski@baylibre.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH 2/3] rtc: rx8010: don't enable the update interrupt for the alarm
Date: Mon,  7 Dec 2026 23:32:46 +0800
Message-Id: <20261207153247.8939-3-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207153247.8939-1-n482525715@163.com>
References: <20261207153247.8939-1-n482525715@163.com>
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
X-CM-TRANSID:_____wD3P+eh0RZr0rUzOA--.26969S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFykWrWfXF4DWFWfKF4xtFb_yoW8WFW8pa
	93Ar1qvws2qr4kXw4kuFykWr45J3WxAFW7Gr1kC3yY9w1fAr1kAFyDAFZ7KF4fCrZ5GrsF
	9F1xt3Z3Cr17uFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU6byAUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC4BIBY2sW0bIskQAA3z

When the alarm timer is enabled, rx8010_set_alarm() and
rx8010_alarm_irq_enable() set UIE in addition to AIE. With UIE set the
RTC also asserts /IRQ on every update event (every second with the
default USEL setting), so an armed alarm comes with a periodic update
interrupt that is reported to the RTC core as RTC_UF. On a system that
uses the RTC as a wakeup source this ends the suspend after at most one
second instead of at the requested alarm time.

UIE is already handled separately through uie_rtctimer. For the alarm
timer, set only AIE, as rtc-rv8803 does.

Signed-off-by: niu xiaolong <n482525715@163.com>
---
 drivers/rtc/rtc-rx8010.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
index 019c8d73a..e7e6f995f 100644
--- a/drivers/rtc/rtc-rx8010.c
+++ b/drivers/rtc/rtc-rx8010.c
@@ -287,8 +287,7 @@ static int rx8010_set_alarm(struct device *dev, struct rtc_wkalrm *t)
 		if (rx8010->rtc->uie_rtctimer.enabled)
 			rx8010->ctrlreg |= RX8010_CTRL_UIE;
 		if (rx8010->rtc->aie_timer.enabled)
-			rx8010->ctrlreg |=
-				(RX8010_CTRL_AIE | RX8010_CTRL_UIE);
+			rx8010->ctrlreg |= RX8010_CTRL_AIE;
 
 		err = regmap_write(rx8010->regs, RX8010_CTRL, rx8010->ctrlreg);
 		if (err)
@@ -311,7 +310,7 @@ static int rx8010_alarm_irq_enable(struct device *dev,
 		if (rx8010->rtc->uie_rtctimer.enabled)
 			ctrl |= RX8010_CTRL_UIE;
 		if (rx8010->rtc->aie_timer.enabled)
-			ctrl |= (RX8010_CTRL_AIE | RX8010_CTRL_UIE);
+			ctrl |= RX8010_CTRL_AIE;
 	} else {
 		if (!rx8010->rtc->uie_rtctimer.enabled)
 			ctrl &= ~RX8010_CTRL_UIE;
-- 
2.34.1

