Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539274;
	b=3XWHuCCdaSol/BlxVG6REnsFL7yPMzdX3AUrjw+VPj4QjeLfd2JPRsPr6Y8Vi7AT+Iif
	 hSOiSyEXU8bGGVDkON+MBQbbSWL/qSY4VuzFzz1hLlXRUqYFMBklh+LwjOAOACCAh36EB
	 BSY/OQqDHtlmJyZYs8MlHfvY4gE/Cy38DoPyyGCvKErHSwdZTPBAo3DdOt36Jd/F8v4cu
	 LvXmw5hEoHPa1VufeL+7Sc5a5o1ERxqGLYjxj7SwfYHi04kO2GQUSdPtDDiRNfpm4Wr7H
	 LMcqBWKx56X093Rq3uWHU7xLkAAwXrOxLpOa4KtY4sLpmCCCX6kLiyaRqb/Hll3eSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ytgi4vvcAvREdTJY8w7F1LiTIDg7u7OIdn2I37q69AQ=;
	b=ZqCBPwG3qhZ4Hbmdrw2KAHB18pHrAcxDdF4gnpo3E92ZyzKDo1pR7NXwzgOP9xcoNSyh
	 poSW0MdAUehRgZEOGaya7RmUeK8tu+hF+9GNQdmqe8hCBa6OK+jxyfyEDVoBvTRVHlF1+
	 0bvgYI78ocWP6N81soZKH2ehqUO0ciSIN745KbAInxzkV7ZteTM5k82GuYS2La1M+teMn
	 qJ4RbzyVly1KHBLF9NL23KY+c/YIuB0jfYLQKvDJg/3Hi7J7YX34UmhWqAkyEzgZLjq1S
	 DYOTlNHtAjCB0P1ZzDpFAPIXJehSSLm+0Y7lOLC0cHt/bo25XP3Fyc0yYeFkKNHflMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A01ts5P4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D15A606A31D;
	Thu, 17 Dec 2026 20:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A01ts5P4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46C2E1F000D9;
	Thu, 17 Dec 2026 20:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539273;
	bh=ytgi4vvcAvREdTJY8w7F1LiTIDg7u7OIdn2I37q69AQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A01ts5P48O47wymVY9+T5i55CX+/S2HS+r4CviqLQ6RPcpoMg963tJ46d5HA2epNM
	 ROqlzsoyL8/fg5IO1370nVkjDRTSQZVyodUUznEAqdt5whzOLaeWlBYQUfZAO/ej1D
	 G+SZWEj1ou223fWAodRD533ACE1ro+SmBikP17YWIPDvrQmpikbpNlRXF6wIg0dZ5N
	 dk8im/bOFh3EGAY+ZaOJaSdTIT8YyCRn4uJodOCtCidpegc8YS41W4qKYmgaMcBNyN
	 l5+eKCtSVVw6fuR6Mrr69hACg/SjnsZebb5iyXkLFNWjS0ZItrJtDE5fLv88MGUa1r
	 GBOD9T2mx0xDw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>,
	Ran Bi <ran.bi@mediatek.com>,
	Yingjoe Chen <yingjoe.chen@mediatek.com>,
	Nicolas Boichat <drinkcat@chromium.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device matching in probe
Date: Thu, 17 Dec 2026 20:26:25 +0000
Message-ID: <20261217202727.3810229-3-lee@kernel.org>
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

The parent MediaTek PMIC MFD driver instantiates RTC platform
subdevices even when the optional RTC child Device Tree node is omitted,
and devices can also be bound via sysfs driver_override.  In those
cases, of_device_get_match_data() returns NULL, yet mtk_rtc_probe()
succeeds with rtc->data left NULL and mtk_rtc_write_trigger()
subsequently crashes when dereferencing rtc->data->wrtgr.

Provide a platform_device_id table covering the MediaTek PMIC RTC cells
and fall back to platform_get_device_id() when no OF match data is
present, returning -ENODEV if neither match path provides driver data.

Fixes: 29ee40091e27 ("rtc: mt6397: Add support for the MediaTek MT6358 RTC")
Closes: https://sashiko.dev/#/bug/linux-35993d35-d776-4f86-9bd2-42c6ee078f88
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-mt6397.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index ab402f9f85c3..c40644ae509a 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -343,6 +343,14 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	rtc->addr_base = res->start;
 
 	rtc->data = of_device_get_match_data(&pdev->dev);
+	if (!rtc->data) {
+		const struct platform_device_id *id = platform_get_device_id(pdev);
+
+		if (!id)
+			return -ENODEV;
+
+		rtc->data = (const struct mtk_rtc_data *)id->driver_data;
+	}
 
 	rtc->irq = platform_get_irq(pdev, 0);
 	if (rtc->irq < 0)
@@ -427,6 +435,16 @@ static const struct of_device_id mt6397_rtc_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, mt6397_rtc_of_match);
 
+static const struct platform_device_id mt6397_rtc_id[] = {
+	{ "mt6323-rtc", (kernel_ulong_t)&mt6397_rtc_data },
+	{ "mt6357-rtc", (kernel_ulong_t)&mt6358_rtc_data },
+	{ "mt6358-rtc", (kernel_ulong_t)&mt6358_rtc_data },
+	{ "mt6359-rtc", (kernel_ulong_t)&mt6358_rtc_data },
+	{ "mt6397-rtc", (kernel_ulong_t)&mt6397_rtc_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, mt6397_rtc_id);
+
 static struct platform_driver mtk_rtc_driver = {
 	.driver = {
 		.name = "mt6397-rtc",
@@ -434,6 +452,7 @@ static struct platform_driver mtk_rtc_driver = {
 		.pm = &mt6397_pm_ops,
 	},
 	.probe	= mtk_rtc_probe,
+	.id_table = mt6397_rtc_id,
 };
 
 module_platform_driver(mtk_rtc_driver);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

