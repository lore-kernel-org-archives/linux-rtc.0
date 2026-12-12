Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100117;
	b=U5r8tMqI7jZP1z20RDWbp0oMqPcMHKMvbEWwG1DdNW2721IIL3n/NHuCRPzyXAk9/1mu
	 KZNngGnS4CnhZWQ+x86CH5iYcfVamyPYCv2NT1NUsKy70tw9NLRh1g+x5q7aKi0O/e4Oj
	 gd4/05KDoMQa3xlbmorSxXHyYbwBltX3tnJ/rge7Zc5tha+NNzMt4PIdLomlqBwPa4WPz
	 xJHfhYL0i+SsnXiiwsqQXWAfJM+3HwHnxRO5mBr8CMJpNkzgKwfR2b+GDb+mvPlzUvgP3
	 2Suz4WJMTWXNVSV7ZgFwp4a8rfxbjFgtm3ie0rCALcVtp1Stt7susYdGu20AaMQFwxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
	b=LKOlVgK9qV5PiuFqOjGxfQydanf4FGDDE9ExIWKYUaqBsdbnIy2X2UPe0byaGdxOOn4X
	 q38tnVUl2ZAYvGGIZz0CmkWGo2C/gUhvqDkm5KDNvjDboQQzq8UiNSMol91FvcPLGejiT
	 yi3pfyftlSV0MF+C72FJ0JvJ6XfObdc0c+EeTLrc47FADcBFfP9a34aImkIe/bnIE5g42
	 Gcbf1IVhocArsqPWm+QbugMzPkYa9GKwDxPixtmSP1VCpedMGByIhJfSPHqwuBbWe40iX
	 FTwz4vLW9TajMW+QRZs2nwQB7q5zNLVmT9uWXwZ33S13suvZ1bl3LM3nwsmX+0uwk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4Gg6Y+k;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C61606A31A
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 18:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4Gg6Y+k
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1635978a12.3
        for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 10:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100115; x=1797704915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
        b=F4Gg6Y+ksZbHpT/eUrw9n99YyUWK4VLBhkUc+aDKtmxJsr1WJjUgtA90Hoyd22Lje0
         bivNrik5hvRAJNYveDDs45REDsPJWpV1mBwI6NdORxitpBpfgNICu9KOOMqPuxSZc3fj
         hDc5BBfQYJZ3+yKu3l8JzaIafNx9nzNpKkzrM5AnqZ+MnaUwaiwtPg9urWMSn2ThTrpZ
         pbavySHn8+M5uNKRoOX/Su8wy0JjUS1mdPnzqo/PAdoInn99oOG4faxd8BDWjVM+7N/h
         t/GiuI8yKB7hbSWDyuJZo9nvmRfWAuHByV7aLjiIy86LGAtHbF3wsezBCaLGqf6+wwA9
         NpWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100115; x=1797704915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b7iE9ofbdER536j1PFlcsTlyZc0b1gO/4l8rvbfq9Zk=;
        b=ltb0L5kUgZRX+9hec3r3fuC1vt+bvStfGynpQykagRb2THxMdGxVXVs9AmKsq+zvkf
         4lenq6LInJX6Wk9cPvEXNk/bYQDgkVZwC0uBOadOd2PpbCYL/sVicxENT8c4vztwjdIx
         2SsSeK+EzNRMIYBxC+s62KAx93J4nEHqQx8ndui93PtTPLbjkJEH0MhEsgCHDEDfExck
         WyDD3FDh1flBxH9M+F9bd2GBuw1b8tder3O77+i0WO6SsjHF6cV4LgiierC2DKFblr4K
         vFyQNfvtbVASPemHchgkLWFjas/o2UN1HYj01NMzK9RP23oXmVlpCSNorMCqItSj9OKH
         +DXg==
X-Gm-Message-State: AB4q+uHBwTTjSJ2UP2soQz/dWCLj2jrIH39rBw0zDlRQuV0IUdKrMzyw
	TOZRDH6/iRGsiDq4DyPQDViJk9gp4+xTaL3ME4U9O/k5W889pS5n8tp3
X-Gm-Gg: AZFdTZdxhkXTpkqUPfENcxoX0dMtAHWMEnaflj9wMFivjdm4HumFezRqFSoG1IAy+5Q
	CpSQXHEBIAH1Z3cCdpYY46wSZrjdPGqOG28h+N3Y5Qw/JKmfZZAL2x70C3oPafFM/q7avBILgFf
	bVUzQPrQSYcLmW+t2g4Jnao49jVrQ2ksW5fXU5KPRfcodgjNizTOTkE67ZnM+c5cvfVCPdHzuYP
	ZTWNQ3ua1ESWHqqIKlfYajlLWEyEblzlNFUS67rbSZKcN2q8PwYMUYthA/BrVRD/Kt3bWwpF8ZB
	T7mMNNz8Gxwx3QYzTcHNJy2nGwZxCLAc5kGM7ynGXoBAC604P+PEV1sGO2Luy01UgOQVCCG1A7L
	MmUKsYPTuGjbI2I25CkN5dooUWWLvde0tJCgiYt/HC8LU8Ho7M4wBOb2BlOnV0VMNWb0iVCXvXU
	PyJEyW1MTvPCgI3zyPcPUUB8dlC2iut/M7hsVeP2QJa95OaFWjhSlD+uZz/wIfDfNXgS+kYfJof
	ja5BTHLw2j85ksNYTrvJV1GpGGWS59XA5k738zI1wnLLOKCW154JSaB1hQNa/GT0E5ZYPQwfajI
	pdKz9ElHbc4ZU4/p37rn/vGPZxsnqKoZVWN/fJ+17qlDZVPGLAHBboPMayFb8j9+d0SijMr6izL
	odC1/Dg==
X-Received: by 2002:a17:907:519a:b0:c52:3373:80bb with SMTP id a640c23a62f3a-c55f3841e88mr100505366b.6.1797100115274;
        Sat, 12 Dec 2026 10:28:35 -0800 (PST)
Received: from localhost (89-68-83-101.dynamic.play.pl. [89.68.83.101])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm213321966b.48.2026.12.12.10.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:28:33 -0800 (PST)
From: Michal Gagos <michal.gagos.dev@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rtc: ds1305: Use %4ph to dump alarm registers
Date: Sat, 12 Dec 2026 19:28:32 +0100
Message-ID: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The register offsets DS1305_SEC through DS1305_WDAY are contiguous
(0x00..0x03). Replace the manual byte-by-byte hex format with %4ph
format.

Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
---
 drivers/rtc/rtc-ds1305.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/rtc/rtc-ds1305.c b/drivers/rtc/rtc-ds1305.c
index 20c6e4cfd1df..171f0c1b7860 100644
--- a/drivers/rtc/rtc-ds1305.c
+++ b/drivers/rtc/rtc-ds1305.c
@@ -292,9 +292,7 @@ static int ds1305_get_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	if (status < 0)
 		return status;
 
-	dev_vdbg(dev, "%s: %02x %02x %02x %02x\n",
-		"alm0 read", buf[DS1305_SEC], buf[DS1305_MIN],
-		buf[DS1305_HOUR], buf[DS1305_WDAY]);
+	dev_vdbg(dev, "%s: %4ph\n", "alm0 read", &buf[DS1305_SEC]);
 
 	if ((DS1305_ALM_DISABLE & buf[DS1305_SEC])
 			|| (DS1305_ALM_DISABLE & buf[DS1305_MIN])
@@ -357,9 +355,7 @@ static int ds1305_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	buf[1 + DS1305_HOUR] = hour2bcd(ds1305->hr12, alm->time.tm_hour);
 	buf[1 + DS1305_WDAY] = DS1305_ALM_DISABLE;
 
-	dev_dbg(dev, "%s: %02x %02x %02x %02x\n",
-		"alm0 write", buf[1 + DS1305_SEC], buf[1 + DS1305_MIN],
-		buf[1 + DS1305_HOUR], buf[1 + DS1305_WDAY]);
+	dev_dbg(dev, "%s: %4ph\n", "alm0 write", &buf[1 + DS1305_SEC]);
 
 	status = spi_write_then_read(spi, buf, sizeof(buf), NULL, 0);
 	if (status < 0)
-- 
2.56.1

