Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550535;
	b=ejg1wYZE9GuiB7swNEZeVFQLLHS5Khi7C1NBb1AQRqdaVdnumHCEENbBFZJJCT8OwMO3
	 gnmCXfqJL4Q9UmTWzRBvLURuFpTd5mHdN9cCjM1PtRKyz3uCA0tKH2dAqHKejMaHXBT/i
	 tIdDMUGff6tTok2y0q1tXDg/v1RuV84w28WmiNYm4pjrJc1ohkrhJNK6wi/Xve444aBJx
	 7xsD4FGbFp74XG/ZF0LJUt1DqQxvyU1jVesTD8727bOod7gKxLFyIQ/NJgZPOZiSbKmuT
	 qRj4ebZ8ymNHpPUfbFDhaWi3/hjLISI32j1hue3bdKou1mA35rRgEe2iJU0otxJ4dNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
	b=ChXhMJ8esIcSgcgjUoZWX4KB8s4VCQHJe4c+8Joub4IJbnwijjaQnu/HyPc7OvpaQVEB
	 4+52WJ+oRt28mta39KcEawuheaOuHolGgcZq1kpAuaRUcqqlwcdysj/NCIKWyC3dGhoKD
	 Hj0p0NY1d5Mvr00w/j3erWrVwnokSJ33AB0aW7zYZwnoaJVlJwtstMr5RQH7CPhBJhhKx
	 12GEdXA3wdRUHU3xQEDrrWpVMAzzOU/UZ0jniJqInhgiVaM+1M/fOtfLtAdlfI5o0dgvK
	 94NIw3vMc3kxjPM5rrUrsoD5Y5G3K3U6a1Tv7nuvbyx/5/+4mEg1Zzlxcm6pEe9Q44A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWxAUEbv;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA1C606A330
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 13:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA1C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWxAUEbv
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bdd3968dedso15060375e9.0
        for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 05:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550534; x=1799155334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
        b=qWxAUEbv18wQXmQIjsNK2JCUUcMiqsyQ5ZM3IbQJ+7BehFqXxl9N2CI0nwHLsOfNd5
         5wUU3bvSjkuoc20Z9WwlZNUEI+GRcsyXc4tGLWO9Kj9kiNoGENi1rnHD6+Znt4GyCEBc
         f+Bb00k4os4mOiw4A6RUKNzK9PneHNM291DXigtKW4HHPbi3xmhQ2zQq+tdRdZhzY0V4
         8xW1w5Oo6LwqPrCUw8tZH4IqGR1AI394yNeV7trwHiuvSeh+mVETV6HynoglefI/vWT7
         5yQ/pB2V8vvCf9Nhco2waSwFRXlnoG9Qy++tIAAqcK0EW91fcAtANTYUzHY/eAsITI5H
         UPuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550534; x=1799155334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
        b=tRQEzekYJ+V2X6RTuxKzesYzGBndV3V/XpJlLnIPZs3dW4/Oz5NWdezZPDemyWuWHB
         PX4CTxiVZxKTOA4o73R3fbXZkgY+pWDL4qRhZrzIBEb8vZE2ev2xEuL0nnQAArV53UIP
         Qje8ZJN4NBIPp8PTlErITfGvdT7Ze81mxhfE6960gyBvm/vHr8zLSmHrLtIY/P/62tJb
         Dw1h65rwnhGsANio/81Vb4xxS8EvtO4Ej7xWBsi0jXnIyaldfa80jYT2kToOOghaYKC/
         n0cARfp3h7Hzl0vP6Jys6u7Yaj7Tav7Y/Mhas7odcNuLNfUrLb8WcIbMDQcuUpS7aDL6
         7QMg==
X-Gm-Message-State: AB4q+uH+HZ/2R5inBs5Ep04A2ixk2G3rlp4s8BtDXQyK5QoukWleZrPC
	unki4lakenw572Oq265ryHWkTxPW8/fuJLJHW4I/2Lwv/jaCcVFUTiKSdV6Xzmq5nVc0xQ==
X-Gm-Gg: AZFdTZfEoIEEIEPIOUR6Ko6n5SXejF34s4GsAkTG6aByoqnWGXwBBIT1pAVa6hWVNsD
	EvondI9RZoew5TeJfOLSFjjbtqf+TF3yriPVTzkwZhFqH314grIB9xQQJOS/SMb27qfBALsRUsv
	NRuskHdi+My8MBzl0Tz04MSag1M0iZtd+3srlxVVM9mnwGfaJRtxDgV4sPSPZbuaHFSk8vka9Ib
	XmlXfKEK3ESypoAEe4GfTAGGMdc5qMcdFuz14ZZKGuK+P88zj5N4ZOpS81JAU4Ntq/0dLTim5uz
	rcmes61Gno8C1Pnxt1a2A5ifJrM82sB1ZhMsMbTn3o6mpIjkdY/M58F7wZq4lUj3EucNvh7b4b3
	6US3IrwjNPG7wJCbXmsXIs/4F2snPwKRV/0SjllpN+EET0mkoGkqhgtNaKqHsEJj6cKUrS6LnCW
	H4/M+pnKki9TTE67kSmXdulEjtj/TLc+1IYu84Pr2dgvKto9CufW8IWpb8Z/dXWpqNOKdiQGock
	HzTFKS8Fqx4ETO3MO2a5yPwxwkhWAM0PlGe4q3uDdv9j3NIeDduy0FH1/gokVh8aomO0tpneZpc
	fdTlkHuyEqRYF8WG1MMpVgtuwiZn9pYc2MimU4gp0KQyxzGVUb0Nxg365rBuBcFcTQI7QPa/gnv
	9F7OcJG5ru+hkl3MjXVJspvvcFcwvfmLt
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr380174215e9.20.1798550533700;
        Tue, 29 Dec 2026 05:22:13 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm711887075e9.8.2026.12.29.05.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:22:13 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2] rtc: hym8563: report the alarm to the RTC core
Date: Tue, 29 Dec 2026 15:22:11 +0200
Message-ID: <20261229132211.1408577-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The interrupt handler clears the alarm flag but never calls
rtc_update_irq(). The alarm can wake the system, but the RTC core does not
hear about it: a program that waits for the alarm on /dev/rtcN blocks
forever, and other timers in the core's queue are not handled either.

Report the alarm when the alarm flag is set. When it is not set, return
early instead of clearing it. Writing 0 clears the flag, so an alarm that
comes between the read and the write would be lost without a report.

Tested on an Orange Pi 4 Pro: poll() on the RTC device returned nothing at
the alarm time before, and returns the alarm event now.

Found and fixed with an AI coding assistant (Claude).

Fixes: dcaf03849352 ("rtc: add hym8563 rtc-driver")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---

Notes:
    Changes in v2:
    - return early when the alarm flag is not set, so an alarm between the read
      and the write is not lost (found by sashiko-bot)
    v1: https://lore.kernel.org/linux-rtc/20261228211838.468045-1-alex092lap@gmail.com/

 drivers/rtc/rtc-hym8563.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/rtc/rtc-hym8563.c b/drivers/rtc/rtc-hym8563.c
index 62726eaf57c1..051c062d10fd 100644
--- a/drivers/rtc/rtc-hym8563.c
+++ b/drivers/rtc/rtc-hym8563.c
@@ -428,6 +428,11 @@ static irqreturn_t hym8563_irq(int irq, void *dev_id)
 		return IRQ_HANDLED;
 	}
 
+	if (!(data & HYM8563_CTL2_AF))
+		return IRQ_NONE;
+
+	rtc_update_irq(hym8563->rtc, 1, RTC_IRQF | RTC_AF);
+
 	data &= ~HYM8563_CTL2_AF;
 
 	ret = i2c_smbus_write_byte_data(client, HYM8563_CTL2, data);

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

