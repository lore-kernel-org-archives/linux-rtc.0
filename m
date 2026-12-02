Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242974;
	b=BVoszxPBfKg3HOKmbGAmHPhePrur7YtfdYGa+H3YMYz1RdBY3hnHkJzYxKTGjut0ea5W
	 l03GJz+8rWU4aozqUir48WAt8ILY+yuBSw+cTJZ0ePM2yaMpHhqlTdelv6bU/YTWkIRff
	 ylg1bp3inISRAFc3GhUG8mfyA4zfyIzk8UpJg9J0aRQWa26hxCVh5hYTsVh7mlFqI8uwi
	 HVsUt1IIEWsyPTYPVhY1Zxy+CrbxHKqMFzM9FUuED4RRTCRzb79RFYOmHiofAl+EnBWPB
	 VT7zq9ofbOWeALrRB81i64WAfDDM3LURrEkfps1xVVPbtyt0SNIL9b0SHmNSCseF8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+zbimnO3D87rQxd+mOheuM6dM1BMTpSi8nCcEmiq4aw=;
	b=p1jF2rf06QepxBNjOCSK45or1krdK1aETLXoHz93ejmoySolweVAsaCCvxWy4VF7KVjB
	 QbcVisN8YwFvZckUvmeOEELIRIN3DmX0U5z2smvwqzl/+RdS+Fe+I4fR5Qd1FyjfCvUZ8
	 kC4aiZqgUYCzCdtIfw7ozwr8JUp27eHWX5CHUOxf+W/37+bn0fRzXqhlvC09CSPEO2s2Y
	 uAHElMmBQZlGINejpPIMVPDJkasqBd22s5Ztqf5UX1kk72Fb9p4tmQ3ZclwblK0Ybj0gd
	 qLBa+t6gBBsXkqcjPaInnf/9+RZwE0MT2/JJ4ywhNe7g/+Wo8aHmOyElzw1t7433ouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R7HTK/Pq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FF5606A32D;
	Wed,  2 Dec 2026 20:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7HTK/Pq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7EB81F00896;
	Wed,  2 Dec 2026 20:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242974;
	bh=+zbimnO3D87rQxd+mOheuM6dM1BMTpSi8nCcEmiq4aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7HTK/Pq7xa3Vj5sPw25F5ykH4o0jmDf1gipGqQAcKS3thvt3kuMkQU1LpZs1SmDG
	 0E7wGCA+cgTk6GJ733STfNnzQhyrOb7103fnUZ9AYUG8P0FKXebxUZF9+uHvsU1RXI
	 ypoq+UHsmtotgu79Dqqojg5ZXxdbXLG0kt0Ez74HanNE97OBNwIGP5XvAkvRsZL2ls
	 hTD1nUbpcTbUuwiTewhl32mVZx4TB0q6aKI+pUFzO5tweBCzfAAH3okH5mrv3zaMmo
	 NA8QOhX82WqOoTwVp43mVPK1D05pvgLqeiVlFkwjXpUJ/+eaBI1suSVWJCO+DrTfOR
	 IQpQuEF8PCEHQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Ran Bi <ran.bi@mediatek.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>,
	Yingjoe Chen <yingjoe.chen@mediatek.com>
Subject: [PATCH v2 02/10] rtc: mt6397: handle non-DT platform device matching in probe
Date: Wed,  2 Dec 2026 20:22:31 +0000
Message-ID: <f9beaf6f8001e896baac97978b48dea7017ea8d0.1796242916.git.lee@kernel.org>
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

v1 => v2:
 - No changes

Cc: "Tianping.Fang" <tianping.fang@mediatek.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: linux-rtc@vger.kernel.org
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Ran Bi <ran.bi@mediatek.com>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Yingjoe Chen <yingjoe.chen@mediatek.com>

 drivers/rtc/rtc-mt6397.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index d6e156516aa6..248073b22a3e 100644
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
2.56.1.911.g883d8bcb20-goog

