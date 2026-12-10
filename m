Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891141;
	b=krfQveAJDcyIdIJ2ACYq8yk9Fq/yqqXwxxIRc7zGJAthBQkzH9iLx5wUKAEFIUyEdHFB
	 lHn5uzz1h9HG8VDIFF9lC3Ak24UItGmREeMPYroNbtWKJGddU55xLC73BAn0VauchQn3V
	 R3KX4cvI5sBmWTJwlF/T04AWpHouVr0m07oCSsqS2QFN/IVSo2XJ82ja7jK4xq93YLBZH
	 OJAGbbX1H9s5vHBs6RSCBKUdiBLN4bwGfC5ofezb0h11GePR13YE8GqQ2KTJN7zctcwWD
	 Zai7uE79O7s8ln5baY3ogcv/3wopuI6CsXpKOjkwbO/sIZtAnINsg+RdRU6GOqsUPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891141;
	h=DMARC-Filter:DKIM-Signature:Subject:Content-Transfer-Encoding:
	 Content-Type:Date:From:Message-Id:X-Original-From:X-Mailer:To:Cc:
	 Mime-Version:X-Lms-Return-Path;
	bh=Ft7ktWc8yUknvd61b2jbH9wUu8qtXkLaWU3EvcwfeYM=;
	b=iEUaE/n2JdeQKorsJt09PnnGhtNFSEfgJ9wPF4iyRW7o1/D/VKbDSVmIDUAyb4lFSGcv
	 cvDVIzRdQNEgv4YV61DN8yl+8zRXkPKBBl+0tsWDsJva3An+rKSCZFJHxFcNYSz81SuJ2
	 bhot/gasjgn9tRSzMY6UoXpkSjpPJyGMJeRb8AM8RrAmMSt+qmK6A4ymjlSfPpuJJnsj+
	 HOIr/w2Zn8HQU11Y7nGpbNRFdjrxtKATVqnnJ1QLv+vNQYdWqEY+20kpjeoTRaKQ6BXwb
	 7We2g0mevftUonZho9qgNKble9/biUI1mHs4ha+5WL8VcOpXklRXQdVGgeHok2VcH6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Fi1x37r8;
	arc=none smtp.remote-ip=209.127.231.111
Received: from va-2-111.ptr.blmpb.com (va-2-111.ptr.blmpb.com [209.127.231.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C462A606A338
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 08:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C462A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Fi1x37r8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796891129; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Ft7ktWc8yUknvd61b2jbH9wUu8qtXkLaWU3EvcwfeYM=;
 b=Fi1x37r84AjsfOZwsKt6260Nt178pAqb/nmsIwLavTVnWCGV0ZgpPSNjbB1GQjG+ay51OE
 4EfZvNTKSKkC8/Ru8QkK6uiEdebI1szWcaCUICJxWMuSir8sUvtFSollIUXRzfSt81X1vI
 1E4Zps3N4vu3MtwTxQuNoLsOR6F0r5nCUE/Tk/cygYBVCiN92PWfDGWrFFPIm4csMadVbq
 +2lUm0dPcCe3Qr328+kYoabe+Bgn7wkX1Q+4wG7F0svAWh9sSjNiJFWiF3kFZyNlDEhmU3
 GKY0WH1uQAVaaazxFOS0kuZe+HGqjDctVT0+neTpiSbE1dC9Aa+YzvIyZtaPFA==
Subject: [PATCH] rtc: test: avoid adding a pending alarm timer
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:24:58 +0800
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <20261210082458.34924-1-zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
To: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
Cc: <linux-rtc@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1a61f7+ae5f2a+vger.kernel.org+zhaogongyi@bytedance.com>

test_rtc_set_alarm() arms the alarm timer when RTC_WKALM_SET enables
an alarm. A subsequent RTC_AIE_ON calls test_rtc_alarm_irq_enable(),
which adds the pending timer again and triggers a warning in
add_timer():

  add_timer
  test_rtc_alarm_irq_enable
  rtc_alarm_irq_enable
  rtc_dev_ioctl

Only add the timer if it is not already pending, leaving an armed
alarm and its expiry unchanged.

Fixes: 8be090299402 ("rtc: test: emulate alarms using timers")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/rtc/rtc-test.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-test.c b/drivers/rtc/rtc-test.c
index 9214497ece0a5..65d6a3c15b33e 100644
--- a/drivers/rtc/rtc-test.c
+++ b/drivers/rtc/rtc-test.c
@@ -83,10 +83,12 @@ static int test_rtc_alarm_irq_enable(struct device *dev, unsigned int enable)
 	struct rtc_test_data *rtd = dev_get_drvdata(dev);
 
 	rtd->alarm_en = enable;
-	if (enable)
-		add_timer(&rtd->alarm);
-	else
+	if (enable) {
+		if (!timer_pending(&rtd->alarm))
+			add_timer(&rtd->alarm);
+	} else {
 		timer_delete(&rtd->alarm);
+	}
 
 	return 0;
 }

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.39.5 (Apple Git-154)
