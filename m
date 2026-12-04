Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=o48y3YrrzO1R23uDxhZDKnb2AUYzv2seQUEVOu62Gti0TdIq2y4O3GRsOUyw+FJMofH6
	 wY38uuS7q2I//czBmZBVSy2GsMB98a6Ia9b3v9nL8apEJCQgbVpIOxDJbZdl5PcDMb61Q
	 977W+nZWYPxfGXvcebBFdCUBIlHr0SgeQve6tEvA66KWp0EGg9vQkHNiJHSVVSSJYCV5Y
	 Qt4dOSWM5v6ubDqjL8Hsh56uz3WvhHyfWemQFJ0thpRayk1pJh19jAzD/A2mQi+EfJYNR
	 28QScy/wl3cr8KneQ4ivkLsnv59WzBIDfhimAazR8c/QwOENBbnxRcWS2xU0s7AtDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=xR4/Cls/WnrOGGjeN8ZwITRl/mBEpRuNN7JJMLboTRwWRG5QynbXChU8qdh5s079IJ25
	 m0xynGgbNE26AmqCH5e4kkCHH4Ds5vewdX5Qk0xPZxnRTKWdcMEahlPHhzCyj8x2x7EGe
	 9+cPM+OYpp69XgRg1fV/5qqhqnHJcf4twDAONZd2R8xpoXk5UNaEUDsoxT6y8upGNh8zQ
	 yDIzRisGwBDRzfhCwrhnIL9zzVNdz/hbI0GhBUxirkTk/9c6vj8Yi3h7vz08kC5YhVfw6
	 TYU/AEfIrwGn/VtUPh6l9WZQLOWi/4f0uG8FCTO1wj+Q7JcjZPYHgVXH9VF+bctsD6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B494F606A33B
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B494F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so1927574eec.1
        for <linux-rtc@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=2PzVINVm9eFhNbZdCk9h2g/S8wTi+9VrBuOgmyFbRxSh8p9VS40lBDoKM38EQdFSsh
         z3A5zO7d9QcEoaF1pDot8bkpFcYp3Pz0kc3K8OHQVqYcueI/OrVlQM9PXa9hQphLBT8w
         meUsnXiMxQqEhNtWiHUh29t42bX645JXnYrOYTQucoVTdMPxefFG0HzJ/z8kt0Z1Gkab
         n1iE1q5zxkcCH7bYFfzypDaE0x+H3jOz0MeSu3bJBE+n6mhCTE9P1eQzjQYZKIVhjFdB
         Yj40rq0mZmnGNursSgrltr6HHncDq//js84J6YPKciTa21m/1JKgmFsq413176zT8dz8
         PWaw==
X-Forwarded-Encrypted: i=1; AL+hErHwcjLfshU+SrvIOGFHET73/bHRM2vcnDdeHrUwdAe6vUEuvTtO/Dx79NfQXh+Dy2m5nBEkfFRPj8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKRk3mkl+UqXwH418Ia3jmgvIS4Tm5wU4uClq9rCXNo+WB6+Ve
	3y9V8Dzf4AefoCE57tYKcN+TiUKzVTvk8+pWbEh+APo6zy6tVYKv8Us=
X-Gm-Gg: AZFdTZf3fpdae9g8mQ81AWgtP16AMJeDJDMSY5YjnBerWY5Bj3q2LkDoafgAyEPwe05
	D9XvJB4v7fGVnhur1+clJ/NVQgMEwwNhRssuZml55v82kRi3eV/ZYkV0QyuHe3JT9g47fhPLgSQ
	Y2s+/JHn5KEVSyU6gw1krTSGgpHRhSnTrBR17hcjatTD854BJG59zAaH49A7FfJwqB8o5pmbGQO
	gcX6zVS3ogtNMIjOCxaTs/i06Co62H2Ae/CFO+0TXjDrjQ4g0R0Tt2wMwZku1kQzVW8l6CdQ95R
	vj1GorJPWQY7Od/F63l1e++QefhNoHMYkSD+/Ydn43Bmx9zB6mZ30TUHjC+13Do5iKYL84OMkT/
	78P9Png1uuPIzXC4rKUBf2VFB5rqFFOILypBgqLc8t06E038bhwJ/MNqjieAYImLu8r9kP3QKVo
	6KYWBx/SMjNhbagn4kLFnTayG0s+++oLR01o8g5w4CAFimI9ogKN5gll0MCQk0V0eN45ClcjdEr
	mRDKv7KHjK4QwzwSyx8fUWY3MSL81sphtdZel56Y1hawTW+109uJrAJ7ccO+IaW4YalTrhbm/Xb
	KZQIVhvsqZjD8gUiYkZV7LvkmvY0c1rXh1uXKMJrS0XFqUoKG0MaCsqEFAG9nA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
