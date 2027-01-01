Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789944;
	b=FgSHmPXMHeBGu6dBVH1qnuRll/MHfDQP67t63sfCi4t1LBy7k1ZB57ulIttNv68lhEkH
	 kvMXCyhh6Ueq1mZieqpcjj4+cwFnfRk/SAchIiZXwicRZAXxgRroYoYF/uhcloEM8CO6U
	 7qmBjK983A9hL3PpGD0vcaS91O3TiC+n+0tbgWbTmkTdzt+Rp7ZDz1uTcFyYbLZ1w1nMF
	 uP8iriNBayYX7BLWwBC7SOndoh4VXAFwsXKgYEQl1eq06LJfu++bLf7+nPcJ0iBmJXfZF
	 5Tgo95/FYFBpIKlNwR2g/r+BN4N3xCzfRZq8gV3cI0hZmlbE01psHrOwBMlU4ir8Ifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d0ehPvuoS7T7Vo84OiYchil7OCg6FXLzxoDON4uXaLU=;
	b=GdFwNia+Pbw/90dpMCIlR5fMPbtEcCrDK/AhglVrCdnP/9iBubK72k5Z3vnGpgEJKme6
	 eT/sPXuyYfuP1bo96gvVRC6i8dNXv87NukNgXzYfZ4qHv/Gv6VIQ8zdcqAl4pB7i4/VXz
	 Qpr/j3QasTdbMPxm4V+CK9YSGqv310t0JojhbioEHrHWhGfhlwKsd8c1/s/W5Gj7bxLtI
	 mxY/aXxZdQjvRZoMWfxI7NS3jqR6cbuVJuZRRhWntm2Dhb32womQZ7s8EULolRrtwwmJu
	 MzHHpoDnnyCPW1TyIJI8U4yqp5dXkNCwiEIZkKgvMozgK/DTrFE6iFbVRjNLjEYJ87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtXgcDdM;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB04606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtXgcDdM
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c56afafd76so7505123e87.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789942; x=1799394742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0ehPvuoS7T7Vo84OiYchil7OCg6FXLzxoDON4uXaLU=;
        b=jtXgcDdMg9utBIdQ8jFbktkipjhxnt/lBBAjPwzb9iD8cu5kMmNEPLn4+KvIXarYbX
         wfUqPrXgwTJgFMpbMVFQ5id9xEs+T/ltm6cErUw8jAhFcxdMEltoWDQew+VbQEzwQwqY
         M6XO8Td/CnB7yLSSBA19fWY5m1Mu83NO1Fj/b+mxb7Oln+tkGLcbbsh3An8/ZVWa/LSk
         QeR+MTOgAjOMLnmYnHrdsCfR+AKW1n0iHqH4M569Sq1yv+UyURgcy1GyMX0L8V6fHim6
         f/7/ENKiWTWT0RwuRFU3YIHN0gaLgMb076IiRBsZohTTBABAGtUOmLH3PFK0v7YYJ5X2
         yf3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789942; x=1799394742;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ehPvuoS7T7Vo84OiYchil7OCg6FXLzxoDON4uXaLU=;
        b=2ug+H+qgEu9L8a1VoNoLTkrGINlhYWpuzaEGyy7IDYmQSs/cVONuMEvHirEuzIlfYG
         ysRMzgFFoRy5AYIQjfL9ruFMu5QfhRu5mfiaBMwG8gqzISjrXt178CMtGLEzbFDRfTS1
         wVLaGnbv3UPbliZty8/BnvkU7VP+dM7ZKub/piYTCW26uCacbmIzyCS8NE8pomvbbZx+
         8eq02qXcPxW/BOjKHr8Vzw4HdtQEigXY5PkUGWyVCKt1qWtA/n7f3Dbt7OGMDcWp7lKE
         ZZvKXTgfbgcVsILaok/DFnRgf9ZC99XoMEqdD1ZPuTuvyulfWj4IyUAq4GMtK0mLV6NT
         b+JA==
X-Gm-Message-State: AB4q+uEuemPGDRortgy0BgQGV21KtgAhU7ojwwG7Q/3EI4YncJ4Ps1fS
	lwNGanMY2Gfq1k6zOcCwmQCes2CHO6u3/7cCDhPrX2X8y3QWFeVxTcLv0Mw0XhWHnPyc+A==
X-Gm-Gg: AZFdTZfzBa1aWMiLDdx5CUhtVnocRmcjDncWUQ7dFcu1iBZBaZCN4xPgkRX+60BcLGP
	3Xf0XSziQ0/TSuammn7b6ePkcylab+PnfcFT5xIUxGCiAnt2iImsJmZ6o/ndbIhQ0Q6rBHiZSN8
	//i2XAJ6i7cIwxqUw97B8uSdf2iaslY6T5DoXR5tlp9q3NOcssb//oXETy543BWwYvcIu08/T3H
	gEPQiIprFhs4xBB7X1k+D1H/DM4SfejM5XFMOm6s4+XPn5nPv5IS/LsxxvZIZlUZ48NGHONDGxb
	MT+VucGifLxsUI5j4A59CRk5u3b8/fGp7R9mrJ0xBywBvW144LdsoCZ/Iw82rmWH4ATilsYmDe7
	4dyfH3sJh/Kgpxj7wh4/zpduCr8rb+Be2uieJpDHmz4LusW78obXRB4fYA7CtJI7v8Rb7oL0JDN
	FuGBJhW6JVMSeo0MSeXHyATyfgw9+xkkME7zmZO1ZwQBJRQfQH/VWwvcMNL0nDiEw4/XiGGbFu4
	v57wpEOJUgOup4xsPE0/Fm1Lxu3G8sNJBzDB+KKSumqTgBrCle1Xm1necpCcwI1pmZDqVRRsJbU
	jM+0ZxDXqItvQNw0WnFx8LgFnE/Pbfl/i21vT6I7h664lf/Ahso=
X-Received: by 2002:a05:6512:3f14:b0:5c5:84cc:47c with SMTP id 2adb3069b0e04-5c59ec1f9c7mr6326843e87.20.1798789941601;
        Thu, 31 Dec 2026 23:52:21 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:21 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 0/5] rtc: recover running state after failed time writes
Date: Fri,  1 Jan 2027 11:45:50 +0400
Message-Id: <20270101074555.7-1-liu1298662399@gmail.com>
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

These five drivers stop the RTC before writing the calendar. If the write
fails, a clock that was running can remain stopped. Each patch attempts
to restart it only if it was running before the call. A partial write
can still leave mixed calendar values, and recovery itself can fail.

AI helped review and draft the changes. QEMU/KUnit injected control and
partial-write failures; no physical RTC was tested.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


