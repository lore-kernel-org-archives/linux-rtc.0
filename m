Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242993;
	b=Xg7dSk3/7eYJ90d7Ng2aKG5odeIPqN38X+HDcFUI2d2CS3Ip7choJIWkYfCzfmUzEDnz
	 IEttpEsXA3ZDjIlHjOLUh7UQoKGU7UfahFU2Ha0+mXgbxD+VUhtj4hbl8WfT5Zxp2qPGk
	 weHM6Cicbbd3TTH8/bT+P1ebzyECVqxucib6ysWsTwVVtGAlPwN92a1FPDIb6QX+PJmfX
	 yqHAoCd9BuH44zxuK5Lu3Y58/RZ4Bg6kx4SDBf6vRvfZ1XEsrNy7DZRFNdIH7/DaIOIjm
	 r7+hhcwxhs6yWS3riuBEsndff6ed4c/JkM3iwMC7wVp9j/f/U16D4kvJW/b5IinrDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HblVqg5Iq2koqEC1c7/Gr+VGBDVNGYDrJEnEkNA5uss=;
	b=UvUjcOcDMPOM3gQluf03XCsBxDPAQ87tsezkonHq1VvYhuxUB8KrSqDRlxTmvMVM3D3J
	 4Mo3u55wN1+6Kq+L6lcdAyODrBSGEDKeGkBMqIUsskK59Byzwm3moJvWP27PqQDctNDO3
	 ZBWx46ik+8K5+4U/sEkXa4VAeqP6SW0eR70imbFw6jJuBTTjx8GvYvSSe1f+x6bjaZA0b
	 fv5Uy+v/pr5RxqhX8wDFZ5C591gu7XBA8FaGEy8/FCoKqXGh4X+Fximxka+6cWjcnnC2J
	 wLSOpxmA+cKlDD9JBzREeu1UJJkmbE5qJQnOIB3ks2ViCtOhhnLq5Wv2jf/gr4u6ySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl4IDxKl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA242606A32C;
	Wed,  2 Dec 2026 20:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vl4IDxKl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C4CF1F00897;
	Wed,  2 Dec 2026 20:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242993;
	bh=HblVqg5Iq2koqEC1c7/Gr+VGBDVNGYDrJEnEkNA5uss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vl4IDxKleXMW4saa3NoMZCffN5+mPeJkOa0edQTgenJF5ihictsCzkbVmlcwKqEF9
	 BGqb7JqSFXHOi8fMp0L2Qd1m0CeF72lhwyznu1enyzBxqfqMUg1sPGLdwjASTTTjf7
	 yqV9vXVERJ2oW1WWufTKRjfPhaT0X7TDGzPfbypxGA59lvzJmMjDjZKlhxiq80xhgl
	 +YZtYf0YLuG8xKf8HqvOu2eqOwAmeY/BP2HQE79b5C3IDsoW7vS9gQIQcMUvFrwwWR
	 u3ZWwyzpgOIkivDaDUpM/71qW+kFiYZHZRBUWzZtSN8is8uzCVM2/XKbzDGBuMBlss
	 Jn0fDNe/jwFqw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Enric Balletbo i Serra <eballetbo@kernel.org>,
	linux-rtc@vger.kernel.org,
	Pavel Machek <pavel@denx.de>,
	Piotr Ziecik <kosmo@semihalf.com>
Subject: [PATCH v2 10/10] rtc: bq32k: use u8 register buffer in trickle_charge_bypass sysfs
Date: Wed,  2 Dec 2026 20:22:39 +0000
Message-ID: <f0588bb6fa8299c03f3f56500c8a4bc6387d7939.1796242916.git.lee@kernel.org>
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

bq32k_sysfs_show_tricklecharge_bypass() and
bq32k_sysfs_store_tricklecharge_bypass() pass an uninitialised int to
1-byte bq32k_read() and bq32k_write() transfers.  This leaves three
bytes of reg uninitialised on the stack, and on big-endian systems
populates the most significant byte while bitwise operations with
BQ32K_TCFE inspect and modify the uninitialised least significant byte,
leaking a bit of stack memory on reads and failing to update the
hardware register on writes.

Declare reg as u8 in both callbacks.

Fixes: 4c466872d8ae ("rtc: bq32000: add support to enable disable the trickle charge FET bypass")
Closes: https://sashiko.dev/#/bug/linux-1ab3635e-98ec-4ca3-a4d3-58033a48c44d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Enric Balletbo i Serra <eballetbo@kernel.org>
Cc: linux-rtc@vger.kernel.org
Cc: Pavel Machek <pavel@denx.de>
Cc: Piotr Ziecik <kosmo@semihalf.com>

 drivers/rtc/rtc-bq32k.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-bq32k.c b/drivers/rtc/rtc-bq32k.c
index 0f50cfce88cb..7e5080eeee3a 100644
--- a/drivers/rtc/rtc-bq32k.c
+++ b/drivers/rtc/rtc-bq32k.c
@@ -204,7 +204,8 @@ static ssize_t bq32k_sysfs_show_tricklecharge_bypass(struct device *dev,
 					       struct device_attribute *attr,
 					       char *buf)
 {
-	int reg, error;
+	u8 reg;
+	int error;
 
 	error = bq32k_read(dev, &reg, BQ32K_CFG2, 1);
 	if (error)
@@ -217,7 +218,8 @@ static ssize_t bq32k_sysfs_store_tricklecharge_bypass(struct device *dev,
 						struct device_attribute *attr,
 						const char *buf, size_t count)
 {
-	int reg, enable, error;
+	int enable, error;
+	u8 reg;
 
 	if (kstrtoint(buf, 0, &enable))
 		return -EINVAL;
-- 
2.56.1.911.g883d8bcb20-goog

