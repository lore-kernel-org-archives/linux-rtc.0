Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691149;
	b=dak1RNKdC9uEXqXfFZ+SwfVhD1bs4qiIbnhQEcE16QJAVn4RGtiwLCY6ZhNWWyn8d0It
	 MxjWGKuYatB7j0AD8wIxA0UGhDhB3rHxqOAu8pG7wE32fPx5xiz+osOhuWQ9WcewLjaEo
	 YnfAjQEQXsSBlkCZ+R5lWfTmggQpX2+JU7Lt5ZDczIQL47McD1lrcdZhpxaZ0aQbAVbUn
	 TS2Cobcp1XSkWTfXGnA3v7zVHVHQirypmkR91W05iOPzM66AL7cWfilbzR+WOS06EcIUK
	 ZsKvoEfeZXlGURlBGTSA8UxHXyDvTPFOwwkk59tCA3JYQ1EbbLH0Mmiht5wmtwqBAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lsTGSqRQ6grt4c10KPm8XLdc6nhIfeePdLGbqr2GIRM=;
	b=b/x+YWuzMwC7ByuUrfCn3ZKiO1Bn9RSw7qbBUo6mQfLgl2Fchh4CJEhwrxm9Ci//dydz
	 TOY2da0CCEaSjnmlIZPKjBVS7wt6CSITwWfsU8xdmtV4dk2ijh1JQaOn+BipPW+OTtKs3
	 15hlPeglezCMFKJot9LxB8hVU3F4puGPCAaH2krNtDnxGDcun1M07f7Wk4EmGZhHTyHkH
	 AQl8zFT3isyqTedPbhLxVA6rds1D8wd0CXio0IjN3Rc2e/79huU788Z8fiFTXLWSKDqeu
	 w4zXfNb12IxrzEHoOAXtZW8gtIaUykSsJdts79MZMAgs5JReAwyjU8yGr369p2FVmfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXU+AhOq;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AC6606A6A9
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AC6606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXU+AhOq
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1297909a91.0
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691148; x=1798295948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsTGSqRQ6grt4c10KPm8XLdc6nhIfeePdLGbqr2GIRM=;
        b=sXU+AhOqdl08h4eF+AXti/21AfXl6QMhjrN4hPZSXyAGIso9LrTVQbeQ2gdvVo9pXU
         SE1jJ6mtRyOT6O8So8AHK60bnGn8/rkzfdvkXEtgAESrAGSUM7+UdEKw8NdP6puj2QUx
         RWcCBuM0s0XydkABkW2yQxoJAq0oeETCbo8sm3/AdEwAD6eL7Fe0mr0el7bpvIW+mpZ6
         +OHM1/yMn15Yvfj3eeL+qIptmoGsFfxBw8R3ztgM5l5xIff4Y5g+YRHR5vQxFqsANGM0
         19FArNtzh18xh4FupxgRyiANP9slyynQhjyxZrIfsbg13dhbDkqAE9O5YJo97NNAiLxv
         VC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691148; x=1798295948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsTGSqRQ6grt4c10KPm8XLdc6nhIfeePdLGbqr2GIRM=;
        b=oXqw5Clb7xM1RESJHkn44CRU0owB6vwQz9R5JKU5EnChvRWS8KRyLnXgtHxLcePhi0
         UPQD5vS3hyF8dE1r2D2hxDQmZHHflMs2OEO658ZuqN9tjKcN+Se76WBLGGVjoRBiVgGQ
         dAZ4y3fDIi9JAgyRHIa8hLCr3ExDQpBMAoq1py+xEF2wXFdUC2JQjWhADomGhKzy+24y
         I98Eea/W2rWR5duaYZX2FmJePBpp7IftrI/ik9xxdgFrtb0IjagujjrQ4yH/xF8HOQ/X
         p3qbAScQL3vEXEuLzlrvWtVX2MqmzwPgjhJZUlGTAD4bAcih6R8ydABcPxYLl1bNhrWM
         k7kA==
X-Gm-Message-State: AB4q+uHi4RsDCw5O8bsJwonJsK0yrf8s6a7AXBfwKjjHM2RpjERwyGCu
	KZcNVKaS/gfXtHVuNcSyQPokT+byf59+NlKHHn313QT9XmT9XwMmXhim
X-Gm-Gg: AZFdTZdYYqMBoHzQG6gIyzsSdZdq3Dyc+T9OSjBqcICIRt+EwU/2BuIiwKH46rCiaeP
	ZCp3dAC4zrA0+/sGWOWt7VlEJ2imUOT9UJd8Wy+0IHN5E+JY85c4einnfTBYKWYXEAI85SJJRUc
	zWBzbZDvOkWfeqobJL4Fbh1VhmY0lAeVv3zXoMH+22iwsDayo0VwBVB9Eyygak8ZAO2fbSBgpu+
	gHcBN0GKskUqJcMO06A8nAayICfDc+VrK4inshRJE173xeC/S6x3PqmAJEmPdqLRZtvmPF0GdUm
	C6JOVnlcAJEqmP2hKrDSYyid/0nnTPT6CVFP5dPRd0lQ4JWIRIopMruFEk9c2UCeVMhbcFn3vSD
	kF+QBBICs6oXQTlbzmRPUxqkkkY+0vV1P8gO/nkmRiWw78gYwFxf1V2D8HFdUyjm5M1Th1nsHsg
	SfiGuRVFgaleCVHqx2V7BKtid3Pez1lWsfql8HTflsCcydmlIuRXyQ2tXpp0q4P+ZFYS0GH8COb
	iJg0/qvHOdknoOcZJz1XmyaljxD18BEBlCyOpaxAYdRGQJ++4Crqs0lllGfS1d2r65+3Cu/5YKH
	KI+m7h+0EfDyrqPhBUhjCS2rk+m/v70vs6er+LXeu1uiLn0ICHyoj+gTPM+m8F9h6H0hEv4G0ql
	7v0IKqQmjNKaCNLZlM5KMeWMwhWjWAiYiTFSqtAqYeZKamJU54Lc7FiyriS1ZoJA5O6KKa5jqDI
	VMMT3Gh8p31KMXBGxpyLE=
X-Received: by 2002:a17:90a:ec88:b0:3b9:c679:afe2 with SMTP id 98e67ed59e1d1-3b9c679b11dmr540535a91.2.1797691148252;
        Sat, 19 Dec 2026 06:39:08 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm4433901a91.2.2026.12.19.06.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:08 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH v2] rtc: moxart: Decode midnight and noon correctly in 12-hour mode
Date: Sat, 19 Dec 2026 23:39:02 +0900
Message-ID: <20261219143902.1921-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

When the RTC is already in 12-hour mode, moxart_rtc_read_time()
leaves 12 AM as hour 12. For 12 PM it adds 12 and then wraps 24 back
to zero. This swaps midnight and noon.

Map 12 to zero before adding 12 for PM. Leave the 24-hour read path
and the 24-hour writes in moxart_rtc_set_time() unchanged.

Fixes: 453b4c6db59f ("rtc: add MOXA ART RTC driver")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Changes in v2:
- Regenerate the patch with Git to preserve tabs and long lines.
- Clarify when the 12-hour path is used. No change to the fix.

v1: https://lore.kernel.org/r/CAMrKeeE1GZqQLMtMd50D_c2paTePyu7WmNVr_XrpWCJFotDfTA@mail.gmail.com

Cross-compiled rtc-moxart.o for ARM with moxart_defconfig and GCC 14.2.
A host test of the driver callbacks with register I/O stubbed out failed
only for 0x92 and 0xb2 before the fix. All 48 valid hour encodings and
all 24 hour writes passed after the fix. No hardware test.

Found by code inspection. Coevon helped trace the register read.
Codex assisted with the analysis, change, tests and commit message.

 drivers/rtc/rtc-moxart.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-moxart.c b/drivers/rtc/rtc-moxart.c
index 04c965253443..241d6036d187 100644
--- a/drivers/rtc/rtc-moxart.c
+++ b/drivers/rtc/rtc-moxart.c
@@ -197,11 +197,10 @@ static int moxart_rtc_read_time(struct device *dev, struct rtc_time *tm)
 	v = moxart_rtc_read_register(dev, GPIO_RTC_HOURS_R);
 	if (v & 0x80) { /* 12-hour mode */
 		tm->tm_hour = (((v & 0x10) >> 4) * 10) + (v & 0x0F);
-		if (v & 0x20) { /* PM mode */
+		if (tm->tm_hour == 12)
+			tm->tm_hour = 0;
+		if (v & 0x20) /* PM mode */
 			tm->tm_hour += 12;
-			if (tm->tm_hour >= 24)
-				tm->tm_hour = 0;
-		}
 	} else { /* 24-hour mode */
 		tm->tm_hour = (((v & 0x30) >> 4) * 10) + (v & 0x0F);
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
