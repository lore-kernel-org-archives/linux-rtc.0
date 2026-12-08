Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=NdMwyPA2Y116Ww2gslKCS+FMsx6zWsXLUahnADye1iykGNKdT5xnKeK2qerVtOfJKAX5
	 B61Egg95T/unABc8LrMUoFYiIJw6UHtTnYHEB+6HB5Y4ILsGgX+eIdjLGcrilbvzgM9JD
	 1GwyygrjhDR4vGRJKly1sEilRoR185z3tDGiUIY/BJKDUVO4dDQHtgGGPNHKcEWwwoxuT
	 A8yWyzHbQ7BO9xMzZn+d5hj3/1Z550kDBeRddilGm93EdgHwVOeyM0W/1NUm2PPu+maG3
	 CxMDNJKPnD/cNqQSAbtYN2a5POdCl2JyEUuf5qlp1zLYwEP4k/Maf2NMkLbDxnYfFjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=ODt6qpyQyiEPPfzFvFtgeq/rjCYBa/N2m6cF5jPnoSEMLIhqxKhi38jSAOVYwUZSheZE
	 FJasEWHft5sQl7rbXVZEdTopqclR+dG0dp8lcXztBAQvFrjbfkbVKsYtC7jzGS5vgL2vA
	 HQCUvrStmkMomWkb8oNw0ZrB9xcOKTB2uruzOMEHUsiyB46ykeQFEMaA6QXajFTu5JDPA
	 zJ6V2+KnIMVoZLOc2FJPzNwS43UA9XVQLFa7VT2nkjVQmZBhx0OzYt0ajMhX3V89W30em
	 mEINVmp4ujQ9cX9YD/MD6MQIc4EUToKQniQnG79w9RjeiwhWsRb7Jrg5k3Y/PHK+5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F93F606A330
	for <linux-rtc@vger.kernel.org>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F93F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so4375524eec.1
        for <linux-rtc@vger.kernel.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=pVdr7TWbtWXQqI2/muoe/hC1NmBDrtcX6N3w8WbkoVuGEHhXXHAfODuMnr7LS+c4kg
         rI02arrb9u8BOVmMMiehcfRoVPqrQgCfp3BzQmXsxV2NWEckaehemdexgf7eXTOUgFak
         6M0eh4RGmqFsK7dS3y0RkaQZndCmT+zUQaJSMl93yyNXH5kuGtS/tSFDxD85dxPUJr14
         CG7CBBWB/G/8LRoSyOqB2EKsKk0d7kYtxZonRfdLbnAQW2zxmj2HNCSn7MxsD7/y/NP4
         iXQcmtYYYTnqmlA976vEpjuL4cSUENbmMfnVkw4soEVuRFyTY67IkOsBinSIN23XlXlX
         xA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=DHLiYrDmxpb7dA3rONHh8GIaoHxE7IB9rLODOev9aQCuAD2pGLQUAu2zpmdafuN3/R
         gpJ0VwHanqREH/S4E1V3zW3wvV9W1KoLSdnQXKwpjALv5uQ6ou3wipNjC7j45z9VOdHQ
         RnL7A6q6bm5EalT+4cbGxHblPEODgebx8kr5VYSIx1VbSZhI/6IMIKo5STSRnwVOYGVm
         5ZB8CQTLwEyn/zAryszXH+qkv2VxN1GNs/tfaHfWIyF/nZoK7xqaYu6k0Wej+pTR8oHL
         BLozUa3GHqXkLrCpkoZba2fKlsLQ9+eIfcaIbs6Y099ytTckNm583cjZtTkM0WdbHP9v
         hKRw==
X-Forwarded-Encrypted: i=1; AL+hErGaC2zLu0wqTasZ5dDmvQM+Dg/Z7iGFc+zNry7aJBNrKXsrxHN89mdIXbJlKJf7PNvk5Q08Hr4JfZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Sr5Dk2exwzZjqlR7YcBHoQ+XBdAGKfPFGvOdlbp7coNJxTWp
	Ej8pPsOXnXXxaNXPb0gROpxtx0HdC6aK6wZY/s81WiDEZCSmy+uizKA=
X-Gm-Gg: AZFdTZdJcLxIVubK84msBKfFB7kPbmBd3rZcVBO3u18nWJs21lNV+W/fkOHf5Dddxtg
	Ugd1s1L+05uueg1HWWnziPdqGAyH2C91Wu5a57+b4sGa0Tj3JdkIf/8W5Jf70+PLuA6dZFTR3ML
	xsk8CxgFQdbnfWp0Qp8cPjZeq6WzeYN3CcY+3ApxrIv1mHXg+JIPHrp/Z+M16JNt2iec0lAnSPz
	n2HTnwe9vjkV6S8U0tPEPt22jOnh5Q8Gl+XxzaRtg7HLj9H62A5r6ToHw2qfbQ/BrkH/ISed79s
	fCogvfelxi7QbUmvpU62QjHJdP6v+7BZqb8o1ZiiiVW8U503RunrfO7lfrwGB63+l4RHjgDE0Cr
	ZRlNNENqraTmaEExVU6hUFb2+gb/9zIfPBeKzHlBvOfECgn+AjLkTOnPlrkSXU5NBmgfvgry5de
	I0TrDTYzJqhjN5+pwN6JoJvXKGrqVWERsLERAQhgh3XuLzpWjxczD//Jk+5/adDHkB/NsXrCRxo
	LZspHyZx51BMMZczeL7n/A3qvinyfV/jaGMKMBbJQMYZuhgxwIH/qMIqbrncrEr1MQRf/UADvdo
	ut+ojIlr6cpTF89QXt4lPfe872opG7A+vHNuUPTnNPq1wpVwfIBo66ZuVKF7mT+lKB8HhaEET9f
	v7fGLztplyco=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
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

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
