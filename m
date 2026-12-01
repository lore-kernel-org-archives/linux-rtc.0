Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128143;
	b=l9D0X6VdZw3Qho8DORgOunobdzLZzCEphaHaotutAfip3kU4hFfcJo7rL1sO7vyLU9Ap
	 X1wGDCQ7af3FOeclgXjYGrsIQY7V3M2IVwxTM/Vu7eUrcglyje706yKRdFe/6WSek/zWC
	 kFUiLuEzsS++CWYk1Hf1hz6tHorhgh5nxYtqoHe2LOOQdDstuCvm90S6CBm8da2Zih5iC
	 GpM7/ouCp1QI7WPXboky8PJSVXYasvqoDrACw4HARYV/zOhLIvF+FWOiccx1PiYncbWMw
	 ObKb+qVpHVBW0dMNlvvqd1z90DB9ZEv/zpwvRnuauwsVdItMM38kHqrQuxJR+UeY7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128143;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=UoWTr74iWdQ/yHg7Va6227/Ct4IMMxjmWD2idHsrwJU=;
	b=OdRCO08al9HFynVqnUdztR7sCjeb2DbjHTsYA0TQoaZA8aSbOiDwmGNu5NPUUWw+7oJ1
	 zQRBLpyL6Ij5f2N503NJTHxfORe7QXCn0v3IEbEgubNPUNQ/FCMf3FpujGGTASBUUijF0
	 vE14bIkkFp98nnV9t5gG441XPudZIjwQ7hF13QFHY+c3EfgC6r74KP0kDkDEHomM8GQm1
	 FreW94apkY1oZyXPf93PLNUPEzhbAl1dJsJXhqlTm6J/opiZls+/L5wWIHdq6LqgDqm6U
	 LcgrX+KWWcE6bGQclthO1LL524uYq7UdwK8fbkt94UAf0aR3ba9LKhKD8dtYMuRoLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=f30TSg3s;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978B4606A31A
	for <linux-rtc@vger.kernel.org>; Tue,  1 Dec 2026 12:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=f30TSg3s
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af04fd7;
	Tue, 1 Dec 2026 20:28:52 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: alexandre.belloni@bootlin.com
Cc: gary.bisson@boundarydevices.com,
	linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: m41t80: Fix potential stale square-wave clock on removal
Date: Tue,  1 Dec 2026 20:28:50 +0800
Message-ID: <20261201-52610d65e6-rtc-m41t80@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa231944bce03a1kunm7a7143ce5300c2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGBlJVkxLGkNIH0xKGkIfSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=f30TSg3sobCf1Y5oNRpCIEEZDk/REWiUcYv/M4hO3MvfRIgwInu5mTFqgJBkJ/86ZAWKKxAVrX5GhlL0yvjBj/b51daz08Sw3wZS4KAIu7+JvFcmNkT1/6C6h1+dlwXl9/dFopnrARukcbmvQ4rf1YozvrgkvRir6jrp9++3kmg=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=UoWTr74iWdQ/yHg7Va6227/Ct4IMMxjmWD2idHsrwJU=;
	h=date:mime-version:subject:message-id:from;

The square-wave clock and its OF provider remain registered after probe
failure or device removal releases the managed clock data. Subsequent
clock operations can access that freed storage.

Manage both registrations so the provider and clock are removed before
their backing data is released.

This issue was found by our static analysis tool under development.

Fixes: 1373e77b4f10 ("rtc: m41t80: add clock provider support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/rtc/rtc-m41t80.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..5f8d6dcdeb5b 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -604,9 +604,10 @@ static struct clk *m41t80_sqw_register_clk(struct m41t80_data *m41t80)
 	of_property_read_string(node, "clock-output-names", &init.name);
 
 	/* register the clock */
-	clk = clk_register(&client->dev, &m41t80->sqw);
+	clk = devm_clk_register(&client->dev, &m41t80->sqw);
 	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
+					    &m41t80->sqw);
 
 	return clk;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
