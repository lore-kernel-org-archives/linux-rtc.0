Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790016;
	b=BpbSm1Xd6/PwGbzgc+DcSRwotwi1dr3zvdEi7iCm3Ul0QvOtjq5DoIx+FiuAj5nfnOXR
	 eTvpPThZR4Oa5ZbVBqjx4O7+00rmONhsBThHDomub+vgApdZjRdxnGfRKWfBxsSFeZ41J
	 8mVmz5RI/Wp1PksxS6zBKcg/PYzyGcncqrqbl6ncpbmLAUh8ptaGY7Q/x3bP6eWYpO4WI
	 x2NopIihWqtC009O25xv6x1rmyQ4g3KVbxSLhyQcZdXNb0G4hEn92KsyzNE2Rr6mx8SeD
	 PWjfFK8cy3LGfFkuVgkIX1frmaGCfbkuWGOELJgQcXQOXf+MR1d9L5Lputdk6ziG91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DQQfnBLuzE9JhY6hpQWFReWchEQ/ljqh5V60IqpbAZY=;
	b=uMK6Xl0K9tPeNWqqwcqHE8Qc4VE8o/R8aqzswDwC8q9zt1qy/baA/2LdQ03XbGM9OKzE
	 TaZqs0WzbL+Xl5Vf5yBMucmPtWO1VrASl5/Q4xxphVTOOA6qYzvKN9sFpXJkUWNgeUA0X
	 MdvlrSZjQhyGbbdCqDV5d8jlNS8/yGNbBIy7oyvUZ1gNJ0C1q/V+0MMRUsqiRRpXmmRAB
	 EiJIR+sx/PCKU50lhjfXg4dWnByepYIdR/HUeXIZBJU2//HSjiSUIeVUA3b8+0jV4bLgh
	 6QMXg4Q9ZhWVJ3DZK7f41kSN3eVUvanuPRkHK8Dg8xs4jvTVKr7oTGQc1GykR4UjvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7C6Jy6I;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AA1606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b7C6Jy6I
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3bed8664bbcso72156471fa.1
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790015; x=1799394815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQfnBLuzE9JhY6hpQWFReWchEQ/ljqh5V60IqpbAZY=;
        b=b7C6Jy6IZ8+ynr7bLUrgXpOcc+NCHZM+ATt0OCUh5+v4y/wnvtZ6XjsgyatBcnWhIH
         JnQGEFSd5xBOb6jrSxSaDhT3OI/Mhd4twfT3f2ESIIDcrzWhPLtqf1nYRGqgM/+CFGg5
         pi4PsV3YyFOp3PSDfZfbl0ueRpcU72DmTaXkrX4fiP6oH67tq0boaYDPbk4W9Ph8c2I7
         k439EEr+odSGgmp01zg7ieLAUtVkRBBJpeHmNmBdtgGqIzqy0KdQzubtTCyzk4ncNc/9
         OAT1sSI+pC5cO4owBVUAiO5wagcXnji+HXJArf1oleS2y9I11rsMYl4tHQii6loyenRI
         BgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790015; x=1799394815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQfnBLuzE9JhY6hpQWFReWchEQ/ljqh5V60IqpbAZY=;
        b=C+gX3BQox2ALBF6eL6JoplDyd0q1RD1ay9RPFBHIXtyErwvX1QLQCV3aij/E9YPtpJ
         o30OVZSc5p30qd5j/o5LfQ5da3MIoZ1FQxyzrt6p0NNMJpanHnxuqxefFHDbn+0FdrjR
         OUknxnDQ7iTNeOZxwTZnyG8SSr9hqP5LOp7xn8W+9rvcUp2FL2DtYyNYmW5ktennxa+G
         dVbZNMgAKwNR1PubxF9mSfvuEcSUwX+xVZTEQ7YaG/+t4EG/TgF2hMasTWKfKR5vT21t
         zoS7IAlv/4+C2mlz+tlmr5NkNUQZs3O8Ld1+npieHyOAK5s6l3w3ZNk0f0xczkzKeUc9
         2iaw==
X-Gm-Message-State: AB4q+uFp2gz5xXLhX4J/4Y5X3mkfA/2KHCCgv7xD7fuLuSsHrbHiQPA+
	riAhdUUSmELa1IGtYkQKZIszD9X5lEAHPwAf2XoogT8+i4kgYK9+IhSI
X-Gm-Gg: AZFdTZfn+jrwr33+R06UzEVrkCmGBRBShv++UsJzUX84n4lneE0u63S8g8ssY/oFtE+
	uE4k+qPmkaEuwcvOmqGgbOc9V9+mRAzQWcirgMgCGUi64fXekOpBtm04Z4lasI8auUXh95xAs+p
	wI1p44U5ZO+a27XRT+mPLQnTQ6RUI1z5uAcEzruAEZxxzUTqbgU1E0myenQbkk1BahXCM0ovADr
	mBeTDpFND92Dv4o3QPUpRuJu1l90TGZ0jd6bdBabvpY57KcNvmwqpXBPOKSq7EHHXTITRJlk53U
	mhjbu7Ocf8WdePuN6yZAKAuSLKY3gc6PYu6VPNEmwNdAgCeE/8AU8rll3pzOrlfPRvIOWOA0w+J
	68ne08EIsuXNTIPIrkYBV5wZQX9OFiEUOLaAKtPVvu7xCHGFJCBiZP8rv+J/guWKD/vFtmmkAVS
	wbNA5pJeDOV7Z/X2xio+C6csGcmujno76BsbJYB1S0wz9g+D0nEmJNYajJIwVeYjGGLNQH7tkCx
	I/RhvBnZRV9ahgRPasQW0fCbS78uNDKC+2UAQ/pLh3bphnf/GcqEAySS3UoJMSPl5DCxCIqjvbi
	xBGm1OjmuCGNyzFeI56gHwbnq/s9BEKEbVZtmoVIUSkJmhDo1R2M
X-Received: by 2002:a05:651c:b08:b0:3b7:eb73:b949 with SMTP id 38308e7fff4ca-3c253b5a237mr75873181fa.11.1798790014634;
        Thu, 31 Dec 2026 23:53:34 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:53:33 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 0/2] rtc: ds1307: check DS1337-family control writes
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.44-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two DS1337-family control writes ignore I2C errors. Patch 1 reports a
failed Alarm 1 enable; patch 2 stops probe if oscillator or alarm-output
setup fails.

The ARM32 RTC object and AM335x SL50 DS1339 DTB compiled. QEMU/KUnit
tested a synthetic I2C client and called the alarm callback directly; it
did not exercise the RTC core alarm gate, physical IRQ or chip.
AI helped review and draft the changes.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


