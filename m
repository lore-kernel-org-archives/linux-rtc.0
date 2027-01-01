Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790375;
	b=K79LOV0Pm9pxROvhEwrLM6o7hrB4pakqhSh+jkgbQHrqat5YLxVevbGeYOMuw6QkJkXo
	 FquZFO468U8mXP0D0KVviQn9MiainDffuvolb292cTyzwqMxN1JL2YtM85scknU49cmgI
	 M8K8N69WvMRWgdNXd7t5qnpLC95cW2PAdXxK6b+9oivLHoQorVmSELscgAjblqTC9Mu5a
	 tJFpB/QPTz23phRWvZuGe4sQxgwejjueDoGG5GJKcrbPquOF9oOmsYHYsDqZoTdk36Z5v
	 /OrIFGjDF7Ee15OvdfFPC+mbtiyD9ibl3jH4CJsTmRULkl05l+wC1gcWUcN/4dgONuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j66XlO1PQ7dcgeBjlJ029tX3BUAoZoYrUccB++LU1Pk=;
	b=L3jHFL++vjHYKT5m1MtZDfKoLYz8mgTYhoV95PL6OXac/eJfn3ryDu4liRcd+9B7/fHs
	 pyuXzMoHEVfXHICZ74X5OhP0qGbQ7iC9FOAg+sT1kcrK19iKOtvxsbSgSJ2qtxADfbs8E
	 V3vZ4rmQxc3eskfmiYjFy2T3lXKOFYow4Y8oVrX6MDgwNJzfBLbAycv6nF3fGyxxEDiNA
	 /kOsNKSaFw6K/RtfJS3OpQpUBuQrFRS9vBY2+5lHAKELp8SMNXKMKtXZbotN8u7U6ysHo
	 RTopJrrf2sdqGPj0TMBBHJatuTp1T5LoSBlq2GzFupL8BfCx95+PSuxTw8B9Lhum9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlNnCyjL;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA35606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlNnCyjL
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso68457871fa.3
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790373; x=1799395173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j66XlO1PQ7dcgeBjlJ029tX3BUAoZoYrUccB++LU1Pk=;
        b=IlNnCyjLEe+R/YzNsj4fOdS0rgvkH7g6Wk9YvBs3+YkEHgR+4su4uwRscY0Thb68x/
         diRIWdMHC1eJ8BdN8EbvSYzZJkPb4VGTydAinwcoOdtNny8mTG039sRaK2Yb5zcTK2pL
         ZFUNHnFPIlvnwCugbMK+hbVxvnwR3uP4PDRJ/SzPGOzX2Z8Cale3gd0GeX1a5f5ob8KU
         dNu58GI+XJjC3S0EZyD92hKW86CzxXPLg/ur5zk/SG+SGNMVIrTnPOVIt6ox6Xw6arnj
         ViqTJAgJl/T/O4zLktifP6iCGiP1kEiOw+6OMn9Gs8CN3xVcabqRk4MPA6P5g0Gw77xA
         hKDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790373; x=1799395173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j66XlO1PQ7dcgeBjlJ029tX3BUAoZoYrUccB++LU1Pk=;
        b=Szy9FjpSSXOsT7e4W6aHi61QU7U6m9nNhgAVBBtxBTnB3VWNu+oYCo1EOy5cOTYYbR
         HzQ6+6TAVY0WF9PZdUbyff8xdbARCf2jwzW0wqr8vL79gptIcIZiYT0YEvVgeb8MRHBG
         4b48cRQlcPfSJM1+cdtSBDGkMPvYpD8RhLqHEmVGO2FU2A6Ja/QnH+z+L/HvJJ/xFkk1
         tzpx8+2oXh6SvzjYAHMyGaSwssGbmV4BCG3LX1XQTX61BLVhGWe2nU3tiiSYdOdAaXNC
         71ohBXemK/kxCY2tPEFoCTFXVDfLVWX8fEbe+qAJ3lhdxXX1qAA4/9Yyyc+ilAuDv0Ur
         HeeQ==
X-Gm-Message-State: AB4q+uHAlxLzMzfFmlOEORNAAXkgzKAI4F3g4FIs5BdgFwr7OFx2YXsK
	oupuwklCcd/eIx9sRO9ed3jW3m5KqmyUWDN82Y0dfI2DQa/H5B/O/yv0
X-Gm-Gg: AZFdTZen5NmHAGSGWK+piV0BFRgHu+ZDJvzBniql/+P9Zf7Q4yHcdvzidgj7fn5OMPX
	+M3F0hDd7/+84GrnpCSCImZmPLPQD/hDkxV7Ewg+GIHlbHq5+qhCfMi7zKxHvQ9r03xfVrP4hjD
	iO59AH6mUByJfWJn0fTWFdT9VP2OPyZbXZNZKTjgl5S6k7RfRcKtREzHaGr3X5dkrYE4curqVfY
	k813+cGg828BHN+EjPFuCylSv662lL2g1WO1G3U882EdWc0j//kLgedIiNyozzM7g7q585qhaK3
	ROa9VDZZ6BcixtL3rO/uaUrS37M4+lHp6pV3cSUqTgmjmgpN6nmIoRnxrP4GaeZTbtCNJqQvMws
	E2kcwDN6BGe7DZK62s32rmwuGA2f0WoRU/Z/QTgdUv8KPdiYcc73NpaobROtIFpr0rGkFRdpNDe
	2I6O99O4kBj+AnMNHjy5MZVpsCY71RuKdBgKcJtDDS25suvquhWf25dUweU9903Ra/b/OgMR/AM
	uJFFKVEwwTxT+T6ilmJc9WdHd0RlVlnf5/2yOOfuIPDIgqvRHhsg9pPObAO84jPJNcfF8XUyGWe
	MGSOlg0e8DwQUxqbjiP689FHM1M4h8Ty9gdPO3bSn8c5XQtpbfBVcrHKzxkPvutB9KjHj8m6
X-Received: by 2002:a05:651c:198f:b0:3c3:3f91:c38b with SMTP id 38308e7fff4ca-3c33f91c6f7mr59581841fa.6.1798790372861;
        Thu, 31 Dec 2026 23:59:32 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:59:32 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Giulio Benetti <giulio.benetti@micronovasrl.com>
Subject: [PATCH] rtc: ds1307: report M41Txx frequency test I2C errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.310-1-liu1298662399@gmail.com>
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

The M41Txx frequency_test sysfs callbacks ignore I2C errors: show uses
an uninitialized control value after a failed read, and store reports
success after a failed update. Return both errors. The store-side check
existed in the 2018 v3 proposal but was lost before merge.

AI helped review and draft the changes. QEMU/KUnit mocked regmap
failures in the callbacks; no M41Txx device was tested.

Fixes: b41c23e152f2 ("rtc: ds1307: add frequency_test_enable  attribute on m41txx")
Link: https://lkml.rescloud.iu.edu/hypermail/linux/kernel/1805.1/01969.html
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-ds1307.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc..3923d78 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -1224,8 +1224,11 @@ static ssize_t frequency_test_store(struct device *dev,
 		return ret;
 	}
 
-	regmap_update_bits(ds1307->regmap, M41TXX_REG_CONTROL, M41TXX_BIT_FT,
-			   freq_test_en ? M41TXX_BIT_FT : 0);
+	ret = regmap_update_bits(ds1307->regmap, M41TXX_REG_CONTROL,
+				 M41TXX_BIT_FT,
+				 freq_test_en ? M41TXX_BIT_FT : 0);
+	if (ret)
+		return ret;
 
 	return count;
 }
@@ -1236,8 +1239,11 @@ static ssize_t frequency_test_show(struct device *dev,
 {
 	struct ds1307 *ds1307 = dev_get_drvdata(dev->parent);
 	unsigned int ctrl_reg;
+	int ret;
 
-	regmap_read(ds1307->regmap, M41TXX_REG_CONTROL, &ctrl_reg);
+	ret = regmap_read(ds1307->regmap, M41TXX_REG_CONTROL, &ctrl_reg);
+	if (ret)
+		return ret;
 
 	return sysfs_emit(buf, (ctrl_reg & M41TXX_BIT_FT) ? "on\n" : "off\n");
 }

