Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150857;
	b=fHT3gspWuPwLhk9a45tHWRgT/Us1CKmOL6UK6H2OjnXqwJtHViH1ZXtDWpatPOVDbjvJ
	 UvHRxTARrFbtT1PIaeeIkuHBbehJimPk7axhBdIDnjliWnjH+TSpaPe2LKn1GWNqNHM5w
	 DLCl14WmIdrw9Csrr9FrhVsjoRiE5swszQyXevhRJbwMo0OHOH4WlNsTDMGuSgdIdK5vA
	 mTn3C/d4OjClHBpmJgZRRMcKOK72nBHdBWbi2Irrc6BHfqcVI3fx8IeYM7m5gtRq1ydWV
	 zaQu/XpGsl2AfMZT+bnE7h8gnAPYZ72p4DYHoQm0S5MtjJmtv46QceT8q0/+cmNLbIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BQcFJCKPIyNPKckRq9KFsiPRGVeGKVf2vcHoxygiyhU=;
	b=rNnEi3uhead3yB9AJUYXMqZANZlV/7wZhMDja6cAN2TmLpzNHU+yFSBDPlxFWn+aM3HN
	 4EUhDoqZo31arGl3U7OGXu1a5lpyokcI/o6xL8PNi4rBoCKbG5lqR9AJqxnDpFR9/QOlg
	 PgpfIuGKpSrzlN1h6X4bNpaB2yZe/8AG8tz9ITgBTnjfduAUkMj+D4dmvSl9OTtJhoedZ
	 zl09chjylWMkwHSaPTvIvOOj3Trmtc84VLu6y76zglKugUtZvCayj5fGO/il3k/gezRrg
	 8s3lUBZi/8cZV8iD4UVw9jO3C4Tm4xpPhMAs23X7INdK3gWWs8fBIOU8aN0JhD0eiKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrkSzfEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BBE606C206;
	Sun, 13 Dec 2026 08:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrkSzfEf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150857;
	b=qszwXy7RPBshckFYl5tqlymKEQ0zLljVFc6DVpbSzVhLzRPQU6MI8eO0otwBlawa8r4I
	 c4g9gBNFaxhlfN9e0/DxDYvT0GqJkJ+MD8QZZP1ogGWF3n3DmLSQ0i2phD/UyAohAejmu
	 Kn1QJc5gRSdUrAvFQ2oaL5WyU5k7GLNG9XkQW2lR9sl5Kl9hSmVTySm5nvUPMaSLqtPmW
	 MOkr6wvXm6oroFScDxdjZ59eQppgatR/TG4PVyWIkUoOT23jl/HfoO1IDxIJrMikQ6AvO
	 I2hiPM969JcCweb3+FDEbxS8bEr8rRwu3wPDbIJ/cSym5VYO+pM1Vy6l9z+UKja1ncA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BQcFJCKPIyNPKckRq9KFsiPRGVeGKVf2vcHoxygiyhU=;
	b=Q4NgvkFwmUWek+TT8I98AKfOQSJIu3whfNSp3IHvpJvZeLRduFY22j/pL1y0jgxx95eU
	 R4j9wc/HT9H/TrjynC9YW1AyP3t9K1kqCvq3SrYSK7eNW13Rpb0ioP5rlz7kD1HyiV2l4
	 xGchcNv3BsYHsCPHmxHfv/pJKHO+SJK9BDIeGg9lgGhcA43LqmIvTNDlMA6MDAIccKDCY
	 vRg7oVXGliCjusNM7D39Cnyxibsun1cQGhNK57cRX6nlcS7nqaRhgKb5dL9gbi672o6gh
	 iyIxvkYm1FYmbPac9qnJiFH6aXDMXFErBvy9FJF1k58wC5iykD835ooLm6Y7H3tKnyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 679FE1F01570;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150857;
	bh=BQcFJCKPIyNPKckRq9KFsiPRGVeGKVf2vcHoxygiyhU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SrkSzfEfBJrqmmQm+qWbplZTJfUTTW5/+1KS1/20krrXWuUxoQqf4gqfckqk3VoJt
	 lSjoR3GLqHyllPm537SucGauazqjZDGoKkBxXG3uN9HkLof7FEwWMRY0+cWXDeUaFu
	 biOVJHluGdOqRXfPaQMHjyxFLbAPXZqHApZFUe69sGaNAZY6EB0olIm8TLcnwFys8a
	 3qcPBt+mZgntqkJtw6Xoms+wjZZfVV0pKJT64vUsnOrFTxal2qzDOUh50KRasGsqjH
	 mMSav1oWqlabhrJ4xH9XsUhQ9X5hVvQ9peb45PS0nTEkaEKERqVw6bBMojnIV2+/iw
	 9zAzkR//MlszQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E912F5333D;
	Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:16 +0530
Subject: [PATCH 2/4] rtc: mt6397: Allow other spare bytes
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
Message-Id: <20261213-aries-rtc-v1-2-f47b95696e4f@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=5912;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=elsVdw+l5lKkhYJAlbmoZHzBnfjaEkS/97d6VJjb8qg=;
 b=SY3RySfPYRKJgiQCNhT2MF3n038d5YxW//F6M+7r/3Ae8g6bwmuu2lUjBAf+GMBIlmqjEnYxH
 Vud8ta/c73+Bf04bB1CjerqagyIdps6frf7GJASlXpKgvZWEck6ONOD
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The nvmem cells of the RTC are the spare bits of the alarm registers.
Other PMICs keep their battery backed bytes in dedicated registers,
which may need a key sequence written before each value.

Describe the spare bytes as register, mask and key, and allow the SoC
data to give its own. Only commit the alarm registers when a spare byte
lives in one of them.

No functional change for the existing PMICs.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/rtc/rtc-mt6397.c       | 76 +++++++++++++++++++++++++++++++-----------
 include/linux/mfd/mt6397/rtc.h | 11 ++++++
 2 files changed, 67 insertions(+), 20 deletions(-)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index ab402f9f85c3..5bac0836f4fe 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -249,32 +249,49 @@ static const struct rtc_class_ops mtk_rtc_ops = {
  * The spare byte of each of these registers, in the order a board addresses
  * them as RTC_NEW_SPARE0 to RTC_NEW_SPARE3.
  */
-static const u32 mtk_rtc_spare_reg[] = {
-	RTC_AL_HOU, RTC_AL_DOM, RTC_AL_DOW, RTC_AL_MTH,
+static const struct mtk_rtc_spare mtk_rtc_alarm_spares[] = {
+	{ .reg = RTC_AL_HOU, .mask = RTC_SPARE_MASK },
+	{ .reg = RTC_AL_DOM, .mask = RTC_SPARE_MASK },
+	{ .reg = RTC_AL_DOW, .mask = RTC_SPARE_MASK },
+	{ .reg = RTC_AL_MTH, .mask = RTC_SPARE_MASK },
 };
 
+static const struct mtk_rtc_spare *mtk_rtc_spares(struct mt6397_rtc *rtc,
+						  unsigned int *num)
+{
+	if (rtc->data->spares) {
+		*num = rtc->data->num_spares;
+		return rtc->data->spares;
+	}
+
+	*num = ARRAY_SIZE(mtk_rtc_alarm_spares);
+	return mtk_rtc_alarm_spares;
+}
+
 static int mtk_rtc_nvram_read(void *priv, unsigned int offset, void *val,
 			      size_t bytes)
 {
 	struct mt6397_rtc *rtc = priv;
+	const struct mtk_rtc_spare *spares;
+	unsigned int num;
 	u8 *buf = val;
 	u32 data;
 	int ret = 0;
 
-	if (offset >= ARRAY_SIZE(mtk_rtc_spare_reg) ||
-	    bytes > ARRAY_SIZE(mtk_rtc_spare_reg) - offset)
+	spares = mtk_rtc_spares(rtc, &num);
+	if (offset >= num || bytes > num - offset)
 		return -EINVAL;
 
 	mutex_lock(&rtc->lock);
 
 	while (bytes--) {
-		ret = regmap_read(rtc->regmap,
-				  rtc->addr_base + mtk_rtc_spare_reg[offset++],
-				  &data);
+		const struct mtk_rtc_spare *sp = &spares[offset++];
+
+		ret = regmap_read(rtc->regmap, rtc->addr_base + sp->reg, &data);
 		if (ret)
 			break;
 
-		*buf++ = FIELD_GET(RTC_SPARE_MASK, data);
+		*buf++ = (data & sp->mask) >> __ffs(sp->mask);
 	}
 
 	mutex_unlock(&rtc->lock);
@@ -286,31 +303,48 @@ static int mtk_rtc_nvram_write(void *priv, unsigned int offset, void *val,
 			       size_t bytes)
 {
 	struct mt6397_rtc *rtc = priv;
+	const struct mtk_rtc_spare *spares;
+	bool trigger = false;
+	unsigned int num, i;
 	u8 *buf = val;
 	int ret = 0;
 
-	if (offset >= ARRAY_SIZE(mtk_rtc_spare_reg) ||
-	    bytes > ARRAY_SIZE(mtk_rtc_spare_reg) - offset)
+	spares = mtk_rtc_spares(rtc, &num);
+	if (offset >= num || bytes > num - offset)
 		return -EINVAL;
 
 	mutex_lock(&rtc->lock);
 
 	while (bytes--) {
-		ret = regmap_update_bits(rtc->regmap,
-					 rtc->addr_base + mtk_rtc_spare_reg[offset++],
-					 RTC_SPARE_MASK,
-					 FIELD_PREP(RTC_SPARE_MASK, *buf++));
+		const struct mtk_rtc_spare *sp = &spares[offset++];
+
+		if (sp->key[0] || sp->key[1] || sp->key[2]) {
+			for (i = 0; i < ARRAY_SIZE(sp->key); i++) {
+				ret = regmap_write(rtc->regmap,
+						   rtc->addr_base + sp->reg,
+						   sp->key[i]);
+				if (ret)
+					goto out;
+			}
+		} else {
+			trigger = true;
+		}
+
+		ret = regmap_update_bits(rtc->regmap, rtc->addr_base + sp->reg,
+					 sp->mask,
+					 (u32)*buf++ << __ffs(sp->mask));
 		if (ret)
 			goto out;
 	}
 
 	/*
-	 * None of it reaches the always-on domain until the write trigger,
-	 * which commits every pending alarm register at once -- so this runs
-	 * under the same lock the alarm paths take, rather than landing in
-	 * the middle of one of them.
+	 * The alarm register bytes do not reach the always-on domain until
+	 * the write trigger, which commits every pending alarm register at
+	 * once -- so this runs under the same lock the alarm paths take,
+	 * rather than landing in the middle of one of them.
 	 */
-	ret = mtk_rtc_write_trigger(rtc);
+	if (trigger)
+		ret = mtk_rtc_write_trigger(rtc);
 out:
 	mutex_unlock(&rtc->lock);
 
@@ -325,11 +359,11 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 		.name = "mt6397_rtc_spare",
 		.word_size = 1,
 		.stride = 1,
-		.size = ARRAY_SIZE(mtk_rtc_spare_reg),
 		.type = NVMEM_TYPE_BATTERY_BACKED,
 		.reg_read = mtk_rtc_nvram_read,
 		.reg_write = mtk_rtc_nvram_write,
 	};
+	unsigned int num_spares;
 	struct mt6397_rtc *rtc;
 	int ret;
 
@@ -381,6 +415,8 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 		return ret;
 
 	nvmem_cfg.priv = rtc;
+	mtk_rtc_spares(rtc, &num_spares);
+	nvmem_cfg.size = num_spares;
 
 	return devm_rtc_nvmem_register(rtc->rtc_dev, &nvmem_cfg);
 }
diff --git a/include/linux/mfd/mt6397/rtc.h b/include/linux/mfd/mt6397/rtc.h
index f4da579ec638..0f43ae61af52 100644
--- a/include/linux/mfd/mt6397/rtc.h
+++ b/include/linux/mfd/mt6397/rtc.h
@@ -70,8 +70,19 @@
 #define MTK_RTC_POLL_DELAY_US  10
 #define MTK_RTC_POLL_TIMEOUT   (jiffies_to_usecs(HZ))
 
+/* A byte of battery backed storage */
+struct mtk_rtc_spare {
+	u32                     reg;
+	u32                     mask;
+	/* Written to the register before each value, if not all zero */
+	u16                     key[3];
+};
+
 struct mtk_rtc_data {
 	u32                     wrtgr;
+	/* Spare bytes, if not the ones of the alarm registers */
+	const struct mtk_rtc_spare *spares;
+	unsigned int            num_spares;
 };
 
 struct mt6397_rtc {

-- 
2.56.1


