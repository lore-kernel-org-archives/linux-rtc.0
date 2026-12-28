Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492725;
	b=lThO2DdB6ADiGJYq2kToAy2gvN0znvnVTzjAsA16gLvdHa53rllagQtuYIbYSMoArmJe
	 Kv9lsPsNtqoJyeumpBfFn9dvRP7k5DbaH+PRLx+Qh0BdeWs9HKOfpxovoVmu62BtjFCch
	 wb4NAOrw2IasetoRhpSoYCla9PeA+5l1aRlxSBYwnAcLMkFCqaDzbYd7v5idoqAtUj2OY
	 qIxozuIZBmu9kVl+0e9xu2JXf3h5HnSZaxmA5lslFMrYNCmVK+d/Yt6LpmJ2J5fKsbRU8
	 dfhOEIpvCIxWyI+6vh69sAki0PoGlOM29DdLiSqdxo0rrOksVvY2URsVyHBSo20Ki/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
	b=Cd1sl3N4vMVJ3I7dZCdEit/xpmhWji4BQOuanCWsU3KmdC9yQthoA05m0MCuVaa4UT1U
	 +kirA/BrYOwsel63jwoD3dVlAqoyuGv9CwAUJ/n0PdbaGCxCprdrrLXknxyXLCWzkaVdI
	 CEowUv19oXvc+JEl+6m8UpJknv5W0fh7vVY+GlDFuaXKa0LF4p9/pQBNbxw3XbWPImMVJ
	 QV3NjT1rS6YH3W43Rb+n7IHRs09i9vVefwvlU1T+GFaPlRkYp0coBuWn084RwRnBkIFJm
	 a3SC0Jjv6jwatewSmPOabnJPfP8epqcXzr0Rly7Rk0QHnmKizMJNTL0/0bcKlhPbRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tL1T4q5E;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4342B606A31F
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 21:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4342B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tL1T4q5E
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so10431605e9.0
        for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 13:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492724; x=1799097524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
        b=tL1T4q5EGXyphCBajAca9dAZm7QeyYmNRelqZwX+cF+GvFlEsftdJfitQMI6gpMjMK
         YcgK2fYtlsDiMURx4Nyrw+HMYkP1sWBIJp1Yd/BjhtIm+up1V/BnzVt3qTgzUCOmpZyj
         yKtzdFcpEqpihFZ8muhZVB+hbwy3SayVW0y4ny2uFEF5U4SxKyzVtvhH9KirYRW/xrxD
         MM+MHjPyxzbcMaMPU3RVosqUr05wVY+WUSQ96EnMdW+x7tbbZ1NGCffQl7Okv7nSThK0
         VOJ+dCbz1eUo4vXAGWo9xnuPwX33kFBT9KLJKZzU8XANztCTAxdPe/qIcOYCMoGUuEr5
         7AuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492724; x=1799097524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PG8CWquQ553qy7jldR8NVqmGnrYr09R1rgn3VekYQNQ=;
        b=WH88/jYlthAXZ7j+wgM4MuQB9elsRoNvgFqCaCWlu0qxn1pMwQwAHvJoYIdb51/z77
         qlVKNzanQgINkIKCWucIYqs6gTCKnNpW3Kv8AKXLou+RLNlQSvyy4irh2YFsut6EIw2w
         rDmETp51t1kCegb8Ed+xj7HaVdi6q8w/LJWUUNeZe6JbLT3CMWQFpg+LaLLDVygPRttl
         lghg325bgsXj0fxH7H+faw5ESAZxImRQZq3V++l2YShPpMOZG9HQzw3V7vctJhUvi1+7
         yFtZiP2Zsg+PwysVAXjMILZ9xpsBMuV74rvGKh0Aa7qyoVkHs1gEBFrjzfq5Wc4QFqGp
         Gc1w==
X-Gm-Message-State: AB4q+uEflwq/Dtf98FGyKkDAcrTtlRHdk5GudC7xB+1rzLkZbTX7cots
	m7WOprPFQtY9oTt4L5J3Cp+NW/7egzotIFtDUF7McLx7QZp9ZftWbm+i
X-Gm-Gg: AZFdTZccOkDouOMBaxrR5RN8zgZa4Fds7ZEt232GmS0iQLvjta15eZlyiFiqmKFJmfB
	xc2L74stVSOmyIndg/O0IOjphYaLvv64to3MzL/MP8E35ApgAyZDJIdy25YA/XIgByhZU01mkt+
	Mdmz/vLzwKAtyZUqKoQmaUBX+gZKBZhfRrWCuchEgAe08lRhxkm3fnz8d77YOBdGqBCrPcRANvE
	qVhW2d8PgLqpcfW9p9FLpDh96ZxEPCGmuk6znK7lAdHyxnqc7Uakkzegzzh0IWhn0Jw0EeVutc4
	A6unO+wfolKmNJrcKBVth2L4s1u/iVRSLAxfxdTygDaqlUF4amM6PtB4wys2gc6M/7aGDkA1bFG
	36kkOItqiwF5MrQCA0bACarIHAyXSYUYdR7YpIcJ4cFXK7l1Q0LGIJdPfiXqsf6nxvEIc/eY60R
	UMd31zZCjj/KXDsEqtMnGjpZdSm0k6KMMjx2L3H7lJZ86R7d+H7AcmRWhyxOq/E7mYbLePHC0EL
	OB3ieXFC40jEQysKs3HFE4lyFV7ltIjlJD4I1UGAjEjVMntS+FqzYQOoWwBTeTeH9lXwo0s5c2u
	XkieWaMHru/BhE82cFxT8mnhDSLca8x9H9NCXpKWN14okKysVkfhnyxUMVVC4gEVfIoABVJeJrF
	c5EVAAgJ66hx5P7oqd26lFDoJ+ISnhtKV2GWkJL/0QVN63gzAFgXyCuk=
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr333882925e9.16.1798492723455;
        Mon, 28 Dec 2026 13:18:43 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm527650735e9.13.2026.12.28.13.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:41 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH] rtc: hym8563: report the alarm to the RTC core
Date: Mon, 28 Dec 2026 23:18:38 +0200
Message-ID: <20261228211838.468045-1-alex092lap@gmail.com>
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
Content-Transfer-Encoding: 8bit

The interrupt handler clears the alarm flag but never calls
rtc_update_irq(). The alarm can wake the system, but the RTC core does not
hear about it: a program that waits for the alarm on /dev/rtcN blocks
forever, and other timers in the core's queue are not handled either.

Report the alarm when the alarm flag is set.

Tested on an Orange Pi 4 Pro: poll() on the RTC device returned nothing at
the alarm time before, and returns the alarm event now.

Found and fixed with an AI coding assistant (Claude).

Fixes: dcaf03849352 ("rtc: add hym8563 rtc-driver")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 drivers/rtc/rtc-hym8563.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/rtc/rtc-hym8563.c b/drivers/rtc/rtc-hym8563.c
index 62726eaf57c1..485206f1d6f8 100644
--- a/drivers/rtc/rtc-hym8563.c
+++ b/drivers/rtc/rtc-hym8563.c
@@ -428,6 +428,9 @@ static irqreturn_t hym8563_irq(int irq, void *dev_id)
 		return IRQ_HANDLED;
 	}
 
+	if (data & HYM8563_CTL2_AF)
+		rtc_update_irq(hym8563->rtc, 1, RTC_IRQF | RTC_AF);
+
 	data &= ~HYM8563_CTL2_AF;
 
 	ret = i2c_smbus_write_byte_data(client, HYM8563_CTL2, data);

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

