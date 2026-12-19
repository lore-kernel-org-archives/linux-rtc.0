Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691142;
	b=FAhATiiuqs1PO6JCWDI1ms401JFT/EcVV8hA0XorXOhihMCRW36fzID5ioONxdnKGNEN
	 xpmRlbjj7avbUxbM6LUgTPQWwAYmTFd6kZ98HmH9COAXc0UGvLc9AcXEC1CXTn3nyVwnH
	 Ua8RpHMZzCTUnE3Nezo34zRqlIazn8a7vRxNJCSsHudFoO2MR9cE8jecPLZBRIh/1zs5d
	 3qYp6dkv+VAe166W3Fv/c59pLlqPDfO7ZGIkiez26d6CjIl0KyCXVJ7r3NRP1bQhpr3MO
	 7hwSWA1jpaOdx3/f1KIF0MBMc74kQeykTx+0kWWI9F38RhRZGgTY/NhAAKps6RgfB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DWykY68v4ookVVXLLGtg0Cmbu/7YYZoVapr4xa2yHBo=;
	b=VW5Gr1fvxq2zkwN4Ls4k+ICnnf3Fd5PRjtxAEN151t8TWKUYmzbto/6zmHolne3pR5J4
	 UY73PZVI+QX8ZSlR3JhqHVnGPCjcoUiN1Yb5Gg0Xvf2OD3Txlvvt0VuceHYON1vPLQima
	 5ttsmxqlulfQvxEusf45+tMiZzvFKQJUAX45qhI9ujN4FvAmsXvs9DnBWBf6VHWtSF7U3
	 h0VS2lIriMX9fwvfvxPpadeX+AqOzK/jLlTzyF29IeoVZZ0hR3DQmBOrsewlRGCAlpaNs
	 lrfaiuf4JfS6ipp9sz0J/qS0P6xNZGPj1r3oSGzv1ryBQV2sP6buDAvdxPiRGJqizsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBWj8rXc;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF9E606A336
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF9E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBWj8rXc
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1482391a91.1
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691141; x=1798295941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWykY68v4ookVVXLLGtg0Cmbu/7YYZoVapr4xa2yHBo=;
        b=oBWj8rXcYv3enqIj2yMqpZCXGggs2mU/0NnoR9nuAvupUPnQKDepHkro/H7EvfYE4a
         hsNp94IhDZTk2nH13TI1PtWbIfBLfhRR8X9RMjbSsxFbpGt9O7BuLt3alrv5RgY3YvYl
         2mbFEPhHtnddcn8JiFlbR3FIKwlrViIv6xGrEzN3LszKZ2Ht7OT6+jHMp5BEaLDC4udX
         /14nFv41vM7K2mbADZlGs2vUWJXwDYqzxNlTIcRE3ViKShgQ4WkaVYhBKTQwDIZJUqQ/
         FcLkFXnEr8+6Vj/Xm/06dCnOCq7ukbq/iGGarSdzc0GejQoaCNAAeL0WvGJKUHePGzNN
         8XxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691141; x=1798295941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWykY68v4ookVVXLLGtg0Cmbu/7YYZoVapr4xa2yHBo=;
        b=USBF8Y/rCypqigGO3pa5EUb9S7OdT3q1mm+M63oFKz+eqVrW7mm27gTkclpxBeCLCJ
         9TipResilsApDejQVEEBBy+Mwm4G9zL5ulApKGAY4/pIDH2XM2dtCeL21im76qJwvOCK
         WS5MnCGhrJSGzwyx+eu6SX/HPsYphGjZ7SeyjPw5dxEkQ30gzCF5gNxMDGdE5X4VhFTH
         6JcZ/vQNSO9PhqbCN4IWG/J4/wqcOjACgOzvfcExBtVsPpU/pA+uKBRVJzXLGy3ufkjR
         WSecJ/Wo0N14K7ayIgGNM9FnSVi7KrAkqbv2Eg1eze+Q095W/P54HukaYTFlC4nJCl+e
         2yhA==
X-Gm-Message-State: AB4q+uE6zXYYz17iLyddbUWTYrgO5f1jAGqmLSEH28xAzJff+JOK/4Mv
	9NfWPtADqamgSW6autEeRxPYik6biT/fN8XkdXvDqBS03xRGuLfiLuDccXhne3QkoN2qli0O
X-Gm-Gg: AZFdTZfB76dQVVx4/JOWmGkF6r1GxVHGRzWca2yZCklkMXeMXYADlpqshM+M82mNT8w
	1INpIynQ0GQvpI8I4Kv4xDvdOFcu0hNl+Pv95RqzOgsqlMWsFryzRpqoK7nRyr+tKirm2qd66ui
	sAYllnM78kpPHdlIeShoTrQG4ioIPyt8C0o0sP1tWghsHdVgga3GxiJa0/T7XUdvYx9VlWcla4v
	aPgtKbhXDZMp/KVMT09ZM3WCpxY06GUZ/SvOeSlW9TvY9+nfSnC6DuXXHXufg+DceFDxFdOQYh+
	4U+bQxuW66jSHm4GmvpcqrTHCl3YflGmpnTe0/BD+Uni3xzjVu09JhGUwQwT5tj990dGvcgI6js
	G3zqN06zAFXO5Wvw+EAp6YpeIs6WyvtfJ4a+HdgeqBcV+RmyUYg8wU5QusvIeih58RYIppufAIO
	vJ5eNPvzn69Kd+bc4nYjUvrOduk0niNcFGiZMmQi5U0lxmGHo5H9UyktMTO3Ho1BPd7m5NUJ0+V
	VB4B6iphOJAntvTdXLX7OA1popHq9mNJT0TNZHd5bTi28iYNZh09/ajzLfpkGnZI5rftU59vDZb
	4Ucujel4e6F+pIML7oUg5LVFz4LrNq+2J+IqVECZ1FmXlz968DEmu1oYh+1AjRi4G0i46vKGdjD
	H3RB8mClA95krac2IxwvPNk8bk2R6MO1be7BkNkgdIV9lLDsgZyqdhBe1KYnASyuocy+sqefY9V
	k=
X-Received: by 2002:a17:90b:4b91:b0:3b9:53f8:d4d1 with SMTP id 98e67ed59e1d1-3b9b6960631mr1470267a91.40.1797691141003;
        Sat, 19 Dec 2026 06:39:01 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd248besm3248214a91.2.2026.12.19.06.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:00 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: clement.leger@linux.dev,
	alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH v2] rtc: optee: Sign-extend the 32-bit calibration offset
Date: Sat, 19 Dec 2026 23:38:51 +0900
Message-ID: <20261219143851.1907-1-carsonwhite060@gmail.com>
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

The RTC PTA defines the get-offset result as a signed 32-bit value.
The TEE value parameter is wider, and a normal 32-bit response such
as 0xfffffe0c for -500 is read as 4294966796 on a 64-bit kernel.

Decode the response as s32 before assigning it to the long result.
Leave the set-offset operation and the call's error handling unchanged.

Fixes: 81c2f059ab90 ("rtc: optee: add RTC driver for OP-TEE RTC PTA")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
v2:
  - Regenerate the patch to preserve diff lines and context.
  - Explain the signed 32-bit value and 64-bit readback with an example.
  - Keep the one-line code change; do not alter the set operation.

v1: https://lore.kernel.org/r/CAMrKeeGJiMY4FJ7md8_YTgt=NQN-3767tMYfJEiPBPWop2hwmQ@mail.gmail.com

Coevon helped locate the callback. Codex assisted with checking the
PTA interface, the cast and the submission text. Built rtc-optee.o on
ARM and ARM64 and checked the conversion with a small host test.
No physical RTC was used.

 drivers/rtc/rtc-optee.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-optee.c b/drivers/rtc/rtc-optee.c
index 256f60f1800a..45fbab4fe4a0 100644
--- a/drivers/rtc/rtc-optee.c
+++ b/drivers/rtc/rtc-optee.c
@@ -244,7 +244,7 @@ static int optee_rtc_readoffset(struct device *dev, long *offset)
 	if (ret < 0 || inv_arg.ret != 0)
 		return ret ? ret : -EPROTO;
 
-	*offset = param[0].u.value.a;
+	*offset = (s32)param[0].u.value.a;
 
 	return 0;
 }

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
