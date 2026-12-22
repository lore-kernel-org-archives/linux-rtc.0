Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937394;
	b=eO7zdNTtkFevtv6BCrKPX0EEDA98MDJTIdRX67u7xDAbO5/UbEJ/Yq3eeeu/FcBaO9vN
	 waUYwjLfvFXhL2KzOe/h/rGEq1LRzfoo36Z3Lq2wtzA6vgdHjsBhJ9ZwJnLzxAwUBtl8V
	 KM2MFAD9CNi0xmB5D3xPBX5GbCgbSLuFGhETzD/kPAz/5qu5m/JS3GHlmLNZ8cQ+QMtuR
	 B0lqrh7/J3YvE0nLgtgWb57MlxWbOusI91LT5x6uqeuzl1GLemVk5w7P5WZ9Atlmarjj6
	 VysK2AkC86HaBrqBpkKmga0moYfjmXFQLOVOChO+YefQaIwBqXq0xmzDj+oZXUKO2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
	b=sjCnnp/LvOpoXiRdrflsACaIphIViLfFYz0GU5ocdYB3ahQP8Yr1sDeLMhkdJZRd7H6r
	 WWlYe9YA6lFzqgL28sEpmrY5RinI6/J6E8rWuf6zja5coKtfjuGnV3SBwo7Vl+uP3gssM
	 KrvhxFjIRbYEMEwrwWlSS95PvCczj/LvTaAo4kcqGnWrPUzSMDD8tm7ms/wTASvWbTSnP
	 rDXRIzU/aHDQ0RVhcZ6FoRCAIAxQT6BA18MWlv3c4FwUgaPMfyJKHF88eJe1GKPvmgRGy
	 YRnHqA07EFPfJqIYMiNxdOphBTnFVp3ri+3AaJ2S+/Onb0t+F5vvQPbiC/DWXjJ5gYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UAdMFmiT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF45606A31A
	for <linux-rtc@vger.kernel.org>; Tue, 22 Dec 2026 11:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UAdMFmiT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so7052275e9.2
        for <linux-rtc@vger.kernel.org>; Tue, 22 Dec 2026 03:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797937392; x=1798542192; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=UAdMFmiTVz97lBxy3IQymBeuzvVNknFfQeRRAu0cztyJMkkTPr19bIfHLRB4uDQ2JX
         GgmWLEeyNGSIS4JccFxso6AeLuP3Lf6IdJ8VMnjoGB7Vd9NvJAEamsrr95FI8ilu8NiU
         yT84WVEDiD5bikJpi47/PhQDWNvdoXnVKQ3Q8ZpXS4SPvErLSUMsVxumsVDp0F5CbBlO
         /NtkH2wOEZ4uvvWzd2ifdoJLOY0dHZl2rRhCZYjwVm9FuxQg3tdKQTjP26Jc4VRbYSVM
         tup2Ia0G7WC3WGJ8O98GQUbadKZWUtixzzaaA9iI8vq4xqNW40sMVulsyhhF3CqDWbev
         poDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937392; x=1798542192;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=zra6vBfe/qFWLVuOsuzmihGOwIUT44BUWFIuP+ro8lZX+TTA3u6B8DsbE/8mpzL6li
         XBSSfdTo/BXTTNLpEQB3Vv1Ay4tmNHVY4pAM6VLUuC5odB0rT+PHpsmSK7h/KDvXB1/o
         sWGSs7KJtGTRFC6xLTTBb4Q6XhP149Qj8jT/r8bYD1PPw2m++WUn3lt1s44ehZixP1PF
         uqwmchYKAOLvncoiEI/z99JiMX1UzhnF9EiRs4A03BF5bzqNJ6ASQrcIvGwlF4j05P89
         ZNeCEs2CLKLr19ecvIwq2pkV27L7kXO8uyQ3u/UyvC2dPNmkLTDk/Syh7j+gFrhT7zzz
         Xj+g==
X-Forwarded-Encrypted: i=1; AL+hErF7s568e0skpQ5ZbC3AOYDjr4t3riv2KpXEfog7mo7sDfvO061CFYJ3jGk3wthd8kMrgwvqhTgUeCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELSHKQHmypvzK4Ex/vYY4BqNIBbqfW37HA3MqNFEtjo3KoLiYy
	DLFeyIFs+jMXKU2MixefPDrxsIRhKNkb+n2StnSXQJqFroY8z0wJF9O3sygW5fH0pBo=
X-Gm-Gg: AZFdTZd/cIT0DP5eUxRR+8C4LaGc3552gER3bO+X+l4bJ5gbqFVf/mSQilTu3wN+DYe
	LvTWNO6aCXyi2EsmZeAJlB1lvY3xGuwwgAPzDGetpe7cd5x5TrBtgn0w+revZBum6I9Wr1uDgmE
	i1BzRnOl7GRYb//Sxx0LM7Yy8NdpbaHLtzfdCC8VzO290LnRVpL0cr9WpV+jbZ45NEjtypO309N
	WQpPQexvDXaHKikb+pRDmaevsXJKvwDA48LU7zioMRXJc+Vxv72GT6kzgBPmbJ2DDmlRC9r62Aq
	hbPF2oX2O8I9PWLxHos2irZKLpYa3jmPwwP5GOSR9IBN1pYn7FKRUYZTK40K9Ds+X4OtDdLaiJ/
	CdyZxz5GyXGcczyy3bdG8BcmOXdXMjga6/LcdQsOKj2tl6nmjnAPO8R4Ov16Y+maatbE10zNnbD
	QpQmUkij1PnnzjmC49gSZ0UAoYXMKFBP/I+fgM1pjUIBubAjcMGm9QlyIRZsElil6eRdhxXJmhW
	HgNWSTcgjp3jJlH/LySRAkPVZXGJv97zSfJOaGixq608xq47NtlMmQAv3YyqRVfXXR+eVnniknr
	ZdyT/eaVjk5MPS4D4X56GQNfOBVBi0tgihK3EqOnaTTFNks=
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr27633735e9.14.1797937389364;
        Tue, 22 Dec 2026 03:03:09 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm217394625e9.4.2026.12.22.03.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:03:08 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
From: Valerio Setti <vsetti@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
In-Reply-To: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
References: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
Date: Tue, 22 Dec 2026 12:02:57 +0100
Message-Id: <179793737771.1530479.1791821394081983382.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=635; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HLkcaL8fl6EF1GX1mh+HVIhM+w3CChipYRyz4nYpvAM=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsqWOmjkEgSUjlKn1PKzB2mWcXX/ijwKyep+85+/98Itt6wR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsqWOkACgkQ3kuTbdE6AQAE8gEAzfIB
 bqf52ItnMixjzHfFviK4XvzzzvCZn3pZY6CwaxMBAJqYkmVoiHyslydON3tZo3dfSzrTkrjUpQE
 zhQZxjKQG
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

> The firmware of Amlogic's system control processor wakes the system the
> number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
> it at suspend only, so an alarm set before a power-off, such as with
> "rtcwake -m off", never powers the system back on.
> 
> Arm the alarm in the shutdown callback as well, at power-off only: on
> reboot, the register would keep an alarm for the next power-off.
> 
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>

Tested on an OdroidC2 (GXBB) board and it works fine.

Tested-by: Valerio Setti <vsetti@baylibre.com>

-- 
Valerio Setti <vsetti@baylibre.com>
