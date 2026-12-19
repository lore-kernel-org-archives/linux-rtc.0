Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691157;
	b=Bf1WM9mrr2BLnmO2OGqwhnFp3PuT4pZUjkcCOQSfqKrj6voV0msMUZBQqlJGDDFJTqZn
	 Hd/UaDEagz9UhnfRjV6PDsr8+znWKvi+Bj0Vi7d7hwzerqzpSo7vNCmvq1ntBo7RyTCWd
	 W0SM2K/6hNEaG8sF1S5gR+ZGf5Xj9My/OlNyb4gRZb7yIhRT02/2qR7EKToyjI2Aec5An
	 rqkRZvmCXOMxnLRbtF1whP/8TjelOS8KYZLGNvCiZzLcVpyV/fA2jADtiSp35AHvtWdBr
	 +IBxHJ4waWvRivbMQc+kmvk8RRvbtR8BC3lcCNjdHnysnLbt+TLtQmoByfxad+QrZBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=p677VqhOeaRGbrO77TEz1zjhO2mNURDh1VgGE2CyIK8=;
	b=EKGCJv+Mbs693CZsesodY4cSUWOjXTbcIcrSdkSTHI632P1S3F0DMAc57OX7VACnv88d
	 NZd4KSCnPVwiRP0x+uWBUA5IHl+zJ7muR6e91dmEMVwVKdIf6Bap2P5SDIyGKCVOYhcjS
	 7ymymv7MC915rrI+IcqtQ91P566QYtB6bn53CyRm4W777asLHDLBAQ1FTS1jl2wQQkgCt
	 KEy3YmruLPqNw5c4PnJcON7JGPWDiNhvPxAUuzLiHiq8eBnc5CNNzQFrotz7kXErMUTtX
	 prZv6VYo1Q8o+f67Qa+7VKc8OL/uqmVJiPV6bYq2MsuBX1/7HrDFVdll05uyypMuhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKEgFC3L;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E2C606A6A4
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E2C606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKEgFC3L
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1359251a12.1
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691156; x=1798295956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p677VqhOeaRGbrO77TEz1zjhO2mNURDh1VgGE2CyIK8=;
        b=fKEgFC3LqXx1+M8dI+h3N1fnAua73w7hOObpumkQ8krUgCHJ3wnu9YpG3A2hE4THk9
         XarWl/8oNSFUKEzb3Nb1mVyaNLO5WSxrS6FuHk9/h6e0wf5frP+Jwhq/Cyu/BHSKNj3m
         xu6k3kqnPThAwItIneO5Pp2sCQHdXY91dd3tNHMiILlBwGTuGG/HxlG2xPsaUMTyNdLI
         gsAVosxxpKZeQykLjR3j/BZIztluyTZ5QneoPam2DIT9F6KUFaKal5/aWNgCqWLqhBIk
         8ZzG89BZsnf3pjOYm08BsxZ/2jPqkdtauXbJVW0g1VEQiAUFtzf3i4jVxN2fOVRecVPz
         hLig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691156; x=1798295956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p677VqhOeaRGbrO77TEz1zjhO2mNURDh1VgGE2CyIK8=;
        b=qZmrfhe8n/5gzNYtvpBRrBQemsRefow58G6EbJiN/l50V4S1ntBDXi7DehUTBkAoWo
         gHy7sGwO4d/smO0kdNN6fb32rhkaeYEkstvLEl87MeAqwSBcdHRQYdimN5h8rS4KOA6a
         4wEEami5aIqQlwXZv8Z7duYgHCNzP/2AyNlMpp/yCyaSQV7raGyagN2WCXelNVtjJH6U
         ZDN+ZruYuA9qAeT+5kPFx2gHt3+CBU5ysC/JtBWC7KQocra/R3QrYXTfDf9sBGIk85rg
         ygVUqPxj73OAIOyvVP/MmbhFKV8v+T48mz8sOnR4/UyQwrcySqIIw/R/mcmE2FweEYJZ
         lPLA==
X-Gm-Message-State: AB4q+uGfEk6IrAVI8hhGJBL59bIXockrcyYdN2rFYDNNB0UO+CIwXd2z
	XnoTQGcb4bSuv4BuqlpUHa+SwLjwNjy6A/5TUQb52gDVXuwxKoylSrF/
X-Gm-Gg: AZFdTZdyGmcaw7KHC2E1g+y4YF+7jbAa/46BloaB0CIPeSBytSvRnSqx1t+rwVq9GdD
	bu7iknG/pTxW9bfZgyccNjEuIgIz69/a70lY0kBUnDQ9F83StiIQC27LStciszlvFigmDdqXQ0L
	cqukheNtcRmV9WWtQBAAZZbxI4ZFm9BQtGCY3TA1r5n5+I11LRQ024wAHRDOk3gckhWfc7hu3gB
	JZE8Uerel/aDsJ3Nf7irkPYsYiwIVL180CyWvREFNXxC35FqcfBKAuPooAxfvZx8WWHCLGvFfuf
	zAiBIbOGP8XxEdi3OrUvOsuVs4iFCYJvUMOnwEpRPpmL9ESULRUMpdkRXrOLv0VBcrpV9CrXS1O
	4jrcMbwRTQSY6v3SsLlECJ6MrL1+L0yD5u3iUlncI0O7SS6awnL/9WsNyy+zB7eU/c/UHJD7MYN
	MgjFXcZKCKNj5pjwHAiA0IlxcaiiGdKepztfNigO8l0hEyUsTbvZPXEdduNwe51zn6vd/tRHb8B
	win3FPQQMVniMv8RbGMAOoFX3briCxNplkVWGNSAELbeX82uBpt0Ngp863nFuvhnpzLqEVH9yqm
	MWKsJ/wDCc77q6nbD8U5Vv0I1ui9S7Mr473y0A0tot4KSKO1pi8BdN7+fq8/4gzVEc9alXkHyQg
	NYDFzB4Nbd0l2FatGO9NpAgJGTMKipyQxE2bY+mlWbo7rslvU5gICb/K9UqU0to8mPBCmZH7M2H
	Y=
X-Received: by 2002:a17:90b:254c:b0:3b9:53ac:c603 with SMTP id 98e67ed59e1d1-3b9b41b59f3mr1272546a91.45.1797691156162;
        Sat, 19 Dec 2026 06:39:16 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5118778a91.3.2026.12.19.06.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:15 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	clement.leger@linux.dev,
	linux@kumba.dev
Subject: [PATCH v2 0/4] rtc: Fix day-of-year calculations in four drivers
Date: Sat, 19 Dec 2026 23:39:05 +0900
Message-ID: <20261219143909.1935-1-carsonwhite060@gmail.com>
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

DS1685, MPC5200, OP-TEE and MOXA ART use years since 1900 in a leap
year test that needs a calendar year. Each returns 59 instead of 60
for the zero-based day of year on March 1, 2000. The changes affect
the tm_yday fields in the read callbacks, not the clock or alarm
settings.

Changes in v2:
- Split v1 by driver so the fixes can be reviewed and backported
  independently. Keep the OP-TEE time and alarm reads together.
- Use the calendar year returned by OP-TEE directly.
- Regenerate the patches with Git to avoid line wrapping in v1.

v1: https://lore.kernel.org/linux-rtc/CAMrKeeEj7dfkBP1gVB8UgFrXA7aDK0TvWLeMpdjdx_+EZWEoVw@mail.gmail.com/

Testing: Built the four driver objects with GCC 14, W=1 and -Werror
on ARM (DS1685, OP-TEE, MOXA ART) and PowerPC (MPC5200). Compared
the extracted C callbacks and RTC helpers against Python datetime
with simulated register and OP-TEE inputs for every date in 2000-2099.
Each path had 306 mismatches before the fix and none after. Also
checked MPC5200 for 1970-4052. No hardware testing.

Found by code review. Coevon helped trace the callbacks. Codex
assisted with the fixes, regression checks and patch descriptions.

Carson White (4):
  rtc: ds1685: Fix the day of year after February 2000
  rtc: mpc5121: Fix the MPC5200 day of year in century years
  rtc: optee: Use the calendar year for time and alarm day of year
  rtc: moxart: Include the leap day in the day of year for 2000

 drivers/rtc/rtc-ds1685.c  |  2 +-
 drivers/rtc/rtc-moxart.c  | 10 +---------
 drivers/rtc/rtc-mpc5121.c |  2 +-
 drivers/rtc/rtc-optee.c   |  4 ++--
 4 files changed, 5 insertions(+), 13 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
