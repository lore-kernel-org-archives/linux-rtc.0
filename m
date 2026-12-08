Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694181;
	b=HIrOdc5D3E+VzwfPkQ9v0b9hBbnnLI28cXP41sr1MIWwFu9ZBNSxCAWgNQWVCYdoy9I7
	 tvMWQexZt1OX2s48KtpANS818h8TDvYtrnvkLG1b+KoTeUxs07KTBkZdYZm9yyQbaflXg
	 RXA3Cyg9z7i1uiGBHaD0013B2+m6/jVm8l8hGr4PIrcO1bL2ZalbBeK7EuQs0+cebsIV1
	 7pIC/JyUNFVZuXNLX7Mz2CVpKPBstwC2EvZ20OWwwVWqj8wxHqQ5h4U0Uef35QuSxofnN
	 uGKXA0jsk+Z2ZUNBVoaUBZHQ6rB5jsXUrKOL6wg7Ffw2BmbxgKXe9AVNjg+Xqs8helA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694181;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=wqZq2R07FDFsTq0YFy46x8qNnkBYoaeuyDEyDwH6cvc=;
	b=gPgeW+2naAH/vxHaZuzKt/zX7epfU4vMtLU8XDQS4N+Rxo4Yv/apLEZwdGLi5YWVzm0P
	 2C/vcREj411KtaRBRmEeQsWZKo57zmgzEsQp/Kb3mwalfrzLA0Q6PwzYp2GD7r8DgnUJr
	 cK6MKKe3nNpZ+83KSiM+vOkR7rFHnTqfT+a2HPrSBRmUxGLgz3S7HBN7alJL9oqWZ5+PP
	 tr8My2J/8UKRLFVpUWpUQXWEKM1/9FfzFXwErsHf0ZcMnjlnyVbvdOWvQ8PvEiFVu9m1q
	 KShfbzmgMR5o+L6e3a1UniIipNCsviUm6krtPhb7CIT2CAXAc+f1wte0AjzDPqtARLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O0a3KeNE;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC3F606A32F;
	Tue,  8 Dec 2026 01:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC3F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=O0a3KeNE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=wq
	Zq2R07FDFsTq0YFy46x8qNnkBYoaeuyDEyDwH6cvc=; b=O0a3KeNE3W4XKYHrtO
	KYR1GuulUMZ7vQdo6eF9Q1eG2UclcsamSzud+4ACC0VBOPex+zJymgoNWeBRfy2P
	FxBgGKYkPBJxZGBhxLL+pq7pFbwt3xQXgKvL/UNVkD0bV2hVawWVIGh73a49Aeea
	EBv42ZrRb7+QlshF0YAVMJmpQ=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnj0+FYBdr80uKMw--.10310S5;
	Tue, 08 Dec 2026 09:42:49 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH v2 3/3] rtc: rx8010: don't enable the update interrupt for the alarm
Date: Tue,  8 Dec 2026 09:42:27 +0800
Message-Id: <20261208014227.3891-4-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014227.3891-1-n482525715@163.com>
References: <20261208014227.3891-1-n482525715@163.com>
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
X-CM-TRANSID:_____wDnj0+FYBdr80uKMw--.10310S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7uFykWrWfXF4DWFy3WF1rZwb_yoW8Cw45pa
	yfAr1qvws7tr4kXw4kuFW8Wr45Aw1xAFW7Cr1kC3yYvw1rCr1kAFyvyFZ7KF45ArZ5GrsF
	vF1xG3Z3Cr4j9FUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU0FAXUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC+xneQWsXYJkqGAAA3K

When the alarm timer is enabled, rx8010_set_alarm() and
rx8010_alarm_irq_enable() set UIE in addition to AIE. With UIE set the
RTC also asserts /IRQ on every update event (every second with the
default USEL setting), so an armed alarm comes with a periodic update
interrupt that is reported to the RTC core as RTC_UF. On a system that
uses the RTC as a wakeup source this ends the suspend after at most one
second instead of at the requested alarm time.

UIE is already handled separately through uie_rtctimer, and the core
now knows that the alarm has minute resolution. For the alarm timer,
set only AIE, as rtc-rv8803 does.

Fixes: ed13d89b08e3 ("rtc: Add Epson RX8010SJ RTC driver")
Signed-off-by: niu xiaolong <n482525715@163.com>
---
v2:
- Order after RTC_FEATURE_ALARM_RES_MINUTE patch for bisectability.
- Add Fixes: ed13d89b08e3 ("rtc: Add Epson RX8010SJ RTC driver").

 drivers/rtc/rtc-rx8010.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
index 5901fdbf3..d436dde94 100644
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

