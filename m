Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163524;
	b=s+wx6iP8ZvsmgNfFVtNDnFNAaWe734aN0TSUBg321q3JlXhTRlCzydiPczt/w7kr5CSz
	 fKUN5dfgge2hO0MuWsYfy/V2U+B3alojb1AAVkFOJdape2pSMjV8vhA8lRQoVVb4kOJxo
	 WkpBP4xVOIadw3prRkUovWBJWPfK5Yb+RdAO6Y1PT4C97qRnweyUj4DVFk3r37DAqLKHA
	 UtpoGflAOujHnoeDcNxR1eGNTvFGVBNtF/kCmYvknxIxehbfrhLQp1CtLU2ENyqJK0bd0
	 76rSwtwb6xdoDJGEyWBMZj4eChBtnzAK8KvtOYVyUQARxoQwofu4DFFdu8u9mcZAj4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163524;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8P+f0RIrGrl+PGgYW8sXYHa5dF9mCXkKBvvcjR/ZzDw=;
	b=HV27xC3gbrjYYIJ6prQ9rzQeOGd6LNRr5avhncL4r06GdEMrnwP3Oc8V0j+fS9wkvPuR
	 nuvTRKbPz1v2tyVmINpeBXcDPETL4b5WouhmP+mJfptjml2WcGkUpd7jaxyJT2LHECOl7
	 HftM0lpBMMxZo0uzHsPYJGwIUdmfNPrq/r1Y7CL8LmWQyCFfF5rJ1xIBvIggaSOvGRkDv
	 fg7LIks6d+57kvmuY5UsGBKZ7IAzEAMZzq+MIVEZHgh+XVjnaZ1uuU2aBDmH9B+3s5Isk
	 zYBR4YveZ+xYAIrRnYWvsG8q9ThJtM7k3nTlND6GOclVimIWPhBdlOCX2/Fr3s8F9jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkjIgPGu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3394D606A32C;
	Tue,  1 Dec 2026 22:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkjIgPGu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796163524;
	b=tqWub4gLyYobj1NM9SxkRq2bF2oXypUTO84c16xKKBomp9EgFjw8Gi6nJJZ1gtSz3zQk
	 0M8KHPFRmiIivzNuFjdgSk/Y81JDoOaLnuQJ0Y8qzWM6j/+rbGMe0xGtuuPQgRZK+nFZW
	 zvDVa1aDtYXLKrFaNouEhwlvZ18gdsB0j5TO/PIIZ72kZMpoX3FRPdVNgXFsV3GF2I+nG
	 PRdAmcd5M8NvYYLVhbBNW12MQ1PfZX1frSkdWWcf+MNk2yES+W+Psgk5RjXS8f4oKDkEP
	 i6Ix59lvPsUcDMWccc441UO7RsiICbHp1TwAlYUKjItUe96ZP8aYg/NSZrjmzTViVAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163524;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8P+f0RIrGrl+PGgYW8sXYHa5dF9mCXkKBvvcjR/ZzDw=;
	b=hV4iAy9rnT/xU0f42YKAbQfPCXvnyKdb0iAgv8Ic6POJ8/w3cQRFcOt5A68hLN/ktTLe
	 IBk1NZBar1rvmpQA46lRwsdg/CSsqNEYVTA/9BbB24M5AvxszAh97sR4/hTFdg++Ab8ar
	 lt7MO3RqgK+DNLOsYHBlsbsiRj9U2CpOoGdDvViM7OxS+kpvdKDcEnMw4sLe/NIYpLwrp
	 4/kLLf7+5EoHSR4Ur4hJVmvSvDWUaGBjqT4CfTzkrk9tCRHrfrEI2BpN1QDoPbuvG4nk2
	 MF3P+v8yp8CidxoU496++MyEAuhtDm+PZvTMIsFlgUeiJ/2rqtSRzViF/Kb5S6KVAdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 725821F0089C;
	Tue,  1 Dec 2026 22:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163524;
	bh=8P+f0RIrGrl+PGgYW8sXYHa5dF9mCXkKBvvcjR/ZzDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FkjIgPGumRcVY34LEVX2g6hfn6rlkZb6LD9ER27GaYoSky0iqAQxFltBGYvBltwP1
	 H+ZC9WWU+l1YPOllEtj6hGQeEipaaQ086lKdQAvB+7CBvee8yP5U1fgyTgdbAqA/XP
	 tTmW0X/sdPEIpJAPUkGH9EKBVA89nBm6RNuR12CSSmqr3oTw4i/LtmWe795WyAIiVN
	 HGA2bYIklgUK82xhSEx6FN8CdLVFNpHbvxAWc7eK3XoIm7HSIVgHpLNEUjMSENFKga
	 FD7VoVhJ/CvMiPFU5p+trjh0aLxn3to0CIdNpX048d+iVtx0Vjn+Kl/I2i1w0s73D9
	 ZdIMV2YIqerhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 038B14F112;
	Tue,  1 Dec 2026 22:18:43 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Tue, 01 Dec 2026 22:18:41 +0000
Subject: [PATCH 2/2] rtc: interface: round timer alarms down to the minute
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
Message-Id: <20261201-b4-rtc-timer-round-down-v1-2-4ac60b362a54@iav.lv>
References: <20261201-b4-rtc-timer-round-down-v1-0-4ac60b362a54@iav.lv>
In-Reply-To: <20261201-b4-rtc-timer-round-down-v1-0-4ac60b362a54@iav.lv>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2525; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=0kCy4ybPM4Y5SU8RKsyGzZqsMpsyX9Bnf6YGGfpVUSs=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNn87gd9Zf1ME3tKvgg/TvW96aB4NZ7nya/2MzVxtrwnZ
 tr1yDR0lLIwiHExyIopskw4pHErY8nVv/4e5g9g5rAygQxh4OIUgIm80Wb47ycssLl/m8msT40S
 Vk+SaszYbJ1MHjUJ/c6Kk7Q0yPf9zfBP+8amKwsMP1kWcuduupC4saZtxdbzvedf8cpv77Y2u6r
 PBwA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

An RTC with RTC_FEATURE_ALARM_RES_MINUTE has no seconds in its alarm.
rtc_set_alarm() rounds the alarm down to the minute, but
rtc_timer_start() keeps the seconds, so an expiry later in the current
minute passes for a future one.

alarmtimer runs into this after the minute alarm wakes the system
early. Suspending again for the rest of the interval, as autosleep
does, programs the same minute. On an ODROID-HC4 with a PCF8563, a
timer due at 19:23:10 woke the board at 19:23:00, a suspend at 19:23:01
wrote minute 23 again, the alarm registers kept their value, and the
board slept until Wake-on-LAN woke it at 19:24:55, 105 seconds late.

Round the expiry down in rtc_timer_start() as rtc_set_alarm() does. An
expiry in the current minute is then in the past, rtc_timer_start()
returns -ETIME, and alarmtimer_suspend() rejects the suspend, as it
already does for a timer less than 2 seconds away. On the same board the
same sequence now ends with the second suspend rejected and the timer
firing on time.

Fixes: d87f741dddab ("rtc: handle alarms with a minute resolution")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/rtc/interface.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
index bc281037c67c..cfcc32cf7885 100644
--- a/drivers/rtc/interface.c
+++ b/drivers/rtc/interface.c
@@ -1076,7 +1076,8 @@ void rtc_timer_init(struct rtc_timer *timer, void (*f)(struct rtc_device *r),
  * @ period: period that the timer will recur
  *
  * Kernel interface to set an rtc_timer. Returns -ETIME and leaves the
- * timer stopped if @expires has already passed.
+ * timer stopped if @expires, rounded down to the minute on an RTC with
+ * minute alarm resolution, has already passed.
  */
 int rtc_timer_start(struct rtc_device *rtc, struct rtc_timer *timer,
 		    ktime_t expires, ktime_t period)
@@ -1087,6 +1088,17 @@ int rtc_timer_start(struct rtc_device *rtc, struct rtc_timer *timer,
 	if (timer->enabled)
 		rtc_timer_remove(rtc, timer);
 
+	/* Round down, as rtc_set_alarm() does, so the alarm never fires late */
+	if (test_bit(RTC_FEATURE_ALARM_RES_MINUTE, rtc->features)) {
+		struct timespec64 ts = ktime_to_timespec64(expires);
+		s32 rem;
+
+		div_s64_rem(ts.tv_sec, 60, &rem);
+		if (rem < 0)
+			rem += 60;
+		expires = ktime_set(ts.tv_sec - rem, 0);
+	}
+
 	timer->node.expires = expires;
 	timer->period = period;
 

-- 
2.43.0


