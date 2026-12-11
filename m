Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980813;
	b=3pTJmiK0IFDrpNAHIP0dIhPgBidDnvfHGNI/rruzAOfSTE4OJ1Z7Mkc8RDuGIvmfQoD/
	 HLohH3iExpsJnfU2I2UT355SDf+o4ErZTYrVrLoVPvQ4kYjWpo3GvTMBv+xheqDasytSb
	 5X2dCcWIun1+NOGugsrLwYvuzMrnimgkGC5ZYj3XFksPnq7PxwDcQc7ar1EkNdIE/3A9R
	 IRVOCIDG4NELXdIWmKUu35o7e6d1GkW+igSW3grVVQtIkpTv4gE7tIG01TZyOIJGL2qlt
	 cHIGzlvEA+eLq+VsfU3I9SyeCStrqHcCBsM3NL9vsql6biA0vYVPA5XZB97dbPOGZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980813;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=JpmvOxFPFEqZysh4V3+7bofG8nAqrpZYfTZZy9K8k9o=;
	b=BMJf4blzkrs430C5ct6B1wsyyWFnNVUN0UfwqW8ASCOHJ92WtZFN285wjDbqfZaEAGOD
	 lyyKEYYX+TBzuuBdWcZESmPLXjGVbA0H96ca5ck0ZnmgSILV6+neYjfRndxk97EoK5Hes
	 veXSZPhwUWlBPSDiEg/692Awgfjj+Bkvjac3zw0ozH7P4VATqJ8Ur0gp4v4Wq2ybws4LS
	 L1Px4jyBYL46JObzul4ePZC9Iw5TILR2VZ8tT9oTOf8HkPxEvBMgbRXbnRCe7anlGc2/H
	 /v5YQCW+DTRuhf8nF0E/ma/xnSkDU9gL01HwSZsFPGxyALHJz6CBl/NN8XlJZV086Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=X84V6P74;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260F6606A339
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 09:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=X84V6P74
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70965a91f;
	Fri, 11 Dec 2026 17:20:09 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: ds1307: Remove clock providers on device teardown
Date: Fri, 11 Dec 2026 17:20:08 +0800
Message-Id: <20261211092008.1139383-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa264671de303a2kunm7ef0434ab61dc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTx5CVk4YTUoeH08dTh4dSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=X84V6P74S26IBZnT9QoyNJe2+IZrEYm+ruPuAHi4pJ1UymXCQMQD2WK5sk7s67FpvIcQDcwpw4D8ZfEWH025FsGR4XnaoM8gwT9nzP141utlM4kQW46QsWJJd5JFTHwxJlTjAC4B3d1QtbBZDweunaZQyuHCUoOS/vUiadwC3rE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=JpmvOxFPFEqZysh4V3+7bofG8nAqrpZYfTZZy9K8k9o=;
	h=date:mime-version:subject:message-id:from;

The DS3231 and DS1307 clock providers outlive their managed clock
data. Use managed hardware clock providers so their registrations
are removed before the clocks and lookup data are released.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 6c6ff145b334 ("rtc: ds1307: add clock provider support for DS3231")
Fixes: 18d39c71e317 ("rtc: ds1307: add support for clock provider in ds1307")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/rtc/rtc-ds1307.c | 34 ++++++++++++++++------------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc2f181..b9e42d20a73f 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -1619,18 +1619,15 @@ static struct clk_init_data ds3231_clks_init[] = {
 static int ds3231_clks_register(struct ds1307 *ds1307)
 {
 	struct device_node *node = ds1307->dev->of_node;
-	struct clk_onecell_data	*onecell;
-	int i;
+	struct clk_hw_onecell_data *onecell;
+	int i, ret;
 
-	onecell = devm_kzalloc_obj(ds1307->dev, *onecell);
+	onecell = devm_kzalloc(ds1307->dev, struct_size(onecell, hws, ARRAY_SIZE(ds3231_clks_init)),
+			       GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
 
-	onecell->clk_num = ARRAY_SIZE(ds3231_clks_init);
-	onecell->clks = devm_kzalloc_objs(ds1307->dev, onecell->clks[0],
-					  onecell->clk_num);
-	if (!onecell->clks)
-		return -ENOMEM;
+	onecell->num = ARRAY_SIZE(ds3231_clks_init);
 
 	/* optional override of the clockname */
 	device_property_read_string_array(ds1307->dev, "clock-output-names",
@@ -1650,14 +1647,14 @@ static int ds3231_clks_register(struct ds1307 *ds1307)
 		init.name = ds3231_clks_names[i];
 		ds1307->clks[i].init = &init;
 
-		onecell->clks[i] = devm_clk_register(ds1307->dev,
-						     &ds1307->clks[i]);
-		if (IS_ERR(onecell->clks[i]))
-			return PTR_ERR(onecell->clks[i]);
+		ret = devm_clk_hw_register(ds1307->dev, &ds1307->clks[i]);
+		if (ret)
+			return ret;
+		onecell->hws[i] = &ds1307->clks[i];
 	}
 
 	if (node)
-		of_clk_add_provider(node, of_clk_src_onecell_get, onecell);
+		return devm_of_clk_add_hw_provider(ds1307->dev, of_clk_hw_onecell_get, onecell);
 
 	return 0;
 }
@@ -1768,8 +1765,8 @@ static const struct clk_ops ds1307_clk_sqw_ops = {
 static int rtc_ds1307_clks_register(struct ds1307 *ds1307)
 {
 	struct device_node *node = ds1307->dev->of_node;
-	struct clk *clk;
 	struct clk_init_data init = {0};
+	int ret;
 
 	init.name = "ds1307_clk_sqw";
 	init.ops = &ds1307_clk_sqw_ops;
@@ -1777,12 +1774,13 @@ static int rtc_ds1307_clks_register(struct ds1307 *ds1307)
 	ds1307->clks[0].init = &init;
 
 	/* Register the clock with CCF */
-	clk = devm_clk_register(ds1307->dev, &ds1307->clks[0]);
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
+	ret = devm_clk_hw_register(ds1307->dev, &ds1307->clks[0]);
+	if (ret)
+		return ret;
 
 	if (node)
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		return devm_of_clk_add_hw_provider(ds1307->dev, of_clk_hw_simple_get,
+						  &ds1307->clks[0]);
 
 	return 0;
 }

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
