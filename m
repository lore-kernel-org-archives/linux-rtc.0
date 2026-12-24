Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099513;
	b=l0cWpXiqqiJs2AOjGQRQj0kmWbmGo3tuwLVEAL+4yUcSg5zSG237HxoeOdLF3OphHZVZ
	 8gQKTTNNRPIHi8o9OXj48LPwyHSveTuwVEtAbe+3qQk2LQ2YUFmUo3h7gbbtzYqW8JBss
	 YaRVyrpvHSRDsmJsoqKJdJv1wSZhmruxDe31NSjSPvujO+M+g64xR5auMab3iY4uQVbcV
	 e1QCWSEbDADBEP09+Ezh62sINcf2Q5RJ7/lmMGuhUOPGrDuGqgsPwbUNbIh3Vy4onslkx
	 4ChD1UUviZsimrG9/Ww7vgmrpCYKR0YBA0pa8EXHySUkMiJX1bS+4BmHoz+PvuLtJVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
	b=EoRPym1k2j4qAsAwzWoS0VjA1ftbhSI26w54M2+qKk1Ta5swK9R6ponp1V8eB8vVdV6P
	 MkViL0bQVE8k8M4pK/GCDOJwk1RtuNl0C6NrnnVjokOX0WeoIR+rCu4kF3Ewygi6+5vgs
	 w5h6flkB/TJokCbq5Xki4YdxXhS+uZQo5ehZMgWRaj3N2IZZ3aV07+6G3S/Jwvd3HBSX5
	 D1FMZoAQVgJ2sJq/MX249wExQ0XpSQ4/PJc28B1r+LReunSIdo7oVKLjvodfcjbsEOnQj
	 mrqyfoi1gUre8vSpO43qKZwj/FGYnqXNpw/9cYL8vJ3CJYSt/Yo5Dmo6yheRpYeqZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ5on3T3;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F6B606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53F6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ5on3T3
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1391736a12.3
        for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 00:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099513; x=1798704313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
        b=sZ5on3T3CE97KOrhrPfELObdtvdYk+JeFrEjTa5np5P803wVTAFb7CxoqCqBwq5j0Q
         VrRcHTq3JfMPRpHqsJk3me6W38EkCfonzjnX+kEKXgTxjNFaqrJjsfykILUaF18uSWFV
         FUKnWtdecfGQOVhhRBEHXYhgM286HDVV9aukUKj5n99TcHMfrrGk134GLsCUC6P1/gqi
         qFCxqfhZKl3IiRdUYkHIpDc17ZxcQQzN9+FhPBPBHpoR/tY+7uRblMj7Fmvqgkw7Pel7
         T/FeLObTz5PzVN1+3ENN0VgYtXTROjiEhGoNRR5YJMlxS9BSfSpprRZUWUquUvxussrC
         TD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099513; x=1798704313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
        b=bd738Pkh/cVka9pi1vPSfHFXFbC+cM1TBS+DOcyJw7PD+cAiN4+Nj4wBc2O6J75sBJ
         0Wqc6x6levVEdEkVJi4+WXQEXDHye/2jsqmwMwb5ePK93JjC79EVaCe0xgoJjenbZl0j
         R0lbkq2ekRzHDP3NMaGcpaZuNHJJ+4XpvW2CqC4iF+Wc8ca7SFw1nCeVlcFfiZDheQWJ
         lL3T2AnVmt/k2S52lmaoJjlvmoOZlatc+QMq/TDPrPHZOqktByudMxe9SUJYO+OudtYv
         G33KMF43NWCtdJw/L2011ZN2T4nCNIkPo8dqxeZgA3D/kRkwyyh8/0DAecT/p3yVBkoT
         xTXA==
X-Forwarded-Encrypted: i=1; AL+hErEeHZ792P4ScUWypMKizmPgAd22Ep4LRTnRyGBFS9aaxOQKVuTvKXos89OjoWluzvJmov95PTa4dbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1FMM0DV1vhaZm96a1bh32hVTtoFY4xjvTvnJQLGlWohxq6/aM
	E78eMUoNS7JKRxNNlaNpV/fAptZyUv0lOHxi/ooCndKj+NLJWeQlFfHA
X-Gm-Gg: AZFdTZcoEGijdZ/8X0Qp66AAMw5KChWARkIDYaB0k8d7eZUvVZczTShL5BqHUhD8vuc
	HQfR+hfk7fyRThtwBiBw1uDYwJ/r1wmI9l5BlMXLFT23mwJbwc4VYSIpPK3t6tsRE9btifGUS27
	s5Tg5YA8rILG5dBf/+nxWHEeG2PdfTdTzRtsv3J0WNPSbS73sRwQaryDBQ/3hDu8hdUA9VtRZ9t
	WiLji2rqOeSBbfe3NDkwb0uEQRJOFh8pL3YPtK4AdlWCUssREjyu9vNm8v8ZvVrll5CLFtZdG6G
	GTbGLNQ7Igxrb6v59n8LUVBLw4ALtTRiG2hyHBbzV9PJZDnSmU9eNRrF4nGRDvL3WtEs8Fprmw+
	MGfemWK8FlyJdnIddjujH1Vc2e0A0k2G+9J60ogD+MLqW2Q+BcW1buLr/0OXLa/zw9YbPjuW7Em
	kxBWJCZy2QahJ/9P8oe9K2Np9Yifr0A/8MUogmWj93P9XzBPEs85xRPDy/DP+5etOVthamNiv8O
	NMfzxhWve5mecxQWabkPixkzcVKONhIkr2uLvLHs2FNmzRjjLU30AcCsd1kgdcpdXcyzUWrvCbO
	OMFVolRx3l4HK56b4x18lJ8JeZz3/ziRQzKCDEbpqhMEi+JevA==
X-Received: by 2002:a17:90a:e16:b0:3b9:b6cc:380f with SMTP id 98e67ed59e1d1-3bbbb7d3e3dmr4898038a91.41.1798099512603;
        Thu, 24 Dec 2026 00:05:12 -0800 (PST)
Received: from xa-004773.. ([187.54.48.131])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm13565361a12.30.2026.12.24.00.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:05:12 -0800 (PST)
From: Xingbang Liu <liu.airalert@gmail.com>
To: cw00.choi@samsung.com,
	krzk@kernel.org,
	alexandre.belloni@bootlin.com
Cc: linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Xingbang Liu <liu.airalert@gmail.com>
Subject: [PATCH] rtc: max77686: Remove redundant zero error check
Date: Thu, 24 Dec 2026 16:05:04 +0800
Message-Id: <20261224080504.3533283-1-liu.airalert@gmail.com>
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

When IS_ERR(info->rtc_dev) is true, PTR_ERR(info->rtc_dev)
returns a negative error code. Therefore, the subsequent
check for ret == 0 is unreachable.

Remove the redundant check.

Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
---
 drivers/rtc/rtc-max77686.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/rtc/rtc-max77686.c b/drivers/rtc/rtc-max77686.c
index fc7756c80240..178f74100277 100644
--- a/drivers/rtc/rtc-max77686.c
+++ b/drivers/rtc/rtc-max77686.c
@@ -782,8 +782,6 @@ static int max77686_rtc_probe(struct platform_device *pdev)
 	if (IS_ERR(info->rtc_dev)) {
 		ret = PTR_ERR(info->rtc_dev);
 		dev_err(&pdev->dev, "Failed to register RTC device: %d\n", ret);
-		if (ret == 0)
-			ret = -EINVAL;
 		goto err_rtc;
 	}
 
-- 
2.34.1

