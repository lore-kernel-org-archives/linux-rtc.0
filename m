Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048459;
	b=sYhHgsWbgqr2clOllQZtP0A8EzVfsDnja+tzqG93HwpPIDae3Y+R7kYlc9ImSECiWwMh
	 +VceGMUpRsYvvL4mZjRIOHAx1J6pZOdyM6ktPkiYaWdNOJ2d9pograIL6mmgffc/PE4iX
	 5WXQxH3GeBh/JEUcvCw//HWbqnvWmEcqHGAcjL1LMC8MGhb3YOP8S/vtVylpsimohL2vR
	 0a9fuWqlJb+M3bfGkQyBCVpiIoHm1pqMfZOJbOvoGns87qEM0VNTUz98b+wXnWX8UNTby
	 W/J3kQZemEOnYn+gvnrBOtOR1nzjpIuEAvhsP6ZCes4aTbwCX6ZoOQT0oqQfQ5crJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048459;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=smQkXhi4k1RXZRv5ZO7Xa5DJ7EzKp78/a0yYgmrrt2U=;
	b=QzqOrsCCeiCmeVthARe+n2D1t0IYiBmU3v8k4D2AufRPRBcgzNh7wwwlgA+i2WojxkyW
	 aWRPRrT4xJKE8Bn6V1BkcqBEd8zitwHYTQ+eHHN4y3VBfyNX11at/BF7WbX8zVH0BaP+L
	 5Haojtl9+MbD8d1xQw763vg2+aayKMN/QeeZWZlI6J9Lt/8FsHtL7MEHz7QJENYxOV7iu
	 yp4QSYuzIk1X48V+XbL3c2UjexmejKAhDc8iW0ffwz+LfiQD2L6uEYJi+U2PyTkgs640D
	 DhCq56AqBT9ZRXxBEFvvV1ibcQNAxtmGEw7zqFVw0F6BOsWZmIrRJEclqystpjvktXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MvjjOfky;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rBjM6C9Q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA186606A680;
	Mon, 30 Nov 2026 14:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA186606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MvjjOfky;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=rBjM6C9Q
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796048457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=smQkXhi4k1RXZRv5ZO7Xa5DJ7EzKp78/a0yYgmrrt2U=;
	b=MvjjOfky0Xiy0XBNMBdsZRkzEznrlJ3D7KBJu82B17GR7NjFSon1KEUELCNnTptFQeA6F2
	GIHgWbdcYwSsGGrNe6/ipQrgO8WkpfZS6uS/U45ITJVg8ruU8Hyx2zHGzTWME6LkUHe9um
	ubmV4Gf4+RiqyjhR3TISCzKpkRsUpV3TOE/5ox0r8Ps6tVXMGkvKUEnBvl61kutfrWsPxX
	ZZTsbUIFT9n8FwRewQvx71ZgsvfT2M6M6/RrUZP4elQDNetpXxUPXhdWpl8xFSONHA99ka
	KFrXUb+Fy8cQou1lz9etSc7IJUaWdvIP7QAnfgc5/ZKPHuI8vHwS83+3oPeupg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796048457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=smQkXhi4k1RXZRv5ZO7Xa5DJ7EzKp78/a0yYgmrrt2U=;
	b=rBjM6C9QZSZpE0fmWq/Tt5FVGddJ3sAjMZBrU6oVc/yejND5c1EXpJgDPDOOVwW1UTfLaZ
	sw/OwwMZflwWEmAg==
Date: Mon, 30 Nov 2026 15:20:48 +0100
Subject: [PATCH v3 2/4] time: test: Avoid unnecessary divisions in
 time64_to_tm() test
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-time-time64-to-tm-v3-2-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
In-Reply-To: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Cassio Neri <cassio.neri@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796048450; l=1327;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=+6DPqzLOxEIkqi5l+5DcGvOiUReaigYsUtbMbsa3fj0=;
 b=Hf/9Bq75CrYokTQ3QQ0ZyF+T86uWx7lCJVwcg7uDsdI2mJEJAnRb+5vh+dDXUuQ2/GNk8+iMc
 tQc/R3E8RQIAqLyeDCq7S9jo7TpVewV2jIfiPHbT/963Sm8IUIP84JM
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The time64_to_tm_test_date_range() test case is slow.
One big part of this slowness is the division done in the test loop to
calculate the current day from the current seconds. As each test loop
advances the time by one day, that division can be avoided.

Remove the division and instead increment the 'days' variable directly.

This brings the test's runtime from 30 seconds down to 15 seconds in an
emulated 32-bit ARM machine.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
---
 kernel/time/time_test.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/time/time_test.c b/kernel/time/time_test.c
index 8b718767b3ba..41e504aa2883 100644
--- a/kernel/time/time_test.c
+++ b/kernel/time/time_test.c
@@ -69,12 +69,12 @@ static void time64_to_tm_test_date_range(struct kunit *test)
 	time64_t secs;
 	s64 days;
 
-	for (secs = -total_secs; secs <= total_secs; secs += 86400) {
+	for (secs = -total_secs, days = div_s64(secs, 86400);
+	     secs <= total_secs;
+	     secs += 86400, days++) {
 
 		time64_to_tm(secs, 0, &result);
 
-		days = div_s64(secs, 86400);
-
 		#define FAIL_MSG "%05ld/%02d/%02d (%2d) : %lld", \
 			year, month, mdday, yday, days
 

-- 
2.56.1

