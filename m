Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512674;
	b=ye4/SlBYxSy5++HPsdGt6QIawQVCRWXgZR4tHiuaLHkHswgooQ7yMY84g+qNIbjMFcWk
	 67t9+5LownvAWrHrMcmn0T4bZWBMOiKUjhh8MC0KsZCdYmn/EVFnm7TlBpU301uQ5G1HS
	 6zUHQF5y8SGxf+U0KSl9zEWqC9EVYniaF6ajEy1gxZby1hSZM/+kDemRpAXNDhGtTWSA9
	 8hhrSkxnHVJOfaxcA7ktfuipyuyLgkh83rdrYeWwhsJ1tFFVWFzCrKzpw2UU2nK38t3so
	 YRJirRJTo0c+TghDmKF/H26nWVS4PztvMhg15Ww7i6NY/EgwBcYWjv51MRtuOCBYjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpTITuVuRRUWleDk3aLZKGuxo5LRrReR1dnlM1XJi5k=;
	b=JnyrmNtcV+v+2BTYkKw3acqyIu2dE+w2pNEAhkBX20ydxVhUkEzwmb8hBeFLvgTN/Eih
	 WuRllccGwzqg0T8rFZAK7qfnTI+NuKhaRYbBvQ3QzktDs6q3xUpG2tl3YSRkCFzzbl0zZ
	 2xwhnN6eAQuDR+WF2hTQo2MappSBtPZOoRbqADe9phIa6INm5p+N+9twjkqPAehIgwrIl
	 7snN27y/e8y4KFZsAyGH3SyMaf/PpURy8reaggSse0S2LSqfr37JEk1KBC/bigo1YQ5xB
	 zMKoG1ogAaYhjdcWrPtFI+mZ5o7vI6pnCpbX6VUOWhAaxZ+grM9+tXObJSpcU/8l3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S9C8bRE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FFE606A323;
	Thu, 17 Dec 2026 13:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9C8bRE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EFF21F00936;
	Thu, 17 Dec 2026 13:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512673;
	bh=TpTITuVuRRUWleDk3aLZKGuxo5LRrReR1dnlM1XJi5k=;
	h=From:To:Cc:Subject:Date;
	b=S9C8bRE/lF9IKMIoVznklvnrA9RmgxJKWA+LF59O87AA6UbBkLfQj6WgYLOS6/DgF
	 YGdxO4nbk9ZXPbsyTUmcjnOQFbpKTHtdD/JpYfLm2irrV9hbmPREUEwuUBDP9BvkyU
	 REIhE3Xs/UZ3M+c42NQu+8TQ95KTn8cDj5DfLQ/0aM6LDNk+7PIlA6spoxKSw2PTM6
	 tjF64HDLhdYU6OdEtZEcff9EdebeF1Jiq7NoRgSVHmEww4owUzjVOrcMcInABO+aEU
	 l3+t6t0AkPXqWvxzclh0OCYdTi4pyTS1jU5+2RVj/NwYa/YeWD1QRqe5dEcTIfJZcE
	 jvfaUd4fdwkow==
From: Sasha Levin <sashal@kernel.org>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm interrupt
Date: Thu, 17 Dec 2026 08:04:31 -0500
Message-ID: <20261217130431.2742015-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The interrupt handler takes rtc->irq_lock and, when the alarm has fired,
calls mxc_rtc_irq_enable() to turn the alarm interrupt off.
mxc_rtc_irq_enable() takes rtc->irq_lock again. This happens on every
alarm interrupt, which also covers the update interrupts the RTC core
emulates with the alarm, so setting a wake alarm or running hwclock is
enough to get there.

On PREEMPT_RT the handler runs in a thread and irq_lock is a sleeping
lock, so the irq thread blocks forever on a lock it holds itself. The
RTC interrupt is never handled again and every later user of irq_lock,
such as a read of /dev/rtc0 or arming an alarm, hangs. On other kernels
the SoCs that use this driver (i.MX27, i.MX31) are uniprocessor, so it
does not hang, but lockdep reports recursive locking, or DEBUG_SPINLOCK
reports spinlock recursion when lockdep is off.

Clear the alarm interrupt enable bit directly in the handler, under the
lock it already holds.

Found with slockdep.

Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/rtc/rtc-mxc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-mxc.c b/drivers/rtc/rtc-mxc.c
index f91b0994b715f..c4654678774d9 100644
--- a/drivers/rtc/rtc-mxc.c
+++ b/drivers/rtc/rtc-mxc.c
@@ -200,7 +200,8 @@ static irqreturn_t mxc_rtc_interrupt(int irq, void *dev_id)
 	if (status & RTC_ALM_BIT) {
 		events |= (RTC_AF | RTC_IRQF);
 		/* RTC alarm should be one-shot */
-		mxc_rtc_irq_enable(&pdev->dev, RTC_ALM_BIT, 0);
+		writew(readw(ioaddr + RTC_RTCIENR) & ~RTC_ALM_BIT,
+		       ioaddr + RTC_RTCIENR);
 	}
 
 	if (status & PIT_ALL_ON)
-- 
2.53.0

