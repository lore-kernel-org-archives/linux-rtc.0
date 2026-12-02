Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242971;
	b=V5Fk0GA8mHLvXin/DhE/imDQ25j0CfZgDHOhSSUhe9rCOTE/y60pGnsqawmQTe1kq/Bx
	 1LhGrsZkaKIandAw8t29dfs8GtKOt7Elm0uAUAJUFNFH3Esw0v+SjEqNbuUSkZgQCwmkR
	 nBjiXGhSSsVG3hZqcmPNjnpS2KF6ym5LOkQh4dwGSVLY5/XBGLLVTxb6fWizjviH2b5rX
	 hnL/rouklshmLKgJ2MMuHgXUQS09KOXOpV26pXK2LchJLsZUU0m8sTi8QVtKcXHyOMvUV
	 zbsQxMRhjvCcQuIt1oSZO/ZcIg3ojDPogxdDlggBDrpbufw6OFNVUyboKl7HlM+2tIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MbpLKOvnvryr7Ld2eg++IIb5TqCXdtqi4QutwA+CZbo=;
	b=biG16llFxIlJTcsDp6yYFKrOqdhZtjSzXeunGxIXI06n6CrfUMdKpkJv52fcCRGRbRaI
	 iBfYpS1ITX6ASHedOOwPjxtA/mLy0yVw2mPkVn9Eh5bo2CzbqBpa2BO05zv0umgVUQjys
	 KTVgCfsJi8RF+ZLlboiWJclimAWr/y4xxpi1nrOu5WnoRt9MJKOC3I+/gUz/31i6IGJKu
	 43pc5F7E2G9SBbHncu1FhMZEEVupO1ZP8A033VlS5dk2fIZoQ4dgB8UthYS52bpLt37Rv
	 7fH/JCQG0zwSxcE8V2CY2Q18kE/FLOvuN/A8P08AhK2jtN19BKLAemrKcpohN0IzjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIFtlmMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1287606A334;
	Wed,  2 Dec 2026 20:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIFtlmMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857761F00897;
	Wed,  2 Dec 2026 20:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242971;
	bh=MbpLKOvnvryr7Ld2eg++IIb5TqCXdtqi4QutwA+CZbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XIFtlmMwjomAYzIKFq6FOsvHCgqREKIG51uWC1jgcXzifwwefHax9dbtBZ9KfvsGr
	 H0SCyNWUAY5BvKSJDYNNmntKlxbcoKeqjr65MmXWke7fdBpNiQOm8k1qjssrcglo4q
	 5iXhL1MlMBgIGxIqDy5Lr/uF65f0nHEez2DwchN6rTuQLnImCqDvZ4t6q8Q1HgdFAe
	 APLpnBsgDf1RtPMHNF7Rik+QkB+FIhTfnBodaRdBcdQ4jgM67RnAhroTDXXZlE37Rz
	 fk0lAQBomqX5q2w6Obxm6KPzTovR+YL5OTMoFpCx5FVmiysg7OzM+JcS4hV8XDaaUy
	 bEQaNpnHjZpYA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Dmitry Rakhchev <rda@emcraft.com>,
	linux-rtc@vger.kernel.org,
	lm-sensors@lm-sensors.org,
	Sergei Poselenov <sposelenov@emcraft.com>,
	Wolfgang Grandegger <wg@grandegger.com>
Subject: [PATCH v2 01/10] rtc: rx8025: pass parent I2C device in clock_adjust_ppb sysfs callbacks
Date: Wed,  2 Dec 2026 20:22:30 +0000
Message-ID: <9cde530866bcf81de92a33ae836fa66c5a2e52fa.1796242916.git.lee@kernel.org>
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

Since rx8025_attr_group was converted to rtc_add_group(), the device
pointer passed to rx8025_sysfs_show_clock_adjust() and
rx8025_sysfs_store_clock_adjust() is the RTC class device (&rtc->dev)
rather than the parent I2C client device.  Passing dev directly to
rx8025_read_offset() and rx8025_set_offset() invokes to_i2c_client() on
the RTC class device, causing type confusion and an invalid pointer
dereference during SMBus register access.

Pass dev->parent to rx8025_read_offset() and rx8025_set_offset() so
they operate on the underlying I2C client device.

Fixes: 3d35840dfb75 ("rtc: rx8025: use rtc_add_group")
Closes: https://sashiko.dev/#/bug/linux-39839b9a-7a00-4bdc-8d5a-b28de75dda80
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Dmitry Rakhchev <rda@emcraft.com>
Cc: linux-rtc@vger.kernel.org
Cc: lm-sensors@lm-sensors.org
Cc: Sergei Poselenov <sposelenov@emcraft.com>
Cc: Wolfgang Grandegger <wg@grandegger.com>

 drivers/rtc/rtc-rx8025.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-rx8025.c b/drivers/rtc/rtc-rx8025.c
index 96a04c977d0f..53f43e16e631 100644
--- a/drivers/rtc/rtc-rx8025.c
+++ b/drivers/rtc/rtc-rx8025.c
@@ -482,7 +482,7 @@ static ssize_t rx8025_sysfs_show_clock_adjust(struct device *dev,
 	int err;
 
 	dev_warn_once(dev, "clock_adjust_ppb is deprecated, use offset\n");
-	err = rx8025_read_offset(dev, &adj);
+	err = rx8025_read_offset(dev->parent, &adj);
 	if (err)
 		return err;
 
@@ -500,7 +500,7 @@ static ssize_t rx8025_sysfs_store_clock_adjust(struct device *dev,
 	if (kstrtol(buf, 10, &adj) != 0)
 		return -EINVAL;
 
-	err = rx8025_set_offset(dev, -adj);
+	err = rx8025_set_offset(dev->parent, -adj);
 
 	return err ? err : count;
 }
-- 
2.56.1.911.g883d8bcb20-goog

