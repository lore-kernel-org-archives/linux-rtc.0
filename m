Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163814;
	b=m3KjiTS5S2S9+VK+Z8tRcdcq5vBc6qwflC6ltPppdi0OR59POmjRW92e0oyaehLx4eXW
	 UE0lPLXv0fdoDakSfZdd28GRxWzOfMU8Tv27HX147+10+mYzsP5QJXopa34ix0TR8BATX
	 Ap2LivEgD6elljHtK4g2Wda3rbk8Ayiq8afw81JUTK585+J8mHpnM/TsXc+ftidPVTJJv
	 GNBo8/GLDsdfOS6Otl0ZGDnkGswelk2pXfYb2jx4BGKqx5teuPTvJ00AxIDapdr5pfaUO
	 l+6uCCuzQLm2mhsXCnBr3pPlE5y3TWCSnjQZE9AjpOAeLzlmSfDIFhfEiYEMrKl592g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163814;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=AAClH4cQKb6EZhv7StLI/35xioeBMFli++v7DcXqtvU=;
	b=ai7sR0JWq+K2SazuvGsi45uoXHYCyUIeiuQK3IiWIEmbZiF7y1GdRpO1a9IHDAbNUqWT
	 GeBHNyvl6QPHYlZlJwK3BmKknxJICYSLZ17psnqibClZ/gtcMSZBXbdwMVfc6he4BiREL
	 5374bAP6/ASbJkEjhrmj0wNcKIHcHqQxnl1QGmdaUUv4Suz+A4HJEn+ugsMM4MRUkYmtn
	 AXR1euP1P05JMOlAf4pPIpuYJXNMDSwSyzoozg6VRzktkCI1SS2u491cQ1if+sNT28tnc
	 eEKzeMXN7TFbChidpv6IhV5ZRIFaXjqBh2svcVocnE+TGy+baf4xM9N1uORJeuDisyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9bhy08V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B55E606A31A
	for <linux-rtc@vger.kernel.org>; Tue,  1 Dec 2026 22:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9bhy08V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78DD71F000C1;
	Tue,  1 Dec 2026 22:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163813;
	bh=AAClH4cQKb6EZhv7StLI/35xioeBMFli++v7DcXqtvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9bhy08VeGMVa7/78VHDwtV6CTy94IjBhBQTpJOrIwA7OBlJ7FcI34oEhnxS4ZrGV
	 s5UPRmR6aMl4HYzI3cE/voI+yA1qDwyFzbkC+nS1Ko8TNmhi8RRuZ9MOeYmDWlnzz2
	 ZBXC97YRUj4SAFSecE2u+tiR/vmIjW8WdZu2aSouEIpWc7P/u2y24Se0lAeVDfwhVG
	 vxHzK/Aj7Va4I9G5oM6tVqg10l6LRHl7Nzd61sNK65EkAenitn9J1dvSX2ZV7jh+p5
	 Nvams6Mwr0BAzruJ56at0t0K0v4ipz8kbp4lEPJ7JLhJAVKgPqZYBdw3oWv07+h3gL
	 eyokI3pVMkglw==
Message-ID: <sashiko-outbox-244339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] rtc: interface: keep alarmtimer from sleeping
 through a minute alarm
Reply-To: sashiko-reviews@lists.linux.dev
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261201-b4-rtc-timer-round-down-v1-0-4ac60b362a54@iav.lv>
References: <20261201-b4-rtc-timer-round-down-v1-0-4ac60b362a54@iav.lv>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 22:23:33 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-rtc-tim=
er-round-down-v1-0-4ac60b362a54@iav.lv
