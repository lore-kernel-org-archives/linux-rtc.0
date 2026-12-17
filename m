Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539312;
	b=0LqDn8IIBVAhMFN6bTe/hHNnPNvwSVXUCvjX7nqcYjJkVFw9LB0b5aPcqsqORskfEswP
	 mrwd950IbNPnxtkk38assKNAKYuHplWDSlqBmU26aV7f6/zHNjK5Ri75ggr/S/g4GbPU+
	 zTBuctvOzgZiRXjrfS2gwswdgYyQUfNKwjwrzws5VCyH7eb6UcRWTzDatJIqMwWbsVR2N
	 RzH8U8Kq2oUnn/KZfZDJ2hFLnrKL+2lqoO41gFXTiY6eTuwzPsq0BdYEocDqw1bJGeu5e
	 5Jl6M+cT3uUSlqJz0EWIw7IUzJjo//Rnf8PeW+CTqgM4RHZjbYCB1VP3sfxfzKKMLQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nh86kbtXTmcmjvZSayfqrXeTRLzTTiVOpw5/X82iVFE=;
	b=G9mSGyKnslvMyY/qvwd+5sC5njrRU6uQt2slgssjTrV0ir7QPpvqOUQr8rOhdT6vGxs3
	 ckenRXfBKpGCFDbLgnjx7LyBLyLM2GxIpo2UBnhWpNPJrwzHE2LWlXCs+2BmHnfOtt3Rg
	 IWDtAR5EN1+yqHujkhDNyYLcF4N5tifrmJgAVlwKzU2/IC1cCKgJwLoVmDczWJThlF/kh
	 6SqoMAVD7iJcd4cSA+sEAnPZRXWDLAhAkPmRfeytdhhb0xFTTvCgdq+7FqZ8eEVlf3/zw
	 u6tlPi1MrCS8nnjL28Siq2ypxdB4AESviXnOTO+wA12e4axk8lVXB7aQJK3wcI4TaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6QmWshg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0FB606A323;
	Thu, 17 Dec 2026 20:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6QmWshg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878411F000DD;
	Thu, 17 Dec 2026 20:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539311;
	bh=Nh86kbtXTmcmjvZSayfqrXeTRLzTTiVOpw5/X82iVFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6QmWshgww4Fw5sE/XYP2Cvp97dwRWBvxBH930FxXi2p9jhdLAfghv2vZr5S0ZE1p
	 WN+rOzYe11gmmzPSV6bm8/rpcCW226CjSA1zK1lLnoXk5qP+0dsnY/mDyVn6pKcFzr
	 8OZ85d87LTIfdWPalayCUdkh287HYV79WOlCtdhsmPfuWM3eiew1vhrta3X/eGdPcV
	 NMdSq/nNGziOBAUYfww7JBeKqzcbzV1Sc5XQk8xofJI9v6sFjVM0rsz1Ll7L6Mmbtt
	 mSzymydYvNpaiCm5TrQ9d4nv6CfhZmkhei/H0ORcip7yyaPeP0YslKgz/pXr4Zk5Al
	 y4Rhzto3C4PGw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Peter Hartley <peter.hartley@sigmatel.com>,
	dmitry pervushin <dpervushin@embeddedalley.com>,
	Wolfram Sang <kernel@pengutronix.de>,
	Wim Van Sebroeck <wim@iguana.be>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 07/10] rtc: stmp3xxx: unregister child watchdog platform device on unbind
Date: Thu, 17 Dec 2026 20:26:30 +0000
Message-ID: <20261217202727.3810229-8-lee@kernel.org>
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

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-stmp3xxx.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/rtc/rtc-stmp3xxx.c b/drivers/rtc/rtc-stmp3xxx.c
index d79e282e3817..a5281b519540 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

