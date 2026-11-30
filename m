Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046229;
	b=krOGz409kcZlHE7HHyRWrfdpuwekNyBhXvgalsOpWo+zta0LWyVbG4WODDdEO/awTWkA
	 CLj1izbUs74YBfoXb5Gdi1ac9v6B4sZ/x4Vui0P9hykOPF2FU52+PG4GnoXwGaHt8yP7w
	 rq20gsr/irNpjJLp8HKUs5BC9aJmreRhDgdzOnepLycsz5dU4uIiBTUOkssZvwVNlWoSx
	 BZISAIOZxjRIz5E6GbdOBfaVhcM1Uu+vS5a+C9Q5pUYUtW8OhHA74woINFoJezger7Cs+
	 +gKiA9ZbPq+fW32hJ7UhJnUH5CrUuNFR2kQKHytj6wcXPCdXo+/TtsYHGniUlNRK20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IziEh739Qw1Ns++XWun8ovFu1Y+l5kuTbsb+L32grtU=;
	b=l9I7TzIEGn2cdG2D0aHmuaBR/ADejSx9whDnl+CWqqRbMFGDA84XkFtW9YMV/fmaB4HW
	 9fVUo0tjbq/DIEYcoG4hG4OPbd/8NTxx0MU3b/Mm6XRndbMQTeR8gVfkFcDSt3omwo+LL
	 5NeKaHG7S0uUeELCy2sGLTNz6FB/+cFeLoRoWYFY0DpkN22sNgP2j4yN4Ydelvu5pCZs5
	 LzbuuDKr8DenPs+i67MOR2znKHYYj1CoBWJ7+lrS5IHIpKao1Daad5++3/Jt3azD5f6fx
	 TcywFG/8cub8cSfCSBb48Bfb+i4BbjoAI8gRPJXW/FiCt6IUZJOUyFN2cpdktxeSfNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWCczwBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AAE606A320
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 13:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JWCczwBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F7F1F0092B;
	Mon, 30 Nov 2026 13:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046229;
	bh=IziEh739Qw1Ns++XWun8ovFu1Y+l5kuTbsb+L32grtU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JWCczwBFvyEMJLoy1x2U/fMIhVNc4gx3oirvm2LvBDB76as/0K6d8h/n8gKAsUnRl
	 Rt7aRErVVdstPkwe3LFcaTop5l+b5Sjw49CxsfYfoc7asK7Tf84t6orRWAt2VqlnAB
	 MYJFnAwV7pRKUgdkSKuTkt654CE2E6Kdyx511zb12Rr2u9yU5T2NWlFPm5EOQvn1IR
	 VKkG2/sVeykF/4yBLzXcJujTcClSJxEYkgvVtho1RnT4366IUqkgNgWBluYc84BgO/
	 mz5vGDPpqonNAc/sS9LQIdIdaqGMX2LusJvOhm2q1lvkBubSKwPZkZedl4Ewuifebv
	 +ifvIlV2k80+Q==
Message-ID: <sashiko-outbox-241288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] rtc: m41t93: fix missing subsystem dependencies
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261130133853.87210-1-hppiscas@163.com>
References: <20261130133853.87210-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:43:48 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130133853.8721=
0-1-hppiscas@163.com
