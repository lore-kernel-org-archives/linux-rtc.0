Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052050;
	b=z1TTS6MfnT8aTFul8NkuUfzU0M9Of4sl5islMvHG9Gf33Kd8ZlmIymKqpyQwJ/fpVAdA
	 lmid5dhTA4Ea7cBVeCFHQFVT2cmLPFtPOILgR1/jsQ30LTT+cYbE0sSHOE4Fo4aerl/Oa
	 I7qti7SxzdoCatOTcKxHL0pLeAuIM24tUDihEkZZekNLJIBAPhscVNBr95i6VQd82Apou
	 gCYtp0MA0nwkOdC8ZTSNnBmmJEXxdXjc4u5KY3z6aNOy9sD/Oh/xSwLP5rS0jMjnge+LC
	 vTa+m02lBw2DBH8uVf9eprq32g/vDdYTTyAQrGfAsCobCwOsuezqI0VU8U8edMlhnzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Mmny9+Oe3A25a7CwX9UJQQ2UWFzN5PQZKVZ0vZ0SPcc=;
	b=mF+8eldMCQTuUFzrEWYFAAmL9VdqXmDXZ+/5SZPHQPkuSHtnzDx6HQKyMSk3kg1m90Xc
	 xR4JNCJfnSlT+xKftOebcjRA9ZVdFcHFQGLhNmTdXJfzwIP9k1mrum0PItSpEP+d00Pop
	 ta7Jw/dCfy8/zSjustr9OZefXYGWfMtpCGatipBKy8DLWnksDcbNuf8v8t/M5TYZbAmNb
	 ThMqRo7x+lPeVrgcz1QXP7CBnqZyDJoZ3cfSS89fP/dzrlsORRvIg60wkdfIle/YsXnX5
	 zWpxlnDW2dJJw3cQJvDtrhZF+aesLG2yHCp929Bz6Q2x2C+CLKOcLV+nnu0QqvxaL8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tzdKGlG/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81968606A31A
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 05:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81968606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tzdKGlG/
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1800961a12.3
        for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 21:07:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797052049; cv=none;
        d=google.com; s=arc-20260327;
        b=AuWisQYOodemebJselo5LybUTg3nxm0yu9P+Z1gpksPlUCKGSBY3dM2AL8Kyh+Bz+E
         EgLzrDXFf84jw/iL4ZQnbO+ryBDJsaBTp2FxrmiC2wDIBJYTkWHPNHA2F4pIN+HLB93/
         Fg+k16yjfUBS7t9xPwDcPyo9buPghv+Ii6vpjhsA7mNKiSZUbdACrO+P4N3m8vGJptd1
         avPu+sRy5pmRv6JE+TE0xYGVjiZVYVSbOIszuVsxUaUyxiPebMuTx66rleccuaCR5ZQk
         p97xwWp0kPxYN6WQ9J7iU03tUsrTc8a+FDugDEvmBpHmcZmNCOj+xkvPGu0sBGl3ds7c
         7xIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Mmny9+Oe3A25a7CwX9UJQQ2UWFzN5PQZKVZ0vZ0SPcc=;
        fh=oMgaBDOCTSFexsTJZUa8C5wP7d+8NXBWAy885dts3RA=;
        b=ffAPgVMDM3l46a0zlXvgsbR8R6rnoAyISRi376jkjEoonAsZ6qGVb5jjlOf+P6TWZf
         BsG3Y/eJi5MyeVNIc9rQ0F+vIp94IXxMKO9fkX8WRfRwS1058Y51XeguYtKeEG51tTM8
         p6lOhdk0NfkQbOGeakDH9WNq+n/qCm7xb0rOWzkrYKouyzpjbx9DncaKicUv2O548WRH
         4+J3l7YW7bmKzXGe3dicEtJg+VM6oDn/Ijv6e32aEdf7wcuTCSJ87zHi5hIgENj74avd
         7K1BWGqBmFhl2Sk/7FCKm2/7Z/g25ebPcRLwkeAw9iDST9pSjOZYb6U9HEEy8lYGcVb7
         oong==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052049; x=1797656849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mmny9+Oe3A25a7CwX9UJQQ2UWFzN5PQZKVZ0vZ0SPcc=;
        b=tzdKGlG/nNAmIm2Mj8EE8lb1JXvrmyIM+43gsmcfi/Fu57bCPu4Ge61QIP57hX97Qh
         h3dRPL9IxQsDwmjbLP4+6N0HBJJ+YKGMzsb3TUbBRbA/5IRCiX2K7EBU4NcyxUTNjssw
         PGTbR8aSmkZnggCwAPo0ts2mmXikZ0iqfo/5np+jZQMHwQ7wdSf/AVaeRUc+vkEQI0LJ
         9pAuddcM398Eyd1QthZwyrJL8ejJg3/8L64Scox70FbCm2R1rC0CIZ8rb4RrDPFo7dOq
         EgaFlwIx8EGwGkfspfPqVHjeE8mPeU01zGWaJUd/sKrC85/xgf4I2BXbfG9DOybH9rID
         k6lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052049; x=1797656849;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mmny9+Oe3A25a7CwX9UJQQ2UWFzN5PQZKVZ0vZ0SPcc=;
        b=p0YLFRqpvwp8YnLH4jWbrA1JRzPnO0bB/OMCgLsETpdYIgKHEdtM/mmr8F0qybjUK/
         p9qlXhjxVZ76SucHVQoArgADnUQcq2LJHS8uPtbSAvGeMoZq3RF7bcc+fOA6ccaO+wiM
         L59vPE/TlJR2dqZNEUhI179Qa/65IONK8zsvGtDJNJF1XKbBF+HyA8y7A6QXOYY00rc7
         qRqR3c0h+fxRVhoHbFtxTRI6qN5CFbU+t9pjAyUprp+kw2VlWUHFdN6E5QVsELCDT2pK
         Z5I+/eofoqQuHJg/3IobgQV/XLtT4VK3Blv7QfqKgCkvJRRkhe/MbwUgErmPJHAgqptD
         j/aw==
X-Gm-Message-State: AB4q+uG9io+JsT4/9Nm2uZF/Hewh8jY29HgTIwr648w2OWL0Uc2WYsR1
	YoE1L2MWraJdKZhyIpb2OU235i49GZtrPSkqNW5Lr7PfMRNuVQMRutbh/4Iy15PkyxM1z4R8uSE
	nsA4TX2TH/znV25RPoRemv9UNHvAiOsI=
X-Gm-Gg: AZFdTZei39F2bGOxJVMtwFmI6STQ4egA6+lL4Oa5Ok8Zn7KmoHi7SnHMldaUto7KG0l
	CX3AWFrB9hR5zXy/I9yKfddi4QQ8Xmk4dK1xLd7mZS5W/DbNu9qkGx3F9EDLlrwdVOFGP/dIjHw
	T7GapjC7k5QoyVq4Enwz34IEFsnp2qpxXOW0E3/vOSmgq/7s1XYv/I9O0va5YIH1qumsaTZTe/D
	UFJCxrMU+a2wX8vxej4B8BeFQ63MwSbNXW3eaoPpOegga5ZIjjHALoAfvCklglHCaixEBiDbCH2
	79SjvdtUDuizz+KQ0EccT7/p130+5lq2LWzuiUX6CkdeNqq14ZD89bsUKCsN7aW3EOYtuv8S7Vh
	nIXHhc/rj3RYYhWQsXa4Sq7WVljBEOHhQZfz7pa7HDIzDtZmBiZFhSJOdYK5QpuiJsYQy8K1Svy
	8u9ToPJlZqkxPCUMEangPQpfARh6/CCEbIZQp7kb53EZtlOenC
X-Received: by 2002:a05:6402:c892:10b0:6bc:9242:fa69 with SMTP id
 4fb4d7f45d1cf-6c36cd37d8fmr110134a12.31.1797052048810; Fri, 11 Dec 2026
 21:07:28 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 12 Dec 2026 14:07:17 +0900
X-Gm-Features: Aa3M54pSgENkgR2zFJbB5Eg_eo-ez1hG0OSK3QqQ1OamWK6cftFfGmdJR01Dt6Q
Message-ID: <CAMrKeeEj7dfkBP1gVB8UgFrXA7aDK0TvWLeMpdjdx_+EZWEoVw@mail.gmail.com>
Subject: [PATCH] rtc: Use the calendar year when computing the day of the year
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org, clement.leger@linux.dev, linux@kumba.dev
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

rtc_year_days() expects a calendar year, but the DS1685, MPC5200
and OP-TEE callbacks pass the number of years since 1900. MOXA ART
uses its own leap-year check on the same relative value. For 2000
this tests year 100, which is not a leap year. The zero-based day
of year for March 1 is then 59 instead of 60.

Pass the full year to rtc_year_days() in the time and alarm read
paths. Use the same helper in the MOXA ART driver and drop its
private month table and leap-year calculation.

Coevon helped trace the RTC callbacks. Codex assisted with the
analysis, fix, test and commit message.

Fixes: 453b4c6db59f ("rtc: add MOXA ART RTC driver")
Fixes: aaaf5fbf56f1 ("rtc: add driver for DS1685 family of real time clocks")
Fixes: 955dbea3c713 ("drivers/rtc/rtc-mpc5121.c: add support for RTC
on MPC5200")
Fixes: 81c2f059ab90 ("rtc: optee: add RTC driver for OP-TEE RTC PTA")
Fixes: 6266aea864fa ("rtc: optee: add alarm related rtc ops to optee
rtc driver")
---
An isolated Clang test compared the four time callbacks and the
OP-TEE alarm calculation with Python's datetime for every day from
2000 through 2099. Each path had 306 mismatches before the fix and
none afterwards. No kernel or hardware test was run.

 drivers/rtc/rtc-ds1685.c  |  2 +-
 drivers/rtc/rtc-moxart.c  | 10 +---------
 drivers/rtc/rtc-mpc5121.c |  2 +-
 drivers/rtc/rtc-optee.c   |  4 ++--
 4 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/rtc/rtc-ds1685.c b/drivers/rtc/rtc-ds1685.c
index f27d6ae4f783..5907c3018566 100644
--- a/drivers/rtc/rtc-ds1685.c
+++ b/drivers/rtc/rtc-ds1685.c
@@ -294,7 +294,7 @@ ds1685_rtc_read_time(struct device *dev, struct
rtc_time *tm)
        tm->tm_mon   = (ds1685_rtc_bcd2bin(rtc, month, RTC_MONTH_BCD_MASK,
                                           RTC_MONTH_BIN_MASK) - 1);
        tm->tm_year  = ((years + (century * 100)) - 1900);
-       tm->tm_yday  = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+       tm->tm_yday  = rtc_year_days(tm->tm_mday, tm->tm_mon,
tm->tm_year + 1900);
        tm->tm_isdst = 0; /* RTC has hardcoded timezone, so don't use. */

        return 0;
diff --git a/drivers/rtc/rtc-moxart.c b/drivers/rtc/rtc-moxart.c
index 04c965253443..87fe1ccd74ee 100644
--- a/drivers/rtc/rtc-moxart.c
+++ b/drivers/rtc/rtc-moxart.c
@@ -60,9 +60,6 @@ struct moxart_rtc {
        struct gpio_desc *gpio_reset;
 };

-static int day_of_year[12] =   { 0, 31, 59, 90, 120, 151, 181,
-                                 212, 243, 273, 304, 334 };
-
 static void moxart_rtc_write_byte(struct device *dev, u8 data)
 {
        struct moxart_rtc *moxart_rtc = dev_get_drvdata(dev);
@@ -221,12 +218,7 @@ static int moxart_rtc_read_time(struct device
*dev, struct rtc_time *tm)

        v = moxart_rtc_read_register(dev, GPIO_RTC_DAY_R);
        tm->tm_wday = (v & 0x0f) - 1;
-       tm->tm_yday = day_of_year[tm->tm_mon];
-       tm->tm_yday += (tm->tm_mday - 1);
-       if (tm->tm_mon >= 2) {
-               if (!(tm->tm_year % 4) && (tm->tm_year % 100))
-                       tm->tm_yday++;
-       }
+       tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon,
tm->tm_year + 1900);

        tm->tm_isdst = 0;

diff --git a/drivers/rtc/rtc-mpc5121.c b/drivers/rtc/rtc-mpc5121.c
index e1cef77c1a0e..18bc45f564f9 100644
--- a/drivers/rtc/rtc-mpc5121.c
+++ b/drivers/rtc/rtc-mpc5121.c
@@ -163,7 +163,7 @@ static int mpc5200_rtc_read_time(struct device
*dev, struct rtc_time *tm)
        tm->tm_mon = in_8(&regs->month) - 1;
        tm->tm_year = in_be16(&regs->year) - 1900;
        tm->tm_wday = (tmp >> 5) % 7;
-       tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+       tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon,
tm->tm_year + 1900);
        tm->tm_isdst = 0;

        return 0;
diff --git a/drivers/rtc/rtc-optee.c b/drivers/rtc/rtc-optee.c
index 256f60f1800a..acf4a38d1919 100644
--- a/drivers/rtc/rtc-optee.c
+++ b/drivers/rtc/rtc-optee.c
@@ -184,7 +184,7 @@ static int optee_rtc_readtime(struct device *dev,
struct rtc_time *tm)
        tm->tm_mon = optee_tm->tm_mon;
        tm->tm_year = optee_tm->tm_year - 1900;
        tm->tm_wday = optee_tm->tm_wday;
-       tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+       tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon,
tm->tm_year + 1900);

        return 0;
 }
@@ -315,7 +315,7 @@ static int optee_rtc_read_alarm(struct device
*dev, struct rtc_wkalrm *alarm)
        alarm->time.tm_wday = optee_alarm->time.tm_wday;
        alarm->time.tm_yday = rtc_year_days(alarm->time.tm_mday,
                                            alarm->time.tm_mon,
-                                           alarm->time.tm_year);
+                                           alarm->time.tm_year + 1900);

        return 0;
 }
