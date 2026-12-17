Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539304;
	b=gbG2VvdMCRjK6HyEPV4abxRpTp/UQtBEzSBwwd/XeyiZU1cbvF4PIyOLkGVtGHLPrsvs
	 fVgm77S70kdn9e1ZvvegiiHpkuwhbHRUVmgWaucWaxOLKW14TzaeB6DuIMq8JFP+Y6FPf
	 mspjfGyKiiqysjeEkznxFo0yaaTtCgYuTZYjYI6w2Fac0XWypc9NzpUQxGi6884shrNfE
	 TQJqqSYE6By6EC4ooQWcS8AX4rIf29Ug6FMpnv6f/+MhulSoPr0TEU2wvmxeJK7ChbrQI
	 N48N/QBjATF0OKY0lGcDr4dO2gSiEaU2FokMwY2/E2siJmNZh0ffLYMpGAEOxss9TxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cDg5SnfK3rPmvs0xb4bA3Mja0yKKwWIfjgxnuD9O+Co=;
	b=LuVFI2p3YTc5M4RnWEhIp27IjIY+xv/fGZJqZUp4MXrBifqu6WAiGApIh1aClp0H3eLY
	 tU2F8xrhGlOGnsv4vfkR10MKO0g/uHeIzwLRQOQsMDYewIwJE+FDJypjuwTuMG9PJV5F9
	 kQZbVZ0cqHOo+JFXB2jNy33R2CABRz2t5l/JgHtD2+/hOLZkqcJ8VutGIxyF+Sfs+xiDz
	 pSJVhfFZAvpfqXmqipTrcLgYgd3FkO0l0S5O93CsK4TdlEN/lOWOi/LiZnFAtXpEPM/a2
	 v3qhLuOBhz21V2ocM+Wcfko/7bD9OcZhIju856wsP+PM75iAKCMrXLLrlBPk9F7k8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMTCMH+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAD1606A329;
	Thu, 17 Dec 2026 20:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMTCMH+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CAF1F008B5;
	Thu, 17 Dec 2026 20:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539303;
	bh=cDg5SnfK3rPmvs0xb4bA3Mja0yKKwWIfjgxnuD9O+Co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PMTCMH+rO0MZPCk519IYX1jhEwZn5bZ0wuyTDKOyNmN5O9DXbcxF6UjM3S2I8ARZh
	 exY0pV45lLfHLYmG3xkrVdHJjQIQAgWDMjeuvXsu5ympJ/0hOv747CDnHszIEcAI5g
	 ZRiOy4Aeg5A6SErIPIg8dY/ZN1wh4eCtZilz/zG+MJiNQ9Tkmr3NWSUJb3ehiDX04Y
	 d0+GkjXJqV1KJCtClSBjzNohKnHZVbBj5SDXVS1QkCWhjMi7lmDMHUBORwgZ3CJvHz
	 S/sgm29TknT0ExI1KR2JF+eysil7wuzif8xtygRoayazuwpQT7YVA0k+OpgBDNlyNT
	 BIE/vqCMzvdIw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Eric Liu <liuer@nvidia.com>,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	openbmc@lists.ozlabs.org,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 06/10] rtc: nct3018y: fix clock provider use-after-free and leak on unbind
Date: Thu, 17 Dec 2026 20:26:29 +0000
Message-ID: <20261217202727.3810229-7-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217202727.3810229-1-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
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

nct3018y_clkout_register_clk() registers the CLKOUT clock via
devm_clk_register() but adds the OF clock provider with unmanaged
of_clk_add_provider() and never removes it.  When the driver unbinds or
devm_rtc_register_device() fails, devres unregisters and frees struct
clk and nct3018y state while leaving a dangling pointer on the global
of_clk_providers list, leaking the provider entry and OF node reference
and causing a use-after-free on subsequent clock lookups.

Use devm_of_clk_add_hw_provider() so the OF clock provider is removed
automatically before the clock and driver state are released.

Fixes: 5adbaed16cc6 ("rtc: Add NCT3018Y real time clock driver")
Closes: https://sashiko.dev/#/bug/linux-9509654b-12c7-4bd1-b189-f52692af9457
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-nct3018y.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-nct3018y.c b/drivers/rtc/rtc-nct3018y.c
index c770450e48b4..8349ddd1a9d6 100644
--- a/drivers/rtc/rtc-nct3018y.c
+++ b/drivers/rtc/rtc-nct3018y.c
@@ -479,7 +479,8 @@ static struct clk *nct3018y_clkout_register_clk(struct nct3018y *nct3018y)
 	clk = devm_clk_register(&client->dev, &nct3018y->clkout_hw);
 
 	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
+					    &nct3018y->clkout_hw);
 
 	return clk;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

