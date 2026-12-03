Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323574;
	b=CWuXZqaqllXqSykvKl6qJB0QSoYCOCmJ26nVdo5oQK9XOwDKnjRKxvQcwXj33wZ/Jmot
	 SevrG7D91UW9elcCUZpPG6pSL0XIjbFfhbeaB7AEjGtuvEoUslWrshPf46JCFbDmlywOV
	 +8KAUy410nQdeDNL4K+5ZHrdc/2lYdmeRLwVwp8QtmlQkt7qjhpUeN0arucGbAiI03nKm
	 kU5wW2bJsDS72fXbdmlgMPxnNY8GrY6jDJ2/d9Ble+qUBza/76rKtXCsoldN4YFGPgS0O
	 0hY8JYmwClW6zRDi58wz34w6KByK0BaK694BwzbHV7Vx6SIBYrq3Jn+mxrJbP7nMrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sM0KvXi2EpTqxxS+zbYevIm1ETJLbxJtzme16oiWGNI=;
	b=L/j8W8I5l7FG+cM0oRdrgMAA9KNzudmGiR4LSldRDtT3CADi49kCJ7qtFT/dQjIfH0iO
	 v1PGaFLccO02mjxikl8sg2eoF9kLo6mwbgBW94C+dq3WuHh3B+GoS4ligpdlFA4d50yPy
	 dWh2/yzeDyoafQQrCJh+wvQgPx6BFmgUHn9ZF4ZKd0H71Bj0jxHcvDv/XDJpDd80341po
	 UWghUGsrt/OFM693pNjDTJL6o0sRrcfqoyBIChRh34MVSxHUE4N2sC76L9vK6b8t4JszR
	 digvOU1pXWINilQ+GLGrkIY4rNvqr40UUTS5Vd9NrN8gs+tqaGoZOBD0YE3JSu9IaWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFzPaBlU;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509CF606A32C
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 18:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 509CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFzPaBlU
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so138950f8f.2
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 10:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323572; x=1796928372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sM0KvXi2EpTqxxS+zbYevIm1ETJLbxJtzme16oiWGNI=;
        b=UFzPaBlUeZKY68+8jcRfD29Ev3RFOtYy4X7GDTKUp8U41Y9HwwA/Sxr5+6rHw4vmXI
         A03+uWS0I8mDv/KpKp29JCFy2Jh15xIhghZzUGFEjvK7qMHUa5yBUGy1A3bM21Uol8TQ
         mhF9XvpE9AsxCtBHB/4GjOaUBdoAWr0S7mvZpzt5aGgBTvrjMf2VRWUQivtlhB+gDfOz
         g81VBZT9zTpLJYbfFfRNS4fsDDXvII0LQNYXxxDIfy6IuXFpbqnDwsC6MnshDtSq0sAs
         rC/eJKKj+pEhFsqspgUXeTQTv4v/36yo/TptzLY3orof/Ni/FDGbn2M4RTyJPNFeKOzE
         07Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323572; x=1796928372;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sM0KvXi2EpTqxxS+zbYevIm1ETJLbxJtzme16oiWGNI=;
        b=arpRvClGbhy1kipFJK3pdNC4EhRJLOJVbGLqUMD6PhhKIEWJFL0qqnjTkEX+ixlmxj
         wLf2SuOOKOdL7KikI2rSfbHUuu9I4DxPfUxoUAqyQnoQmR7hceiSRSPKnb7RVj6whUYg
         6mf68PaAvUmderNHmkq2xvVXtVqjtOnS8uMs3cvURcntiYQmsplutz61fuidtkJ4G2Bv
         H2jyUqcZmXIFzR3s+/0XiYGyHvrpV7ZG5o/nJeYMNrZ4jRKb3OlgiJucYvI+NPC4s7Uh
         N2hVk0UFHmqGBEjOxs6ythHO3Wwi/I6xOzpjiU5AMT/r/ywtOtGHPyo/LLiT5quWPQe3
         HHYw==
X-Gm-Message-State: APuU4Z+oMkZIIIWNSi+V/lbtBqyGW+WFOiq2xAiXDa0SE8YDs1Ll2geI
	yxWufhsUy0TuO8mOyEhS/ECyo3w7r8mUCPrFtnw8civESAdJF0gHEiZN
X-Gm-Gg: AZFdTZd9Iyi/UStyNKT6H0N6eNuRIQ+kE/RcUFwmKEVwcSf4Zy9eZrdAkiy8Z5B5lTl
	Qz7XqrVkagXl2hkZOPt0ov26VS2LRHxtUlUl+Rea4cAbqJK9JHRpCek/ZDbnQDe0BvesN/yrBXo
	zVdwycPxGPpAxqWwm86nywuC1qnjmb8t3u5tIz6Ma4uOhq7X5EuPrKbTPViQ5rH1RzdhGMWL9TK
	b6IV1FD3ql1ItAZBbINgaX3qreWvYLCx8Ww7JTGYnz9BgxNMOSWZmPOPgJSY/Y+mtNFQUXcxdLr
	3F3UmyzrRU9LJGdGbpIOL7/dBImqzJ5CWGnf/85wZRSM/5123UUgvmPoykxmOj+4IX/Qd8Kpxe+
	iu3fvtynRq8G1gmabjYlWsqgngRWUds2UTzuHj2WrqcK9hRUivFWG19NkHwqSi8pjE0+ZHL/kaP
	QF481ZGr+3aDQDzy6fp/2A4Coz7fSzkF9DDQEiQaORMaCTnwsAaEk8Y7E1EQ6EqMcJLsNxKV6ru
	m6R2u1uDjPcdJJDdS2hqJxit9tL1Xp3nZtLFZno0dQXFinQP3UE618h49b9oIBBMUFlWhAaOmwP
	EK27J8KAbiqOqTSf+ppR/Qbv+O1FCEPwjc4jxOeqMA==
X-Received: by 2002:a05:600c:4fc7:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbe8b57cbfmr9384685e9.35.1796323571221;
        Thu, 03 Dec 2026 10:46:11 -0800 (PST)
Received: from fedora.emu.edu.tr ([194.27.73.86])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906e4ce6sm798225025e9.4.2026.12.03.10.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:46:10 -0800 (PST)
From: =?UTF-8?q?Alperen=20K=C4=B1l=C4=B1=C3=A7?= <sabri.alperen03@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: linux-rtc@vger.kernel.org,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	linux-kernel@vger.kernel.org,
	Ivaylo Truhchev <ivo.htr@gmail.com>,
	Florimond Husquinet <florimond@husquinet.net>,
	=?UTF-8?q?Alperen=20K=C4=B1l=C4=B1=C3=A7?= <sabri.alperen03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] rtc: class: Do not inject sleep time without a suspend snapshot
Date: Thu,  3 Dec 2026 20:45:49 +0200
Message-ID: <20261203184549.32164-1-sabri.alperen03@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rtc_suspend() returns early when timekeeping_rtc_skipsuspend() is true,
which is the case on every system with a persistent clock. old_rtc and
old_system are then never written and stay zero.

rtc_resume() is skipped under a different condition,
timekeeping_rtc_skipresume(), which is only true once
timekeeping_resume() has injected sleep time. timekeeping_resume() does
that if a nonstop clocksource reports elapsed time or if the persistent
clock is ahead of timekeeping_suspend_time. If neither holds, it injects
nothing and rtc_resume() runs. With old_rtc and old_system being zero,
rtc_resume() computes

	sleep_time = new_rtc - new_system

and injects it when it is not negative. For an RTC kept in UTC this is
about zero. For an RTC kept in local time east of UTC it is the UTC
offset, so CLOCK_REALTIME and CLOCK_BOOTTIME jump ahead by that amount.

This happens with suspend-to-idle on x86. The persistent clock is the
CMOS RTC with a resolution of one second, and the TSC is only flagged
CLOCK_SOURCE_SUSPEND_NONSTOP on CPUs with X86_FEATURE_NONSTOP_TSC_S3.
timekeeping_suspend() and timekeeping_resume() are called for every pass
through the s2idle loop, and when the last pass freezes timekeeping for
less than a second, the persistent clock may not have advanced past
timekeeping_suspend_time.

Seen on a Lenovo ThinkBook 16p G5 (Core i9-14900HX, s2idle only) with the
RTC in local time at UTC+3: on some resumes the system clock jumped
three hours ahead and chronyd then slewed it back for more than a day.
A kprobe on timekeeping_inject_sleeptime64() shows the call coming from
rtc_resume() with a delta of 10798 seconds.

The same jump has since been reported independently on a Lenovo ThinkPad
T14s Gen 4 (UTC+1), a Samsung Galaxy Book4 (UTC+2) and an ASUS Vivobook
K3402ZA (UTC+1), all of them s2idle only with the RTC in local time. The
Samsung report includes pm_debug_messages output with a short last freeze
followed by rtc_resume() injecting the two hour offset.

Record in rtc_suspend() whether the snapshot was taken and return early
from rtc_resume() when it was not. This also covers the case where
rtc_suspend() failed to read the RTC. The device name check moves in
front of timekeeping_rtc_skipsuspend() so that the flag is cleared on
every suspend of the hctosys device.

A freeze too short to be seen by the persistent clock is not accounted
after this change. With the RTC in UTC the injected value used to be the
sub-second difference between the RTC and the system time, not the time
spent suspended.

Tested on v7.3-rc5 with a script that shifts the system clock by less
than a second relative to the RTC and then suspends to idle with a wake
alarm a few seconds ahead, 30 times. Unpatched, 4 cycles jumped by the
UTC offset, each of them with timekeeping frozen for less than 0.9
seconds. Patched, no cycle jumped although 6 of them met that condition.

Fixes: 0fa88cb4b82b ("time, drivers/rtc: Don't bother with rtc_resume() for the nonstop clocksource")
Link: https://bugzilla.redhat.com/show_bug.cgi?id=2543517
Link: https://lore.kernel.org/all/CAKUb7EBUeY=2zHTu5g1ZOoo0JAFiE_MAvTDNQta+LitQnVELoA@mail.gmail.com/
Tested-by: Florimond Husquinet <florimond@husquinet.net>
Cc: stable@vger.kernel.org
Signed-off-by: Alperen Kılıç <sabri.alperen03@gmail.com>
---

Notes:
    v2:
    - Rebased onto v7.4-rc5, no code change.
    - Changelog mentions the independent reports from other laptops and links
      the Samsung one.
    - Thomas Gleixner added to To, as the bug sits between the RTC class and
      the timekeeping core.
    - Added the Tested-by from Florimond, who tested v1 on Fedora's
      7.3.6 sources (unpatched 7 of 27 cycles jumped, patched 0 of 27):
      https://lore.kernel.org/all/20261203175428.7248-1-florimond@husquinet.net/
    
    v1: https://lore.kernel.org/all/20261003163138.14221-1-sabri.alperen03@gmail.com/
    
    The jump was found and measured on my own laptop. I used an LLM to help
    me read through the RTC and timekeeping resume code and to write the
    reproducer and this patch. I went through the change myself and ran all
    of the tests on my own machine.

 drivers/rtc/class.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/class.c b/drivers/rtc/class.c
index 18ea141ab..d4550bae9 100644
--- a/drivers/rtc/class.c
+++ b/drivers/rtc/class.c
@@ -98,6 +98,8 @@ static void rtc_hctosys(struct rtc_device *rtc)
  */
 
 static struct timespec64 old_rtc, old_system, old_delta;
+/* Set when rtc_suspend() took the snapshot rtc_resume() relies on */
+static bool old_rtc_valid;
 
 static int rtc_suspend(struct device *dev)
 {
@@ -106,10 +108,12 @@ static int rtc_suspend(struct device *dev)
 	struct timespec64	delta, delta_delta;
 	int err;
 
-	if (timekeeping_rtc_skipsuspend())
+	if (strcmp(dev_name(&rtc->dev), CONFIG_RTC_HCTOSYS_DEVICE) != 0)
 		return 0;
 
-	if (strcmp(dev_name(&rtc->dev), CONFIG_RTC_HCTOSYS_DEVICE) != 0)
+	old_rtc_valid = false;
+
+	if (timekeeping_rtc_skipsuspend())
 		return 0;
 
 	/* snapshot the current RTC and system time at suspend*/
@@ -121,6 +125,7 @@ static int rtc_suspend(struct device *dev)
 
 	ktime_get_real_ts64(&old_system);
 	old_rtc.tv_sec = rtc_tm_to_time64(&tm);
+	old_rtc_valid = true;
 
 	/*
 	 * To avoid drift caused by repeated suspend/resumes,
@@ -155,6 +160,18 @@ static int rtc_resume(struct device *dev)
 	if (timekeeping_rtc_skipresume())
 		return 0;
 
+	/*
+	 * rtc_suspend() takes no snapshot when the persistent clock is in
+	 * charge of the sleep time or when the RTC could not be read. The
+	 * timekeeping core still asks for sleep time if the persistent clock
+	 * did not advance, which happens when the system was suspended for
+	 * less than a second. Without a snapshot there is nothing to compute
+	 * the sleep time from. Using the stale old_rtc and old_system would
+	 * inject the offset between the RTC and system time.
+	 */
+	if (!old_rtc_valid)
+		return 0;
+
 	rtc_hctosys_ret = -ENODEV;
 	if (strcmp(dev_name(&rtc->dev), CONFIG_RTC_HCTOSYS_DEVICE) != 0)
 		return 0;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1

