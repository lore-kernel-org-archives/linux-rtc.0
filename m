Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244354;
	b=GWaQt7CMyeHwf0dyd9Bv4/ayUaZrya2yxskF33q1y126KIarYK3xWdVupepT3jxojmEZ
	 n5gpctOs/1UL/i7+2Pzr3364a0zjunNWSrZmtUTAorc2XPdoASUO6LMGF60W3RTmGVxhP
	 Dy5zti3HdZ/iqEFdm/1hmtaAkQDph64o8HSFErn08NxRiYKN9dUqh/seYoGcrseMhNVRO
	 0AIbbVFrRRsuHn+UG6Hc4ZDl/j3zpjW0oDD5FL+vbBqT/uV/uH+fY9EDaP/nsqKN7NfHz
	 8G8yPY2sM8VXqhrkDInc2uoouTRWxbPdACd5tapTg3Ey3GwWMUUGZ+5K4v+sBMNRvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+dEwcUjNSKJj7VojnJ8Is++s9/kwOAHGhLHpPZf28LQ=;
	b=eBmA1kPIls/pk8xEktaVHMyX73oTBNb3v0G3BSMqR9fJmyZWdwT1AZNhs1P7eS9mEPIb
	 xQ1dBYXTp8ZG46nHuDCgUHEA0gkHxQU6Ivlsi2Q6AROsVvZXFVIhPU7u58wSdgH/aPBzD
	 MS5iYuzOMOPnj1zQS3gTCEjurx2XFehOB9STgJmFfL4eeuRyvC45dNiStHfsBx5np1xH8
	 0rDGsFNATj4BTLSm7t/EWA0wr+4Hl9+pLv7lPoZAyrWHWHW/evP5+/LHgqUllbn2LqnwN
	 CX0mb6nHIXdbVpAriXJ9DbISFKoBfboRfH2umBpsovNIgXuz1Eio/BxcegkloIrvxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIlozuT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2581A606A32C
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 10:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIlozuT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5AA1F00936;
	Mon, 14 Dec 2026 10:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244353;
	bh=+dEwcUjNSKJj7VojnJ8Is++s9/kwOAHGhLHpPZf28LQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KIlozuT716MOi6AU9vxLyryBEoV8K3zOqJ48du1vMpnx8hOydwVLmJQsSzmAeRtqV
	 m5tj1QUx2nIUyMk/wDpWPV/eKZrayDyBiyrvDM87yV0lxfsZ+GTBDl+BZ9tAKMVtQY
	 iL2o9mWfK9nc6sWAwRkdArQZzfhvLwrv7Kc4TcE0RegYhyOPpexGq1Mzer/nZaIlaO
	 8ohbWUzOocavBSTrtTjIc9ifrhwg70QDJPvY52pZy9qp5/sscdABeZmSKOSdCIlk2B
	 YedCBsVwg0z/Ik3OP5zVSxLR9hFjs/po4qLf+i3hnDl6419hQDkeZ3w+NUu+3l5zta
	 rpyiAtqYzi4UQ==
Message-ID: <sashiko-outbox-268313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: sunplus: pass device by pointer in
 sp_rtc_set_trickle_charge()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Crofts" <crofts@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261214-rtc-sunplus-device-ptr-v1-1-05e6da42a5d5@kernel.org>
References: <20261214-rtc-sunplus-device-ptr-v1-1-05e6da42a5d5@kernel.org>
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
Date: Mon, 14 Dec 2026 10:32:33 +0000

> sp_rtc_set_trickle_charger() currently takes struct device by value,
> which copies the entire struct device onto sp_rtc_probe()'s stack and
> passes the address of that stack copy to dev_get_drvdata() and dev_*()
> logging helpers.
>=20
> Because struct device is over 1 KB, this bloats sp_rtc_probe()'s stack
> frame to near the 1280-byte -Wframe-larger-than=3D threshold on 32-bit
> ARM builds (and easily exceeds it if struct device grows by even a few
> bytes).
>=20
> Pass struct device by pointer instead.
>=20
> Fixes: fad6cbe9b2b4 ("rtc: Add driver for RTC in Sunplus SP7021")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261209222119.68VR2BeZ-lkp=
@intel.com/
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-rtc-sunplu=
s-device-ptr-v1-1-05e6da42a5d5@kernel.org?part=3D1
