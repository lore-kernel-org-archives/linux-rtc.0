Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242989;
	b=17N3o+pNo6eQ68WJQBPqd8jmlsMZfjTbuByPT3zQqztbAoz39cKR/ny8P2z/yiliyEtA
	 wLoHrwDDtTGNAKpF45iWuUjgkSDmMw3I6zcP0ypJnCLKihLoa4O+pbC3Z6vS16x5Zgj4G
	 dwbTYLlDmI0C9xCtcSAalQN1/D4WqdCk8b5oXx0hftkqpj9CCfJ6j6ExZE5lI7XD0+hHr
	 zqSYGSR3irdK+GSPHMxhWk+cBGiujtqij1jqGXFGMzgi4lB9688Vd7WTgORyTAGDvOG/4
	 CTVROwU+oehiU0ScpO++/hJ14McVlwbvHjyvECYIXPT4TvIa8cCE58bkBMkMO1Ffw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7S1rOjybXP5et0STXfTokBeEiugextJgcTNEr4gYeHI=;
	b=WlGnjrjk8a5FC/xlkKxlX7Clj/tbyxH+ONZ530K1fPriv1d3XB67e5nYblk0kk7Z42dG
	 ozrFxAhzGltEellRKPYfr2FrMuTV8Aa2zO/Atwruw2TCRfQNZZqbisXABZfN6QkhyXTk7
	 iguBWphLD1XwJCpkKaY73zaA3QfB2KVCAKLav+4LlJIvosYQdQONsEvISIJUJK5k7/p29
	 5Wn4dsPFhzGiY3HmbOQAIItwl/nhMC/qIVOXJP/p9kVBVfLsGEYBGwYM4kE9YGvczeT6v
	 FlsK2T1mfB9HbfehtC1db8DUdmCkSzOpiaiGBoFHZ/W8hlM+vwTwAv72RzgOs1ir8Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlKxEa7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6248E606A32F;
	Wed,  2 Dec 2026 20:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlKxEa7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76CB01F00933;
	Wed,  2 Dec 2026 20:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242988;
	bh=7S1rOjybXP5et0STXfTokBeEiugextJgcTNEr4gYeHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlKxEa7VqrCArup7zOg7stbsXv/XMPU8TYOI5b7x2NSoFNKtC9JocX6Pzkqe5vNT6
	 ln8K3eGmBA3tyaAa9JFfQkJBtHMmhLGm4pCzkEPYhnf5+QrBbdIGX7M4MWY3phP3W/
	 hpS19NTshjst2PIjJaMf+u4YdDDur/W9rYxnAHcMuKhjUvXoHFRSSYVV9t76Y67BaB
	 kncd+fu+Tb0iz4FP42ds7T+mYknyt+U2rz5BGN5SceiUnETH4YdJLlboXZYsjiNBfe
	 MLGia1SpDEb7hCk7JgJpYvJjd9AxeE+LDDchzcNBIrwk//H7pTE5OWy2Xv60CoNpx7
	 tphoMUzNfWaGA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Joshua Kinard <linux@kumba.dev>,
	linux-rtc@vger.kernel.org,
	Matthias Fuchs <matthias.fuchs@esd-electronics.com>
Subject: [PATCH v2 08/10] rtc: ds1685: check driver data for NULL in ds1685_rtc_poweroff()
Date: Wed,  2 Dec 2026 20:22:37 +0000
Message-ID: <41127c05af67966df97cc011ae12d16f4f7abac1.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ip32_poweroff() invokes ds1685_rtc_poweroff() with the static
ip32_rtc_device platform device.  If ds1685_rtc_probe() previously
failed or the device was unbound, platform_get_drvdata() returns NULL
even though pdev is non-NULL, causing a NULL pointer dereference at
rtc->irq_num instead of entering the intended fallback spin loop.

Verify that platform_get_drvdata() is non-NULL alongside pdev before
dereferencing rtc.

Fixes: aaaf5fbf56f1 ("rtc: add driver for DS1685 family of real time clocks")
Closes: https://sashiko.dev/#/bug/linux-0a1838c9-65d2-4d1c-bc21-35a6a2582144
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Imre Kaloz <kaloz@kernel.org>
Cc: Joshua Kinard <linux@kumba.dev>
Cc: linux-rtc@vger.kernel.org
Cc: Matthias Fuchs <matthias.fuchs@esd-electronics.com>

 drivers/rtc/rtc-ds1685.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
index 3d0f491d0e88..4af63cd9e479 100644
--- a/drivers/rtc/rtc-ds1685.c
+++ b/drivers/rtc/rtc-ds1685.c
@@ -1370,14 +1370,12 @@ ds1685_rtc_poweroff(struct platform_device *pdev)
 	struct ds1685_priv *rtc;
 
 	/* Check for valid RTC data, else, spin forever. */
-	if (unlikely(!pdev)) {
+	rtc = pdev ? platform_get_drvdata(pdev) : NULL;
+	if (unlikely(!rtc)) {
 		pr_emerg("platform device data not available, spinning forever ...\n");
 		while(1);
 		unreachable();
 	} else {
-		/* Get the rtc data. */
-		rtc = platform_get_drvdata(pdev);
-
 		/*
 		 * Disable our IRQ.  We're powering down, so we're not
 		 * going to worry about cleaning up.  Most of that should
-- 
2.56.1.911.g883d8bcb20-goog

