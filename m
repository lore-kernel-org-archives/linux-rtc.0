Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694175;
	b=LdXzwnd/ALATNh2nVBu5W/4aujf1Ik6h+qSS4+HDpNk3usKnrEfSSgwFVtjO/bS/p2bE
	 B4JnallDc2d2nL996Q8eCgb/onxJwBcztFmV3P8XADPvbxRjQSjZHz3JuQubHD5gxstPL
	 nwMEP/OIfS9xOfxkCw1PB2irsVAdnSD0xuWOCHEICDzMcI2Ky2WGH9G+fK6CLEqqO3GS9
	 67yE1/QnM1KNLQgysImVzk9cyeJWFZzIhHHi1YfZbNjWiR6GgewNi0ZpowTWysrmHMtHl
	 uPX3DbhgxbzxMnylEnekOXViqvzWs4h10I37Tjv4FxsMVemdhHKltvUFI5FPH0amz0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694175;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OPBfzQLepGHKCuEczMhKxanczysVmDH62gJrmcqvzN4=;
	b=Y1ECIhhNjQtSzYh3rIgvBUY2iBUF92zVFszu7SMSuzTdIaUozp74q6AB67997IxBjlyZ
	 wnqy01P4v8atX+BiOMKfpNpXVgneCmj7xl8fVKyt4nksON5ctgtoziUtNPAEie4VPKSLM
	 irAs5SdhagpXdXNU9O3hAcpdbawnS4gvHjH//uhoXV02vcwqjd74FjoyYbA6YF6dhxFfz
	 myWUnaAy6naaM+2lhVTznF2sb0CfIVOv8nPymC3svwtbHHdDKv9vogqjUskNbZwQTohGb
	 J1C6kWbaH6u2eKrRjxi9X9FqujxkodbZV4rgr4i8+z25lA25QYjX9pP8hy4Kfz3MUzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ERicp6K0;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3634606A31D;
	Tue,  8 Dec 2026 01:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3634606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ERicp6K0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=OP
	BfzQLepGHKCuEczMhKxanczysVmDH62gJrmcqvzN4=; b=ERicp6K0EJjN1NIxEh
	Inzq5/glxZ8yAtfJ2MAP4IkURJruAY04shH1KI4MGWOjOZJ7j+aivUr1hD3LUnnC
	yFoQ8QECepoebIgnJ6Z9LB3POWjUOjgZO2VbpZ/VHTGOyMdruiMm7ZFSgulxMer0
	/YAAGuJObZwtfkwtmJkpgZX8s=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnj0+FYBdr80uKMw--.10310S2;
	Tue, 08 Dec 2026 09:42:35 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH v2 0/3] rtc: rx8010: alarm fixes
Date: Tue,  8 Dec 2026 09:42:24 +0800
Message-Id: <20261208014227.3891-1-n482525715@163.com>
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
X-CM-TRANSID:_____wDnj0+FYBdr80uKMw--.10310S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw48tryDtFW3Aw45urWUtwb_yoW5ArW3pF
	W3WFn0yr4ktwsIqa4kur47uryYywsrAay5CF1fA34rAF1xtrykAry3tFykKFsxC3ykWFyY
	9F17W3WSkry5ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JjfUUUUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC4AzbPmsXYIzbjwAA3N

While bringing up RTC alarm on an RK3568 board with an RX8010SJ, I
found the following problems in the alarm path of the driver:

1. Since the regmap conversion, WADA is cleared instead of set, so the
   day of the month written to ALWDAY is treated as a weekday mask.
2. The alarm has minute resolution, but the core is not told about it.
   Once the stray 1 Hz update interrupt is removed, alarms with a
   non-zero tm_sec would be lost.
3. Enabling the alarm also enables the update interrupt (UIE), so an
   armed alarm causes an interrupt every second.

Changes in v2:
- Reorder patches 2 and 3 so RTC_FEATURE_ALARM_RES_MINUTE is set before
  dropping RX8010_CTRL_UIE from the alarm path, preserving bisectability
  for sub-minute alarms (previously masked while awake by the 1 Hz
  update interrupt).
- Fix the commit message of "rtc: rx8010: report minute alarm resolution"
  to state that a missed day-of-month hardware alarm wraps on the same
  day next month rather than the next day, and clarify how UIE masked it.
- Add Fixes: ed13d89b08e3 ("rtc: Add Epson RX8010SJ RTC driver") to
  "rtc: rx8010: don't enable the update interrupt for the alarm".
- v1: https://lore.kernel.org/r/20261207153247.8939-1-n482525715@163.com

Testing:
Compile-tested each commit in the series on rtc-next (v7.4-rc1 base)
with CONFIG_RTC_DRV_RX8010=m and W=1 with no warnings.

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

- After patches 1 and 3:
  Immediately after arming: ALWDAY(0x1a)=0x02, EXT(0x1d)=0x0c (WADA=1),
  FLAG(0x1e)=0x20, CTRL(0x1f)=0x08 (AIE only, UIE=0).
  After 130s (past alarm time): FLAG(0x1e)=0x28 (AF=1, alarm fired).

Patch 2 (RTC_FEATURE_ALARM_RES_MINUTE) was compile-tested on rtc-next
and verified against drivers/rtc/interface.c, as the board's 4.19 core
does not have the RTC_FEATURE_ALARM_RES_MINUTE feature flag.

Note on tooling: The issues were identified and hardware-tested by the
author; an AI coding assistant was used to help draft and polish the
English commit messages and cover letter, and v2 incorporates feedback
from Sashiko AI review.

niu xiaolong (3):
  rtc: rx8010: select day-of-month alarm mode again
  rtc: rx8010: report minute alarm resolution
  rtc: rx8010: don't enable the update interrupt for the alarm

 drivers/rtc/rtc-rx8010.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

-- 
2.34.1

