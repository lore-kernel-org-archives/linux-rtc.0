Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242969;
	b=NWSsd2zqtGIsF+c0yvkmkYrhINjW3xn7vhZbBD/rIWzwefzrPVK6A14wbXo7zbqL1YiD
	 8MVnOoEabunppSFYUmcGa5BkW2yp8Yd/zw0oo2+p6+HycBSOdsiMm16qI5t4OTGhP3iDn
	 wp+1b9WQRQ9vYZtauXMSKkEtvFFGmvOxYTDlZ8AwjlwWaXTb7XsYbqx6vuTRVgkPsZzIp
	 sdDVtWI6NROnoTr1SC3kkuQZ3vGSGc0VwrmN4rlumOtSrP5IdfzagVBM2aMm45zpsPxMb
	 Py3XTK4Z+PMIv0BQL6cBcP/EyDX/c0UOLl5lVTfsnJxWWDy7DrhjBtgTPFYpkdmy/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vpuTcDHC6XK4rJEng2iVqx8ZmWqNMbUKjDg/UIzCuLQ=;
	b=EbJw9sLzG+TRw46wqzbxJwNvN7RxHG8Zp60G+r82pLbdyF3hnopTF4xFpohjbUz3y2og
	 WJxKwFqRlipBRQ6knzFYoUVgwJgRnA38thAWiyfrD7HjRyXw593FdcIDvb03wgthZEE6+
	 Mbo+mB423gQ1ReV/mVN9AWgGvuvb9jQR7pCucJYflQtmg1B7jL1yd5eFs+L5BTVvskrT3
	 yG08GmHW9Sxza4Vg9REOziKDnBIC0YG/CWYHSJWF5lcgjjhmTPU1F8P/cb5t1Ei374WKU
	 toHoNiXw2yhevZ7DbXnQ4ud3SyJTuoiYGfWNe3ysaEmhsGpVeBlx3FgVVezFIpl8HHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="loOn4C/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5088F606A32C;
	Wed,  2 Dec 2026 20:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loOn4C/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F1A1F000C1;
	Wed,  2 Dec 2026 20:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242969;
	bh=vpuTcDHC6XK4rJEng2iVqx8ZmWqNMbUKjDg/UIzCuLQ=;
	h=From:To:Cc:Subject:Date;
	b=loOn4C/YXtg82Lj68M4TsNyzftix7oCAnTUt0zqJ91P4E90Gjt70EAS9KdBQ2dHqs
	 QmDExQ763o2xv9kt8Xz8Nd+W9LyPgyshiQ8xMZcp6JxVM/A5dK/xLvc4q4p42Mg2+z
	 GpEiemh2lnFd95ieUZxHxjCbcr3msnyRiATUKhp8oOKraIUEIw/6a0fAAVX4eQJNSX
	 EohzDpCf5Bmtj2kQn2yEngi7vT7usCDIZuETIoBKj2HUGQqc4xbPgDQ0k01AJEN5HD
	 acPwZCovim5INOukV8aGrJbov9yyZy+rJnAj++bz5Wp+l2MR1Q4zoUenmEcCDPvBx0
	 WSmD9+C2ihbMw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"George G. Davis" <gdavis@mvista.com>,
	"Mark A. Greer" <mgreer@mvista.com>,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Alexander Bigga <ab@mycable.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Andrew Morton <akpm@linux-foundation.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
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
	Imre Kaloz <kaloz@kernel.org>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Johan Hovold <johan@kernel.org>,
	John Rigby <jcrigby@gmail.com>,
	Joshua Kinard <linux@kumba.dev>,
	Keerthy <j-keerthy@ti.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	lm-sensors@lm-sensors.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Matthias Fuchs <matthias.fuchs@esd-electronics.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	Ming-Jen Chen <mjchen@nuvoton.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Pavel Machek <pavel@denx.de>,
	Peter Hartley <peter.hartley@sigmatel.com>,
	Piotr Ziecik <kosmo@semihalf.com>,
	Ran Bi <ran.bi@mediatek.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>,
	Sergei Poselenov <sposelenov@emcraft.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Wim Van Sebroeck <wim@iguana.be>,
	Wolfgang Grandegger <wg@grandegger.com>,
	Wolfram Sang <wsa@kernel.org>,
	Yingjoe Chen <yingjoe.chen@mediatek.com>
Subject: [PATCH v2 00/10] rtc: assorted bug fixes across RTC drivers
Date: Wed,  2 Dec 2026 20:22:29 +0000
Message-ID: <cover.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

This v2 series addresses review feedback on the OMAP RTC power-off
patch and rebases cleanly onto rtc-next.

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto rtc-next
 - rtc: omap: Update Fixes: tag to 5a99ae0092fe ("soc: ti: pm33xx:
   AM437X: Add rtc_only with ddr in self-refresh support"), reword the
   commit message accordingly, and drop the unrelated refactoring in
   omap_rtc_power_off() (Johan)

Cc: "George G. Davis" <gdavis@mvista.com>
Cc: "Mark A. Greer" <mgreer@mvista.com>
Cc: "Tianping.Fang" <tianping.fang@mediatek.com>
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
Cc: Imre Kaloz <kaloz@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Johan Hovold <johan@kernel.org>
Cc: John Rigby <jcrigby@gmail.com>
Cc: Joshua Kinard <linux@kumba.dev>
Cc: Keerthy <j-keerthy@ti.com>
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
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Yingjoe Chen <yingjoe.chen@mediatek.com>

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
2.56.1.911.g883d8bcb20-goog

