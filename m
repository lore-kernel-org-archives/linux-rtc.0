Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539266;
	b=duhvejygPyvfDvql3q7irdqGgAmy/IWJZq2EEch4/F/+uobryPw2h6M5k57p8Xi/dJci
	 ijx+UvPh7CtG3tGvrYF+5tcpGqWDOg2tp0X5oev5QexeY5bL0XpiDiumC1+DdVHYhOP+/
	 eQC6p76pnXj2Nt/CKZ+DZR0ygeMax+fjYwIfFTx8ZY77ZiC23mDOJlD3dliHI8xNb2kG6
	 Pici5fYCGkAEBbAecrBwmQudcxx+YsqyQwm39A7mZ3yYPQDdc6BElyO734OT9rOYIDPy5
	 pZ5pYu7m+JXMFhaKT5fPWRIeBXFm4cRXuJI4kvTSzuWr9Dw5OQZ2uUAIK2Xu21GYMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hj/kjjEVBf2eZFO0e2KCxaRk7d69m3P/T6hP+QhAfR0=;
	b=oqJ9fcKzKKjpyCrIiM4b660K7mVvKnZdu4jlYQS06sQ/wGEir+IKheNVlDhNpqxmc06A
	 2nQyArTcyhWuGmaLEIimpP61DDe844nFFWVxG5GGpWcTjRFuRyP/4fAPERNkLG8avwCOq
	 ZyZDRqfR9LX1zi2Tb/fuzJLV7PWv2iZlyA588iYIdAlgHG8f2cSF3u0i2VP8ivzFK4wdx
	 0YRYR1I/KnVHPNwpuW6lrugrLZtCm6iLq0c1c4EeerW5VfA7zySy2AC+73JEaNixAXjR4
	 3/MxTTrMfCEUdKrnziRMBmnr3vzQvygy8nR4aRrsdxQW/Ucds1baXsIpDqYfMEHUaNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTcNNKcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0164F606A31D;
	Thu, 17 Dec 2026 20:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GTcNNKcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9861F000DD;
	Thu, 17 Dec 2026 20:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539265;
	bh=Hj/kjjEVBf2eZFO0e2KCxaRk7d69m3P/T6hP+QhAfR0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GTcNNKcTl+p+oHlTghqQG38MFjodVcpfu8nbBMk80kdYI52GhG7NjUVAg+JmVh1Gy
	 WiK6ucoKPS+SgCzv3nvxVP7Zgzh1rIj2nxWog5JBHzyP1KZltJ+XZ+eR+ZL5iB9c0r
	 fsJDLhkT6gB0O9KGFxGYjL27hkizsHbY390K8xg7xw3p798hJG/v3PW1i+z9PKjL2X
	 oHV0AHTdfpiIHBvkdcBrPH6Jj4NktABzK7WGjQ0uTgEAKKoMBA2wr28PazC0oSxr8a
	 W5nBaauiX3hDZHK1Vh4RObN9Lyl7hVV0DKKN+UK16czM+djsOXeFa6BCtz9XwwnVHY
	 5d/CYfaqCdffg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wolfgang Grandegger <wg@grandegger.com>,
	lm-sensors@lm-sensors.org,
	Sergei Poselenov <sposelenov@emcraft.com>,
	Dmitry Rakhchev <rda@emcraft.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 01/10] rtc: rx8025: pass parent I2C device in clock_adjust_ppb sysfs callbacks
Date: Thu, 17 Dec 2026 20:26:24 +0000
Message-ID: <20261217202727.3810229-2-lee@kernel.org>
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

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-rx8025.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-rx8025.c b/drivers/rtc/rtc-rx8025.c
index 1ccec7b5ae42..ab3a30982863 100644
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
2.98.0.rc1.278.g4ba0cf19fe-goog

