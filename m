Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657612;
	b=NwAR1o5xz7ZbhJCjOluHV/skameOkkoH/B3WyeHrJOeLcP0rhSrIT79Y74kaZUeOBVyu
	 UBynGvAZUGTvbgxmHGAz5jtrSMbkDPwNHDxmc41Bv2eGmiMyckFdMhmM8terKOxQjx5uK
	 3zQaQJtid0Bj34QVIG3MHOOyNOIDKKQyygI0wSMHkfQHG96CZe7KYqbJTbxietGsAKSTv
	 IFm55T2dt1vRkla0D8TM2Te4FwPgaoEiRn2tp3FaHz/YxiEFLS6YClvPmQiXyzHEz/zTB
	 wb0rbKZYoyg2kash+ixrfVIN9XLX9npqmMCbbcDeWDQqxltLQaTCf8QO5Ja5ucCJEhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657612;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=+Wq7xIJHNjyv44qs8byaeT7u9xIgzGfVAVrTBold1go=;
	b=vN0h5W89StdbOKz0tu/hB8sglUjTt0lI7DyzEiIFCn9DMQO2ieTVyjmmLFz8zbJyhqn3
	 R6jQ4U6Tb0uBoOgkbhsWQofkv09+skI74cIxuOlwT3fr0g6CB2atIf/3Q5bTUPjE54l1J
	 QTndnFA5lXbbBW5Bd12zxusc4q7LYTo6J3SXD6MJnCBxChKkGyrLLBvJpy3bXZUZdPdQV
	 YbePO2s5pEusDn4HBZZj7mzOQqjtyBWbSHVXF8+0TplTlnsworKFpXZ5VWwAHc2ZtABnv
	 BZU4QPj6QQqr9oFdwM7wHFPDk3kURTaOGzqicM1xZDxiWBo1TS+uR/+7Uw6M9xDJC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KfvZC2Kh;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF56606A334;
	Mon,  7 Dec 2026 15:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF56606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KfvZC2Kh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+W
	q7xIJHNjyv44qs8byaeT7u9xIgzGfVAVrTBold1go=; b=KfvZC2KhSGaRyrWlcL
	PCf4+euwSyDy1luQznd75XL5LDwyEXXe70wDHQ48ZQCwGqhVN++YVFIvS7AyNE8x
	t58fDMDdslBcOogKvDt4j1gN67NMYLbXmdcXKLXSx42KngYsdrI+xwDBiNMVX6eA
	quZOrPHX2rMjHuEadSTMvsphw=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P+eh0RZr0rUzOA--.26969S3;
	Mon, 07 Dec 2026 23:33:01 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <bgolaszewski@baylibre.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] rtc: rx8010: select day-of-month alarm mode again
Date: Mon,  7 Dec 2026 23:32:45 +0800
Message-Id: <20261207153247.8939-2-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207153247.8939-1-n482525715@163.com>
References: <20261207153247.8939-1-n482525715@163.com>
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
X-CM-TRANSID:_____wD3P+eh0RZr0rUzOA--.26969S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy7JrW5ZFy5CF1rtFW7CFg_yoW8Xr4fpa
	13CF1DCrZrtw4UW397CrykuFyYyw4xZrW8Cr1fu390vr1fXry8Jr93t3yIkr9xGr1rJFsr
	Zw13C395CFWUWFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JjUBM_UUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC+w4AYmsW0a6B6AAA38

The ALWDAY register holds either a day of the month or a bitmask of
weekdays, and the WADA bit in the extension register selects which of
the two the alarm compares against: WADA=0 selects the weekday mask,
WADA=1 the day of the month.

rx8010_set_alarm() writes the BCD day of the month to ALWDAY, so WADA
must be set. The driver originally did this with a read-modify-write
(extreg |= RX8010_EXT_WADA), but the regmap conversion replaced it with
regmap_clear_bits(), which clears the bit instead.

Since then the day of the month is interpreted as a weekday mask. For
example, tm_mday = 7 is written as 0x07 and matches Sunday, Monday and
Tuesday only, so the alarm fires on the wrong day or not at all.

Set WADA again, as the driver did before the conversion.

Fixes: 9868bc1ce272 ("rtc: rx8010: convert to using regmap")
Cc: stable@vger.kernel.org
Signed-off-by: niu xiaolong <n482525715@163.com>
---
 drivers/rtc/rtc-rx8010.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
index 0a9be6ea6..019c8d73a 100644
--- a/drivers/rtc/rtc-rx8010.c
+++ b/drivers/rtc/rtc-rx8010.c
@@ -272,7 +272,7 @@ static int rx8010_set_alarm(struct device *dev, struct rtc_wkalrm *t)
 	if (err)
 		return err;
 
-	err = regmap_clear_bits(rx8010->regs, RX8010_EXT, RX8010_EXT_WADA);
+	err = regmap_set_bits(rx8010->regs, RX8010_EXT, RX8010_EXT_WADA);
 	if (err)
 		return err;
 
-- 
2.34.1

