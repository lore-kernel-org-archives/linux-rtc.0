Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539334;
	b=q455Bs7b+6UsK58JbY6kEVSMDVBVkuaGo5HP0Y7Rzhgb1X255zP2EDdhzj6dPDtuCBQ8
	 IOPJBo2OfYexfqsWdaDg8WrXKDIdTX8kr1Nf/jmxPpWbTv4OX4IHSywcdTkHP84anRnSK
	 AjTL6i54uJak+yoSYVHM2V4CfHtIv3uqydpJVhEKh83XKt7IvOQSvIl3v3NYpJfW2O/HX
	 BfRJbifXTlzSbOzowXtb/cRikuYS/jmdCXPSVfkN6XYnb8qGWf0xrvNqAwp8SSGandwsV
	 q2X90IXCLiY4f+PHJVw1GmkpVFU6JAku3OJexKTZdRSnMjLx1H6vldluNXGhYiCDokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B820NkrfuaSrNWDIOmxl6QJvCJMhNZVLfpDPNstutqA=;
	b=h9oUU6PWr9usdr23NjdN+mhM4xrIp8xJ+uPKGwMZWknTZbISmj/kZ07NmG6oUmm+jFaf
	 gyk0iarKkQbmw7GzwPe/7wH+CpQDEdQQhduc8Vrqq7G2EJWpm5fu+q4+6zt5NnFQk62v9
	 PQNKqIfR8XL/3ST//FodStEDwmXLwih0ldxzu6YBztZAHxw/oAZpPxZJwDctNSOYx18pi
	 xpke3yccCmM5cjI5awrKLruYyesQdZtB11Y5hjZe7MEnVK50XnOIwDyT686Y6gXnpFWW4
	 wCrvtevanoTNdmBJK9BntmArQgnmuAKj6BvpFThxDYr4i0QH9uF7/esl1xbpMkjwifg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjqslhTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73629606A32C;
	Thu, 17 Dec 2026 20:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UjqslhTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990551F000D9;
	Thu, 17 Dec 2026 20:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539334;
	bh=B820NkrfuaSrNWDIOmxl6QJvCJMhNZVLfpDPNstutqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjqslhTU76f4nVOsI0ZgHhGR43CIEtLVlDhXgxy8dc1c3jV7bb8vK2zzE5jX8CRHr
	 f8GgXsIddtL4rqyW45YWuqiWYWUkRg16xRSW/of574OuK+97orZbthwq5ljPmBZoYe
	 ADs9XqPG/HJVn+de8HNuj9TIQCCaHHhi0ye2UDZjj3lM0F9z5nolLswlssSpSe66mE
	 WOvJnUbJl/WI+gylmLi7Vb5T2nmzpOWKojIJnx/cpnr2d4eBVazI/wSv3+INer3GeH
	 M1KSFvnBeLikBB82xeyVZVo29Et7Q2DAC2LGGwT+uAld7lXE28PiBRWqLM1UEjASNi
	 KEMNk8qFZoyuw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Adriana Stancu <adriana@arista.com>,
	Pavel Machek <pavel@denx.de>,
	Piotr Ziecik <kosmo@semihalf.com>,
	Enric Balletbo i Serra <eballetbo@kernel.org>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 10/10] rtc: bq32k: use u8 register buffer in trickle_charge_bypass sysfs
Date: Thu, 17 Dec 2026 20:26:33 +0000
Message-ID: <20261217202727.3810229-11-lee@kernel.org>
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

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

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
2.98.0.rc1.278.g4ba0cf19fe-goog

