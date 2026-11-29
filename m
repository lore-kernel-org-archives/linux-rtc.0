Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950900;
	b=vXuYiztkUH4QEm+6wkcPE5I+ooTytTSrGmOF2DKjRpP04Q72nUF9Cua4yf3BeV2yW8f2
	 94XElwieOxcKGLhrpIUDqa1x1mbbXzk0lgZKQuHzBknX2NsbZksQb/Tg4gtX9jtoyXQAO
	 alAUGA4GLqFKMmkHMoLFd17gXHR5YqaxzRsK7iaoEJUmjxR5ie73sxzSyF0e4XkKadVhl
	 ODzh5WCvSbfsSLRP86Oird25TrvzNDQCZ7UcE3eU2dAfWqsx2t3rAXku5IhgZGGC0i0+s
	 T2D0ZPdIfiRC+PdxEZnGXDqfbQ4uSPE3T04uF91DMOWBDu+O6grRYWYcujKM7e28ThQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Reviewed-by:Content-Transfer-Encoding;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=uiT5nWRGe9h+0zqJhQy8TcVU8pNEBikTV05I8K/tWdd9yggEFUoa1Qs4nvkKSvTBdi7d
	 hfN6UQ8WvM7S+eB4QLFr2rJ4AzkPgCnSGmkHrskPW9d/aoB8IkqZkgo7VtR2M9ths3jKh
	 qrRdG0J9hxp0LAHbW55yhW71DbhihQLBn1p72UWQmLM0XfzkMqkYFSdsZNsvS2W/iblQB
	 UphofmzSL4myOW9hCKvWL2JhVeusoGcN8CRK/Sj9GXwmvci7B/OB+4lC/DciQPH19v6UR
	 gyarV7Oom1I9OxCKt+f5ByEhBaIjt+ncfRaYI/D+ITo65cSWMi38k6TxqPx1O+4Z0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG4t07SU;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C80606A323
	for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 11:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C80606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xG4t07SU
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso95134725e9.1
        for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 03:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950898; x=1796555698; darn=vger.kernel.org;
        h=content-transfer-encoding:reviewed-by:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=xG4t07SUGyoRwagfz1aHV6+jiqj2LqwjhtiCZBmQ1I6lpS0rj6xNOCtFY5cd2sqTnh
         /FlZ7PQatYl6k7AKfLBMdaIZU+iOSkkCQRcz7xdUbUymwld5+NWzKMJGqiLWIJ7dZxWe
         CH5Hlz2egaq7IINCBtXwAUamYiLeEK9SiUdDzIAyFaFMpEpU2ej0kOQTXiLewaS4grMz
         fPH2ZRm+NrwB4FyfgVKYt6RgsoV+o+VTzb8NG7Pq656Gq4x7qGPGSBP9SY6tll30UiZi
         LxmxwKJkSNXu6Tk5tfb0YQ9gOpJvPihPzbQWKR2/i2Z9haEo7Kqw7mdf3MB85hQFYyKQ
         otFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950898; x=1796555698;
        h=content-transfer-encoding:reviewed-by:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=uZMko98IRy4cypLk0F7w/CT+AzLF7pSeabyDBAWqXvSk+0KSza/SgoRW5LzdmKZZpG
         dD1nQki24VeYQqkZRwFTclLLFYkkwNKkPv2e/7DWvqvbKs9zk6A5jmyzwFanA5/j8WB8
         DI9Uahh+iuI8Lj/luCVwDx3TzIGAhzhHLpyD5erKcHl9aM3i57h+n8QTDWeczlphzygE
         yN1WqcsdUdHOaWJukkl9MKgoCoaGjRUY+z3vEFIcDnE5rW8jsDY/yQMzJni997HIfLqs
         3gZI6k5g3bB9OE/uLGNUZ2mrZbrBU6LieZEOgvfv+iDKpobI2yBv5iCkCR6KjF9FPQmk
         zC6Q==
X-Forwarded-Encrypted: i=1; AL+hErHtQhxBC6AW92FSww2+kkQ/g1ey9elvtIkp5WN4zisSNBbQkBzYvubDJNo4NQ/T32XClCCPh0nYtew=@vger.kernel.org
X-Gm-Message-State: APuU4Z8N4AD9RanI7WH78CRfof6pPtJq1lrQ98lajr8ixemgSuPeqjIh
	35pTDGpeJkJ2CbRVWtbswkTMQ09T38nRUPIIDfZI4t3UPFOGo8Z/fPI8
X-Gm-Gg: AZFdTZdra/Q6JN4FaPKSvH4axY9s6eLusG/yd/UWh8uIMwMCacr8XQ465i16MB1KHm9
	f9bV3TqXVtLHdNeRwYMD8wGsfBMz7LxJrFN5XpLcM+2ed8gAih4mp5EH0fLWfP2HT+IKHmXnlnC
	2ztrWIutv0xh03MZh/ect7dH9rw4JoIa62Fi6LkptKMihKEXR7UxLCZFqtzaox1wXyYY5DARSfI
	jSXjqeG3zveTO8xyXiDBhuZUtrW4fg2k2jezRUqFigL0RqUrpa+vG5k+wjOXOVoqe0TedrKRRPL
	UbxPaLRFN6YiGz/eRSd0tFS+HZN4ddXDO4jfaDElqGeaQMVuq97f5wlEqJ4kabV9up6Dft7r6WZ
	eHtxKQ3VpqF9PW61l6ZjrG1oqWh+UL1UeEr2nPdBlW0+zBt19uyVMrysXsSHwnClU08Yvf3rrAY
	qHfMon715LNYX05+8inB8YNWsmA9atgcVwMdmCJoL3RKvt9AcxNYEGTGE0U4QtuBhJ2Z3E1RNoe
	TXfwFKGfayF0F53seBrsEofw8NFmVNMn6AhCsg+dwr/QXly1+8/3gIew929HEFjM8LGx1oxg2CV
	FhGLG7GeedEJ7UFCYVzcI4/3GPn/WLs7VTX5qbdpIwKEQYDhStQH3mXHf4Ty/t4YVAlbuGlb/jR
	cSVci4gIRRv7JMei90914N6zcCfa+ksOX0qFTbI+C6qn4nNmRzu2A
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr614614075e9.16.1795950898032;
        Sun, 29 Nov 2026 03:14:58 -0800 (PST)
Received: from othello.home (103.153.90.146.dyn.plus.net. [146.90.153.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88f148aasm341626375e9.0.2026.11.29.03.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:14:57 -0800 (PST)
From: Cassio Neri <cassio.neri@gmail.com>
To: thomas.weissschuh@linutronix.de
Cc: alexandre.belloni@bootlin.com,
	cassio.neri@gmail.com,
	jstultz@google.com,
	linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	mlichvar@redhat.com,
	sboyd@kernel.org,
	tglx@kernel.org
Subject: Re: [PATCH v2 0/4] time: time64_to_tm() cleanups
Date: Sun, 29 Nov 2026 11:15:12 +0000
Message-ID: <20261129111512.23018-1-cassio.neri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-time-time64-to-tm-v2-0-117cf8afebce@linutronix.de>
References: <20261123-time-time64-to-tm-v2-0-117cf8afebce@linutronix.de>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Reviewed-by: Cassio Neri <cassio.neri@gmail.com>
Content-Transfer-Encoding: 8bit

