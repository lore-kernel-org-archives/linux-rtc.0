Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052047;
	b=QU1PRoH28ooqTohQpTP+ptRWwXAeYdDetm0alDgUYA1A1d/ygf1gx2rwuV705hKH/HWi
	 JmseC9Sf6t+eia3e8TLZpdKn3Tx6JUHWUngoTHbExiTZ5FBHP9xFzhmJ8jBf+2D2IMSqN
	 jATCficK0bp5g07wvm3ceE6HWECaLRPucN7RSNJG5mjSUcTQBDRn5PO9MWV9U/ZbVpl5X
	 aoC1difc0849dHuAU5q7+doxbCkiBq6GWv5/IDWj8hzRmm90q9mVB6Om6p03IeM/sM+ew
	 gRF/it4qUpGk2nTfnbdXCpsnRtM93Hmv+KRj0C1qxBRNMyrlJXH9pWOzPlDbtdeHrKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=bRNNGXRkAzCYu3v4x6QdGHvYgIbxL2+4ND3FlStwzGQ=;
	b=BalUeOrgAESYOt4Ax4Z7a4PQAaPwbrb7QDfYAXLZ6REFgTunzJn+tsioWENbEg2EvlBx
	 qkHOb0EUv81/jLnF+SeDH7gLsZkQI/caXOW+q3B5Tq1tbHFCj5k84imon2q1VLGXp3bTt
	 NLWDAR9weKVgOGKs8AkzD2gEuZwTaiVb2p56vaPJv6z5e2rLM5eOO7TvXXDFXICl7/pxC
	 IoN3NgORv2tQOOuAaDTMjrS3q7InDc3S1TUV1T0zQC8ObrEIyAP5TasInFeYSh7KOrt+Y
	 ESh0p0p/51MK2zFPehTFzBvZLVu9tace5LPA3RzSpNF7Tnc1ZTO2TqWGCCU0JOMKxlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYI92KJX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C65606A31A
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 05:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95C65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYI92KJX
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1697143a12.0
        for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 21:07:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797052045; cv=none;
        d=google.com; s=arc-20260327;
        b=dx/syEHPPTLSgfE1wZxmnhqA1Dk1rAB9toRI8YSpgraMMyclHPBAIhronRxeNxA2wx
         awhFIKXqo4P2mA2ketfmCxW1Ry697MuFFfE6cDE27nT2V1HrrUc7QCFL+ZnsCEQ1Gdic
         7MxOYOinNbpfHIsPJ5UoiPgBw451FciBEmuKypCZMcaO3Ne1r7rdqZPNmAzPue+b9+sk
         NmdBuRG+/6Xenmg4Mj+sE7F6KGPZ++dm04HApi7Jbt6f3e6hpuW3g5QI1Sm9QK0R5pf4
         5/rNwwz6bq8z5FnxzNgSNlhc52+ehJcPOXeH/LRlXNH1Z8hH7I0rCKneSKz4Dx5bzjwk
         vSig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=bRNNGXRkAzCYu3v4x6QdGHvYgIbxL2+4ND3FlStwzGQ=;
        fh=0xpk8bKyPyQSPBiytgi5oXlFkG0k81t2rgYX11tXO5E=;
        b=C6r1WAdVqpd1UajbTotJLHDjUS9mbkuJ+0Z52ZGLbmnBTym6VVGjz9iO0l8AHOxfUO
         JZMVUTST4tAks7nySYx35tH4LeXYH/fd9Lij/jiDsq6oqkeaBQh9rOrrFNLnly3XEXJN
         42lJDyVs6fH3LYaLR7ibbjZ0IEWjOZotw0RbNStvcf8l/gu7MB7ots11sPbGfQCEeyV8
         nFOn8tUkszSVAuS8Lt8vZHYAOpFcUXiM4bg1cQyd74IUbleSQNLrQRGza/J1eHUPCHHC
         SCZpRjo0JRaWUmgOQalX1ox3XNX5V8ZjGTR3DbDBYOp0HAzx6sxj2kx71UKa0lQpgcCA
         MFuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052045; x=1797656845; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRNNGXRkAzCYu3v4x6QdGHvYgIbxL2+4ND3FlStwzGQ=;
        b=KYI92KJXEGDNM/QiWjN2eN0aTuLpRFzc4hbVyZNG8ao1/oYEeIb+CCDBtdEhrRqutw
         9Jo9zOvQZr9WWSBooeNOGjoDR8dUOYILEbcXcwX3aaUcU95GK8t8eona2Xa6bV5jlyo8
         qTxge2yFZeGZWZi0Cxq479qYdvsiF/qmxKN/7Cc/AmMcJoBz2LaEL35UV6DxxWv6hEr5
         Z/qgxOHIZINOM2xS8FrP+zm7B8B793yoHDqOP/CsHzv2Lckku2CxtA4JxoH86xiqNnVJ
         zeg/bpYWkGFrzixXhsvjGgujwWZQ8RSM8osjolAvSxmL3JweIWiJxT6JOL9tJxGREpPY
         LE0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052045; x=1797656845;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRNNGXRkAzCYu3v4x6QdGHvYgIbxL2+4ND3FlStwzGQ=;
        b=EqwohBosjEpNGFCzVKs1vw9hdkjVkHHzVfTX5VYo9ctcFVCg4PVwEBVM2dNsjCVKQj
         xeh2lLDPtkSVbfYee0UdYHgRlhLH2IqeBg5NtQ3aRvfwg0mOfwOp4pHAkF+z/Xtr6uUC
         hkrTzpEEyy9SYcdfMAdLsQQZ8g7wUoXtsCWx7OEki8qmiseKbSsRRM+lRXKdG11NuHZH
         ibhmkBpaLEuB4vUGidGjvA9O9we71lSPHQfEKll3g8WmcQAqKSsiLFXykCIFt3lyC7as
         ePHzZynoy5ulVm6fBuF/Gj9Z2vFV37pVnBZkFBLwwgYtWP5kZUHs/sjauvekmENX8Eur
         Nz5A==
X-Gm-Message-State: AB4q+uE0whOHBYnVYFe9iOpEZ0Y2wb1ELQEiJs534Yc0SDlJrO23xFxz
	cIZ3i8nPLqbGUwU4UW+JM2e7Pne7TMsYKnBrHtjm0pHWNZaQF28iNwRCHFzAPm16Vx77jTXo0Y8
	skp05Ld+sGy8s1IrLEu2AutIASMHF1QI0DqS3U3XLWQ==
X-Gm-Gg: AZFdTZfZpTdGDEoFR9v5xQLaiWN5IUyF2k4uyN2zkaniPU4qQX+8WYnjl0HsEnBaRRm
	dSxQESRDyjhpgAOG5Vh+eDf2yaQMFnwnYAqz4IbG15xwRyVG4RYKZpjSR1dT0z5PJjfB2wXKpXO
	pJOVJekPffmFFFI9nJx4np8KdSb37sInK1ibfRXI/iMG5y/XgCcHCy3Gs7XXUwECfT0HzDj2AYw
	Q5T51EAK/nfk1jm+Dw1ovP99oliOmieSADG71MKnLqKb1G76ulMZ31D4SHLJLBgSKc3uWwuGRiF
	LWsfZ1XVK2cvY1u13+tWnIrLp/W7FPbUlr8voI6zR/YA+eziznLh3KStX0KX1O00jQabdpCzylc
	4Q6wKqTnEgFBe/JhJwVwKexzmLZex7Yvt9ZC6hEBGiOjzqeq6sVcykNdxelxEKzarDi/lBAyte1
	T+5nKhQibU5r6G15G0nEFE+3zLczlip+QPm/0nH696LG4UKAnS
X-Received: by 2002:a05:6402:c4cb:20b0:6ba:4ca9:86b7 with SMTP id
 4fb4d7f45d1cf-6c16be0a0eemr2173653a12.21.1797052044433; Fri, 11 Dec 2026
 21:07:24 -0800 (PST)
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
Date: Sat, 12 Dec 2026 14:07:11 +0900
X-Gm-Features: Aa3M54pHVyHMHN_ahhj1LHA1WySxn9MklZhFtv9Bcm8mUSUCcPN7CAFpEMzS0YI
Message-ID: <CAMrKeeE1GZqQLMtMd50D_c2paTePyu7WmNVr_XrpWCJFotDfTA@mail.gmail.com>
Subject: [PATCH] rtc: moxart: Decode midnight and noon correctly in 12-hour mode
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

In 12-hour mode, moxart_rtc_read_time() reports 12 AM as 12:00
and 12 PM as 00:00. It adds 12 for PM and maps 24 back to zero,
leaving the AM case unchanged.

Map 12 to zero before applying the PM flag. This leaves the
24-hour path unchanged.

Coevon helped trace the register read to the hour conversion.
Codex assisted with the analysis, fix, test and commit message.

Fixes: 453b4c6db59f ("rtc: add MOXA ART RTC driver")
---
An isolated Clang test of the driver's hour decoder checked all 24
hours in each mode. Only 0x92 and 0xb2 failed before the change.
All 48 cases passed afterwards. No kernel or hardware test was run.

 drivers/rtc/rtc-moxart.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-moxart.c b/drivers/rtc/rtc-moxart.c
index 04c965253443..241d6036d187 100644
--- a/drivers/rtc/rtc-moxart.c
+++ b/drivers/rtc/rtc-moxart.c
@@ -197,11 +197,10 @@ static int moxart_rtc_read_time(struct device
*dev, struct rtc_time *tm)
        v = moxart_rtc_read_register(dev, GPIO_RTC_HOURS_R);
        if (v & 0x80) { /* 12-hour mode */
                tm->tm_hour = (((v & 0x10) >> 4) * 10) + (v & 0x0F);
-               if (v & 0x20) { /* PM mode */
+               if (tm->tm_hour == 12)
+                       tm->tm_hour = 0;
+               if (v & 0x20) /* PM mode */
                        tm->tm_hour += 12;
-                       if (tm->tm_hour >= 24)
-                               tm->tm_hour = 0;
-               }
        } else { /* 24-hour mode */
                tm->tm_hour = (((v & 0x30) >> 4) * 10) + (v & 0x0F);
        }
