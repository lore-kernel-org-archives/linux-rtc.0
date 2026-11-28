Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908331;
	b=ENdUvZ8h1kEWfypkP6tjoUlghfH/haug1HUnu7Ft4H0ONtMVRcvJUQtJsmcte2/QJAJ0
	 3vMtf9sDGNSmI2Lrv23FyrXokBnu2EylMzsf0xl/bjhHgrhC9cJby2NGT2WH3vOAGSmVy
	 Ji+bYGvzvW56HyqUh4TDJtS/FIxV6KEvr0MMKZvz8oUN5Dq4NrRnWiQ1N8n8sQCo3UC1o
	 GkYAGbtCrq5yl1/NRssSWzva7yNpYH869G79zdTge9rq3jZZzePF1rgvoiDYc/Hz87ZqC
	 iQ8i1BhOn2he48MKF8jHKYQGfiROqPL5EmBg6KpGtaSfT89lsq41M77WVoHFvWOjnyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
	b=MgD0xDfcef3HN0RgR1/aV3UNzfv/yg5W3OzZjjYjhTDradL9bBnOnNK8s8GpK1mjUwcx
	 KB9x1QU5AqknqnRh0ixbFB7uqRaNKENt9B+9vf06HGZsPdLu7lQCcyPE+YRJgoT6xoHdT
	 KlG7R+CMiPOrDXD4uF1D8cFPxoz9aYStxaVvkAnzs5ri/2icQcefgcNrWyjy3isyBRjK4
	 st31eXVZ3W4JXIo9H+X90YER7tKsvzFnJbJilgz/HIslx3r9QabGWrcdrTYoe2NZFiDub
	 01h/NhdN5EiUqMB0zuI+9KP9bW89wFM2LZSb11ktODM3SBT68YERGcPZZb+TKb3Dijw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6A9606A325
	for <linux-rtc@vger.kernel.org>; Sat, 28 Nov 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6A9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-14394530ec6so3591175c88.1
        for <linux-rtc@vger.kernel.org>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=jmd4N2qAqtn39Iqg7Hu7ugX/hoH3rkAGGS7Y1ULsxgTlNP6C2xcgh4cQsjzbkh11t6
         4P8CZuc+OT1jKBOZqodOnspLiX8fnl7eMNj40nNf8tGTNQHaZfCI35xg+0YheQ2wTk1m
         ElR9H+wPJFo8QTgNPbCNFARhbzWuH3HRYLkW+CFXO1+4ILM2VKw/engxNuDtY/sApq66
         MqGBXxdc9j+kEEIFdCcCiWIVjckuULTJpnqQHsW1JNotuta1ED0S84mO/lEZjJHVnlGJ
         /tEdm1ZWXbF7k60V13DriW0uUZtWJOGUOrcC9HI5yACU7PQlQ8O9xDA1Dc0otLXzNKCT
         jdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=tk5ib9hKDhuKpyl/x2+yJ+NW6Os5CaftWvs1pGSrDlDVcXvYF2U/2MzzZV85l6V5iu
         bhoFKVsdzL9aAjRvwnU6OpcFfdHLBAcWhoJy23u1lJdA6LcHY82CRV4iSiFdt6r1zzcv
         p34lN37TrF7H4N5jawmtcCph2O1ms7rjtLU6iy7j1Ec1wfY943hPJ+RIPGuEKeRr+Lru
         Sg4OwNMl7G0MUU6XNCgFjpb08zMSkcXe17IX5F/HDgaB4dD1Pgkj2I8Um4f9M6GH2h0n
         ix73I+Dg0BWA9qOTxnJDTEI0X2ofLIQTgerkDYVqkfwzBVt+cO4PJmdMMCjO2tnr4afj
         ysHA==
X-Forwarded-Encrypted: i=1; AL+hErGvBaA2ll3Nn2M+2DddApOUQkFkR6eu3aXu13cTPNc1fHrTwTwerUhltUJUbyKaCwKGvHELYJ9ALuI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v3GL8lWahRmEMW72OTtEM1G74emYr+29xgk+TZix2Zt4dE8Mi
	ofnHKn/znGEjr+P1I/qSja/vCvhaETLIXgDlivIaK2/9VPRd1gRRp5Yw
X-Gm-Gg: AZFdTZejzrciUuI0W/0eTX2Q7MIsFJLEaUmFxMnLwX1CmLGpr3GLeEu/vPOJl+C7W6V
	bylooTMMhWSswuXobbsxIusKqjAdDRnQsOlFfYQ+LNhI6xuT4uUl78WS3O3UxxGmvurg3CjW63W
	GClBjS413wx2+fidhL88MZMw7YL4z8KdCD9Vn/VQHjuWr7lmdI9jgCx5GVQ0SlrdRLHCLzJJet7
	3M44Kzzr4M1LsHBaeV7J/NQ7PNQF7vYs8Oj0YOopAKGP/87TfzZgitFQ59PMm4rRSwmmoEQJCn2
	s/6mlRZ9WdrY7sPMy1K9/dAJ5zi13gLWMYUhz5zpDxrLAknzIjM+6er6VxSCjg02PV7Kia3+T1B
	DVBnVlnMPR5B9u79SF7YMox4apn7UE6uvmqR7rLdAbUaKP+Rq85iFofVazmN7EbBzJq8Jhf7Sqg
	ySvytAqy7hqspabpHCTk9gU9kPicaJjl3HLxyK5lfNhg3sVh6IAAJuMMj2DMzNOKoTv+hkWJ4w0
	zVQoDusTnsEOdAb/599ozX6t0k8JaFltkmQZdhEmVpAeENpQLCB3tR5BKINSjyq8db7OeE9/uPJ
	DVJtICCwE2wakrvs2ysOG2zmbc4AaSnvabSdbIOxGIaB8ZYTpRlFbgPHBRx+Xz6o
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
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

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0

