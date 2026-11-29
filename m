Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795941417;
	b=C0xq2i2CDRwAJYVOVY5Pro0JIrgPka81AwdVNnQwO7lHZjrFLoMCTC9oZ+iZu4YkB0JB
	 iJmgNCfxrdfWlwOuab108u4hTdTMoASvDatcSIJnA3SRaERSfLdcvadNpSjswcG27H+M+
	 5V0EhsQbXs9IR5HaXmQ/8BbxqRtDMPbHa/zLKqg2cJP5FJXljvdBTXwWhfm8QVgtaObOT
	 xfGGzJqTi4cgyQgp9uBL1gyF7tzVuJGPRLuIJuWHZaRzXd4DQpUt+cIBxa10kaz3Ht5NP
	 EAsgTjkcavXY08QlQ/Rhl5zE6F0YfZMztl1e1DpudknM1stL0seVQ/tQekcpVc4n4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795941417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
	b=yZe4y/7WcmoUZ0IirXBT94+pWzjjqCqgBgrMQzhZEISKRcD0/fPBseeQ59Uxg45nNdCd
	 aXp7EJ8cv2fz/gv0CNqxp8wBTXzfhptWJtFHUnWjtEEcSSM4bPoaRZkgpM9HT5DmjlRKy
	 IQlbEazbNABIfo0SNBgRFtFD0FaAjevGUrMQ3K9bNRRyJlaxefMQWV6742Gphshp2fu3D
	 HVPPd31YhSH8+SkjEOSpXI5NngLrwknXXp5me3Zx2tqrYR/zqGa58lWA79Re8IFwuDyIr
	 5rUeCWHUicmvSyM0JJWng1nKAYB3wYG01ZkddR4YiR8gWUO3BRnExblwWpmPhSduT+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRldcU45;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED9E8606A31C
	for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 08:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED9E8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRldcU45
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so120077355e9.1
        for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 00:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795941415; x=1796546215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=yRldcU456UIPPlt2OYMPPqDLhjGXgYAprAvevgQbhjVa1GaZz63xt93FwxY7+6qlPA
         hjeeq6XjWeIz9mEf6ZhFbcn6LaZ8bTb3P6akrOuNncBrU7GnUUvlpHpPV20YuxnkNMXA
         N0tGUI4HgRKQrzQPOw/3g4xuyCz5qx2lmTByCJQfy6m8vcpp5Fg3p7n0Hr3FlnNM7Y68
         ffsw/I0/zwnWuXkXWyJb80JdEiznEDeoXyOcjznkPICe+ShxhX7xLo9z0hlO7+RFvG+x
         CYQzTajeAevjRS0Xjp+4JwW6TaC8U2iGX9tq/8FfrsA3qiqRBqiA1S/ndHxtRH3tMZsU
         Gomw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795941415; x=1796546215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0eYTvqt/ngBJnEGsbVhF1X+6jmFGEAC0JJEdHaQZDU=;
        b=uGMvom3FrCeaCRVjo19fSQEOezvTTgJyTloPN+faaeVa74mKApxYbmk3rUmLlMWftp
         /dkNFufpy5G9yuzYG0E3xlK2kNLWxjsfbCoIMcXlEYfEuzIX8TNaEtVD8mJUm4IJE6lR
         lt3Jq77vUeSlx01HkjcdjQgNw8tJ8B7RKDHwduatkBLkBoZnGFrQ7dWDTh37f50WzqmK
         6nejvfn4HG8Fq92ngXrkN021ZI69AnfvfB8IMOSdxMKkvsh/eVPyHBBxlL525AsyLxsg
         v8eQGsKeszkZT0fvbczrvTeh97fYDIxPoLHDH7rzfkyENd7HJoCikBMv4+vQ7Oc5Yyf1
         cUfw==
X-Forwarded-Encrypted: i=1; AL+hErHeNx9DKjfr6q1OsHR1HfQmHgrPPjOO0Cs6OXckX4x9m3J+dXLv8a1D0/NYovkLbI0P0KV1TU/ZxbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iZkR+QW8NZ0Xfah9RXE/bHaHpIFEyVWkpCIuqePyPpY+eeEiS
	EA0L5yo4eNfqoBjsBwEQXERxbchJYzhBcXa4Zt5hFBTIKbUkizKiw2kI
X-Gm-Gg: AZFdTZfMFhqqpwTlONXp/BsmGdRRozBx5PKtw7PCAcQ5W7mo2QHfCe0JNP0QFWl2GIE
	y7wc4kX0ZALODHfIRfLfPtGtZ/VuytDwvl31JTDn0i1LrsPFKPdybaJGvL39J0LNtTTF8EnjTsN
	UPulTYyznSseFH37hnsxckEXgY3iDPDk/4BI+O7OtVeWLt4/o/Xtfuvj6Gj/uvwQLTEsiLfwlhh
	M95E+99ShaDjT1wTAXjCIBLNG146ZBd107vnkS7DT1R8j9eQQRNALws/FauVGisibYhmWvDKvjf
	h9ZcfuulVaxTb2XR78fx4hdfIhcJ4m0y2O5scZLch5bBBVdF8odxXk1owmCZvZwAQ6BFByx+5hW
	rf77damDXP9rOufvw40RBG9N/+afWX2GCwh0vKhsACpu0yrSCIbwW/rsF3sHGq4k9l5aYfwht6t
	0xXBs3XS90sFOXoT2ID2ioIc/yCp4dqRqXjJccTBGKZhdn4SiAxxFdMKtC9uBysOucHF0G2mtF4
	F2o8WkjLYl7vv/DtSxYztYNj9qb6y/tu4U93GBwzhAGJYBTUAK6V20Zs/W53OrLJikeexiBI13r
	A/MsEdKRsDlpN0oNm00WitgHim7ckWJ1EhXq0lwBwipDAFoyx0DJJwMg2Y1YxFO5+ICa/EAXziC
	e
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr600487305e9.11.1795941415111;
        Sun, 29 Nov 2026 00:36:55 -0800 (PST)
Received: from zeus.localdomain (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm690151435e9.0.2026.11.29.00.36.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:36:54 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
To: sinha.aryan03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	bcm-kernel-feedback-list@broadcom.com,
	florian.fainelli@broadcom.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org,
	Sander Speetjens <sander.speetjens@gmail.com>
Subject: [PATCH] rtc: raspberrypi: do not mark the file comment as kernel-doc
Date: Sun, 29 Nov 2026 09:34:53 +0100
Message-ID: <20261129083451.351446-4-sander.speetjens@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi

Reviewed-by: Sander Speetjens <sander.speetjens@gmail.com>
--
Sander Speetjens
