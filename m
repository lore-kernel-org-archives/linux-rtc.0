Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811506;
	b=n688lJ0yHAgb+vnuWIDReC1Diiu95h66nWVF2SEDARPrt/LC9PexUB99h0eiOjcW5WUn
	 iHllzzifR/QNF7Btlj4WyY+/2bnSaHtL1kEw2TeCvXEEdY+0OM4JqABBxIPQPMfyFNYhX
	 tjiXrspfyyZpvxg0W4uFaW9dLyfq01zxiJgiN+UJTG+RygF+1PbxnJLipxJbu+zB6XvPV
	 V0A01U9hR3j6Jk0hgQ8ssjX/FIdRuMxBpuKkJLC1BeVGAvcEpnxqPdpMij0bmHsmv/qjc
	 M6SWC1GlyMdCykkR3Mm7L2/To+B36gElHbpAuurUXm5m8e68lGoczuSc3lyvH+xiVSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
	b=3apj6/DeklQMwC34FD1Xhufh2m7omTZo45kIeEpkOX2IRVCeeKRPF/DB2b9F2FJAuqt0
	 D9TkQRGIocDuvDISSr+AbcA9mQR4WCTyFxoVaw1q2hOIOh6mkwBCsH8HOxEcdgFBRDx33
	 nJfMaZi+ZD+0hT4hfZuf9rbqWUJ1Hh5LWDcf3l+wgPk5Mo6V9Samj1lzjuEuX3/w5QNP1
	 YLQJpq9fQKolaFAT6vXkVOhaOLcAMqEkKXesSx9ctbh+ITLnNLvTFtKSUjLOy/qwf93qQ
	 IPuHWM/nVYGZbOc+DVwHKGuNIs9iBzZmxBEKXLKECUFdtiMrQhqHyyoTvn7+TyXl+LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8BE606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 00:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grs80+wM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2080264f8f.2
        for <linux-rtc@vger.kernel.org>; Sun, 20 Dec 2026 16:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811503; x=1798416303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=grs80+wMH8m6+NQRZbuga+TO/E0Tgnh0UH3EPIBMI44mharNpGliP7UwAuK1gTWwT7
         9l1g7GKVN+cJsQXml+q8SrK6/Kf1NMdtn8CC1xu7g7Q5YKAiqiXJXcm5pU8sxQ6MUmVU
         9oyv4gSHPvwrQ9ggsikPPyXP8UmqeertjfS49e4elKa4woJhMLFGitCmjPnui4xZ5/SA
         JTKVQHPEgCehGKe3i9zSdhIW9J5XJFPwjPaUeICfQcNXzuxm6xc8wI230WJQxH3i/cMw
         KQ0b63Gh4QB8ENflo+wJA4xpqdHYYL3DldjTIS1H1ikd4q3S6FiXG9hBTh/ogyYddmBs
         pgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811503; x=1798416303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnczT3iGvlUPQ91QMzpZHrDWSzcgUh0gIJkjeNmDKqY=;
        b=s7Ze1tWlCCE6qTpT14wKe4RAiJXamXcc49Kdmt+DSYWCayWD59N+7eZiQyT9vUOgo1
         UefnndwtTCeakVyioimY+Gj5wFzcWLdG7zOWD067OMuWDdkEhf8mo9VD18Fa8hfmBy4D
         ykRwG19TR3s2CN9G0/YyAZs54G7iKfdsS4KFB6p6iGmz9A720byrTmH9/qedVe6P4B2U
         GK5GXqdG/yZeG3UcX+Cc5Sk08PRxDcyQ/HSpTyEimJr2vmAOeFozvtKxAmxh78cAVGsz
         LALlbM83GXKPGk7mN7efqZGsTvUZL/TLEasJme8h0YZAsw2YOT+GpXUAncJ6a4kj7EWp
         E/OQ==
X-Forwarded-Encrypted: i=1; AL+hErEpmdxeZAa615odVAQCwzPNWJISvUisnLViqnm5rl9yhrEZxKigj6uBSkAwfAy22337A+mT22jtnf8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD3JVf5qoLEJGS3s92RPzMz6vop2RqIxfHdvtnitn3qKZ3YmTd
	XR+w4YmHwMcUFWCxYdMdzS+KhTJcAyzOnaLY1uHreT1cvCNeJxOebKpw
X-Gm-Gg: AZFdTZc8aNR13NV43TaUUB/E23zl5G7C5HyM0L66nrbPr8FMlj9oFDbs7wToF2wSpfD
	SKem2C1ZYZQmuQ0IYU19jhixKNcTitTTnMARn8dlajIzb5omzh47XGxHNKSwrGHIXdiacqCx+p3
	cXyQGVVPL+ZMdGaHQRjiTcsno62YUi5H6/ptVEyaldTBTLKaVzvFpWgQRM9TaqYuethA5iuYkSC
	X4J6mlV+zxs73LsIP55ls0P60znEeEs5CF7Y2+YD+hxh9t6Cy4VS+YqFZpCikVG5Ra7yFX5MfXG
	1OJHoYSMAjfC6F5F6l+SVAiUYeDyO6R8ZExkdxwbbZbDmTLlIYJCWxckQJRwbhzzEN1g5kPvPsu
	hMsY4/eLN7PEmyCUjt9Q4zAryO9jfGSs32iGxil/dv4jot0xZE36hZQNuUgCSGE3WndnE/bTMvR
	hlWPaCG6bG/L3Xqjzg8HKTZBIRHMAGeb3Apx8OsQZyWpowclvCugf4EFjqiZvFwzcsowKz2uMr3
	ghYdEWAWe/qCv+LQLMLD4xXWUniE0Gr9UMotCkww1zQOv4OwvQCOBir+0CN6+79jF8xusBN3+Bi
	bLLIaFzZHKg8Zk1l/xq00SEblMcURarJfKtlVMU/JTFWzOEhkjM5935Gz75ocwriCf6ctXKQt8L
	A21nZe9B0jw==
X-Received: by 2002:a05:600c:64c8:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdc0997d87mr35660925e9.31.1797811503407;
        Sun, 20 Dec 2026 16:05:03 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm152628025e9.0.2026.12.20.16.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:02 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] rtc: rs5c372: add ROHM BU9873 support
Date: Mon, 21 Dec 2026 02:04:56 +0200
Message-ID: <20261221000500.765193-1-michail.tatas@gmail.com>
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

This series adds support for the ROHM BU9873 to the rtc-rs5c372 driver.
Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0.

Patch 1 adds the rohm,bu9873 compatible to trivial-rtc.
Patch 2 prints the client name in the probe message instead of using a switch.
Patch 3 adds BU9873 support to the driver.

Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

Michail Tatas (3):
  dt-bindings: rtc: trivial-rtc: add rohm,bu9873
  rtc: rs5c372: use the client name in the probe message
  rtc: rs5c372: add support for ROHM BU9873

 .../devicetree/bindings/rtc/trivial-rtc.yaml  |  2 ++
 drivers/rtc/Kconfig                           |  5 ++--
 drivers/rtc/rtc-rs5c372.c                     | 29 +++++++++----------
 3 files changed, 19 insertions(+), 17 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0

