Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305885;
	b=xrqRuVyzUfeKCJu7i6SNoxNK4H3RUX1zTO93gMOXBkcMu8w/geHwsGXFymMFqKbqSfHz
	 FE4/C58uPqps1CRfswdzy81voGLJ6LRqM+XcLQvX6UlQ+DFBwNgWD99dmc/AP/K/MJGfS
	 UTFa6KbWZNr52nbA4ztdxM1OBAH999Ppk6wKso9V78GgiUFIkqaoTgs1YalOEdG2HkgLP
	 cJGlsltMlNgCLK1zCy5k76n3tjrBoF0h9hBJNLkHutYewtPIcNSd8DJjPIo4YzidJ3diP
	 BRrVXb6nNH9WrY2h8+onI91ZJteAvawEMDrEPlEAVHmfRITeOtRseg4Ja2sSMSYY5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
	b=vM90eVJge30HMmXR7ATiPOCX6CbMM0mlEpwcCdeoEAWrZafehUibZydA8UQTZce5G/hw
	 XiAuiMQmQYb4s/VS/fLmLxLfeuVDcOa2DmzRNybdzsXIqjSvOVxO7eWwHIwf3KXXy1x6/
	 aL3HGrhpwK9rVimFPfCYI4ueKD+zVy5qLn1irh6aJvMN8lD/AjJqtLIY+elFmI6lzieK4
	 8JhyAy/C6riUAx46gxEpDLBC24KpnSzIYjY2fd10IPTDwPrSl1Stv8e6mEMWsRuraOMXX
	 MEW6ZqmogXtU+1Mcd1HU4IZSGjqe8jO3LY+OS2hyo7TMHcGwLOVGC9Son4bKSbc8IqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNxZEKuM;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42201606A31F
	for <linux-rtc@vger.kernel.org>; Sat, 26 Dec 2026 17:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNxZEKuM
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso8907500eec.1
        for <linux-rtc@vger.kernel.org>; Sat, 26 Dec 2026 09:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798305884; x=1798910684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
        b=mNxZEKuM3xIpstCl0jlHlSFcMxcRU+qCQ38XhZ3dVNo7xHXiV6cDtY700aubzicB+a
         BTUOuxRSOXKiXS2HR1TFlGj2nEAJsMg+ceGP97Re37xTizQB8DN05p8m6ky0FeE2CmuU
         u84JDodQdCVtg0WewbRoqr4Rch9PyN6D6NmxvPu0nFaWNFsoq8ZqKzqUx+Azf1JJu5pL
         e6LlZaRofHaz3uIm47T9IkAFoBHhMnDpF9iYoVrriRzu0mJx5NvwO0WqQ1QMwYV0O6L5
         k8LUqi7tpJXBVLQuSpxZ6NAIX4+Qh8rgjRMrcnKHiMKX8bcWb8fewNOclry+OnUlN8xr
         zOXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798305884; x=1798910684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2GdOXhGzZlKDaMwcQgeiKAkrhSbK1fRLIYA8xw9UiaU=;
        b=K6PMKtP+rMKw7Wis2KJRqINY0ifR9y4MqETLS8wRvpnvpjFLKKwwLfoJqRyydhlpZ9
         gaf5TPqXF2UAD9ZYMHLnzNyNfJqCxY17gYaEaFRT6vOgB99mmoUqJsDoGR5m1qCVRxcp
         ICfqYz7NDnzJbciZ6aFRZTuSkMvn/PSW/hRDqcH6CJQO9oEoaptcEO5f19M8H4tYkGpV
         n3ENftt05iflpESaksJ6UOY6UNGCAuzPOgNvXg9pFIQAUChU676/4MONJlzmZB2w5SVs
         ffD0kOm0IED+SLO36cqlSs/JLJat7meLFY7OkBjwCk8kxZWhvJw01VX6WDOjyEy0GoOr
         Yaew==
X-Forwarded-Encrypted: i=1; AL+hErHXTawI7CFtIGvcQBxaoWZJYkJirllqAoZs/3EdiEHWkIyW5dwMVsCBl644RVfhEHHGINr33+DYdCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLVOlHquxx59k4XZ1omcmO+Jf/eNKBirdAxfbceniZedxaPCZq
	QRFGVbZvp/XNa1BU0f0Oe27IIklWoJflh38G1lAJsROJTrFPOTHGe2YpuuhdvM5s
X-Gm-Gg: AZFdTZdx140zsVh73vB7aAILc5awY/McHR/OOLvCLQlPx/o0ixoDgci2qEdnkITplh8
	ANDA/BfrXJ20ghpN6yvoCTjNZBZJwQu4+e7RF2r5N/j21RGxmuHF7lKEo4s09ypwcYaPI0E1Eup
	VDEQ0jO2FFY+SBHwvCnQZZ8+FOd8JlNK+TROzxp+75zY5SzkepRUN0sBomWXQZI622+9+PaG3s+
	iY6yklsBp6gJZS/jpVzHd2gvfAi4zUm5YjtSJY6HdWzDujH4KS/rXeNiKXFdOzCDEs/sENDj40I
	u5sBshGY7EEvyvXa5VWEQ2vql1C6IM2cuAdH33yidxyOcJ+PhK6DLl5BwhyZ+8xqV84xJnUKfSN
	CLoIPljetGE+GpPnjDYxZNkMwDit2pnzFTjXCiHSefMCBRviDWF1FCnuwDQick3FIGd3rITBY/n
	vDsYof6MYbkHnA+3RwIdlfYPCx1x4JKr6qydlR/ABqB9RHCt19KkEYFtbPVVYyV08pvqeCfgMYM
	tD88KQhROgD+nhDRBgfdwTWRyEdGX3QMUxKph4HfusT1akpqL/tvIvYcLWBC1CXKOpErkga8BOR
	I0ALmuYGLhygsEgiez0mg0mfP+V6iVAxavr3cGSV8rtb1z7y4eDCfbw/ysFTZKFNfmzB27f1F9T
	+/v1BrQLFou/h58973C6J4tbsx61GNN4djXjy7tWESarCYTMmWA==
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38b1835871emr22274487eec.15.1798305884234;
        Sat, 26 Dec 2026 09:24:44 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm24572425eec.11.2026.12.26.09.24.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:24:43 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: sander.speetjens@gmail.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: raspberrypi: do not mark the file comment as kernel-doc
Date: Sat, 26 Dec 2026 22:54:22 +0530
Message-ID: <20261226172438.4817-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261104145844.32361-1-sinha.aryan03@gmail.com>
References: <20261104145844.32361-1-sinha.aryan03@gmail.com>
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

Hi Alexandre,

Gentle ping on this one. Sander, who wrote this driver, has already given the
Reviewed-by on 29th November, but I think the patch is not picked up yet.

It is still applying fine on next-20261221. Can you please take it if it
looks ok to you? Thanks and enjoy the weekend!

Thanks,
Aryan
