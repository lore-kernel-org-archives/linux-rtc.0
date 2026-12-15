Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338040;
	b=NbzsncOUa2T+JA4zP6hOXEdkV28yVz1gsTSRZ3UWLodnQLKI/fsrXZExWOTd2InvecvJ
	 0QqwA/DmZuwfN0LPXou1E0xD/s6JkpYNCeMpYKUevB4xWhjeIDAi/YPr30A3Lh8I991wX
	 Dr9spNidvEIjODLwerG+mOmCboFUZ2ZzcheP9F9jzDFT44fNLS5xbnMxOLaQos7ZWkLa5
	 gqqJWIx38OTMQESOX4w2vbMCoeaji3mqrlNgwxooRhTmA9FCexL8ttlafDXD4csIHu7ED
	 GeU0XuVoCKpvOfFb9u6rOxMuHYhza9o5XYX4SW05PR4tc93Vqq/XXPFMQFI7koAEZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	b=vJY0anTbdnbUeIVcyX59qWUdrPM56cYU6UyjX9P7wPqCFVNBDZuOKFBdqm5ZhEPYpJGK
	 DAKXT1rBVWP4IRjDuVkMG1c2uEQhr+f8pfNrh+8UDtrbc1PJ6OlN0BEM/Z6G6/f+Sx0tN
	 3Gw1Nw8TbvODQSN2ECU7PfsXS14oJ2tWazECZ0FnkZVVqqwZH0k8q8gtkAyUC0E4WvM5Y
	 4Y8D5ZeMb+KSDxMmOAsZd41K5BnrLSY8D/QRPvbDfY1Bny0bbeInnmgdIL1bAcVU5Shf9
	 cEUdHDitOHLBo1zF6burB0m0yx2z+Nfz4NGiyeakNaNtpst7FltmiAyCXkqJ4L/b0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E15606A327
	for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 12:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E15606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=APRGQch5
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9A2E23F7D4
	for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 12:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797338032;
	bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=APRGQch5O2rapKHRZHAAoEJEz4iVcqT+8JzHKUxOT7GISSAgy4NTqiXKYMamu1Hb7
	 USttGbdtE8ZdijQDzK60vgwkrt9fOTf0W9LwB9XEa505o/R6YKgm1oF8eXzTjsC8qK
	 ZlDMOEYjwt/aPbGO5v8k9l2ix2/RWPvfa/9pJuR4iWXKz/FvhG0Ix1q5nOv1Gi9rjs
	 iHqSP7gfpBQ1Dle6Y7d5K9Ls5Lc2MvJw3HD+SHQhkT7VWQbAH256S3Im3E2rUtLgh1
	 r9qGt3sl6pNo0zZ7G3tGdXBJXINYeokB2Xuz5USQaN9vGIWWnYih0qt3J0vLRe3524
	 ns+7lqEn7qPuBD2v2BIXvvNb3hqzUTd129VClE7IjJQroLLpLbzr5AEoJSuD4s2fS0
	 Eghp+8xk2MxwInyUe3dU6iLurn3IXSUstPtcKVZ3apIPxZOrVAEShnVMt3vYmHp2W9
	 WQjFYcvC8ExZWbXdFp1EZlsyPPqIsWY/OzXCAXgIEyU0tR6YdBXoqDdXcQPvFzJi/S
	 Dtpxj7xgvT2MC/4oZPzk95QX0KWGT51j3s76XwDh990GKB7O0HFK9Gn9obiOJb6WO3
	 YXyjrMU1OI6QHyrw3CQWGwkapMSEiZMQNQxu5KfMPMWhwQy2K0uz5iDdYLdQgGGfYB
	 culiPvcUADplkQ8Dzj0t5DLU=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so928910a91.3
        for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 04:33:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338031; x=1797942831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CW6KdBM8ewlcF1hlKaT/2jH+6UoZzRo2C/yhIGs6imE=;
        b=mQKgaOOXNizJRG64SB4zA8My0nZNUs/cDb+zZiAAXg3tqb6VaXbbOmAzleiEQl6isN
         E34xWysdL0Cchs11htiowEMlYiXZLdEJMovOnn0cQT5NdZUAeCxND427El621wG8o5oI
         +treaEcivCp4Gei7ffqcSfdZCPXZ6KJqbefw76HRPtDCqssuXCIHSEPnT+29Rddop3b8
         wNs67+K9bNj8V9uGLhrNy93giMd6PvF6Bei3dMwgyKRxOZAdEvjICPj5oMljS5dNRVKb
         dnINoZul88FycFh0ww+S3jSvYaDTrXkz+GrNdPJ8npwK7Ti4SoDm+S+oP645HtszQ/2w
         flqw==
X-Gm-Message-State: AB4q+uGfqGemDGPPb4tE1w7aTJtHbNZnbssNYTtvIcFVf84B+Mvqyi2T
	uDDTRCjDBeM4uirkPEWm5WQBn82Wsf52Ki1azXPpDa1XMu1pFjkhQwAfyoqPyqSklT7FJQdIUqf
	kOHkYYkv6CKe246i1yctIuFqdpNfBWYFVscxrA8uGZw9YgqwdS9JZWDV96z+c5gDjUDaKxX10S3
	DL+A==
X-Gm-Gg: AZFdTZd+L3eIgzX21TTcDwqyYWyov+x1z0QhcLmS8+i0U0StOq8UILcb3mfI96Dsq9J
	bhSVY/A1DBlEds1HcUDZNZ3uygtG3pYia9ok6OOxUlQBcrnhCEfrVG7O8fkUVECZHM2nto3Z1Kn
	tGq0HAstAowmjC6S+zd7DcuWul3jCWY/1LWY3DpJNOxtOVioBwOhkXL73CskiniLh0k4fQfC3rs
	UU4ZS1RfWINidx6pZMUPOLHpONUr44IGuUAUDaIGxhIv/dbD3ZeygPNT8jSi17m3GkyjJFLca3x
	0jKLXCmYc3uttYIXAc5TnrAJF4whUe1Q6Dz/SB4oMsLKi6wFxF4kjJRJYx36o3S2ejvHf2H88Pj
	X6+/LhOInZP8qLq5iyJtJnuI30UlOBCwkvrw18Skkr0lzQN2k2J/7fjt/DOyjWsHtI9ov/Q==
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950896a91.53.1797338030749;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
X-Received: by 2002:a17:90b:44:b0:3b8:b7c8:a863 with SMTP id 98e67ed59e1d1-3b93135911fmr1950874a91.53.1797338030302;
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm3976608a91.10.2026.12.15.04.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:33:50 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	nmydeen@mvista.com,
	cminyard@mvista.com,
	changwei.zou@canonical.com,
	stable@vger.kernel.org
Subject: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Tue, 15 Dec 2026 23:33:42 +1100
Message-ID: <20261215123342.120479-1-changwei.zou@canonical.com>
X-Mailer: git-send-email 2.53.0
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

When the OF (oscillator failure) flag is set, setting the time on an
M41T8x gives a wrong result. To reproduce, on an M41T83 with no backup
battery (here rtc1), remove power long enough for the oscillator to
stop, then boot. At boot, the driver reports "Oscillator failure",
which means OF is set. Then set the time, check that the driver took
the OF path, and read the time back:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:18.237742+00:00

Why 12:00:18:

On the M41T8x, the seconds register (0x01) holds two things:

  - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
  - bits 0-6: the seconds, in BCD: each hex digit is one decimal
              digit, e.g. 0x30 = 30 seconds, 0x14 = 14 seconds.

Because they share one register, every write that changes ST also
writes the seconds.

When OF is set, m41t80_rtc_set_time() does:

  time += 4;                   /* add 4 s to the given time     */
  write time registers;        /* RTC = given time + 4 s        */
  write(SEC, 0x80);            /* ST=1, oscillator stopped      */
  write(SEC, flags & ~0x80);   /* ST=0, seconds = flags         */
  msleep(4000);                /* oscillator runs for 4 s       */
  write(FLAGS, flags & ~OF);   /* clear OF                      */

Step by step:

  1. The driver adds 4 s to the time it is given, assuming the clock
     will not count during the 4 s sleep, and writes it to the time
     registers.
  2. To restart the oscillator, it sets ST and then clears it. The
     write that clears ST uses flags, the value of the Flags register
     (0x0f), not the seconds.
  3. With no backup battery, the Flags register holds OF (0x04) and
     BL (battery low, 0x10): 0x04 | 0x10 = 0x14. Reading it after
     boot, before the time is set, confirms this:

       $ i2cget -f -y 2 0x68 0x0f
       0x14

     So the seconds register gets 0x14, which in BCD is 14 seconds.
     The time is now 12:00:14: the seconds that were written in
     step 1 are lost.
  4. The oscillator is running again, and the driver sleeps 4 s.
     By the time it is read back, 12:00:14 has become 12:00:18.

With a good backup battery the oscillator keeps running across power
cycles, OF stays clear and this path is not taken. It is still hit
whenever OF is set: when the time is first set on a new board, or after
the battery was missing, flat or replaced. Without a backup battery it
is hit after every power cycle.

Fix:

  - Don't add 4 s to the time.
  - In the write that clears ST, write the seconds that were written
    to the time registers instead of the Flags value:

      write(SEC, buf[SEC] & ~0x80);  /* ST=0, seconds kept */

With the fix, the same test, with OF set, gives:

  $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
  $ dmesg | grep -o 'OF bit.*'
  OF bit is still set, kickstarting clock.
  $ hwclock -r -f /dev/rtc1
  2026-12-14 12:00:35.225771+00:00

This is the expected result: the time read back has advanced by the
time hwclock --set took, about 5 s (time(1) measured 5.1 s in a
separate run). This also shows that the clock counts during the 4 s
sleep, so the 4 s compensation is not needed.

Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
Cc: stable@vger.kernel.org
Signed-off-by: Changwei Zou <changwei.zou@canonical.com>
---
 drivers/rtc/rtc-m41t80.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..24bf9e87ff74 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -229,16 +229,10 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 	struct rtc_time tm = *in_tm;
 	unsigned char buf[8];
 	int err, flags;
-	time64_t time = 0;
 
 	flags = i2c_smbus_read_byte_data(client, M41T80_REG_FLAGS);
 	if (flags < 0)
 		return flags;
-	if (flags & M41T80_FLAGS_OF) {
-		/* add 4sec of oscillator stablize time otherwise we are behind 4sec */
-		time = rtc_tm_to_time64(&tm);
-		rtc_time64_to_tm(time + 4, &tm);
-	}
 	buf[M41T80_REG_SSEC] = 0;
 	buf[M41T80_REG_SEC] = bin2bcd(tm.tm_sec);
 	buf[M41T80_REG_MIN] = bin2bcd(tm.tm_min);
@@ -273,7 +267,8 @@ static int m41t80_rtc_set_time(struct device *dev, struct rtc_time *in_tm)
 			dev_dbg(&client->dev, "Can't set ST bit\n");
 			return err;
 		}
-		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC, flags & ~M41T80_SEC_ST);
+		err = i2c_smbus_write_byte_data(client, M41T80_REG_SEC,
+						buf[M41T80_REG_SEC] & ~M41T80_SEC_ST);
 		if (err < 0) {
 			dev_dbg(&client->dev, "Can't clear ST bit\n");
 			return err;
-- 
2.53.0

