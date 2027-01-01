Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790291;
	b=QdeVi8QRPKxxliVvDeJqvqTRnPwFPTEiiCMN0DftmfI4EsckQIYB8A/xpU0+Meccj5bh
	 PjWHOWc/Z5I+6PJqg6HWCEBM6bJVz/ysgyNZvCcJ6JXfzvCkkzefoGFXLqAxnVnGyOI8+
	 uvyf8qTRKp0+MrE+c8l2dREcxckVRsFsZboY8w6u9dujmAY3tlZlcFt27TOUEXvNg8u0Z
	 kMwQxZOEAtNEWM9Y8novoLEgn/4sWOL0HLLqpsU1Q2WbJ9MJ3iww5+KuLijqunUE/oA1A
	 Cxx3Inv3TIZ2rBoZsDrXHfq2SBJO3VUvZ8SHaQ+Ffix5s2j0r6WkPuZv/+TVxjqKVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AiC985VEVLfej20hE2qLQzX5cNvoMG4UuiJa7tNpcQk=;
	b=fUYsBgsSs0mkd1WKvq221jNE/HfOe142faZLv+4yEf4A/aCjRlT7lrFv5KK8nx/vOCqE
	 QRBQoJwdNEeU3s94wWo6c+pjP1Lapqnmvrex1vZZ9m3fbItupxNXNBygJp19hqHguMVKa
	 E8CkzL9pr5c+hqVg23O15yVk+h+Sqvt4SQ9WaqP/QjPqu12i7IX6eLdQ1IOrYPhdy+spy
	 c7PKQqt9qBF7HajlVOpU8f1qNprWaPuUuf067ykkhAKDjUUWcI92Z3Rm+36FwE1eSTGtO
	 AN0Qko76Gw8KAZbb8+KzdCyGxRDL/1IAR93lqoMJONHB4U5zFmCpusiBODaAEJnT+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od3+tvvf;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827EC606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od3+tvvf
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso63322201fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790290; x=1799395090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AiC985VEVLfej20hE2qLQzX5cNvoMG4UuiJa7tNpcQk=;
        b=Od3+tvvfi8xJzpvQvfmXBmYl+NvOC7VRCzgDr0GWd5CSqyijS4Vfi68dOfiPNTM+Oj
         SrGGk2Bj+pA1EWBsNCaqJ0oY766rrXjppgIowelht6vcgBIb6SkKdWT6xmzLyMjR1G+b
         KYbprH2n8Mv9x7KYZOhiiyxlFLWjMIKwX3s8X/Hi369pdB3p+CqrtlN07dmZiOL2psGt
         lya4hy7UXIkdp6qBP2cxDec39Orp2j4A5HPRRAJ4tICvmWDYm1MwryzdkDUFVUnNsepg
         0CuMtpZH2yfjmpu0slFCkQDeyuZoaqTsauYeyd188+hPGuTmTnxcZEGJzW7huprXZJkt
         9KXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790290; x=1799395090;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AiC985VEVLfej20hE2qLQzX5cNvoMG4UuiJa7tNpcQk=;
        b=ChlJYuwVbmvqtGws64Gi3uTh9bkwj+TnX53xICXQWd5jz2c7QjtSfTdJ/d7+S/en9q
         f9aH1q9BG7EKlNd3qfMqdNzKrFxvOuY41g9t2+WqneqZoBqj7DuxKnerkRnd3a5Tvmus
         nz54iqtKKRYOzManvN9Ux9j5pwlHqtdYNafrrMuK2FnoxIlM+nQaMWz86TavQlL4Qsc3
         yI2CH8CwEB9HemFxBd2JJK7EtDkyNv2/w0bnVqIBJJTc+MSNDFmienD0aJlwNQyez0Kv
         Ho/ZazqU5CGFurMKLiYuYo4ShLGY6i3gRSgojpmuqj+/T/11TinNCNhI56opUXd/BNJ7
         74VQ==
X-Gm-Message-State: AB4q+uF9UxgXt+vZFJ6zoNdVAfIIOXdPW0OiXADfARz5QHscgCLAPPRt
	hzlrUEpVkycFYtMNDGdS5YbBGKIFzSZbD+Fn/Dp8ZFM5ePmPQvU3+Tp9INXbKq+5KYW9Gw==
X-Gm-Gg: AZFdTZc6rSKZclkgMRKliL7Gbrx8G75ZStX8/Oau3ALCcIhnMUXNXmqASczDXmvcr6k
	zGZe7v60vJD9JdDeOJ1Uy9Ydk2oATqpz9CIyb3akI8aFeXOdXfAORzTZnhzIS3hdSOomLjZ/Sy8
	B2wRzzwop/mlGqKMV0LYbhFZgwWID9G1z678RneJfmIoSBBJ4HK1fhV/dPjulsHmg2oNtDYKmkd
	q0rW4mc082Ux/9LwF75KhFyBdcVQ147bVBbZpNuh+lzLLDMcJvkdiht+nI9AkSCKcLm0+4mTklx
	EggU8mLZwO/Jp80IBx0SdInPvD/ZtbYztINkoKMXWXfd1XFIdYv8XDUrevq6F+/U7NiMSXW2Vha
	lr+8uwud8o2X1LJsPxQIQHArsutruwEm28irpF7T09aD9Xn1awPTrR5bRKUXZVX4WqWVY7WH/kY
	d4gSehsVVcbg1e2l9W0BEK/Co8n1Sc5CaM1cc+mFhL0NcmSD26th4f7jL2lkqQt93wHCUjUOhYE
	jkn86crB+p1n7HpEDqIJmGx1b54XucQ67bvCDK3Q6j9a6jyVFAO+TMHEC/6UCs7YvQFQotVmIb4
	EJ57SDJkA4OrMS5M5Gf1QwXt3Kg1VCARjFf787pFSz9KAKOOIK0=
X-Received: by 2002:a05:651c:1543:b0:3c2:5657:9b6c with SMTP id 38308e7fff4ca-3c256579c0amr69726971fa.4.1798790289552;
        Thu, 31 Dec 2026 23:58:09 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:09 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: tps6594: restore a running RTC after failed time write
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.212-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

tps6594_rtc_set_time() stops the counter before writing the calendar. On
bulk-write failure it leaves a previously running RTC stopped. Probe may
deliberately leave the RTC stopped until its first valid set_time().

Read the STOP_RTC control bit before stopping. On calendar-write
failure, start only if it was previously running; RTC_STATUS.RUN may lag
that bit. Preserve the bulk-write error if recovery fails.

AI helped review and draft the changes. QEMU/KUnit used an uncached
synthetic regmap bus to model partial writes; no physical TPS6594 PMIC
was tested.

Fixes: 9f67c1e63976 ("rtc: tps6594: Add driver for TPS6594 RTC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-tps6594.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/rtc/rtc-tps6594.c b/drivers/rtc/rtc-tps6594.c
index 45e52cca3f06..c172ee29d5b3 100644
--- a/drivers/rtc/rtc-tps6594.c
+++ b/drivers/rtc/rtc-tps6594.c
@@ -119,7 +119,7 @@ static int tps6594_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	unsigned char rtc_data[NUM_TIME_REGS];
 	struct tps6594 *tps = dev_get_drvdata(dev->parent);
-	int ret;
+	int ret, was_running, restart_ret;
 
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
@@ -129,6 +129,12 @@ static int tps6594_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	rtc_data[5] = bin2bcd(tm->tm_year - 100);
 	rtc_data[6] = bin2bcd(tm->tm_wday);
 
+	/* Probe can leave the RTC stopped until its first set_time. */
+	was_running = regmap_test_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
+				       TPS6594_BIT_STOP_RTC);
+	if (was_running < 0)
+		return was_running;
+
 	// Stop RTC while updating the RTC time registers.
 	ret = regmap_clear_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
 				TPS6594_BIT_STOP_RTC);
@@ -138,12 +144,17 @@ static int tps6594_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	// Update all the time registers in one shot.
 	ret = regmap_bulk_write(tps->regmap, TPS6594_REG_RTC_SECONDS, rtc_data,
 				NUM_TIME_REGS);
-	if (ret < 0)
+	if (ret < 0 && !was_running)
 		return ret;
 
-	// Start back RTC.
-	return regmap_set_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
-			       TPS6594_BIT_STOP_RTC);
+	/* A failed write must not leave a previously running RTC stopped. */
+	restart_ret = regmap_set_bits(tps->regmap, TPS6594_REG_RTC_CTRL_1,
+				      TPS6594_BIT_STOP_RTC);
+	if (ret < 0 && restart_ret < 0)
+		dev_err(dev, "failed to restart RTC after time write error: %d\n",
+			restart_ret);
+
+	return ret < 0 ? ret : restart_ret;
 }
 
 static int tps6594_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alm)
-- 
2.34.1


