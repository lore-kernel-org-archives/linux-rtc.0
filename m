Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695818;
	b=EZhyo2Y9qOUUjmowSzZlsL12P3po/lK/DEa7ucumugtVb0tVjD07J+emrJbHxr9ZzqDY
	 rWX9+RegN7sxsYQui4idCZxfJ9idj+VD4iIbcCoIejVAe7JZtMr5KSkscUDTjEYZHnuqz
	 2LY0HnoCQRuXw5WFYsZK0ZtEBVgUzC9YvZVaxbm24SQDxeUxrMsHtvUt66YQ75AthFwSO
	 7sND7/e3Qb+5KS9o/TevIHFA7Aq351maAlvOndRfeMXh0ht0pugiNnryp50chYrxLdhBT
	 TmQeqIlgvNTHo5jKMH9HoRKyieJL6t/avLBKbNQl6HUZ2PGjGh8PRrS6VpVySASDUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
	b=k31Eu/ekB/Eia1iTD2AlA1zB9jUqnimTk1LQ+iTmXFaWMH8ras1PZHjYos44incMD2Ia
	 91JavPLtdyDpmxVIZOqQKN4vNJe69OHlWfxyKK97SeA6WwtZZZt7CfxI+sarN5eEPkGzQ
	 bC7NdtDKOn+vrC94H5RzWr86FwfW3luactoGp8S2aCHxOlXibY0udgrR8MCln9Qxoa2fS
	 6GqrLEMeje79JbHamT65Mv8P1vrWGRE452Xe7rSAYbaveM8+NhBrWoIrgq+xyb5bsvjmf
	 lbRIJ/+Kh3TRdK0pvMKkxqeJHuiBsHBL1A0zJJXXmo9nFalBEN3jhHvjkpfoMIgSvyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyQHePUH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C0D606A32F
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 15:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C0D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyQHePUH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a32576da88so1702568f8f.3
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 07:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695817; x=1798300617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=eyQHePUHwiodoG7bLNr98sTJmWgT9iDYodYhjesNAmeowp6ppUZhUBSrCdsEMDVQ3J
         n5EHYfJRqTGb5XfnQcY3gIS95AVGiDJgUCwwXoqugBE2AVpOp/R9CHyhpsoHO35Q44PR
         nE71yYLZpsuPQnzfEE3sanR4nFzfvyib9J2WOL6/s9KdHFnodEfZe+iKEFshERYPifvM
         hFvkU71BQTATIQqj0a5WdPXwmrHsP+g20iJnZI13wJB87d6mMDH9ElBom3EG0FzgdbzU
         2rlgZ9XH/Naijw+IGcTtErmXp2qi8iAtGuHOu5C63/tfnSURokimgSVuHdydlqHJ2Y43
         hj2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695817; x=1798300617;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8UmRkZqCqX4ElQ7KpUqZUSK3kI9DOpXSiyW/K4bMUHE=;
        b=U30OkWHJp9xNOQSKSgcBLff61eKCDoo7v57neR2/O9TQXMCKPTwTN7umA/F+0BOeA/
         WqiC94KBOq2E2qH+N1+PINhYPMXGILV1Wa3EA05N7G/SkJo6yJY3ip/oT6IjAtplbghd
         63OMdiuDmozdKNaFPa5pzGLoGBGsQmdZUYaHUm/5J1ZHYknD91CDle6WdVEXkmt/3OtU
         TFuiRURv1hmqBEvxMdQYgkD0wk/n1C8as0ojIg5BaLAyaYJt4NkDFXEP2wX+lBIciREs
         56S/FhMdPU+Ufj8ywX+qAPsKFUh0omnNAcr1hHwEZ8YLgu1biY7xUuCTn5DNx5Mr5+/T
         VvWg==
X-Forwarded-Encrypted: i=1; AL+hErElC9K0mCRtdn9FydPzncpWuL/XQErUJ7s59i0qYnVFC5Q7Usnti+ZunA4YnMqVY93KtnjzAJ8Ep34=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/OgYgxR3yn4D4xAr1C0cvN2ZkA/R39GiyiX9EwtUVu4Z55AI0
	xNlTmD/8LXhyk71lwZuTsqfZAe7qCZp/GhpdEB22R6jBitQ91crqUvNI
X-Gm-Gg: AZFdTZcJ9bGL7kyG1JoeNzZ4BWOR7erKJEZxqNj6GjLXQH27RqAx1Ibiq/pkJR8xper
	PwIcPhOoqoMRic/irfr9RV++p1YQWSRH9VsRU9rQ7O0zKUUoIZdfHhVTGwDHozXqXNpCYxgmAF/
	pJLPfE09jjN5LrFEcl/Rhaq6waWKvEtlYDYAha7CyHAOqGppB8aoXqZOMT7kx6niMAr7q0KEAMN
	u4Vj0WjJb6/InUJxjYUlu4rDTC8ty+ZxK4zltXnwedvB918iLODwgWuowbkY8OGhfY68RQz3rBQ
	goJB1qgx+vVTUMTnfwLLwJ/9g5zpxmtyS/b35hwC0Ha0qUqeGwHChQWiiv+Aj22qBR125nRl7fI
	rBt6Tr3bardUYlkra1I7s2Cu37YnWLnKkuDwKbw5Nw8Zn/KRWFXgWMCmlZMSOK59Dboq8VJi5qL
	Njmtha/h0A+tIhVLkld1x06RZz0eI8JusJSOKH7G3GQPAN6mNpM8zdsxsuwajhjUhw7xPIUMm5Y
	WzWs28hBpnFB0OG/s96M1XAdChiY+PvBBQv4gASE5W9/iodybSFF2VCxkhiicRvHTLxNC2jcY5V
	fjeYM3t5IoBTRVOF+xi3PywrOGx6GDZQAjr+4vucq0NB5ShHOVjwue8MADRc6j4quBM=
X-Received: by 2002:a05:600c:8b31:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdb2890e96mr36663225e9.9.1797695816632;
        Sat, 19 Dec 2026 07:56:56 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:56:55 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 0/4] rtc: Add StarFive JH7110 RTC support
Date: Sat, 19 Dec 2026 15:56:50 +0000
Message-ID: <20261219155654.97927-1-oo.hehir@gmail.com>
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

The JH7110 has an RTC in its always-on domain that mainline does not
support. This series adds a binding, a driver, a MAINTAINERS entry and
the SoC DT node.

The driver is based on the StarFive vendor driver (rtc-starfive.c,
commit ebac2b5 in the StarFive 6.12 tree), reworked for mainline:
- hardware calibration and the default time set in probe are dropped
- wakeup uses the generic wake IRQ helpers instead of the irq_desc hack
- set_time waits for the counter to load the new time
- read_time re-reads if the time rolls over between TIME and DATE
- the offset rounds to the nearest step and follows the sysfs sign
  convention (positive = slower)
- the 32.768 kHz counter clock is described in the binding and enabled
- a stopped counter is left stopped and its time reported as invalid

Thanks to ziv.xu, Samin Guo and Hal Feng at StarFive for the original
driver.

After any reset, warm or cold, the counter is found stopped (the CFG
enable bit is clear). After a warm reset TIME and DATE still hold the
value the counter had when it stopped. v3 restarted the counter from
there, which is why it lost about the length of a reboot. v4 reports
the time as invalid until it is set. The invalid time Kevin saw after a
cold power-on is expected, as the VisionFive 2 has no RTC battery. I do
not know whether the reset or the boot firmware clears the enable bit.

Tested on a VisionFive 2 v1.3B with next-20261218: the time read as
invalid after warm reboots and a cold power-on, setting and reading the
time, the rate over 10 s, the alarm interrupt, the offset, and the
register state at probe. The 2000-2099 range, leap day and century
rollover were tested on v3 and not repeated. Not tested: alarm pending
reported as set, the set_time timeout path, suspend wakeup and drift
over hours.

Changes in v4:
- rebase on next-20261218
- dt-bindings: add Hal as maintainer (as requested by Hal); add Hal's
  Reviewed-by
- driver: make myself the author and credit StarFive in the commit
  message; drop the invalid address from Samin Guo's MODULE_AUTHOR;
  report a pending alarm (all as suggested by Hal)
- driver: leave a stopped counter stopped and return -EINVAL from
  read_time until set_time starts it; replace hardware calibration left
  on by an earlier kernel with software calibration at the same value;
  disable and clear interrupts left by an earlier kernel before
  requesting the IRQ
- driver: Hal's Reviewed-by and Kevin's Tested-by not carried, as the
  driver changed
- MAINTAINERS: add Hal as maintainer (as requested by Hal)
- dts: add Hal's Reviewed-by and Kevin's Tested-by

Changes in v3:
- dt-bindings: add Conor's Acked-by
- driver: add my copyright line; drop the extra space before the
  register bit field defines (as requested by E Shattow)
- dts: rename the node label from rtc to soc_rtc, leaving rtc free for
  a carrier board's RTC (as requested by E Shattow)

Changes in v2:
- dt-bindings: list myself as maintainer instead of the RTC subsystem
  maintainer (as requested by Conor)
- MAINTAINERS: new patch adding an entry for the driver & binding
- driver: drop the <linux/mod_devicetable.h> include (as requested by Uwe)

v1: https://lore.kernel.org/r/20261106175600.3877614-0-oo.hehir@gmail.com
v2: https://lore.kernel.org/r/20261108212826.15890-1-oo.hehir@gmail.com
v3: https://lore.kernel.org/r/20261109154501.63762-1-oo.hehir@gmail.com

Owen O'Hehir (4):
  dt-bindings: rtc: Add StarFive JH7110 RTC
  rtc: Add StarFive JH7110 RTC driver
  MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
  riscv: dts: starfive: jh7110: Add the RTC node

 .../bindings/rtc/starfive,jh7110-rtc.yaml     |  86 +++++
 MAINTAINERS                                   |   8 +
 arch/riscv/boot/dts/starfive/jh7110.dtsi      |  14 +
 drivers/rtc/Kconfig                           |  11 +
 drivers/rtc/Makefile                          |   1 +
 drivers/rtc/rtc-jh7110.c                      | 362 ++++++++++++++++++
 6 files changed, 482 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
 create mode 100644 drivers/rtc/rtc-jh7110.c


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

