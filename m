Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405700;
	b=B8iuSdFaXg4hQOhaZlavKnuruTSyCfEbzGHQqrwxgqA3ezvPr4OnIs0aexWcLNI0atjo
	 e6UN/gJ0R7MJEox48dviUEvGbBbABoNwY2tbRH0nb3QCOCfnvuXsPYQxxC2tdsUkYR11Q
	 omGLzAObZbBBXsmLDcB9h61uHT1m2rb7Dl/MZtW22Hg/h3lmXpyvNuTr/axSrLzwfBVwu
	 BJVrYgcV1rDahF9bMnLkC6exI9r3qHnOODerefQQx4X2wkxe6Eiy1mt3Uo7i0x/3P4GXE
	 QxwJgokLDZXK3RkP1uZJQNhBMaiGAHasM+8hDYGiFctLln+ZuRXpQrb0RX/jmxW+hNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	b=hIUUyQKT9GTSigxwXp5DQmY1QqkgXD7OZYHArenBF+2bP0L5GkdKMuPeHT33PcgI37/k
	 ZmafjTpxmrWHbUygczOzZusQ+M8YYoF8HGXmkukUt54OK6FC4xpEZ3N00PDhM3jfheWd5
	 47xxzv9dcs3KIZSj7+24kaLf2WeN3e+6M0HWM+GZGw9eGd3mchgD+MAt/lB+HLq7sAw7f
	 iikPjh30KMrwlGLD6LDQAJB+fgUP4JxhuyaI81k7sZYGLjVi9Ko8tW0Go4T9R/d3k8GQM
	 rZ7/z/S7WvWnnhcM3/sC4mMCL6YA0wfeCmpJFZ9wQ7G9K2OYVEbxI4xQ/ixhHpcJnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56349606A31D
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 07:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56349606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Q6Uf4UKD
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7666B3F798
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 07:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797405697;
	bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=Q6Uf4UKDAO2sk6ZUzYcRylH4+d/sS/NXoUaNBB5IEFsUmsKfQPbs/e/ArdzfJ+6P3
	 M5SL1H3lQ8Gah3Ku1Dmw1CzJyaS84Lyk9jqIhBb/De2ybgWKK0QaSQZL+GcgE9xuP7
	 ZA2iZCB1QBiZkVel/z4XwAHKKZaygTFH/Yl4gPSnAi8ugGGLjMCVLkKtmdxl0gEDM9
	 48/EUhO1nffQio8to5YUwPt8uuC7BslG0KxujI9ZZxhT58YRqUoCTH+AwEw0TJNyaZ
	 48+h4vIPVoocP9cmeyFU0X2U6FWIQubNZ9ZF47Y1xHWtt3ZlmQSfeZzCVmBppLrx+K
	 7eyS7y6ndyEB0GrnWH8rmSAaawLa2ylIEg8HsakbVmp3MEycR2WBvNnz6+3llRg28s
	 72WsoVZhrhcEWmII+d9ia5QF44UhBZdpIVuE/4YiCYaLnLI/aoPGkexkd9yd5w2FzB
	 gk/oAWiSDoNOXvnr6yXmkEqz4GUPIhRNPcjUqkulkhLaqwZioRqmlKE1KsHFFFesde
	 95QHhoYttNFrOWOLTqTGku29CPYF87wngP7SD5R3CcpfmPad4jXEx4x2CbVXRzZ62G
	 ZRanndfLZ6oJqPkYjhVaFibQ0XfGlk+9sx5vDedEg024u6OhJ5tIQDtu9GlKh1zzCG
	 UUeM5D59BMn6GCOlLqJ6ch0w=
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1577302a91.1
        for <linux-rtc@vger.kernel.org>; Tue, 15 Dec 2026 23:21:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405696; x=1798010496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fS2v4t3S/+o/vPiD6xVLff//mJ/GKxBqqt11KZo8HVo=;
        b=GtHrHyMqMu7LLt7jPRetbE8JAqSMPPefa+dge/3m4KczzFU/mA2xZmN6fw9vQ0PXNp
         Uz85OUjZKpInhrKKtybxliyA6xfrLwPOJhIf70pioqAR+8XxsSaWeq1DHRhGxP0VeWqz
         cUK6/L5cUVyUKa+cgFOzINB1Dq820pI/Y/dyASbTyZJjck8BE6ck7gPHUXx0DciJkhpm
         pu6R0Zx1LtanQ17SBGKGYCuJ5AiGJLlFgp2WVIS+QsU+A0AM/wFiMmFpGNMlddMBPd8Y
         GDMZdMpVsmtvG+SKb1DclTfASjnjX6hjwBawFoR9k/nTwLYxeP5303Iqw2CKoYLSOuw7
         OAuA==
X-Forwarded-Encrypted: i=1; AL+hErHyTaB6P2uZ3D1LFib0wJGJKNv1ya7ZmJBUso5RsATC4xOVpATGXRu1CAW9+K2nwU6zjoCLBOBUBi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2Awf7+auk/YjzYYLNBFuW5n+UoHdzT/MmMg3m4N3Jsw2D1s1U
	/2IR1wNkgaJqsKVCKIa3EUmoSKJ+tU3hh1UA+mhQtRwRh9vsEuOgzeMZWby7k1FPv/iPj8Rkzhb
	ceFd0F2C3GyTKdWooHpx6ed/4VZVBL/UbfBF/ma3pIofSYJYzi9DeKElUMhlbPSxTgjXlWgrGFn
	TS7oY/ikV38w==
X-Gm-Gg: AZFdTZfSREHuBKxL2USSDu5YDUFhEgQOLlqtGkC60wVvhodZuu48efHHrQdgWvqsmnX
	yHJkuFrfNYe28HyZ6lB+1cS7tqG13B08nVwkjqzmdI8bq+FEE8HSgco7qfyEqRRWmZiocgZT7Hn
	PiM5oHHkGFUSEXeR3zaDcCM54BKn+AEYWj/u20E4K9hryLK2Tj8tCdBYo0S+q5xUAImzjXhMqAk
	E+Uv8RNGYskcpVhlf4VD5DoIpjtKhcaohAleLliaWRcxLl+xc9qbAjHXe3oVmOOupzzG+Stasoy
	AA9ZtV4zmC+uvv8okmBH3VLjmZSzOnIuues/nlJwkm6rFq9PL0OZ/x81exCwRnFy3+SZ2AR5hkB
	ZeVOJM6tJu7uvlOGrzmCWmkpiyEOHN0M+IlKjl2dAqqn8jqClm7CtmVF+fRQPhE7FMWJW4Q==
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037441a91.56.1797405695984;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b8:b407:3e2 with SMTP id 98e67ed59e1d1-3b94c9d3383mr1037414a91.56.1797405695564;
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
Received: from ZBook.gateway ([123.208.39.53])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59fe63sm4045020b3a.51.2026.12.15.23.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:21:35 -0800 (PST)
From: Changwei Zou <changwei.zou@canonical.com>
To: cminyard@mvista.com
Cc: alexandre.belloni@bootlin.com,
	changwei.zou@canonical.com,
	linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v1] rtc: m41t80: Fix the time written when kickstarting the oscillator
Date: Wed, 16 Dec 2026 18:21:28 +1100
Message-ID: <20261216072128.1787446-1-changwei.zou@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
References: <ayFK6BB9Hbd8AN2u@mail.minyard.net>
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

Hi Corey,

Thank you for your review.

I have sent v2, which writes the time after the oscillator has been
restarted and OF has been cleared, as you suggested:

https://lore.kernel.org/all/20261216064220.1777049-1-changwei.zou@canonical.com/

Kind regards,
Changwei

