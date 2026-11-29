Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980446;
	b=ZBwouSbDFrQh4J+Jyotajn26UjeXGJC0mLryCfzDjSjuctbG/FG73dphJsJMTxpclDQD
	 oR76yiXsBsiTnOZULfelv8UD0oNXNZX/H2aFvTj8B4p97A7MDbLO5YrMBfICYVP3nnEMD
	 E0AgpQWqKvUlK+OC0fMBSXpkcWdy8mXE9kxzcXpSQMTdD5TxJvrlRcOnIUjx/P3jKh6vi
	 aXkH0hl/52Y3OMBYkpcdGzgBVyKMBzb397lmXNF3eGI6xwAPyMLTp5UYnBQSb0cpiW3id
	 m4KWb74qNA3+QGCk2Ndc3hGAvviulTH7yiX2JBrcv7DvopUDjdjlh+3ISO+EcyTm03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KOieLY+XZfNzt6aClZmk5sWdD7jodvKHd9DxJL49Sh4=;
	b=chlSoNy/xK8jrn3pXg0YNNaXXuW2YDk1Rc9hl+vIQp3Ulxzd76iymHXK75YdDWT1AfEm
	 Jt+rOudEIu61XudgCVVYdOt8ZU8pEpim9six2TcKqZYIIC8kWbd6FJucUSeOfP7B0lJS2
	 aLtwtQp4cfada9DNqiAZPszb0gmprMfK+H36BJh2otN7Rg3KtfH+jjdQHtqWJUqDdR5Cj
	 a/LP0Kd1Xhp/j0w796oZc6lASgs3N7L22PFOLZx8cbBkoGezzeQUbRcVe9LUViCAbN/uD
	 PEFTabd4IcVaSNoMtBoc4IHbubgkaOlfWmr7ABYkUjLp59T/dQUbRBef7iPU1eYZ1Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUpc3OLs;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC5606A31C
	for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 19:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDC5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUpc3OLs
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adfed9a887so88879401fa.3
        for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 11:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980444; x=1796585244; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KOieLY+XZfNzt6aClZmk5sWdD7jodvKHd9DxJL49Sh4=;
        b=eUpc3OLs3jJdG0gE6unb4PN9k+jtZRI0qsqxNRuunSGfIFlbAeMomcZkF21EQjrKxt
         ALGRlldjolXV4tm4WU653JLrM/Sh3vJ+dxer+WE+V9V3E9k1tBWnDnFPxlE3JdZnsmSz
         G/Lp1po+PIb3vo8XHGINIY7kq8EQcayqghdnL84PQ2bGLNFnet6aBUUwwLSbKHiVzBZx
         +wXU4pfNPqNaAt4rE2/DXwf+cdFHq6TXDZlMXqg2WnrsGFWsE5RxfZEGHguygbN8e7ns
         DicjOGfDEVxlZRpKxEUOEUioCYwD3vAv3zWfWhU6vC0JMGd75JUnIOFY5YRWnS+wxAtO
         KG7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980444; x=1796585244;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KOieLY+XZfNzt6aClZmk5sWdD7jodvKHd9DxJL49Sh4=;
        b=0IjhcdGr543xFrXDJ783NRXWmxKq9EtJNGhyTi1KI8kAq7zTCT36QB2Q0TvLKnNWAW
         X3IR5WWXL0Jqtx6ARdUqN0FI6svZQrfpE4QHqohGkvYrDwgWJIqZf33iDVaLkZ+BBp8L
         G2EEWJAnUArNvYe8sWklDsy7ObeE/zNLSD+58+tJRs2yymqvL3hfUMEkvp8GOrgizJc4
         Q+Hb0R9Dk4fJFUU1Ksm+Odm9IV5KJfwFSs4x6A7uMQSHshmFgWIuCV9/I7PHIuALqcCx
         Q6C5qHdqoVmhmvH/32PhgS6NllylItr6N5LTMxH9ryPq3WHT9dB+EuHe0pMkzIa4nsQD
         v2uQ==
X-Gm-Message-State: APuU4Z9PNr4pCM3JInctTgQCBLMna3csFI/b3FyuDpRi/G4SGSYH0qB2
	RWwmpiDZVYiZpswgAw50Cgkh58vr3XsnKBH3ijzGxzX08ACWT37qDqeRIe/ZD40c
X-Gm-Gg: AZFdTZfU2gGUfsxJCtlxsEFBhsW8LvYzepCecNjJC0ZiaLB0XxQNWVWeUji7Fh5Xsu5
	NB0BvMZULueYypxaIVD4+zYPjpqyOpHU+8yzFx9CgbvyE73DwbAgJJ/ze4AeIVhB2B4cXxXq450
	34/5F5ClNFi9+uxKkIpmXj3404/Yioo8M6HI7RlBxztinwH3khJ+MxwSEryKK9IZLjdqbN25DKC
	FK5sj62v9TXHperFHqoucgkdaMuGKlJtfuBTZzZv3Gw5IFt0c/nTHWPXeCleLiIyh9VmKQ4/nNi
	bL/9724k3fG/PqkoxMAig8O7aoKgZg2Va14lKyCrLantZj7PDIWO7P1W1bEl0RUYxaWaLCMkO04
	rlvREoIm3W/I6uFr18WZBmxppzb7aLdbeOJrNncBcI51eHEBB7Frothv2fbiPy7nnMmJXcwBPII
	NUkxlLHguKaq+ZuEOGi7u9tdf9vrLi1pM26MexdMUGjmnqT7G8XPNIqPtWEA3gJxgPuXQVLCe79
	StNB/gMBMP1a9e0P/TCxMKsZWlXge8ERBAmgjrmhpr3MF5GmvWviC/hQCkDVUroGv4PPrGqk7/x
	wb3f8VGFq/lNUZuusVdW9sZ8fGC15A==
X-Received: by 2002:a05:6512:39c8:b0:5c3:3614:22bd with SMTP id 2adb3069b0e04-5c33614234cmr3518506e87.23.1795980443788;
        Sun, 29 Nov 2026 11:27:23 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:27:23 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: omap: abort probe if runtime resume fails
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033474.2.16434657830284928463.pattern-ext-052.2@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On AM335x, the ti-sysc parent can runtime suspend before a later RTC
probe. If its functional clock fails to become ready during resume,
the RTC's synchronous runtime PM acquisition can fail. Probe ignores
that result and immediately writes the KICK and interrupt registers
while the parent remains suspended.

Use pm_runtime_resume_and_get() and return its error before accessing
any RTC registers. The helper balances the usage count on failure,
so disable runtime PM and release the optional oscillator clock in
the early error path. Check clk_prepare_enable() so that this path
only releases a clock that was successfully enabled. A successful
probe retains its runtime PM reference for the existing cleanup.

Source review traced probe and
removal. The rtc-omap object built for ARM OMAP2+ with AM33xx and
CONFIG_PM=y and for x86_64 COMPILE_TEST with CONFIG_PM=n. Both
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: fc9bd9022e8d ("rtc: omap: add runtime pm support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-omap.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-omap.c b/drivers/rtc/rtc-omap.c
index 3c978edd6c2cb..acc9bb787b150 100644
--- a/drivers/rtc/rtc-omap.c
+++ b/drivers/rtc/rtc-omap.c
@@ -757,8 +757,11 @@ static int omap_rtc_probe(struct platform_device *pdev)
 	else
 		rtc->clk = devm_clk_get(&pdev->dev, "int-clk");
 
-	if (!IS_ERR(rtc->clk))
-		clk_prepare_enable(rtc->clk);
+	if (!IS_ERR(rtc->clk)) {
+		ret = clk_prepare_enable(rtc->clk);
+		if (ret)
+			return ret;
+	}
 
 	rtc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(rtc->base)) {
@@ -770,7 +773,13 @@ static int omap_rtc_probe(struct platform_device *pdev)
 
 	/* Enable the clock/module so that we can access the registers */
 	pm_runtime_enable(&pdev->dev);
-	pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
+	if (ret < 0) {
+		pm_runtime_disable(&pdev->dev);
+		if (!IS_ERR(rtc->clk))
+			clk_disable_unprepare(rtc->clk);
+		return ret;
+	}
 
 	rtc->type->unlock(rtc);
 
-- 
2.34.1
