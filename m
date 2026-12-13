Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150858;
	b=M6AmqGzJC6roGM5gXb8TCeSE8F0cuu6saMqN+kuNGaC4fL5anWXZN/JSeIQMtxxrTaTv
	 C7B0CoK5tojIbPQmlT9PUJHsaX8UfL/a5qlgqjhQHcYkofU+fQOw6s/nT19NUDxZxDO+a
	 k7oYUyu/aEs4DewIOe9ZN3kUYTvK2/KxClQWl1mm1vYw2+8qQvK+uesxQrO9kpgiHmluu
	 ClTxaRIULXfh9IvSIDAwMsbII0Ras1k/JakAP/fIbIOpc8Ccg6BhF173mwSMmuzNFHSJI
	 C2Yo53de1uKezFl7o1zGNFwEBKIT7PuBjDTTMu6mJAHejGYbg/iV8z44Ewxw8B16YdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIn1HufFNt0YdqTUXvz7440RASxkwxXz0YspIP3KjAA=;
	b=jqLFUYyzCzYi7/56VK2Gji/IX2d/HfvMsPfAykq4tugqFYiXoNWkpway3sMhtXcTY9Cj
	 vHWAfv+WyG4yrBIw5Zvui6rLeQcVpkJZaFgmYRduEjvfQYkihRP4a2EbWhg88SU33/wjZ
	 7MAP/ZYujHBwWwJO4nS8J10r/r3FUeSGyATEA3+tmTVsui/XN7uqlF928wRsB11zoCMFd
	 VSmE5R73wvuBxeUt7Sn1BLgHwmuaWXOxmD2h/hbiSvn4TGmI56IWVwhIFHydcDzbaMzR0
	 pH9+q2Jn/iG7+qQnDIeBTM3kSB/zvhpU0bGOMe5dQaP3zAekI3BaliSjYx5hY+bbnRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1em0DLL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D28B606C20E;
	Sun, 13 Dec 2026 08:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1em0DLL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150857;
	b=hmVh7qgxkH3fhQQhWwdEEGCSAdz3X31ingVk1G+hlXdOlges1NGesdusF4aZ/s1TFvaP
	 6goV8mfs0Xl1XV7u4B/ekvFrQ89Ulx1mRQwZlqJuvwx2BosfdCsMJpaIaedY7L9wbtCLm
	 /6GjJT+WPNVb/rI3V/dvPF9w1qJVxzfu8l5HFc75CqWJHNNpFldkIc/4XDxaMBFZN35dZ
	 nw4V9bykwqI+68AyVz27Blp+PlbTmSFlVly9wl7oGoOV3Reupb0yicOQ59qKgQ44Wr9X7
	 yaq3W/bU667cabbiWPZ5//LpMvDAzWVasQDv0LSrx2n5P6uxD4E/CFwF0XB0NHlFZww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dIn1HufFNt0YdqTUXvz7440RASxkwxXz0YspIP3KjAA=;
	b=L6jnJQVpIzMylDSeaw7hy5rtrrp/PPtgu1u8hytspat7zJwQdTRq+fmq5SKfApxBOXHl
	 U2ELR1nm0hs4s0bQeJHM1QBAjjs9BMtPcCWXh8N15xEbQLM7LIFAmRlalW7HDpEhXWcsm
	 MRmVp6jRetcGj3diY4kq7sbHJHlH80IowSG1j6gKs0VGfRZHc4pUJGmVB+t4VCTdoNV0r
	 kGxoj9FjcJaObmQQnVJU4BMgeMN9FX7FyiV00+WtIxATg1UAq7TVU3e3UClh/jUYrG/1g
	 9DOGH6IYKRH9inJ2E/0UrumFPJ3k5xs72ksTWeVS92fpQkcKWhfMYQjuxJtIeTjFhPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C5E11F01812;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150857;
	bh=dIn1HufFNt0YdqTUXvz7440RASxkwxXz0YspIP3KjAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O1em0DLLzAiWqjGRVFh1mn+dTR1ZkC8zkr98Epl0/bNoEVZuGeBcTxZD1KIkTJ9z3
	 zB4dmX27Dhhx3Q3XI3OBw62EFo/gmkIqiM2c629nGR2uNCwQWVQscCEbo2jwaa7mOb
	 aqve45/iXy1deB2dq2JDEPuItL2TdohqQU/Sp2j+/frPa1mkgXLV64Xera1Pg+yQUd
	 EhlsrCWQnnJwryxmEYlkksiHD+0hI1b/CHcHo/owOKGIpqcjcbW6EKJzTu7BPiMC/Y
	 JnlsrDqaJlh57OPoQ3LB7jNrCpdb6988EtPWUvm5Aysu2+CMLGTdmBWe1YZr1YWMwJ
	 sKn4JbgPFTHTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 281B453348;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:17 +0530
Subject: [PATCH 3/4] rtc: mt6397: Add a year offset and alarm quirks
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
Message-Id: <20261213-aries-rtc-v1-3-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
In-Reply-To: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=6295;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ufNvR+n0n6Co6eNf6R5fA8E8e8QZVNjTqI22dhctPAw=;
 b=AQgtaHbpKtn72qQrWvvXcgzh4eG2BSQwPNwAMvcY/jEURWlvQTcRlQZq3B22Hrxg5R8MJL+Xj
 XE8QIo6mFmGBCubyUSMT9DJ8CqJLWI3fc/z3gSejD8B4wlNdaNHg26v
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6685 RTC differs from the MT6397 family in a few ways:
- its year counter starts in 1968, as set by the vendor software that may
  share it, instead of 1900;
- the alarm status in BBPU must be reset before the next alarm can fire;
- in one-shot mode, the alarm enable is cleared before the alarm
  interrupt status latches, so the alarm never raises an interrupt.

Add SoC data for these.

No functional change for the existing PMICs.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/rtc/rtc-mt6397.c       | 49 ++++++++++++++++++++++++++++++++++--------
 include/linux/mfd/mt6397/rtc.h | 11 ++++++++++
 2 files changed, 51 insertions(+), 9 deletions(-)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index 5bac0836f4fe..840617635640 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -38,6 +38,21 @@ static int mtk_rtc_write_trigger(struct mt6397_rtc *rtc)
 	return ret;
 }
 
+static int mtk_rtc_reset_alarm_status(struct mt6397_rtc *rtc)
+{
+	int ret;
+
+	if (!rtc->data->reset_alarm_status)
+		return 0;
+
+	ret = regmap_write(rtc->regmap, rtc->addr_base + RTC_BBPU,
+			   RTC_BBPU_KEY | RTC_BBPU_PWREN | RTC_BBPU_RESET_AL);
+	if (ret)
+		return ret;
+
+	return mtk_rtc_write_trigger(rtc);
+}
+
 static irqreturn_t mtk_rtc_irq_handler_thread(int irq, void *data)
 {
 	struct mt6397_rtc *rtc = data;
@@ -52,6 +67,7 @@ static irqreturn_t mtk_rtc_irq_handler_thread(int irq, void *data)
 		if (regmap_write(rtc->regmap, rtc->addr_base + RTC_IRQ_EN,
 				 irqen) == 0)
 			mtk_rtc_write_trigger(rtc);
+		mtk_rtc_reset_alarm_status(rtc);
 		mutex_unlock(&rtc->lock);
 
 		return IRQ_HANDLED;
@@ -78,7 +94,7 @@ static int __mtk_rtc_read_time(struct mt6397_rtc *rtc,
 	tm->tm_mday = data[RTC_OFFSET_DOM];
 	tm->tm_wday = data[RTC_OFFSET_DOW];
 	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_TC_MTH_MASK;
-	tm->tm_year = data[RTC_OFFSET_YEAR];
+	tm->tm_year = data[RTC_OFFSET_YEAR] + rtc->data->year_offset;
 
 	ret = regmap_read(rtc->regmap, rtc->addr_base + RTC_TC_SEC, sec);
 exit:
@@ -120,7 +136,7 @@ static int mtk_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	data[RTC_OFFSET_DOM] = tm->tm_mday;
 	data[RTC_OFFSET_DOW] = tm->tm_wday;
 	data[RTC_OFFSET_MTH] = tm->tm_mon;
-	data[RTC_OFFSET_YEAR] = tm->tm_year;
+	data[RTC_OFFSET_YEAR] = tm->tm_year - rtc->data->year_offset;
 
 	mutex_lock(&rtc->lock);
 	ret = regmap_bulk_write(rtc->regmap, rtc->addr_base + RTC_TC_SEC,
@@ -166,7 +182,8 @@ static int mtk_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	tm->tm_hour = data[RTC_OFFSET_HOUR] & RTC_AL_HOU_MASK;
 	tm->tm_mday = data[RTC_OFFSET_DOM] & RTC_AL_DOM_MASK;
 	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_AL_MTH_MASK;
-	tm->tm_year = data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK;
+	tm->tm_year = (data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK) +
+		      rtc->data->year_offset;
 
 	tm->tm_mon--;
 
@@ -202,7 +219,8 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	data[RTC_OFFSET_MTH] = ((data[RTC_OFFSET_MTH] & ~(RTC_AL_MTH_MASK)) |
 				(tm->tm_mon & RTC_AL_MTH_MASK));
 	data[RTC_OFFSET_YEAR] = ((data[RTC_OFFSET_YEAR] & ~(RTC_AL_YEA_MASK)) |
-				(tm->tm_year & RTC_AL_YEA_MASK));
+				((tm->tm_year - rtc->data->year_offset) &
+				 RTC_AL_YEA_MASK));
 
 	if (alm->enabled) {
 		ret = regmap_bulk_write(rtc->regmap,
@@ -217,7 +235,8 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 		ret = regmap_update_bits(rtc->regmap,
 					 rtc->addr_base + RTC_IRQ_EN,
 					 RTC_IRQ_EN_ONESHOT_AL,
-					 RTC_IRQ_EN_ONESHOT_AL);
+					 rtc->data->alarm_no_oneshot ?
+					 RTC_IRQ_EN_AL : RTC_IRQ_EN_ONESHOT_AL);
 		if (ret < 0)
 			goto exit;
 	} else {
@@ -385,6 +404,10 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	rtc->regmap = mt6397_chip->regmap;
 	mutex_init(&rtc->lock);
 
+	ret = mtk_rtc_reset_alarm_status(rtc);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to reset the alarm status\n");
+
 	platform_set_drvdata(pdev, rtc);
 
 	rtc->rtc_dev = devm_rtc_allocate_device(&pdev->dev);
@@ -405,10 +428,18 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	device_init_wakeup(&pdev->dev, true);
 
 	rtc->rtc_dev->ops = &mtk_rtc_ops;
-	rtc->rtc_dev->range_min = RTC_TIMESTAMP_BEGIN_1900;
-	rtc->rtc_dev->range_max = mktime64(2027, 12, 31, 23, 59, 59);
-	rtc->rtc_dev->start_secs = mktime64(1968, 1, 2, 0, 0, 0);
-	rtc->rtc_dev->set_start_time = true;
+	if (rtc->data->year_offset) {
+		/* 7 bit year counter starting in 1900 + year_offset */
+		rtc->rtc_dev->range_min = mktime64(1900 + rtc->data->year_offset,
+						   1, 1, 0, 0, 0);
+		rtc->rtc_dev->range_max = mktime64(1900 + rtc->data->year_offset + 127,
+						   12, 31, 23, 59, 59);
+	} else {
+		rtc->rtc_dev->range_min = RTC_TIMESTAMP_BEGIN_1900;
+		rtc->rtc_dev->range_max = mktime64(2027, 12, 31, 23, 59, 59);
+		rtc->rtc_dev->start_secs = mktime64(1968, 1, 2, 0, 0, 0);
+		rtc->rtc_dev->set_start_time = true;
+	}
 
 	ret = devm_rtc_register_device(rtc->rtc_dev);
 	if (ret)
diff --git a/include/linux/mfd/mt6397/rtc.h b/include/linux/mfd/mt6397/rtc.h
index 0f43ae61af52..019e473d6b09 100644
--- a/include/linux/mfd/mt6397/rtc.h
+++ b/include/linux/mfd/mt6397/rtc.h
@@ -15,6 +15,8 @@
 #include <linux/rtc.h>
 
 #define RTC_BBPU               0x0000
+#define RTC_BBPU_PWREN         BIT(0)
+#define RTC_BBPU_RESET_AL      BIT(3)
 #define RTC_BBPU_CBUSY         BIT(6)
 #define RTC_BBPU_KEY            (0x43 << 8)
 
@@ -80,6 +82,15 @@ struct mtk_rtc_spare {
 
 struct mtk_rtc_data {
 	u32                     wrtgr;
+	/* Years between 1900 and the year 0 of the hardware, if not handled by the core */
+	int                     year_offset;
+	/* The alarm status in BBPU must be reset before the next alarm */
+	bool                    reset_alarm_status;
+	/*
+	 * In one-shot mode the alarm enable is cleared before the alarm
+	 * interrupt status is latched, so no interrupt is ever raised
+	 */
+	bool                    alarm_no_oneshot;
 	/* Spare bytes, if not the ones of the alarm registers */
 	const struct mtk_rtc_spare *spares;
 	unsigned int            num_spares;

-- 
2.56.1


