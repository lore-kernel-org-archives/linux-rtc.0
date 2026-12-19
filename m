Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691649;
	b=mCbXVrwFm+cEuRzc8YWvroKAiVbrWko50qKik2rQLTj227yX673i8rBYoJS0SX+SpSr3
	 szkxmE1nndJuG4dYFqHv6RT3JBG7U19Mnz6RF0coEOOGJfS+w1gxh/Xk+1gfffzfVcsl3
	 nMV3roBo5/L0CQVI1HiGVE/yB8sAp6r79JhJjqnCRybUK2mXkl2aWp1cyJ+fBiceMcqOV
	 qnoCBoMMTDRVpU2e2Ed4Y9UloHOZoWueolcVNHeMDsiQrkEePZ/xo16w3g4L3WSq1bDiP
	 n6xk3xzSIqgQradgo4AD93TQ3h3/jRMqGGmkFhItYb72o6BgY9pakrne9+buijbW4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VoLIUl3K7/HgyLOoOnkJBW+f4Rj5dx03/6CCvq/kJvU=;
	b=pH0o66BRZkr6KBCRlg9YEMAiuTLByw284OaGhObNmbdWWt2vdN8fcOhnoFxLYHYquM2u
	 UE8ZBqKubvwQZKphGME/AV/1aEP6e3xUNiB0FTCimTlULW8S6S5u1/SMnBrXYSNm79fo5
	 nFGobGQyLx0dXrYeY2Auq6itlTUEk3loCHniIZnpH2QOMRek4N3rf6FpxG8mb416Z4p3w
	 W4p7xtvlMGQGFqzH3VnUYzGJU+0WNq1oA/HzE1pkHUUHcICurkFK3BJhGIpJu2HxcADxn
	 MOgokrwO2zD3ZpmBAdNXIOiv2Dm6K25/WRujo/cvWuRgBGLLL432TqiPEBuE62gY9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oFT/jFIm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD86606A332
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFT/jFIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1A91F000D9;
	Sat, 19 Dec 2026 14:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691649;
	bh=VoLIUl3K7/HgyLOoOnkJBW+f4Rj5dx03/6CCvq/kJvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oFT/jFImzh4s/f6Tx7mDhknRBEqJdMqC0I3IN3cdZVwe0wCLkh6d0f6M4emw98a8e
	 h5ALIzfE2muESRNtsn0XJ5WKSiiy9OTm50SkCt/4LW3iFxCd813yYhOB0loCZuIUkF
	 0jr/y810MfHLotifgJ6hthntQrsh25bxKb4QrOvLwI2uospSFTP/Pa3pLz9ic8faAF
	 DyoK6bQISICrsxKwkkp71z1lVT5Eqy4rdZ+3tFryXFyBO8w322U0IOpETw0Ky4sXRm
	 Cqj7/Pe6sB9R2XuDyhwsDszSneu6DtH8HMJ1xEhCXYmgsxmgl+s2s67Od6eeDNImz4
	 keuuuyNqdSyWg==
Message-ID: <sashiko-outbox-279540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] rtc: Fix day-of-year calculations in four
 drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carson White" <carsonwhite060@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219143909.1935-1-carsonwhite060@gmail.com>
References: <20261219143909.1935-1-carsonwhite060@gmail.com>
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
Date: Sat, 19 Dec 2026 14:47:28 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219143909.1935=
-1-carsonwhite060@gmail.com
