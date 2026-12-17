Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539319;
	b=47WMrSh2atVkrtFhJvs2v81TUVQOhlU9DNrEOc0WfQH42xt6yxz4Lz1Tr1t/yfN2O1vb
	 /Yw4G0PKSKDl1D33+rBowkpr7rF0VgnLRpimhg3olPJRmk8dwG7bxE16PO+DRpnHXoobK
	 WkyxuZ1RhwgSXgat765Ri7wTxFGyYXgimX6YxFpeV9Hwkmylto2fLZd7eSfaJ/AKxxzWH
	 o6bRmwHIpx36Q7DGN6k6c5HYOydDEysDc/hjLP+1Lp2GAzUQX9keKfvWKsqHL2VKQl4+l
	 1gx6DAWGP3nCisUpvcrM6WiTUqrIoKo2F70B/4LjeOnx21B4R0BY5LLpFu/dJJRv8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G7mBVLn+ez7VKdCOJdTIaU6cUImHDipKYkzuMDa4M+k=;
	b=NjJsdTDZIhFybWThKJ2frE7r9BT+ix9yO+sTrPMUjd5zDuAV7/9ZPNR6+Krn9IlgxWTH
	 uhNsdKCyiSv31EdzgqoVKKYB6Nc7ovumdY5BmJPyZUXgNGkUUNIdwRokzoMucuvNtDCBL
	 4yA/JFCxvsIDVpumvTjWW/32Y48x+Kq7lMKFHEZpLjbqvUENV9ag+SnoF5RK/Rpj7zV16
	 GUlqgC4dfYjjj9f9/6D4p5KuLOYPTy2/PkAQXauQqLWmu+FO1B4BU7GdKbU7IUEyGtX5q
	 iX2cGYB1nyHueGjm2ILfOS8dwdpwI4TjUXGEuBOY1tDZQIZfEmzkgl1LiHiPzPWpCag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKuCwZB8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA97E606A31D;
	Thu, 17 Dec 2026 20:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKuCwZB8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF821F000D9;
	Thu, 17 Dec 2026 20:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539319;
	bh=G7mBVLn+ez7VKdCOJdTIaU6cUImHDipKYkzuMDa4M+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKuCwZB8x8Yn0v4eyNGzIPoEneqWqhbMmdxiQlgTE3DpbwLoCOaqtiwGovo+a5/qL
	 hMA2/B/00LP+XGXa2Rr9i2e336wLi42Ra55JINvGd6NMF6vF2PIPVQh83Q3FDOuFTR
	 giZnFjTcfruSAJ0+ovTgZS6pnXmuRby+7bg0aM9KfqEVSCnNkPEG0wBk62uP6sKhaU
	 DfRhKOkJ7ElQuGriYbVmBDf1PcyEqTV/Ogdco9FQ+HeNr9z08yhMMeAYYR0WOFe3Ra
	 8TwzVS7Jvrt6eTNhjioUzuVDka5wIHcNrKuK8didwkD8yqPUOI71u8oZ3tsue1zfvb
	 /BhAPvXFOsjXg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Joshua Kinard <linux@kumba.dev>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Imre Kaloz <kaloz@kernel.org>,
	Matthias Fuchs <matthias.fuchs@esd-electronics.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 08/10] rtc: ds1685: check driver data for NULL in ds1685_rtc_poweroff()
Date: Thu, 17 Dec 2026 20:26:31 +0000
Message-ID: <20261217202727.3810229-9-lee@kernel.org>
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
Tested-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next with Imre Kaloz's Tested-by tag
folded (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-ds1685.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
index f27d6ae4f783..c577adf8414d 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

