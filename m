Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048458;
	b=MneSeF1cIF2zJkUHT2H/FDGsg25wrHBDkMIrzzsJMOtU+lBRewdAZ2SRt+DK5WqwV/AV
	 WsCd8YliSWKKpOjDls2gkNTQrTIKQLCzvCIxgMmpkW7lZtP2ct68+0EYn1qz+qMCjeYKK
	 7ET5bikQhIUlLRAbu5a23+CKZIKebV+CG0vpBV1s80PAd8qzr274m/Q7FpKyoyaGfRsBk
	 Gk+pCuu4Q61byfyZCxmjbbXPeNdDPFjoPsEXDXdoOZ0TX5k5eKf7EqIL9n9+1NOQIyFXA
	 0Q/7ny1TpK2KfE9rAx2rxrXqeHhAuHzCql59AX59WWbHBOrUnTG6h7m43+oUGDpzpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048458;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=5/A/X9PWYc7VafYe+XDV5cASLY59pJYByE+fk5yZDz0=;
	b=Kodnw3GPf0DxYaGGPgIMgXWTvc5KM8trA6T7k40IMTuXmkRo5+qMnbXE+stUWUV6rsv5
	 U1DPBmkbaSglDZMFeq4u6eNtITcAwzc4mx7/H+NtA75gk+jXbhTNaLDluCRHvYE2HSVjE
	 gepHrcCyqoCW1idxkixrLHK0fa7NRqUyarB/HPhdGB0TYQx/JFEFXq9W3HOjxlQu5iqJf
	 ONPnXQhtJ+9puSM2q/YS9t5JzhO9fP9UaCEoqXoiqyRHHN1Kq1zydkpHHsshJkYuHmBuT
	 FQwQxhX2OQhIfyE5V1nhbK1ln66Qv/Z5tlvbiCjcMju2EAFcfb8K8lgtMHxlccmuSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iHWoUS58;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t293BU7n;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B02606A334;
	Mon, 30 Nov 2026 14:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B02606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iHWoUS58;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=t293BU7n
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796048456;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5/A/X9PWYc7VafYe+XDV5cASLY59pJYByE+fk5yZDz0=;
	b=iHWoUS58/Fu6nHjHJq/YR2WgO2jvnD0wBcr7a76N08lA2PzZ5D++pWOTdfMytqFwGthBRK
	paGgkXa1N8YqqlE1cDNze8KXrDHwfDeyCU0QkQ3cKRFKA4IOmkCtEqMixpb8kEXATP9eIc
	FfzpWfgmiUpKrZXo6Y98EO1zO0Iw/4rv4IlpOGsHHXT1JRVaLsEirLKm9ojMP8yob9CmHu
	Up6mY3pUbO1iqmM6xMADX2rNcyukbmlsyQste2ryOqqCj1QyV4kN+8X8IL2TAgjIdr55RT
	aNMY8h/RXk9L5XhT4o1PHtLrBf8aDjbRGMuEFAUfsnLXP/37SS8Qgymhk5GyoA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796048456;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5/A/X9PWYc7VafYe+XDV5cASLY59pJYByE+fk5yZDz0=;
	b=t293BU7nGgfrBNCaZ90kHxKKeIDuKb9fQBoWRLk+oWusQi8YNstY0RhYs4rZIrqpXR8BhI
	Bt23r0NR7oSPwwBA==
Date: Mon, 30 Nov 2026 15:20:47 +0100
Subject: [PATCH v3 1/4] time: Avoid 64-bit by 64-bit division in
 time64_to_tm()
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
Message-Id: <20261130-time-time64-to-tm-v3-1-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
In-Reply-To: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Cassio Neri <cassio.neri@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796048450; l=1154;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=PpwChb2AKS9aOuxpOhuxKIDBVSiL+hJWWN5Y9rd2b2k=;
 b=wI6fbXbO11B6a+RndxLvf6wEef20tO92O+7PHsxrCkGxCP3n8tdQja+Ugubf0JQ1bLu4Z3nxQ
 GNeKcvgPjEwB+a3iOzxKt1BTJlIYCJBPMbQHUHbb26XtUFNru9e/1TA
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

As the divisor is static and known to fit into 32 bits, a 64/32 division
is enough. The 64/64 is unnecessary and very expensive on architectures
without native 64/64 division instructions.

This brings the time64_to_tm_test_date_range() runtime from 45 seconds
down to 30 seconds in an emulated 32-bit ARM machine.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
---
 kernel/time/timeconv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/time/timeconv.c b/kernel/time/timeconv.c
index aed3af950fa0..d6ae53f67521 100644
--- a/kernel/time/timeconv.c
+++ b/kernel/time/timeconv.c
@@ -107,8 +107,8 @@ void time64_to_tm(time64_t totalsecs, int offset, struct tm *result)
 	udays	= ((u64) days) + 2305843009213814918ULL;
 
 	u64tmp		= 4 * udays + 3;
-	century		= div64_u64_rem(u64tmp, 146097, &u64tmp);
-	day_of_century	= (u32) (u64tmp / 4);
+	century		= div_u64_rem(u64tmp, 146097, &u32tmp);
+	day_of_century	= u32tmp / 4;
 
 	u32tmp		= 4 * day_of_century + 3;
 	u64tmp		= 2939745ULL * u32tmp;

-- 
2.56.1

