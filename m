Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539327;
	b=L1zQf6uu7BvLrrtCpZUoGBJ/HFG7PuM84KNbxCwgiszAdpHjn74H1qD8n0Obc5cCEvS2
	 dbhnFb3PDy6hK2T4WcGy3swZpHGyUmoFA+B5XZjgD2YeZu5mO572DT6gxnbY1BPD55F7K
	 LIFpQrqM0pw7n0fknf55i8b3Eo93HIXYIA5ID4NfEPRfVH/weF+FcNrzk6fiOcJo4LYow
	 v0hCe+Rzqsk5rA+wtsMX6nL7J8f3hbzLfxKZAp05OVUTGx6hzKKXvoCtp1tQ+UgO6Udj+
	 fbP8C3AcJ3l03O4BtyBgY0S7HWfAnyCCOeasBqdukiza+Fcfj7uD4URF6VkMxkhz0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rxyRVe1aqxir5kYvdbZSy49h/HLPmBWjV/sh4oOvJIk=;
	b=gWy/NcEHunccXT/5mN4h78YEJXl1ngCNX2xJxJJFAJ4FyfAhwkQyJPeU9gSzK4FcVmLo
	 TAZfxxz54urWQ32kuDTbnIb8saq/cM4nJ6lgu5zEx0TLDM87XfPwlY7vRnteoCuRf5qAo
	 yF7Ps0e2UHqBZKhoUZSWuAGrj5YZkPPsCOWN5genOS+ggyedSWNsE3P8i0PfXN6hJUlf2
	 mb9F81n1SjwjWkECeh5V7bzLQ3GsLnW8mjj8Q2pu05TjK8NVHeQJHP8xfVvUBQpQeuquh
	 wC17w+bpXm0YusnWcQ8taJJWZZYKtDhS6NoWGqnhplrY2/8nz59lRkIodEijoFGyXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGy7oebM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA68A606A31D;
	Thu, 17 Dec 2026 20:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGy7oebM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074601F000D9;
	Thu, 17 Dec 2026 20:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539326;
	bh=rxyRVe1aqxir5kYvdbZSy49h/HLPmBWjV/sh4oOvJIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TGy7oebMzKuZ/lDslyFzOLbdlC4sQzH1RqhBmwLbVDL7Q1yaMaoPXJp4XK0BEhHTa
	 C7/kX9uW4F+jIhgyuGlwo116iV82jAHyfElaRhOXbg0GufCHefVB1DfLq47T+uJEul
	 tShV4vW5Q5k8YamOmrqVLQSA24in7tyyI6GC4j5f6dEoX2Sbz61ub9XXUFpoOE9xaR
	 mPyg7Uh3VIF4YdLKiRxAzNQbk5ejE69RDlZ8Q7d4bm5X8VuC7xGT82iEnLpvMifBRu
	 vripf3YXJdsL/X7k71BNazo/gwEPyqSdj8DLyEpikwpDYjuyk44dNbFPWIxxHU1ijk
	 P1d8/y9+O3Gxg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	"George G. Davis" <gdavis@mvista.com>,
	or <source@mvista.com>,
	Johan Hovold <johan@kernel.org>,
	Keerthy <j-keerthy@ti.com>,
	Tony Lindgren <tony@atomide.com>,
	Dave Gerlach <d-gerlach@ti.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 09/10] rtc: omap: prevent NULL and dangling pointer dereferences in power-off path
Date: Thu, 17 Dec 2026 20:26:32 +0000
Message-ID: <20261217202727.3810229-10-lee@kernel.org>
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

omap_rtc_power_off_program() is exported and called directly from
am33xx_rtc_only_idle() during suspend without checking whether
omap_rtc_power_off_rtc is NULL, causing a NULL pointer dereference if
omap_rtc_power_off_rtc was never assigned or was cleared on unbind.
Furthermore, omap_rtc_remove() only clears omap_rtc_power_off_rtc if
pm_power_off still equals omap_rtc_power_off; if another driver
overwrote pm_power_off after probe, unbinding the RTC leaves
omap_rtc_power_off_rtc pointing to freed memory for subsequent calls to
omap_rtc_power_off_program().

Return -ENODEV from omap_rtc_power_off_program() when
omap_rtc_power_off_rtc is NULL, and always clear omap_rtc_power_off_rtc
when removing the matching RTC instance.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in self-refresh support")
Closes: https://sashiko.dev/#/bug/linux-97b795c5-f68f-4228-948f-547a106c6775
Cc: stable@vger.kernel.org
Reviewed-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Johan Hovold's Reviewed-by
tag folded (no functional change).

v1 => v2:
 - Update Fixes: tag to 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add
   rtc_only with ddr in self-refresh support") and reword the commit
   message accordingly (Johan)
 - Drop the unrelated refactoring in omap_rtc_power_off() (Johan)

 drivers/rtc/rtc-omap.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-omap.c b/drivers/rtc/rtc-omap.c
index 3c978edd6c2c..f82bf47c2789 100644
--- a/drivers/rtc/rtc-omap.c
+++ b/drivers/rtc/rtc-omap.c
@@ -416,6 +416,9 @@ int omap_rtc_power_off_program(void)
 	int seconds;
 	u32 val;
 
+	if (!rtc)
+		return -ENODEV;
+
 	rtc->type->unlock(rtc);
 	/* enable pmic_power_en control */
 	val = rtc_readl(rtc, OMAP_RTC_PMIC_REG);
@@ -913,9 +916,9 @@ static void omap_rtc_remove(struct platform_device *pdev)
 	struct omap_rtc *rtc = platform_get_drvdata(pdev);
 	u8 reg;
 
-	if (pm_power_off == omap_rtc_power_off &&
-			omap_rtc_power_off_rtc == rtc) {
-		pm_power_off = NULL;
+	if (omap_rtc_power_off_rtc == rtc) {
+		if (pm_power_off == omap_rtc_power_off)
+			pm_power_off = NULL;
 		omap_rtc_power_off_rtc = NULL;
 	}
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

