Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243877;
	b=OnMdZmHe5oknIu0B3qe+DdJ3P0UaZc/aQ2GHz3jxGWUoJWjraYW9IrW9/zxqNlKgmfLJ
	 97nMjcTqW4blp8FPBQIpp5dv0DBZRorDQ7MLaxjBOkz8PBovT7ocCwy3nbl2ty9TdPn6O
	 rz0SndLX8c9ZbolZ/dz0CEZwQCoOh+eL+lCE2fmYF1gzhzrgBgafLxJ10i0rulwfK7FzV
	 YKmS/P6csZt8r5RJcYmQHLHXFOxFZaJZYpEV81dtf53AWxUvZLi+o+E+drmM4/8qpuxXC
	 CmpLjlssOx6gRlxOakwt1cRF3OUXZBsjYNjokLpY7fz6sRwja0oqTbv3BkCZxL8wyxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243877;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GZ58+6IxbyLtVp6ayupuAi+D087/wNYxZWrMbruPpps=;
	b=rdjCBuF1r8a35/eqTsBhZ2e4hnwaRUpSuaFVejdNhXdpdg80elqwaomwbViWFIs3Bf0f
	 6EdDF1VSHuxpOYR3sAP9y/kV3LLPl/DWWEs76BWF1DNBq2hDP75WFczqO7c1tjhENOGk6
	 n7xcZgalleK1+C5S3neLIMaJZrmhNQn47X/6nB20M/T09SenCw35AFPNblwWxM3Kj5JVT
	 NnOfKHIpBctpyMe9X4NnGSgUl9V3E8CksAJrg70tlga0Er00QerYLiCQU/jGO8DHWrfCG
	 WGhQ78PF4JCbrBUyhCFqEmqRPLD3jF7J3QzRF0sAsIEW/spwwsRVTrEt5IlelTeuZBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miGyzb8f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071CF606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 10:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miGyzb8f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F881F00936;
	Mon, 14 Dec 2026 10:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243876;
	bh=GZ58+6IxbyLtVp6ayupuAi+D087/wNYxZWrMbruPpps=;
	h=From:Date:Subject:To:Cc;
	b=miGyzb8fxUeYcC+GzZrAwIFgoCOYq/lHnwREYUVtr4zmbhO77aduxn839rQR/F+l1
	 FIqWGU4iva5w7G1XEzmrUlHVq1FfJFnnEQTu2F5fXGe0hW8xaTwGEp3bew+Pc+6+1y
	 UDzr3naSc+/Bo6aiyIgTCukl7nN/ADA32E61M9A61Zu3bgPsQGp00Igt1F+SDdGjPO
	 FGTlzyWX5wsxXwxIqQtvalKd/88mC3yPSpKWUfN2WoRIADZb38m4yxMCtAhTPpUFXb
	 J2vAJC7KdGG2FxVav+q3Z1q9gbAD3av46OR6yOigfknYYSlxCr+HuEkooHIXCUvltk
	 fpEGHK/fC5WxA==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 14 Dec 2026 11:24:32 +0100
Subject: [PATCH] rtc: sunplus: pass device by pointer in
 sp_rtc_set_trickle_charge()
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-rtc-sunplus-device-ptr-v1-1-05e6da42a5d5@kernel.org>
X-B4-Tracking: v=1; b=H4sIAN/DH2sC/yXMQQqDMBBA0avIrDvQBA3SqxQXJhl1SknDTFIK4
 t2b2uVb/L+DkjAp3LodhN6s/EoN5tJB2Oa0EnJsBnu1zljTo5SAWlN+VsXYgkCYi6Ab5t7b0Qz
 eRWhxFlr4c47v099a/YNC+d3gOL72Y7UQegAAAA==
X-Change-ID: 20261214-rtc-sunplus-device-ptr-65a4b2815b6d
To: Vincent Shih <vincent.sunplus@gmail.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, kernel test robot <lkp@intel.com>, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797243875; l=3171;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=nwwy2UGzDR/B0PFKWCZjlUcJGWm9xrI5se0wLdLPlCM=;
 b=ufrQ8dfsOWeggj+FUAVoX9Z7MzAesbHxUX5d1qgNqgP+6blj9mDm9MSMfY/KJxBWmDZUZDH8g
 ZYb45wRQmkUDls3vTKHhRApoHJF5p2B5hCdpJLOBtSrye+PH6D8r53v
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

sp_rtc_set_trickle_charger() currently takes struct device by value,
which copies the entire struct device onto sp_rtc_probe()'s stack and
passes the address of that stack copy to dev_get_drvdata() and dev_*()
logging helpers.

Because struct device is over 1 KB, this bloats sp_rtc_probe()'s stack
frame to near the 1280-byte -Wframe-larger-than= threshold on 32-bit
ARM builds (and easily exceeds it if struct device grows by even a few
bytes).

Pass struct device by pointer instead.

Fixes: fad6cbe9b2b4 ("rtc: Add driver for RTC in Sunplus SP7021")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209222119.68VR2BeZ-lkp@intel.com/
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/rtc/rtc-sunplus.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/rtc/rtc-sunplus.c b/drivers/rtc/rtc-sunplus.c
index aeff6f1d259f..2ae232bd8be0 100644
--- a/drivers/rtc/rtc-sunplus.c
+++ b/drivers/rtc/rtc-sunplus.c
@@ -177,15 +177,15 @@ static irqreturn_t sp_rtc_irq_handler(int irq, void *dev_id)
  *         3              1                 1            16.0mA (0 Ohm without diode)
  * -------------------------------------------------------------------------------------
  */
-static void sp_rtc_set_trickle_charger(struct device dev)
+static void sp_rtc_set_trickle_charger(struct device *dev)
 {
-	struct sunplus_rtc *sp_rtc = dev_get_drvdata(&dev);
+	struct sunplus_rtc *sp_rtc = dev_get_drvdata(dev);
 	u32 ohms, rsel;
 	u32 chargeable;
 
-	if (of_property_read_u32(dev.of_node, "trickle-resistor-ohms", &ohms) ||
-	    of_property_read_u32(dev.of_node, "aux-voltage-chargeable", &chargeable)) {
-		dev_warn(&dev, "battery charger disabled\n");
+	if (of_property_read_u32(dev->of_node, "trickle-resistor-ohms", &ohms) ||
+	    of_property_read_u32(dev->of_node, "aux-voltage-chargeable", &chargeable)) {
+		dev_warn(dev, "battery charger disabled\n");
 		return;
 	}
 
@@ -203,7 +203,7 @@ static void sp_rtc_set_trickle_charger(struct device dev)
 		rsel = BAT_CHARGE_RSEL_0_OHM;
 		break;
 	default:
-		dev_err(&dev, "invalid charger resistor value (%d)\n", ohms);
+		dev_err(dev, "invalid charger resistor value (%d)\n", ohms);
 		return;
 	}
 
@@ -219,7 +219,7 @@ static void sp_rtc_set_trickle_charger(struct device dev)
 		       sp_rtc->reg_base + RTC_BATT_CHARGE_CTRL);
 		break;
 	default:
-		dev_err(&dev, "invalid aux-voltage-chargeable value (%d)\n", chargeable);
+		dev_err(dev, "invalid aux-voltage-chargeable value (%d)\n", chargeable);
 		return;
 	}
 
@@ -288,7 +288,7 @@ static int sp_rtc_probe(struct platform_device *plat_dev)
 
 	/* Setup trickle charger */
 	if (plat_dev->dev.of_node)
-		sp_rtc_set_trickle_charger(plat_dev->dev);
+		sp_rtc_set_trickle_charger(&plat_dev->dev);
 
 	/* Keep RTC from system reset */
 	writel(DIS_SYS_RST_RTC_MASK_BIT | DIS_SYS_RST_RTC, sp_rtc->reg_base + RTC_CTRL);

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-rtc-sunplus-device-ptr-65a4b2815b6d

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

