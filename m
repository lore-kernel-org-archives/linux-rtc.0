Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804720;
	b=r4+fbDCGv4ID6m9ZFsCVOZ2fjQIj4eDOUpNssd47DTtC5rM+f0syexTEPvwDaNgZf1Kg
	 YkmXzNWAUYIKoaAMOzppggSrxTUSbaIaaYCTqC8rkvVkJcLDAPgnfoPyzn7nP8AnZD0pr
	 2vrwyBu+DV2zUdZwl7WRS9eoafwO6VCc0aAWXF2silQV7hbnRgIQGIKd1IjYnYXtkzTsH
	 s1CP3V0/iZ5Uvp0EsJHkG6rfWtMC4oxDNvo96oguNeefaslNq/8dvDqSiOAFCOM2Rf8k1
	 FTBytMImslDAZWQYrJuAkN2hDPJBf11KCbAx8wmvnD22yTY3bwWFUDyM+BprxOyz24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804720;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0CaqeDt6KH3y8LeLcn6eJdqhAqyCmFn68yw+2Wq1Kas=;
	b=gmTuL4a7GPC5SdVshKMvSokickH7VcMadn+EMB9aeJzxn/RJdHKJP2V9fNC+FCLK5w9n
	 vu/AX/pYEIjYFxsS4CpjpfzFcD9Vx8526WIaUfO37VylwTvtkG27Mn+n/XrJgraLe+aI4
	 uC5brVBfu18UFBuYvDk0dJmvzM0GszVKY2nTeybJQ5nFpcybtVO0kTqdSNJkm4gnSwK81
	 26slbIo0N1nPEclZ6Tu29ZS8R0XavnDMov5LyHUJyDLH9SRms7o3SniqR5k8pmV1SdF+E
	 BPdfvZxFBOG8ElObDD6pt5YGywJjn2wy7MNek60WUDn48ENGMsRNbOYYtJd71q88sUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=o+zQtgJO;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5E7606A33B;
	Wed,  9 Dec 2026 08:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5E7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=o+zQtgJO
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 2B88B6000499;
	Wed,  9 Dec 2026 09:25:18 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DxK2_GA62cen; Wed,  9 Dec 2026 09:25:15 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva130.nxp.com (Postfix) with ESMTP id C9D486000490;
	Wed,  9 Dec 2026 09:25:14 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com C9D486000490
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796804715;
	bh=0CaqeDt6KH3y8LeLcn6eJdqhAqyCmFn68yw+2Wq1Kas=;
	h=From:To:Cc:Subject:Date:From;
	b=o+zQtgJOkEk6v7x2cD3TvMzZOcIQ7GjFg0vOGpBID6w/D+J1/owfJtJ4UqR/a8FhE
	 fNAYrFpQ7suYP34pPTRiTvJc7Pj6J+WCjlw6+Z4mXJqm5JuM59Xh+xWdgLq9csXG7d
	 Zyvz1rc6dUlo2+Fp46PzafzfTBtnL2DJFGpmqgjx7KjUzo00s9otb+u4f9K7uAGj8w
	 r+tvWnEtRPtKs/QbnENuCLngbPED27PioLdF65u2LFQwlauQUmPfCV5r00w75hgr8P
	 8LpXZI0BlNTdEO6RDTdwzTNLArox4kLpUVV39X6TlV164RbfHGIbQ0iew9qarhz2qB
	 fqi2bhEQoIC9Q==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 8BBCC18000B6;
	Wed,  9 Dec 2026 16:25:13 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	potin.lai.pt@gmail.com,
	changhuang.liang@starfivetech.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org
Cc: pankit.garg@nxp.com,
	vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v15 0/3] Add support for NXP PCF85053 RTC
Date: Wed,  9 Dec 2026 13:55:05 +0530
Message-Id: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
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

This patch series adds Device Tree binding and driver support for the
NXP PCF85053 RTC.

The PCF85053 is a dual-interface I2C real-time clock supporting time and
alarm functionality and a programmable CLKOUT output.

This revision addresses four findings reported by Sashiko on v14 and
introduces a generic RTC core helper, rtc_hw_tm_sub(), to avoid duplicating
the start-year offset conversion logic in the driver.

The helper allows drivers to compare hardware timestamps in the RTC core's
logical time domain, preserving alarm expiry and range validation semantics
across hardware calendar wrap while keeping rtc_add_offset() private.

Changes in v15:
- Introduce rtc_hw_tm_sub() as a separate RTC core patch.
- Use rtc_hw_tm_sub() for PCF85053 alarm validation instead of duplicating
  the RTC core's start-year offset logic.
- Validate decoded hours in 12-hour mode when reading the time and alarm.
- Correct the comment describing alarm_offset_max.
- Use device-specific default CLKOUT names to avoid clock name collisions
  across multiple instances.

The Device Tree binding is unchanged from v14.

Patch 3 depends on the RTC core helper introduced in patch 2.
Both patches should therefore be applied through the RTC tree
in series order.

Previous revision (v14):
https://lore.kernel.org/linux-rtc/20261208111209.681606-1-lakshay.piplani@nxp.com/

Lakshay Piplani (3):
  dt-bindings: rtc: Add pcf85053 support
  rtc: interface: Add rtc_hw_tm_sub() helper
  rtc: Add NXP PCF85053 driver support

 .../devicetree/bindings/rtc/nxp,pcf85053.yaml | 100 ++
 MAINTAINERS                                   |   8 +
 drivers/rtc/Kconfig                           |  10 +
 drivers/rtc/Makefile                          |   1 +
 drivers/rtc/interface.c                       |  26 +
 drivers/rtc/rtc-pcf85053.c                    | 948 ++++++++++++++++++
 include/linux/rtc.h                           |   2 +
 7 files changed, 1095 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rtc/nxp,pcf85053.yaml
 create mode 100644 drivers/rtc/rtc-pcf85053.c

-- 
2.25.1

