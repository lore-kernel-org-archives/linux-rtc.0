Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714160;
	b=LGbPsuDhFifcxuu74WujrnKuxXuCLckW7WvlLLjtW7EtY/jDZrFYC+B0HYgOmhG+dooy
	 AQQ03KnBwCxUjw2tI6TC0kJesa3U4ctQMLks7Gz6b01NZkCULr+Q0PTGF5bQVg8nT4WFh
	 9yIQmOgzG4dMIZ42+Jr/WOAqPx9KRcV/8idifIqsBp3dQmCayj0L5fhWnSsiBQp59QBC/
	 0pqZdXs58W5cETk1vxCkVc3k6OkoQf0m0q+h65rhO5Uzv2BWw2XW3EVppJCtyNUUF05HR
	 0reJt3dCD7RCu1YR1/a1ASmfYeSPhBke1xggxLw3aKxIZqKzVY/10zsFMKOVi10BWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714160;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=nSESqdMIu4sSO5GrUg4df8qT54e+VJj+tGjVIzk2WwE=;
	b=BiB3Ig4OLkbElffODW48IMYADO9vdy5cSxOEtEjMu60kBpsxjPtdqZR1ja/UW9D0Orit
	 Y6ZTVXojQIN9Xzpr/P76CgLpWohxO0snH3oQ+5J5i9XCp2l74v46ZgYfXHat5Fp1Ye6q3
	 VmXDkpBX+BxXd09CKhLoUQLUDE77NCRTS2GejdFhfjNPrPFDGC9oDCLJTkBfxUMkSTRVt
	 WBEURUr+6J5Xfmv5rJyLUjPmC9DsrNTIusYydZtQ1oDXcXghh+jehieA6gArUCKx/OWwn
	 7UhhGLvIMmskFkTYTfjZuEKfSt7Dn4NuI6O76jZNlyPp+jcP+q1yVXtPl5Kuhb8retw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1nfr4.red;
	spf=pass smtp.mailfrom=1nfr4.red;
	dkim=pass header.d=1nfr4.red header.i=@1nfr4.red header.a=rsa-sha256 header.s=MBO0001 header.b="sfUHYdX/";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BB6606A31F;
	Thu, 31 Dec 2026 10:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=1nfr4.red
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1nfr4.red
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1nfr4.red header.i=@1nfr4.red header.a=rsa-sha256 header.s=MBO0001 header.b=sfUHYdX/
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4k0Nwj3FyTzMljs;
	Thu, 31 Dec 2026 11:49:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1nfr4.red; s=MBO0001;
	t=1798714149;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nSESqdMIu4sSO5GrUg4df8qT54e+VJj+tGjVIzk2WwE=;
	b=sfUHYdX/htMb2qKpe5cO1y1CIBoQntTYPx1KouYbDut55BRgD8YQsWtJJd0eu/0UPK1+ht
	qCNhpSCz7/CWloOi6h82rKVk3tIgyJOnTeGDVhOIcdpkwtuIfK53y5n6ryexQ0Vn1mBX/Y
	/k0snoynjz8ce9dgBVZV2o01hCiplWK6YhfA7P1LM39WMQSKK03yKyMf10cMRnkSciXcBB
	X0/YSPj2d2CTXBtH8aSD+W4wUUKg6o6qieV/HjvfVOH05TSQ7wcruqACCf//QKB0WZ591j
	kxh4SkpO73T/OuoC0MTFs2Jc7WMH07kq1DCg0tTYNB4gdF4AX/cc73cmUAzLwg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of git@1nfr4.red designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=git@1nfr4.red
From: Kanishka Purohit <git@1nfr4.red>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Kanishka Purohit <git@1nfr4.red>
Subject: [PATCH] rtc: rk808: Only correct for Nov 31 bug on affected variants
Date: Thu, 31 Dec 2026 16:18:56 +0530
Message-ID: <20261231104856.2345078-1-git@1nfr4.red>
X-Mailer: git-send-email 2.98.0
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
X-Rspamd-Queue-Id: 4k0Nwj3FyTzMljs

From: Elaine Zhang <zhangqing@rock-chips.com>

The Rockchip RTCs in the RK808 and RK818 have a hardware bug where November
has 31 days. This driver previously erronously applied the fix for those
to all Rockchip RTCs. Per a commit in the vendor tree, this bug has been
fixed in other variants.

Gate the compensation of the bug behind a per-device `nov31_bug` flag,
enabled only for the RK808 and RK818 variants. Also explicitly handle
all variants during probe, returning -ENODEV for unrecognised variants.

Fixes: dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support.")
Link: https://github.com/rockchip-linux/kernel/commit/c44e5e04a470d8aae3d24cf29e83afd02cd42aba
Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
[Kanishka: use bool instead of flag, handle variants explicitly]
Signed-off-by: Kanishka Purohit <git@1nfr4.red>
---
 drivers/rtc/rtc-rk808.c | 36 +++++++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
index 718f19b59..37cc3133d 100644
--- a/drivers/rtc/rtc-rk808.c
+++ b/drivers/rtc/rtc-rk808.c
@@ -54,10 +54,11 @@ struct rk808_rtc {
 	struct rtc_device *rtc;
 	struct rk_rtc_compat_reg *creg;
 	int irq;
+	bool nov31_bug;
 };
 
 /*
- * The Rockchip calendar used by the RK808 counts November with 31 days. We use
+ * The calendar used by the RK808/RK818 counts November with 31 days. We use
  * these translation functions to convert its dates to/from the Gregorian
  * calendar used by the rest of the world. We arbitrarily define Jan 1st, 2016
  * as the day when both calendars were in sync, and treat all other dates
@@ -136,7 +137,10 @@ static int rk808_rtc_readtime(struct device *dev, struct rtc_time *tm)
 	tm->tm_mon = (bcd2bin(rtc_data[4] & MONTHS_REG_MSK)) - 1;
 	tm->tm_year = (bcd2bin(rtc_data[5] & YEARS_REG_MSK)) + 100;
 	tm->tm_wday = bcd2bin(rtc_data[6] & WEEKS_REG_MSK);
-	rockchip_to_gregorian(tm);
+
+	if (rk808_rtc->nov31_bug)
+		rockchip_to_gregorian(tm);
+
 	dev_dbg(dev, "RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
 
 	return ret;
@@ -150,7 +154,10 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	int ret;
 
 	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
-	gregorian_to_rockchip(tm);
+
+	if (rk808_rtc->nov31_bug)
+		gregorian_to_rockchip(tm);
+
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
 	rtc_data[2] = bin2bcd(tm->tm_hour);
@@ -206,7 +213,9 @@ static int rk808_rtc_readalarm(struct device *dev, struct rtc_wkalrm *alrm)
 	alrm->time.tm_mday = bcd2bin(alrm_data[3] & DAYS_REG_MSK);
 	alrm->time.tm_mon = (bcd2bin(alrm_data[4] & MONTHS_REG_MSK)) - 1;
 	alrm->time.tm_year = (bcd2bin(alrm_data[5] & YEARS_REG_MSK)) + 100;
-	rockchip_to_gregorian(&alrm->time);
+
+	if (rk808_rtc->nov31_bug)
+		rockchip_to_gregorian(&alrm->time);
 
 	ret = regmap_read(rk808_rtc->regmap, rk808_rtc->creg->int_reg, &int_reg);
 	if (ret) {
@@ -257,7 +266,9 @@ static int rk808_rtc_setalarm(struct device *dev, struct rtc_wkalrm *alrm)
 	dev_dbg(dev, "alrm set RTC date/time %ptRd(%d) %ptRt\n",
 		&alrm->time, alrm->time.tm_wday, &alrm->time);
 
-	gregorian_to_rockchip(&alrm->time);
+	if (rk808_rtc->nov31_bug)
+		gregorian_to_rockchip(&alrm->time);
+
 	alrm_data[0] = bin2bcd(alrm->time.tm_sec);
 	alrm_data[1] = bin2bcd(alrm->time.tm_min);
 	alrm_data[2] = bin2bcd(alrm->time.tm_hour);
@@ -386,13 +397,24 @@ static int rk808_rtc_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	switch (rk808->variant) {
+	case RK805_ID:
+	case RK816_ID:
+		rk808_rtc->creg = &rk808_creg;
+		rk808_rtc->nov31_bug = false;
+		break;
+	case RK808_ID:
+	case RK818_ID:
+		rk808_rtc->creg = &rk808_creg;
+		rk808_rtc->nov31_bug = true;
+		break;
 	case RK809_ID:
 	case RK817_ID:
 		rk808_rtc->creg = &rk817_creg;
+		rk808_rtc->nov31_bug = false;
 		break;
 	default:
-		rk808_rtc->creg = &rk808_creg;
-		break;
+		dev_err(&pdev->dev, "Unsupported RK8xx ID %lx\n", rk808->variant);
+		return -ENODEV;
 	}
 	platform_set_drvdata(pdev, rk808_rtc);
 	rk808_rtc->regmap = dev_get_regmap(pdev->dev.parent, NULL);
-- 
2.98.0

