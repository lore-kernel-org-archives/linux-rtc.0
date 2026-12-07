Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657611;
	b=cws30kE77uy+G3tP/Gii3IpTQ2MyZw48KSyeU0LPJ/BxmPhn/be1rXO+/PGkrwAqi1gu
	 +sXKv1Qr1cgcWKgKIX5HajRHsif7ZZRqXJxz8T6n3LZfYkCsf+tu/+Ik2oHey9WX4dbh3
	 HJIeSdYbPQ/PmP81nWudfsjhTSX+1DNQEdeJt9fynn4+7g1uGqInTK8MzsFom2y6CN6pD
	 3WrT5eCC1x908KmQJ4V+0DkLticpvQTsmxH1AA+MSGfA765/MFmZ35Spx+bNYXWO9xykg
	 F6KAdGyW8OVX451Uyu8/Uo1AykVmPIv5ESAtOKqOd4Tw5Q1sCEcPB9v/Qsffvkm9vTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657611;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=k6NgThxxPk75thNQSVuaWMN6PEryn0mItECBpQmWFHY=;
	b=CcdCNFDu3brHGTvHFnW2zvHLTArG212+CCRghXskUOGYOge3tcNAIAFr+S3z+yFz1Lys
	 iHdYvR8flqZW33qI1NHnEV1bFqpXext2PwLvdI8Gh6etCg9i61iH/dhWBOZBtUFtcpBYL
	 2IQBdMWbd+WWAXjsW1FJrUqUr+POrbbWGrc6TZ7IXW1U08wsT4WKRn5w2dwt203iIAD+K
	 nkMGrMdDZCxRTAXYoTbQDuo789Rpetw75i087f4qFuYlMY+uiVsMceU8g5+44p/9XB9k9
	 BpYWc8Mg60PRewvHspf8QMLWp+v9QVc3ScwQ18rmUO4FR3epqRnIRw9zKB476nU+K/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="HIw/wwRC";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1171D606A68E;
	Mon,  7 Dec 2026 15:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1171D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HIw/wwRC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=k6
	NgThxxPk75thNQSVuaWMN6PEryn0mItECBpQmWFHY=; b=HIw/wwRCeEQ+rE3YjU
	uaWbLNTfDTmr9RqWI3PCYvdF3IsCTDrbwRNhSs7v04f6azCqgBNIyxGFp8eA4jWB
	aP47WBNCyslw7StrqsCG9SqXJ7SgE2l4fUcCKYoiV5aD9mwjk+Diz/8hCvzZySz2
	z6/18cuVEjN7DkRQaMII9/GBw=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3P+eh0RZr0rUzOA--.26969S2;
	Mon, 07 Dec 2026 23:32:57 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <bgolaszewski@baylibre.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH 0/3] rtc: rx8010: alarm fixes
Date: Mon,  7 Dec 2026 23:32:44 +0800
Message-Id: <20261207153247.8939-1-n482525715@163.com>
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
X-CM-TRANSID:_____wD3P+eh0RZr0rUzOA--.26969S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw1fArW8CF45Cry3Aw45GFg_yoW8uFy8pF
	W3Wa4Dtw1vywnIva4kWF47GryYvanrAay5GF1xt34fAF1IqrykAr9xta40kFsxurs7Wa4Y
	g3ZrWa4Skry5ZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JjfF4_UUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC+wn+YWsW0amBuwAA3S

While bringing up RTC alarm on an RK3568 board with an RX8010SJ, I
found the following problems in the alarm path of the driver:

1. Since the regmap conversion, WADA is cleared instead of set, so the
   day of the month written to ALWDAY is treated as a weekday mask.
2. Enabling the alarm also enables the update interrupt (UIE), so an
   armed alarm causes an interrupt every second.
3. The alarm has minute resolution, but the core is not told about it.
   Alarms with a non-zero tm_sec can be lost.

Testing:
Compile-tested on rtc-next (v7.4-rc6 base) with CONFIG_RTC_DRV_RX8010=m
and W=1 with no warnings.

For hardware verification on an RK3568 board with an Epson RX8010SJ
(i2c-5, 0x32), the mainline driver (before and after this series) was
backported to an out-of-tree module on the board's vendor 4.19 kernel.
Setting the RTC to Wed 2026-12-02 12:00:00 CST (04:00:00 UTC, weekday
bit3 = 0x08) and arming a 2-minute alarm (ALWDAY = 0x02, which does not
match Wednesday when interpreted as a weekday mask):

- Before patches:
  Immediately after arming: ALWDAY(0x1a)=0x02, EXT(0x1d)=0x04 (WADA=0),
  FLAG(0x1e)=0x20, CTRL(0x1f)=0x28 (AIE|UIE).
  After 130s (past alarm time): FLAG(0x1e)=0x20 (AF=0, alarm missed).

- After patches 1-2:
  Immediately after arming: ALWDAY(0x1a)=0x02, EXT(0x1d)=0x0c (WADA=1),
  FLAG(0x1e)=0x20, CTRL(0x1f)=0x08 (AIE only, UIE=0).
  After 130s (past alarm time): FLAG(0x1e)=0x28 (AF=1, alarm fired).

Patch 3 (RTC_FEATURE_ALARM_RES_MINUTE) was compile-tested on rtc-next
and verified against drivers/rtc/interface.c, as the board's 4.19 core
does not have the RTC_FEATURE_ALARM_RES_MINUTE feature flag.

Note on tooling: The issues were identified and hardware-tested by the
author; an AI coding assistant was used to help draft and polish the
English commit messages and cover letter.

niu xiaolong (3):
  rtc: rx8010: select day-of-month alarm mode again
  rtc: rx8010: don't enable the update interrupt for the alarm
  rtc: rx8010: report minute alarm resolution

 drivers/rtc/rtc-rx8010.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

-- 
2.34.1

