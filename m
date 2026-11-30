Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048456;
	b=vSrcTslXZGNEFCSbaM2XfQKy+eXFDsB4JKCKUOgaApseSKeY2KNz8I1JhbMg7Nwa9mXi
	 LnMt47SXaELjD58prz4aT41zompDcKK/TvrrttwLmeSckHWFgeverkJwE2NYS4GmxSr9F
	 w3lo7DCEJ7FNbnRETXzBf0FNZuBh8Ja0Q9whbiFABgCi4vItqxIwEhCn940Ow7ytHz4q1
	 DselXTd6JdAp5aWgBF/0pR60b3AzDQJGj1v8DiFd6ztircJUFXQk7U4vGIT0grJrUJwBu
	 OkkGOJDxOp4HqqiUqveYU78rsCCD3VhZuYjZsm9T+2/LSjDIR6U5gWG0ctP/ekEqFRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048456;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=/YOytjhZSTjqPu1DFzcuUNx8N4pqK3Ly0/TT9Q16v8g=;
	b=bFaGEc4trWbZBs+S0H5FnSVAIliyNGnwAitXdK3+4HgShflUgTCQqu6OLdWR3eLuK7/R
	 uXR5+wMkogm+28VQ7OLY9RUasKekufVT1l4kQraIE8AtKDiYgs7oCdjJQ+ER3Qxrjycnp
	 s/gr3haP0fSROizQXSsQTqOu9eTupVpHvwLCXnQRCIjw6wje+J244gFmvsDnWbkoy5vCK
	 oJDNuE+htGIQcHQJDCuvxMFV4bwjFwvtzG0HZ/ukjWkVQ/l3AgIce52QlyDe5CY+GffSD
	 i507rYCmvod0L3jsTNGtLAQ0zmieze6AsBmjeW7YuC9dbDfP+QOtJB6yHhhL/42CvZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SX8NfqsB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Am8dd5Tw;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E93606A31C;
	Mon, 30 Nov 2026 14:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E93606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=SX8NfqsB;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Am8dd5Tw
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796048454;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/YOytjhZSTjqPu1DFzcuUNx8N4pqK3Ly0/TT9Q16v8g=;
	b=SX8NfqsBnMkFjVA6j5hDApFlxx/8WrJk7eWFMDLjf9kdGMDUMe8zS28/finxw186ZEv4G6
	MF1PJoYBBeg+uLFXSAoKzFxLhm1J/0dUm5BgszLyig0jvY7+pfvU5cwY541Xl274insONq
	77gCZa8HkEQIYoFHMn7yoQ1EE/qiuVw/0DV1N/KzzIOp2iTD/RyU55/J7wnq2e94RqUc3q
	rw7xWriz3GkrtdWpoTCj3UFj8/dPJWO1wLH3kGtml1Cu4hksPVuhcB92hHgIHBoG9ENcyZ
	uQHnCgATZhE155yQpNZEaG2yx37c7/JYhTg/hnKeaHkbVmVX7ch480MO9QzsyA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796048454;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=/YOytjhZSTjqPu1DFzcuUNx8N4pqK3Ly0/TT9Q16v8g=;
	b=Am8dd5TwZjtidKgSWtm+HpMfG8LokiOp+2ZDz+4Wqlp8cwT8Rq20hTZDebbAdZDG9FQm1h
	+Xu0P4L1VQCkLEDw==
Subject: [PATCH v3 0/4] time: time64_to_tm() cleanups
Date: Mon, 30 Nov 2026 15:20:46 +0100
Message-Id: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NwQrDIAyA4VcpnudQO2y7095j7GA1roFVhzrpK
 H332Q52GL0E/kC+zCRCQIjkXM0kQMaI3pWoDxXRg3J3oGhKE8GEZG3NacIRtiFPNHmaRtpJpnT
 ba9NwS8rdM4DFaTOvt9IDxuTDe3uR+br9ah2rd7TMKaNSsh66Rihj9eWB7pWCdzgdDZBVzOKnc
 C52FVEUzhttW2Wh1/CvLMvyATC9Dxf8AAAA
X-Change-ID: 20260831-time-time64-to-tm-960ac8bcd71f
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Cassio Neri <cassio.neri@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796048450; l=1563;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=sjyMsr5A9+lxL3+NCUMzu8yV8RevZYcXzr34TAf4kig=;
 b=LR6vexsLZN1hOlnsd8z0/hksEY1OrRsEum5dCR41lExYtaUrAU7zrviqrIyMtg4PYOrd2zUsj
 dDsCz11SFYCCmotmND0sIHJokh+I51nGNIyS5S58HIkA8o9ynsHDNk1
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Speed up time64_to_tm() and its tests a bit.
Also drop the custom implementation of rtc_time64_to_tm() and its test.

The series could be split. Then patches 1 and 2 go through timekeeping
while 3 and 4 go through RTC.

Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Changes in v3:
- Add review tags from Cassio.
- Drop noinline from rtc_time64_to_tm().
- Correctly refer to rtc_time64_to_tm() in commit subject.
- Link to v2: https://patch.msgid.link/20261123-time-time64-to-tm-v2-0-117cf8afebce@linutronix.de

Changes in v2:
- Rebase on tip/timers/core.
- +To Cassio.
- Link to v1: https://patch.msgid.link/20260903-time-time64-to-tm-v1-0-660be972adfc@linutronix.de

---
Thomas Weißschuh (Schneider Electric) (4):
      time: Avoid 64-bit by 64-bit division in time64_to_tm()
      time: test: Avoid unnecessary divisions in time64_to_tm() test
      rtc: lib: Implement rtc_time64_to_tm() in terms of time64_to_tm()
      rtc: test: Remove test_rtc_lib.c

 drivers/rtc/Kconfig        |   9 ----
 drivers/rtc/Makefile       |   2 -
 drivers/rtc/lib.c          | 117 ++++++---------------------------------------
 drivers/rtc/test_rtc_lib.c | 106 ----------------------------------------
 kernel/time/time_test.c    |   6 +--
 kernel/time/timeconv.c     |   4 +-
 6 files changed, 20 insertions(+), 224 deletions(-)
---
base-commit: 0359ecff58853a491dd0f09792fea8e87235ae06
change-id: 20260831-time-time64-to-tm-960ac8bcd71f

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

