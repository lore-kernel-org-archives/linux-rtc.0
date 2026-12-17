Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508831;
	b=4SzVqiLJ9fKqAVaxaZJDPBkPjXhYWUuGjV9vKpIRD9SrOamgwWQfIwliXnQzVjzrrgQg
	 uuZhurC50kj9JSWy2i9iXvfCdAncjEPHc0LQTNLANuJEaqQvujswnLGHnwdZ5lmIf8vWO
	 c2iHpB7jw1noSjwg3wBp3lPMikAJejej6rfrYpUwy/za7IyszlV5BrMT/cWlHG/kJy2mc
	 CGLDzvRLg6QYQ5kPYMy1Nms4cJmqwqyGz9zm9zuKV62+9FtPM4L18HlC5pqgf2XeSY3mt
	 r9s4bA90sHL/kzxBVcNSSCdZjNaYlcKAPNTG/GfNZWB6FSQilOeS+Vdgo1VVi/3sg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508831;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8M3molvOEesNfptQPRairzr1YRxS01QK6RpdMjCGZUE=;
	b=lSVpxJmETBKenE/gS9cOkLsi5051SpICZYiwncu1PJ9fXvWF3mFu1xDeDzUhBAJYg2rB
	 Lgl4EF4DMveY8CQFHT6XZ1t4HNfNR24QMJmP1Xc+z6zTV4wU3R02MARMvaG4DFjfj5cgG
	 IOl+ZL/H9FzENRF2HKfYdnEcDFMqq3NwzbNIbM4/zUxvHKelogszzN5zhCWvk/lpw8Q5o
	 sdFJJNWBoLRJHsgzrCNd9IK0OsjwmMGgr48Mkxxqz6PkeqE6JzOd/My2Fl3XlNgt337BL
	 s+WhyiXRutUCAidVvAVI8vEH2bZbFdPczKTDMK9xCb/kg/xOJJV/UgjpUgVChaBaTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7Ilb0ES;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4678B606A329
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 12:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7Ilb0ES
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFF8F1F01565;
	Thu, 17 Dec 2026 12:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508830;
	bh=8M3molvOEesNfptQPRairzr1YRxS01QK6RpdMjCGZUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7Ilb0ESmryhj23xnx+5UzeyU4w1b0nLnWiz9qSFXfgkzy5+XGGBH55y4uNF+8OrB
	 yFrCNElot7QOazD/r0guWkRQ2bFoSWs0yHUoIL7Ah3hlL5toIsmULhSZVGbh5kNFda
	 gCKPy2p/oyG8kf5cd40NgoRCTAr4aCD1EPJ1gwGd7OGy3X+m/EzBghFwovoC6c5MAZ
	 A4S00pUgYeC8uPgs9oNZhnJRf6SmjL3DWoSw6GR9hj6VLbAD+ywoONrrStSTgF59Di
	 9vXo9fZQK45jQTGzwGqqlKywfTtcGZCqA4M9PkfBGscaWnNbhYBJ8hZx80riGFrzUx
	 DaaV/sATFfiVA==
Message-ID: <sashiko-outbox-275184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krystian Kaniewski" <krystian.kaniewski@canonical.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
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
Date: Thu, 17 Dec 2026 12:00:30 +0000

> On boards without an RTC battery, RTC_CALIB_RD holds an arbitrary value
> after a cold power-on instead of the reset value 0 given in the Xilinx
> RTC driver headers. On KV260, 0x001fffff and 0x001fffbf were read, i.e.
> max_tick close to 0xffff. Since commit 07dcc6f9c762 ("rtc: zynqmp: Add
> calibration set and get support") probe programs the calibration only
> when the register reads 0, so such a value is kept. The RTC then
> increments its seconds counter about every 65536 cycles of the 32768 Hz
> oscillator instead of every 32768 cycles and runs at about half speed.
>=20
> Keep a retained calibration only when its max_tick is within 1% of the
> nominal value, derived from the rtc clock or the calibration property,
> which is far beyond crystal compensation, and program the nominal value
> otherwise. A calibration set through set_offset within that range is
> still preserved across reboots.
>=20
> Fixes: 07dcc6f9c762 ("rtc: zynqmp: Add calibration set and get support")
> Signed-off-by: Krystian Kaniewski <krystian.kaniewski@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217115204.3539=
127-1-krystian.kaniewski@canonical.com?part=3D1
