Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691163;
	b=Hi14ZcICk3JUSAgGRFZNxsDFAo5uhMTjWANzSKVeIJ77BYp+IL22Bzzoxbhz5xgMFwrf
	 /qtGJDC8wNOzOHpQSLoPxGGzaA8uKXQ5K6xGNqHygZw4LDRdr++cl3kRPFT0MgvNXXoNJ
	 tri6lZSr/oGTBIwzB+JXmvOu2eh9In0PhFeTj5PcsPyzSEj3iUSZzps3Z/C+dmN/2S9/r
	 QkX6hdsbgQg1p4R22Rb4hItHiBp2iDEFbdbTqcGEh39hwGxuYhBWdnZV4coLrcfTvA9K3
	 RkTA1yOMK2O8oB5LobJTFCEqVEpLN3ln5Zaozl2gciGajP8SXwgA3/djfjXWfSuU/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p2stuDCva1TjFxdLknOidMnqfa5zSQV1JWkyCCpOv9o=;
	b=DqPhvXWtNtkG4oizXpiIPMI1Ak8tAvF0P3grqdQkbDaVGSppPJd5pdae5ZPbFH0f8knw
	 bpaVfwGj05BzPS9VNwswAsfOCZlYivg7k+ounPY+p4nWtcfsHVo4TwRsTgz5/4qm+01To
	 whL6rMYNKr09Dk6W4Hdj+ik6G5ZCc72fsH9WNKxgE5eg9toU7DleFbDL/8reHYOaoEhCD
	 1qETVBfibbEsUWjje0NLv43wwrjij8kVHzDS+2lfEBljW0splbPmbAJl6ok70fGUzI2IW
	 0/kXsnP/dxq8FYD7S1xPHK+7IbI4t8pVQLCpDG5vpHd/TLVRye5S6k8foPVhPelxttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agEEaKG7;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7813B606A681
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7813B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agEEaKG7
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1494938a12.3
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691163; x=1798295963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2stuDCva1TjFxdLknOidMnqfa5zSQV1JWkyCCpOv9o=;
        b=agEEaKG7TYYm+Cw+WmklhuSB7/PHGlJT8lewjFMB0C74B5OJ4XFNMt1nPjUcNDHgxX
         G+rKMdEwSyzii9ucesDcLWwGNCpiF+rN6O7+fWFUVBiUiSqUH2ou3LWUDeRgOD3Jx4/g
         qVsmiB+32mGqvcTkukgpuKi17DP1R9Cyfs0UCSO8wgeCmcb1SW9TVt3F6HMUDye6H+1i
         dChP568JUn8/Q8cjBlptlsTYE7PxDSvYV55FC97qEhVogjgimXXZ8VOyJxabM7Eqd6kf
         Csn4nyGBeNGMERrXxcnR0sITPk7LDUTrzrP3rx+MG1aenBYpztJs/OruE77Guy3tPxdl
         bLJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691163; x=1798295963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2stuDCva1TjFxdLknOidMnqfa5zSQV1JWkyCCpOv9o=;
        b=le3bFK3uhGpwq4WDahMltc6jTqiOfmno60yzUL1LfXTZKv4rbJtc7585Ime6qz0Amh
         TlF2bbZl2P0CUX7BGDvpzhTQ/hAmeEayQByfXg6Mu4D73uS+Y5LiOjG+rhVrN2Qy2XMi
         qbikG5UuQaxd7yAVkCIEB1+QYwdYoZ4c9PlUy5tCk1clLDiIIFY1zUASrUlJyXN5hRrH
         TOCzwAQyjo8AUQ9hShFQDbX0IzIiSgqXigMMJ/O46hzn7Jzsyaq8xxsvJfnamcykZj0l
         f6FUx4q0w0uD+Fq306TKLMEvEMZuWD5oblQMTXtasmc5a2LKRDB1JAMZ5jIsRvckf4QW
         QrZw==
X-Gm-Message-State: AB4q+uFyRcpghiecJEsIbgl5Nl97Oebx9bImKOhzzlp4YZi21ChYLCEj
	aD8z5HEjiywX+55so1MKPgfRUzIFOx3nV2OUDAIdWU1FBZ0+n7TpWtvK
X-Gm-Gg: AZFdTZfG/H2nCKGXONTkVG57fbwBTBpooNyakTYe3PBcAWUwoTLXMK5vThNMOqlbrRV
	KJafsRm/JabWioJvtEVDF9d89Pfh7HdrMg1YIMSpfJZuRig/UQOPBh7dPXpr1VCyh6vLBN1w3uS
	l1TUtqjhm6W/LyzCs/VF8C2dXpSkGEUTY5kpyTIEFUFqdq/88kv1zJtfvM0c53+odBclVha6+ge
	Fq2hSSUj6YV7v8wFMNVhxxHNaa0lUyYEpztaEKNXTsJ+2SdUpKc5kyWIRfiCIiyTYF4KkG+NaB+
	Qi8f73puKNJzLMgHTn/Q6oJ+ol6whLt7QVICWigSgDLUfdxvnHh7+hm2G6y6IttBBcYW/G69zIE
	AhJjWYtM2bYCrCVtG27pRDQ0B0RDa9SCJk5RkvkV+/4eUqu9vjgsndyc7bhTXs6TI2LlsBvKiuR
	Q7fgY3tMpJwM3fYyTw9tIA9YnqBEHz3s0WkTd7EkeA4S7RmVI92pf+JhtHZzYxrs0UX+zS3bNri
	7ZYF7ZEklQP4KywtKofI/upUAYBghwxJVCE8WcgIFzJJFGRRIC2Y743OaD9eTtOzgx0++407kLA
	w/rQ6h1LlZLxhunvnP4ZQHW4rgC7OCPeTJ/3hHOwiMjvAIx6SPlc3rlXL96nzpU0YtL+l0kC+ec
	pVyCoWo23vNQ8iBtCwA7LblFirynd2dRndL+2ZYuvCCv7cu8ziZyXw8bLYAjNTatY8F15ZyV7b4
	rt+UueMw/+5ot6lFtK9nQ=
X-Received: by 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr1664622a91.22.1797691162699;
        Sat, 19 Dec 2026 06:39:22 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5118778a91.3.2026.12.19.06.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:22 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	clement.leger@linux.dev,
	linux@kumba.dev
Subject: [PATCH v2 2/4] rtc: mpc5121: Fix the MPC5200 day of year in century years
Date: Sat, 19 Dec 2026 23:39:07 +0900
Message-ID: <20261219143909.1935-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261219143909.1935-1-carsonwhite060@gmail.com>
References: <20261219143909.1935-1-carsonwhite060@gmail.com>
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

mpc5200_rtc_read_time() subtracts 1900 from the hardware year before
calling rtc_year_days(). The offset changes which centuries are leap
years. For example, March 1 has a zero-based day of year of 60 in 2000
and 59 in 2300, but this callback returns 59 and 60 respectively.

Use the full year for the leap year test. The MPC5121 read callback
uses rtc_time64_to_tm() and needs no change.

Fixes: 955dbea3c713 ("drivers/rtc/rtc-mpc5121.c: add support for RTC on MPC5200")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/rtc/rtc-mpc5121.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-mpc5121.c b/drivers/rtc/rtc-mpc5121.c
index e1cef77c1a0e..18bc45f564f9 100644
--- a/drivers/rtc/rtc-mpc5121.c
+++ b/drivers/rtc/rtc-mpc5121.c
@@ -163,7 +163,7 @@ static int mpc5200_rtc_read_time(struct device *dev, struct rtc_time *tm)
 	tm->tm_mon = in_8(&regs->month) - 1;
 	tm->tm_year = in_be16(&regs->year) - 1900;
 	tm->tm_wday = (tmp >> 5) % 7;
-	tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+	tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year + 1900);
 	tm->tm_isdst = 0;
 
 	return 0;
