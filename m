Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150856;
	b=ZfmsOioeDfQMzRsr+5zi6mg8oOJaUIL6FiEfQkDRR6INMLWs/v6c0t/6HiH53uXiwVDp
	 IJNwMDICZ8lVIkWBZpBlsEj4Nvv8I7qrCNRZa9v5jcLAOsZJevOGdk7kC+DxsgvItzxOM
	 buxNu5i5XwGyxiuz4MavBGOalVCHGBfh/R3hFkRid4cvwaaCFoFNDj/bzG4+onOHWPBUI
	 /b13pVuSK/XoVLybGSrzXMh9J+vjhZc7ZMHuJHs9xivzuI8vgkJP0iOEo/VCH21Fe1NOp
	 1OlhtTBqqGgj7mHP/AYVEMZMjR08DN0+QXQdDHeQDq8ee0HQp2KEJ7RRD0vntlVK9dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150856;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=;
	b=46wfokeumA17m2gCUNo5DhOaD92noca0ddiXNdZhCQQtz/uKTl/npHXJXsAejh+Z3wXd
	 JD0ZZ9xoRgZvQJxCUGVyEWoSonMAr0fwbGu7Vd93Ac8fi2zTxYRt5MBaPC44W9pqwL8gP
	 ORloFKSsysczwLyKYxIsfCVSBvoT8AI8pIt3CQf8W7E8JW2PXBhEmnsT5HxpBq/D0nDCs
	 It68tHxguSCRtqgrpUrQ6Wpr6CS05Dtf06hL+DE1YcLmxu6X3KFbdPdQW3+4nX0todkfI
	 Wx88flJqLiXsqiR5Z/jKe4JWLJLm67I+mQK8J094mC1zJ33SEo3AUXcB6yJTJpZqs9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb4W2GU9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90AF606A33C;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nb4W2GU9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150856;
	b=1nVwOIl6ABvDFGY067i9SsXvxFeRCw0NHPUoiT2D5R6O9pvJoxJ27tnHvyOFshef8y8q
	 eKu8HfrrAVzYLcsOuDHKiezdsFuhUCfwZ46RsGYTWFO9nCQjtOv0wQTqGl8sk5sA2Dizg
	 4gta+/mU5uGsfiulIfNfNvmKeq44x9vrHIz6pXWNDZhWJudeEVMyD25u1IKxOqNu18NzK
	 eQiBK+Ri1ttWUta3lJVqSERTvNsIkdUOql64Lp/RJ1eR6DmdHIz7WGDeYTPfcIwUz9tvE
	 xILNkw9caP0x0ltE8959QFoKpia/eOOhDJsVWCIlqKfC6iv8mDJMoATRKUkf04WVv6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150856;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=;
	b=KnzWciQRW/qpJbDHzroMLgivRjirAlEYtxLlf0hAFTldCSoX0ue+S4rsKJU+hy5ANjCN
	 +Pmr5x7IlrhDw5HhvsnYqG1iNw4HgyVHazw8cyxZMf720FqLDno5n6cMRwqYUZlVzr8rR
	 v8zQgWrjh9172u7P8FD44QC5MmWLHvsDX9ApXlYLB2QagBH6ar3AIC9Y6bamHPvEsU/GG
	 BbMm4bKQAMq8vckf8AED9WlonyQF2H/xoVHeFKOE+jMNmLkRnt70M98cQKESW6kJeAJqR
	 y3+J3tiLq5FHSDpdcWLdTW+6xhhn2lrhzR7z7XzOtzeHlIdE7x1866PImkD+9m3bg3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0226F1F01565;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150856;
	bh=85PYoDoVNQsCxeT7m+p6KLcgw4ueUOvtKud1Kz1YfN8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nb4W2GU96uADxNR7G5Knk5QgSeCmF+tjR6h0dD8SFBeqD3vkiVHg4A9wRFswHYXvf
	 E5ScFWefvOs2j+xJpA1RSMTfByA1OZuF05VryFuLHknkTOVfxLnEz5HsZGijxSf0T7
	 IkNmc2Uy8RPnZriaxmaCrVZzEsCIWE6WJQSAuNuEcXxWgOqFYhNjNfhExFAiSlLeb+
	 kmuAGn+oeQdwpmPhutxadLbAR9YQOL8deQvRppFB3i/3PvHJ+nfpsHJKoal2ngUH+x
	 /OCzzxYlVKNBQnVNLwvDdFOo4O8Bb9V9Nj4TX5s3JqylYLbyoTfCsa5uut+j6sx7Zl
	 v3b83bCzkhLxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8342353317;
	Sun, 13 Dec 2026 08:34:15 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] rtc: mt6397: Add the MT6685 RTC
Date: Sun, 13 Dec 2026 14:04:14 +0530
Message-Id: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBBA4avIrBMa+4OuEi1Mp5oWFWoRSHfPa
 vnB40Xw5Jg8tCKCo5M9b2sCZgLMrNeJJNtkULmqUWEh9ZtLF4y0la3HAkssmwpSvzsa+fpeXf/
 bH8NCJrwDuO8H7E+Gjm0AAAA=
X-Change-ID: 20261213-aries-rtc-d5d6f3141475
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=1471;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=lDRydE0C4KJbnacHsq2p3QVCcZKaWkX2Dv9Lg2NvJnM=;
 b=csnHvrEumcUzs8oTM9UlKYS91S2drxV7o1lS5QxjpWjC5LNloYFm+Vtmsusy5p+XZXs1I51wJ
 cX/L45RzKojAeMUCDOhvFaWDbuBhiW434+gEDagIwqXesMYrE9EwO6o
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the RTC of the MediaTek MT6685 SPMI PMIC, found on MT6983 boards such
as the OnePlus Pad: battery backed bytes behind key sequences, a year
counter starting in 1968, two alarm quirks, and 16 bit registers over an
8 bit SPMI regmap.

The MT6685 is a child of the MediaTek SPMI PMIC MFD, which isn't merged
yet (AngeloGioacchino Del Regno's series, v12). These patches build and
apply on their own; the RTC probes once the MFD and its MT6685 variant
are in.

Tested on the OnePlus Pad: time keeping across reboots and RTC alarm
wakeup from s2idle.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      dt-bindings: rtc: Add MediaTek MT6685 RTC
      rtc: mt6397: Allow other spare bytes
      rtc: mt6397: Add a year offset and alarm quirks
      rtc: mt6397: Add MT6685

 .../bindings/rtc/mediatek,mt6685-rtc.yaml          |  35 +++
 drivers/rtc/Kconfig                                |   2 +-
 drivers/rtc/rtc-mt6397.c                           | 303 +++++++++++++++++----
 include/linux/mfd/mt6397/rtc.h                     |  27 ++
 4 files changed, 314 insertions(+), 53 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-rtc-d5d6f3141475

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


