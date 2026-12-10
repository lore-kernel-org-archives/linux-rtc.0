Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891698;
	b=JevUtIrRk+/tJMuR0uuRNAIdJVx4tzETQb+9DnaAc4tdKm2xVQgAQPOJHdh0xONydsCq
	 QeaRX7OXZPFM3DTBWMUD90PoQhmhHKhxQFtlawMUImvIaVNNgB08A9LP9YYzysas32oKj
	 zJfCL933wxdYET/uGLaG9QEAiTV8/xj16pdiQa+WQoPNvINaboylskRvbmRcCYz6PyWGK
	 9wFdIG4WCk77WxbCUxMpcZI36OpgNJOH2bPLG1HP5SNMo6p0gO505gaVmyqU2w1qS4fAj
	 3PAneOTwYBQZPA3KBpZG/uEpMBodJW29fl/VUSYjTP7JMIkFa0yoegDqpDGzjwGV93w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GhWwUP/SOjZ80BbvvOzo7+o+HrWvXl/51f/+iyavN4A=;
	b=PjSNuM7sY7D7VMCuAChqbb++gAJdnKSpcxPmwk+EgLOb+5AxiwnnUV8QuNi9EbHWOzM5
	 ql8OlSvz8uH/LCxDpmwmrqx4psEpvIj54+TDGEV3adPMdDVJ59JNzq2ye9EVzBRC/mbb6
	 dGkUb2k/hE1C2kFYEvgYR0BDieAIfhdvJCGKEW7BQgWljfg6aA0cLOEcgXJ7vKJFCpwyO
	 kHyhs5wTwR5S4QGtxRpT1zvN75LMu/mpby0ykKIzxnM3tmPDqJs2WyjbfgdnBlF2Ad9Gk
	 5pwZYErTUD1lY2KcKIiz4p+Ce/AhOIzDj/vYQpJs7aTSG4XEhUPeR3KMqp0XCbrCqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=St3PL5Rh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7674606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=St3PL5Rh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37C9F1F0092B;
	Thu, 10 Dec 2026 08:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891698;
	bh=GhWwUP/SOjZ80BbvvOzo7+o+HrWvXl/51f/+iyavN4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=St3PL5RhkgpCYx9pwPpFpc1cEYgG45c6fJOXX2zRjAl7VnMHTm74qT9JpXjiQi7HV
	 iqZAn+opRAImex4rBQgjL5qOisRdgNmk4EeJr1/uKBgA99DxgiFLFEGKhKF86WAZnQ
	 4WZusEcAFAdg43jcT8+YiENG14sLAjmoM/kzkUbpJRrxx3NT8CD1JBmJ0mqL0jrKGP
	 OZEIkGmDblbxaKwTnGBgUhjP5sc4W8El6b5oDMarjtR5yKWgB87lg99FHLBXlZAOAV
	 j58jmz6JNZiA1ifwcRW1UsBZU799k4P80rHp4GBS0OS2u9T0EkZzexxYkEWtUeGey6
	 oVzYeIU3JvmPw==
Message-ID: <sashiko-outbox-260537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: test: avoid adding a pending alarm timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261210082458.34924-1-zhaogongyi@bytedance.com>
References: <20261210082458.34924-1-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:34:57 +0000

> test_rtc_set_alarm() arms the alarm timer when RTC_WKALM_SET enables
> an alarm. A subsequent RTC_AIE_ON calls test_rtc_alarm_irq_enable(),
> which adds the pending timer again and triggers a warning in
> add_timer():
>=20
>   add_timer
>   test_rtc_alarm_irq_enable
>   rtc_alarm_irq_enable
>   rtc_dev_ioctl
>=20
> Only add the timer if it is not already pending, leaving an armed
> alarm and its expiry unchanged.
>=20
> Fixes: 8be090299402 ("rtc: test: emulate alarms using timers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210082458.3492=
4-1-zhaogongyi@bytedance.com?part=3D1
