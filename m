Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242987;
	b=2rrd2HalMw08uY22reE4hgZKo5+GLBqW1CglMcs+2sZ5q1zcDLqKBTmd1IAIQoiltS47
	 mG4n0vUaU+GIjyZsNGOdoQ9hyujkJw2/k1FCL76YqHi/ZwHGeXM85e63b2CqLFneTJ57n
	 QhK2scjs9EMnRBHcPK4CZ9idwVafr+jpkrBc097pK3fYyvOXiUyUsmvfMVSs0slXTMmMy
	 A2narSyfAEtqMoHUyFRjb7Ve6v9QHLu3RjSoAZFIuyX5mvDu9N/DjTMrrOFeoIwcKCp/9
	 wm3S/KAXSEWa0orRqUjHO7gGR4DEo+F1xWXqXAuMliB5qLTWHxfgGBi0oZwdFmQuBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CCl/Itae2C4tPa40qy4B01z13D6yp9aWSyueEsyleMw=;
	b=LqetOH1mNt7zc234wk5aY1qpeKvav833DsAxhrtugCwmVEhK49/rzPumjCWrFDGb9AJr
	 czhxZCjkvTnS5uxtkM30tvWw7ejgbT/mkoxuugfVHJTyDuK1C4wDixMaNqxwOmFCr7tVj
	 sfUmhkSLyf57C6kXQQ57cSUv5U6dIBrY0e7PgTBRjUlMKmcjONcNMb7QiDE6ZQgSBr00J
	 ldQACJkWy2383yDmAhrOAOJy86OMrOVpnYZWVMalLkGvXbcHaD4234L5EXSTiD7yTiHct
	 Xd0uFAOIRJTyqZbZuGmXdfpYNQk626t+nqVxlV81vxNrkV6cZFfph92aT/IbgWL3sUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/ZlAMkC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078A7606A33E;
	Wed,  2 Dec 2026 20:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/ZlAMkC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74A581F0089F;
	Wed,  2 Dec 2026 20:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242986;
	bh=CCl/Itae2C4tPa40qy4B01z13D6yp9aWSyueEsyleMw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/ZlAMkCgy/VDw0KvlYAj8bioiclqLj4qNGC6+dKpAMZSFdHmWTzaYnLZvnlEraSE
	 EPl8kZTn0FXR2mkEClAbTuWmmPmM+MRvZjo15ct1/Q+sRRutwujamNQXEm1zYhC1DX
	 OSOcyHd4XXTeUsceeXbezJfQLvDAGR1JXADQ/3AP8qw7zMiLLmHPE4DD2zrrcwoXCL
	 Fk4Oc6v/Mv73xiskh+olrQ1WAC5toP/SIdOJfBLPm1Wu+awUP5Hz7Wba7mZlPk0HB8
	 KIxpiEimctPr/owTtT2//74Csl0wId62oTXlL7VHHJV6esw9nyKMGQz5WFgZIJP24h
	 sDHXAx+tDpbwA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	dmitry pervushin <dpervushin@embeddedalley.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Peter Hartley <peter.hartley@sigmatel.com>,
	Wim Van Sebroeck <wim@iguana.be>,
	Wolfram Sang <wsa@kernel.org>
Subject: [PATCH v2 07/10] rtc: stmp3xxx: unregister child watchdog platform device on unbind
Date: Wed,  2 Dec 2026 20:22:36 +0000
Message-ID: <e055dc62e1d7f3a802d0373bee59fcdfc2cfdade.1796242916.git.lee@kernel.org>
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

stmp3xxx_wdt_register() creates and registers the child
"stmp3xxx_rtc_wdt" platform device without tracking or unregistering it
when the parent RTC driver unbinds, and also assigns static wdt_pdata
directly to dev.platform_data where platform_device_release() passes it
to kfree().  After unbind, devres unmaps rtc_data->io and frees
rtc_data while the parent drvdata is cleared, so subsequent watchdog
operations or reboot notifications invoking stmp3xxx_wdt_set_timeout()
dereference torn-down parent state.

Register the child platform device via platform_device_register_data()
so its platform data is heap-allocated, and tie
platform_device_unregister() to the parent device with
devm_add_action_or_reset() so the watchdog device is torn down before
parent resources are released.

Fixes: 1a71fb84fda6 ("rtc: stmp3xxx: add wdt-accessor function")
Closes: https://sashiko.dev/#/bug/linux-4ddbfe9c-a03c-4a01-a3ce-357545121630
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: dmitry pervushin <dpervushin@embeddedalley.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rtc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Peter Hartley <peter.hartley@sigmatel.com>
Cc: Wim Van Sebroeck <wim@iguana.be>
Cc: Wolfram Sang <wsa@kernel.org>

 drivers/rtc/rtc-stmp3xxx.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/rtc/rtc-stmp3xxx.c b/drivers/rtc/rtc-stmp3xxx.c
index 7afcd14aeee5..98c2f8579689 100644
--- a/drivers/rtc/rtc-stmp3xxx.c
+++ b/drivers/rtc/rtc-stmp3xxx.c
@@ -92,24 +92,29 @@ static void stmp3xxx_wdt_set_timeout(struct device *dev, u32 timeout)
 	}
 }
 
-static struct stmp3xxx_wdt_pdata wdt_pdata = {
+static const struct stmp3xxx_wdt_pdata wdt_pdata = {
 	.wdt_set_timeout = stmp3xxx_wdt_set_timeout,
 };
 
+static void stmp3xxx_wdt_unregister(void *data)
+{
+	platform_device_unregister(data);
+}
+
 static void stmp3xxx_wdt_register(struct platform_device *rtc_pdev)
 {
-	int rc = -1;
-	struct platform_device *wdt_pdev =
-		platform_device_alloc("stmp3xxx_rtc_wdt", rtc_pdev->id);
-
-	if (wdt_pdev) {
-		wdt_pdev->dev.parent = &rtc_pdev->dev;
-		wdt_pdev->dev.platform_data = &wdt_pdata;
-		rc = platform_device_add(wdt_pdev);
-		if (rc)
-			platform_device_put(wdt_pdev);
-	}
+	struct platform_device *wdt_pdev;
+	int rc;
 
+	wdt_pdev = platform_device_register_data(&rtc_pdev->dev,
+						 "stmp3xxx_rtc_wdt",
+						 rtc_pdev->id, &wdt_pdata,
+						 sizeof(wdt_pdata));
+	rc = PTR_ERR_OR_ZERO(wdt_pdev);
+	if (!rc)
+		rc = devm_add_action_or_reset(&rtc_pdev->dev,
+					      stmp3xxx_wdt_unregister,
+					      wdt_pdev);
 	if (rc)
 		dev_err(&rtc_pdev->dev,
 			"failed to register stmp3xxx_rtc_wdt\n");
-- 
2.56.1.911.g883d8bcb20-goog

