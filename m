Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694180;
	b=xmBzWeDx6pCI6PHvhnKmAWE6WEot4TpKFGR6fS/8qHVou/oxkjgSW7te3D/UJ6Qm64eO
	 kvM8WqkdUTSFafgGfWlPzR95xv3Ig0vUr1ERNaY2H4KRoUBiWwDdksa0Rr6vb6Xfh1X0c
	 cwYK/UDw4do0cM03HJZUF8tApffxgB9UfEHjc2pOtHSOrUBB7vPUTGaiuFhato/75g0ST
	 fDVT7Gr9ggzTKYnZpA+c1Nzs1PXMzOwKYjq6reI398hV1AmGSfAuNU94PAP74uXRiagkw
	 7HAgxr9mioPpYEuqJwmLoAni6yrduaGXRV+JKMBV7ajANhb01JrnXJoOHnx1OJTeG6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694180;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nF+xg0TJe3wGUbjK4EFJOh1lV36htipiGnLJK0uTAoY=;
	b=sOAtCqbRmLMM5DM0q6BIC58OVtjI7e1gfXAb3+TJXdIp/wfYDf2sIlP2YmHTpcotGL/g
	 4I2cZ0cD8G01XTAan8F650yDLxhjn0S/ks/sump/hXmDc9ekbsvfbTtXS0GTyCoQoGqSl
	 cLjOWh/jITgHowuf71ClRl2/8/0rwMFlm91/XCFcFJrR6tvec72PpovzfbnAgraINfw4O
	 1cEXTRYHOAp/NmARneiu+lO+Z6DF5zorO4PJV2oDDn4qtoy87bCE9rLfb0w5+kAn+s+Eg
	 uFTH9iyTjWsIpr8vjI2DYgQKFizKjUby7nGiLuYfFbWOxuYc3c4+OG5qCmENPCng2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NIeYbshA;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A8E606A31D;
	Tue,  8 Dec 2026 01:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NIeYbshA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nF
	+xg0TJe3wGUbjK4EFJOh1lV36htipiGnLJK0uTAoY=; b=NIeYbshA2/zncPjP23
	Y77un6HgIyrVDK4IanupnddxeWazgg6GqmRv2aHUdEbkGEvqXK9kvnB1wLYFmsM8
	cXNvwVKa7aMW0Txn3NSnwJOZFZgbE47zgzUElnQ/VOi20bJf63+nRgDXYq4HqcLJ
	62ReyLwfL71ADMKX5qvV9qPXM=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnj0+FYBdr80uKMw--.10310S3;
	Tue, 08 Dec 2026 09:42:41 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] rtc: rx8010: select day-of-month alarm mode again
Date: Tue,  8 Dec 2026 09:42:25 +0800
Message-Id: <20261208014227.3891-2-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014227.3891-1-n482525715@163.com>
References: <20261208014227.3891-1-n482525715@163.com>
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
X-CM-TRANSID:_____wDnj0+FYBdr80uKMw--.10310S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy7JrW5ZFy5CF1rtFW7CFg_yoW8XrW8pw
	43CF1DCrsrtw4UW34kCrykCFy5Aw4xZrW8Cr1fu390vr1fXry8Jr93t3yIkr9xGr18JFsr
	Zw13C395CFWUXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JjUTmhUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC+xHcP2sXYJEpagAA3H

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
v2:
- No changes.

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

