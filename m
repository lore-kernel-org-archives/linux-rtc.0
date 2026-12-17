Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539258;
	b=LSvsnlbkmkq28WNpqCdSikm9dH/6jcMWUj25AeX7TPEZSm2IXEc1mezwWA4vovj5QLeJ
	 qcJ8INPGwiMI90orVbmy5jGh5S5ifsmdxAkptjQ45UFyueiKDm6WWrPmvbdBJSqJG8QSu
	 9hOTo4028Ey5j1wxU8GNOUfmlWoXsRBI75gY/848TrUvwJToWaioaQP3C/eBzA9EOI0Ya
	 tcZGF1So9/dzr0aY8tdjZPfYTH7TFo1Q9QvJjCWnEASQSX1oBdTwLL2NwvIx0/LQ1yetJ
	 JvRDBcFuVsMEZFOXaVkVtzgghxvifiFTUlkWBUB2IaXRfXpjqaK9EzCVwfvWn1iHZPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h3m0s1eItmv6H8QPRJGIGOokOmbkTLOwouB6c/BsT14=;
	b=aSVxEXSODLityV1KSGmf0GyrWRbAQAry3GB6x4ZqPf0v8PnAB29VU4Aq63plXFogAxTk
	 S3GGB4sssKWCaFwmcJoXcgtuxiyJC9HSWwy5G/5//5MtPaQooLO/JlkTqcofRY2hG0Ivn
	 WEUNNxEVvZ6reHUCe12m3Ypqi1v0y5edNdtQPpGEZNEXT/YOEfYXns4fInGycouB004ia
	 /S4YY0PkDJjvc+eAuAORZEDvBupHaSRu2bAeIjCYOTgUzF5H0HtZyHFDpMNDcv7xtRbFC
	 nrn2j4FyNVEgrOg1T5Vec9EFLQqsARuXRArb5N2AWiSeePsKYuWcVnc2OQPFiyg52HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3NRVWfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12A6606A31D;
	Thu, 17 Dec 2026 20:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3NRVWfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3ECB1F000DA;
	Thu, 17 Dec 2026 20:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539258;
	bh=h3m0s1eItmv6H8QPRJGIGOokOmbkTLOwouB6c/BsT14=;
	h=From:To:Cc:Subject:Date;
	b=i3NRVWfnxBAFNDDTyjTgoQltWnKRgRJh8bhyz0gHKLx5EAfCDuW0f9M7j8cf7QDrl
	 jr5g7xXzBCx/84GXbeBZd42pzWiP86PRBnvQEjXlDZacG6/c4b8fJYwEQeGz7uIEnN
	 HLB8FTsRQe+erWuSomHBOY2ncLGK5n0GHCUbKXTBzyFTML4Xu7rwpfyB20ezsuyqEv
	 xmwi5GhvYWM+uOy61kC2165kkSieXaMyCynx9PJPSXlPhDKdpB+/Ht6HfnyxGy78te
	 aquWJZjPCchw6HIbgm6JVhzp8gHyudSgyowWtyqO0wjYa7D1lR/SdkjMQ1l8HDU/9p
	 KKl2M8qFJaRbA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: "George G. Davis" <gdavis@mvista.com>,
	"Mark A. Greer" <mgreer@mvista.com>,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Adriana Stancu <adriana@arista.com>,
	Alexander Bigga <ab@mycable.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Andrew Morton <akpm@linux-foundation.org>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Dave Gerlach <d-gerlach@ti.com>,
	dmitry pervushin <dpervushin@embeddedalley.com>,
	Dmitry Rakhchev <rda@emcraft.com>,
	Domen Puncer <domen.puncer@telargo.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Enric Balletbo i Serra <eballetbo@kernel.org>,
	Eric Liu <liuer@nvidia.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>,
	Imre Kaloz <kaloz@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	John Rigby <jcrigby@gmail.com>,
	Joshua Kinard <linux@kumba.dev>,
	Keerthy <j-keerthy@ti.com>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rtc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	lm-sensors@lm-sensors.org,
	Matthias Fuchs <matthias.fuchs@esd-electronics.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	Ming-Jen Chen <mjchen@nuvoton.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	or <source@mvista.com>,
	Patrick Venture <venture@google.com>,
	Pavel Machek <pavel@denx.de>,
	Peter Hartley <peter.hartley@sigmatel.com>,
	Piotr Ziecik <kosmo@semihalf.com>,
	Ran Bi <ran.bi@mediatek.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>,
	Sergei Poselenov <sposelenov@emcraft.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Wim Van Sebroeck <wim@iguana.be>,
	Wolfgang Grandegger <wg@grandegger.com>,
	Wolfram Sang <kernel@pengutronix.de>
Subject: [RESEND v2 00/10] rtc: assorted bug fixes across RTC drivers
Date: Thu, 17 Dec 2026 20:26:23 +0000
Message-ID: <20261217202727.3810229-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

These issues were reported by Sashiko.

Resending v2 rebased onto latest linux-next with Imre Kaloz's Tested-by
on patch 08 (rtc: ds1685) and Johan Hovold's Reviewed-by on patch 09
(rtc: omap) collected.

v1 => v2:
 - Rebase onto rtc-next
 - rtc: omap: Update Fixes: tag to 5a99ae0092fe ("soc: ti: pm33xx:
   AM437X: Add rtc_only with ddr in self-refresh support"), reword the
   commit message accordingly, and drop the unrelated refactoring in
   omap_rtc_power_off() (Johan)

Cc: "George G. Davis" <gdavis@mvista.com>
Cc: "Mark A. Greer" <mgreer@mvista.com>
Cc: "Tianping.Fang" <tianping.fang@mediatek.com>
Cc: Adriana Stancu <adriana@arista.com>
Cc: Alexander Bigga <ab@mycable.de>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Avi Fishman <avifishman70@gmail.com>
Cc: Benjamin Fair <benjaminfair@google.com>
Cc: Dave Gerlach <d-gerlach@ti.com>
Cc: dmitry pervushin <dpervushin@embeddedalley.com>
Cc: Dmitry Rakhchev <rda@emcraft.com>
Cc: Domen Puncer <domen.puncer@telargo.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>
Cc: Enric Balletbo i Serra <eballetbo@kernel.org>
Cc: Eric Liu <liuer@nvidia.com>
Cc: Gary Bisson <gary.bisson@boundarydevices.com>
Cc: Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: Imre Kaloz <kaloz@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Johan Hovold <johan@kernel.org>
Cc: John Rigby <jcrigby@gmail.com>
Cc: Joshua Kinard <linux@kumba.dev>
Cc: Keerthy <j-keerthy@ti.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-rtc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: lm-sensors@lm-sensors.org
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Matthias Fuchs <matthias.fuchs@esd-electronics.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Medad CChien <ctcchien@nuvoton.com>
Cc: Mia Lin <mimi05633@gmail.com>
Cc: Ming-Jen Chen <mjchen@nuvoton.com>
Cc: Nancy Yuen <yuenn@google.com>
Cc: openbmc@lists.ozlabs.org
Cc: or <source@mvista.com>
Cc: Patrick Venture <venture@google.com>
Cc: Pavel Machek <pavel@denx.de>
Cc: Peter Hartley <peter.hartley@sigmatel.com>
Cc: Piotr Ziecik <kosmo@semihalf.com>
Cc: Ran Bi <ran.bi@mediatek.com>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Sergei Poselenov <sposelenov@emcraft.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Tali Perry <tali.perry1@gmail.com>
Cc: Tomer Maimon <tmaimon77@gmail.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Wim Van Sebroeck <wim@iguana.be>
Cc: Wolfgang Grandegger <wg@grandegger.com>
Cc: Wolfram Sang <kernel@pengutronix.de>

Lee Jones (10):
  rtc: rx8025: pass parent I2C device in clock_adjust_ppb sysfs
    callbacks
  rtc: mt6397: handle non-DT platform device matching in probe
  rtc: ma35d1: allocate RTC device before requesting interrupt
  rtc: mpc5121: get interrupts via platform_get_irq()
  rtc: m41t80: use devm helpers for square-wave clock registration
  rtc: nct3018y: fix clock provider use-after-free and leak on unbind
  rtc: stmp3xxx: unregister child watchdog platform device on unbind
  rtc: ds1685: check driver data for NULL in ds1685_rtc_poweroff()
  rtc: omap: prevent NULL and dangling pointer dereferences in power-off
    path
  rtc: bq32k: use u8 register buffer in trickle_charge_bypass sysfs

 drivers/rtc/rtc-bq32k.c    |  6 ++++--
 drivers/rtc/rtc-ds1685.c   |  6 ++----
 drivers/rtc/rtc-m41t80.c   |  5 +++--
 drivers/rtc/rtc-ma35d1.c   | 14 ++++++-------
 drivers/rtc/rtc-mpc5121.c  | 41 ++++++++++++++------------------------
 drivers/rtc/rtc-mt6397.c   | 19 ++++++++++++++++++
 drivers/rtc/rtc-nct3018y.c |  3 ++-
 drivers/rtc/rtc-omap.c     |  9 ++++++---
 drivers/rtc/rtc-rx8025.c   |  4 ++--
 drivers/rtc/rtc-stmp3xxx.c | 29 ++++++++++++++++-----------
 10 files changed, 77 insertions(+), 59 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

