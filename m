Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657613;
	b=Jwu1nSvT6ge9TgpRMW5xnEicy7iA7NddgZa9BT9L7RWtWwzsPooU7o7aKns1XWsUP0cD
	 DW6QURsUP8rxEUe1t5evT+m3xwz0xJGgNkL/7aBB6r6eAnKL8ZoCHfOy/xskPaCCrTV8W
	 Oi0bSaG00eoKNmKR+DodRszCRaR39y74WD1/kvhWGD6aUiP5ahXTRoFSeNMesjGTwJeCK
	 pWTun3ItvL/gogNhkj4vjy23XrtlSKbyVKKsG1z+SrrBpp2EqAjD1y52b9tkbM9XkbSJb
	 c7w1DoxlYXO4XOmqA1E5Co+3icYqatwmR6PrUYWKOIoUOU8YYIQq/1GHVhelWrjMM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657613;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Qm0K6oY6eGhu/q66VOJdCaT6v/4K2397VnU79DBvyFg=;
	b=3mLZrnY9y4DinyMOvKSWGuekHV4TT9mtQbmLdtVOY3Dtm2pQaxxK29vNs682fCiLC/+k
	 TI6UnvYzDTqyMZb84jjeAZgfsQp72TM4R8vKfQTBiSazsulbhxZQLcmyIulq2fk69tyBD
	 3EEx8i3ITINb/AgqUnRYrm5phrbBaIgpJoOq5ZQDGHC6bnxwpoisZVtZs8uNFlCiBpTcw
	 Grktoora+wF98ZcSo2h5Br4T+5xAjz5uI39S1k6hDTDep3iNSK7Eymc8uaEGrg6DSH+dc
	 15SE+Ipns1rqUpg+u7sZ9ZwDb59XDF1pPlekcLyoxRx7odjWjZYUAYovtMVYhvTebMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pfy+G30u;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067C0606A68F;
	Mon,  7 Dec 2026 15:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 067C0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pfy+G30u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qm
	0K6oY6eGhu/q66VOJdCaT6v/4K2397VnU79DBvyFg=; b=Pfy+G30uPDRgpWulYG
	NRsjVA0gWvy+93dJ5tkAn+ETQ9aXF7eAff/J8lWxc79s4t5kWICsMwe/b3omSN7P
	8Z17AHQDBfeiuK6vMI0NBpeED8OOiaV/fMBmcDhfdR07r/eAxpqujUnpD+yO0kT0
	ucyerAE3UnthD49Jo865Lt6AA=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P+eh0RZr0rUzOA--.26969S5;
	Mon, 07 Dec 2026 23:33:09 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <bgolaszewski@baylibre.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH 3/3] rtc: rx8010: report minute alarm resolution
Date: Mon,  7 Dec 2026 23:32:47 +0800
Message-Id: <20261207153247.8939-4-n482525715@163.com>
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
X-CM-TRANSID:_____wD3P+eh0RZr0rUzOA--.26969S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr1kXr4DGr4xJFyrAFy7KFg_yoW8GFW7pF
	Z3AryDCr1kKr4Iqws5Kry7WFy5t3WxCay7GF18C3yFv3WrJrWkArn2kF4Ika17GrW8K3Z3
	WF15Xas3Ka4UuFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU09akUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC3xYCZGsW0ba4DAAA3B

The RX8010 alarm only compares minutes, hours and the day, and
rx8010_set_alarm() drops tm_sec. Without RTC_FEATURE_ALARM_RES_MINUTE
the RTC core keeps the exact expiry time of the alarm timer.

Take an alarm requested for 10:00:30 at 10:00:20. The driver programs
10:00, but that minute has already started, so the hardware does not
match it until the next day. Even when the hardware alarm does fire at
the start of the minute, the core timer has not expired yet; the core
re-arms the same minute, which has already passed, and the alarm is
lost.

Set RTC_FEATURE_ALARM_RES_MINUTE so that rtc_set_alarm() rounds the
expiry down to the minute and the core detects the alarm time that has
already passed, as is done for other RTCs with minute alarm resolution
such as rtc-pcf8563 and rtc-rx8025.

Signed-off-by: niu xiaolong <n482525715@163.com>
---
 drivers/rtc/rtc-rx8010.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
index e7e6f995f..d436dde94 100644
--- a/drivers/rtc/rtc-rx8010.c
+++ b/drivers/rtc/rtc-rx8010.c
@@ -409,6 +409,7 @@ static int rx8010_probe(struct i2c_client *client)
 	}
 
 	rx8010->rtc->ops = &rx8010_rtc_ops;
+	set_bit(RTC_FEATURE_ALARM_RES_MINUTE, rx8010->rtc->features);
 	rx8010->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
 	rx8010->rtc->range_max = RTC_TIMESTAMP_END_2099;
 
-- 
2.34.1

