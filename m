Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522738;
	b=4LhOem3NQme3L9S37ZN7MlIcSWsLpOd7IkshFoZm2+UhEI6NxikXEaZpTbnd5/1UnWOX
	 ViWhCyBClCXVZWx6+qrpkkoKtNEdfaLC91mDhx2XNQlygTio28rgIIc+TT0ONZfTMQvZP
	 K+c74MpL1htkVkW8G3ABtpjZl5H1ipie8lyzYt0846jQ6Z/BujBK1l+ZeUHAnzFqynonc
	 hZyVrnE0pyHC6dUmDoaxdMOZ/eUzo3RinWRwy6KGvArF8ppTmFxjtrTpMjpeBRnoFrjfo
	 eH3GWu9hKh+IkVIvarVbACBxY7I+wV6V2BdSvOfuNWaT+0Bd0GUvLEacVZbsX/1WGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
	b=ir1ZuzMW0xsZ9MwnzQTIcHPtuRirmcKyC0e6fau3lAdx6g2hYin6HIrXZEbN6cyW1F10
	 LcGXhZRQ5WGAnt4f5qzYy3w0lEwSe0bMi9RC+jJ33RwOs7qenyAz8e3KIz1MgIqzKfbpH
	 EFjWG45eISm7FOiQ7R+otJ5HChcXsVMgJS9eCOSmPFwzCL9kfZktRXacNTagYRzOkgDuG
	 6CWNP8QmsgjeF05AwesyIXvlhClUpPETeKmpmujBPdM28HMIUOK77WABbkjEAaCzr2GpR
	 0V5E3OgIpih3S4gAaucnkPJDZS6Do2RVSyc/fnXJu24ZG1h0705T/aeJ8ehnEv07tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kyJOr2hw;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F123606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 15:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kyJOr2hw
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so562376f8f.1
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 07:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797522736; x=1798127536; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=kyJOr2hwTxDiMHDE8mXoX0wN8jkVnOSkD/q5xK+U0eESiGh9pYt5MN0YoEkf/6cX4/
         ob92+ptWB5Zf0iyuLW+R3P1gCfUSMLOFXqoCSHAuQr146e8Imy45g7D1tzxEn8uAUlvC
         4mzSlbaYBAkwxB21Q3na3SiGC9g+DOAReoQCZhfowOwNj0vZd05JJo/e9qeqPO9LJ8Eb
         hgwsz9dXT+yE6/0CEUrJNnhsoumEG5z+oYAlOHt2RoY62lU6VyGfGFrWy1kFm1n+RZks
         bgio2MAAG2Ox2DgiobIgRnIGmF65sTVRJ3mOYJ8Lsd3/Gs7oTME31jZV5e4ek2uAH0+M
         BLsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522736; x=1798127536;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aRyIen0GKNfbm3wuAMwoWYBOeLI+90HVKwiqjoP+lBE=;
        b=cF11EiGkU++lkFXb54MRd0ZaM1VUnmg2dn9OVsIsmYFK1M7LmbWhATyZEqKvOACF2e
         br/rHwlLfMszDjK+3aMc+Lhp1Z1empAInPAi55/fiinOUOeEOgYvMqffeiLjzHkh1zFm
         Ivx39m9iuiSU7O9DfzR7h1OVb2X2Mesc4mjx3tsaXVUi3lIICSpcR3QdeUQ7j45gqEsO
         DtflMW2C0tNFSydcEYXJinAXJ0JzY2/BO+CEtCzCvWkXfRmXkCXJAu4PQInUF7KTV9NT
         omm5MwKJs94EOhUwQFWHkMNOOMMOJXixP2ur88sLbHl3WHYJNkjNP3J7zQEE+gfvoEpJ
         60Xg==
X-Gm-Message-State: AB4q+uH2Drqj3KzpPV0Aal9rezCpMb+F+HZEy/8vQd6qthh/qn/TWFC+
	odryI3NeqHW6Ut2mXJ2Dp8WrtH2d3ijWw36J3b1nHdLtSxu/iJxLLmXp7NZiOUZ+cXlZqiJM/dn
	wLpmY
X-Gm-Gg: AZFdTZdbirZToeYl+fcogLIQGno9rv4N1GPbnzr9gO2/d3u4+s8qKJoOLS4FwzwubwH
	2Xjm2dCXsEsy172TVigQSTfNcRBbhBRFSgLY0ozJlIpe9nM2Mw2JjaeI4Ce8mIDYDGwRBsc0cQc
	D377CCJgDW1QSiJwx0NFNmCwBh4SZiaJLsrg97pv/xkISkFIBK0TLqDJ9dJFsT8JMR/PjTVZqod
	eqBk2IyH504BhYVeLIqbSlu4/GWJf0QeEdFwx+pNo7WZs8xxClEbAXC3YcLL2G4vPbpWO4T1Ks4
	6NB8TzBh6lSr0bDDHfAF9+Tl3w5IVNmlPipBB3Jsa4KFr/bBBPfOpZfNz0tAlAZdY/5+wLZv8/n
	xiyStBIRZDWe7/npK5EHzhaRcBE/nSC2uf6x2ZaWExLld7RC1Gy9Jd0E2LfwThQTTQTtirdvte4
	TdJJAX9voEy/YVSuieMImmIztXc6VIJmNKSRDgPO6hGrfjkCL5Za4FTrVvbo3xgf+dK+bUfovsz
	BguFENbUHLY2dhM8BUmwBQw1lz0EpBNwXeHkr/hlUIFQ8UAPzcJ6D0v/hwqckvbnQC+HlqPgJY8
	KINpvyzhViIe12J5+czWP433z3dK6ihPTfqKZoVjV7sEubXiBtigeOsZxtCXjVLXqmOulA==
X-Received: by 2002:a05:6000:4a17:b0:4e5:b38:b72e with SMTP id ffacd0b85a97d-4ec1dc6aa40mr4240174f8f.52.1797522735493;
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec1eaea34bsm5300629f8f.21.2026.12.17.07.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:15 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 16:52:07 +0100
Subject: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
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
Message-Id: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORuwZWzgq4iHLM22iLbSdFMYe
 /dVPX6H/9/AJKsYXJoNsqxqmmKFOzXAM8VJUEM1+LPvnHc90vORJmW0eSkhvSPmwuhpCC1T2/W
 BoKavLKN+ftvr7W9bhrtw+b5g3w/TQIrReAAAAA==
X-Change-ID: 20261217-amlogic-shutdown-rtc-2abd4ca467da
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2351; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=4omSWi1CUBTkuHK0Jm4PvkCZsoNIqJ1DkMu03HwIToU=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqrHq3k4Nq7bwqWJn+nrvwhMWp52bp7LeJ6qdf3tCpd
 fEs9treUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlIr2JkaI1ZluyS1hF7tN2j
 7HD36o13vvpOyA22e7PK7mDVmWX3ZzAyvJ/LvzXBqNSM01nLaaWk1qk2vobip2Fua7Yt2nVE43s
 IDwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The firmware of Amlogic's system control processor wakes the system the
number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
it at suspend only, so an alarm set before a power-off, such as with
"rtcwake -m off", never powers the system back on.

Arm the alarm in the shutdown callback as well, at power-off only: on
reboot, the register would keep an alarm for the next power-off.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Tested with "rtcwake -m off -s 30" on an AML-S905X-CC with Amlogic's
SCP and on an AML-S905D3-CC with a custom SCP.
---
 drivers/rtc/rtc-meson-vrtc.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-meson-vrtc.c b/drivers/rtc/rtc-meson-vrtc.c
index e5f9f05ffee0..bf85f13dd63c 100644
--- a/drivers/rtc/rtc-meson-vrtc.c
+++ b/drivers/rtc/rtc-meson-vrtc.c
@@ -86,7 +86,8 @@ static int meson_vrtc_probe(struct platform_device *pdev)
 	return devm_rtc_register_device(rtc);
 }
 
-static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+/* Hand the pending alarm to the firmware, which wakes the system that many seconds later. */
+static void meson_vrtc_arm_wakeup(struct device *dev)
 {
 	struct meson_vrtc_data *vrtc = dev_get_drvdata(dev);
 
@@ -111,6 +112,11 @@ static int __maybe_unused meson_vrtc_suspend(struct device *dev)
 				alarm_secs);
 		}
 	}
+}
+
+static int __maybe_unused meson_vrtc_suspend(struct device *dev)
+{
+	meson_vrtc_arm_wakeup(dev);
 
 	return 0;
 }
@@ -135,8 +141,16 @@ static const struct of_device_id meson_vrtc_dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, meson_vrtc_dt_match);
 
+/* The firmware keeps the alarm through power-off and powers the system back on. */
+static void meson_vrtc_shutdown(struct platform_device *pdev)
+{
+	if (system_state == SYSTEM_POWER_OFF)
+		meson_vrtc_arm_wakeup(&pdev->dev);
+}
+
 static struct platform_driver meson_vrtc_driver = {
 	.probe = meson_vrtc_probe,
+	.shutdown = meson_vrtc_shutdown,
 	.driver = {
 		.name = "meson-vrtc",
 		.of_match_table = meson_vrtc_dt_match,

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261217-amlogic-shutdown-rtc-2abd4ca467da

Best regards,
--  
Jerome

