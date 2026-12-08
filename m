Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695310;
	b=Aw3ELERxYyEJAGeJ8Iu2tmigIXScL3XT4lUaAm/L+89UrB2DDrLfdTeb5n6F0xZDbtHy
	 P6iGEho5UPqkwLfhQoGK90BJbAmvyyUIbqOnq3NXCvYFPTmrYEiWn9VNkoQZO3Gx04qYZ
	 QF4c8a0XvTrHP15VTMD9ytn4cmpodMOYJBxPdUAd0cc7v89wFrlMUv+mv6XEGSArzut87
	 2VwULEx7QWYAya/GXxv1+Qs2i93HzsR3a2Seua4NaZZfhLyQSGJG9ThHO7y8OR64yrFR0
	 d6l6cItWOnsvjG9C04pGe1sIKuFESBy5Ukx/fddMr0b22peg/fp2+iohk9+UiNZUffw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aD7jVLinvCn06kenDKPfcPp6aE8wUDY4KAci+cSmkQ0=;
	b=ToywoZCOV+epe952JNu6ZonjFQWvlfGaZqrUiwGtd/2drpIK56zJV6Hw5KNgE8L2CGRf
	 4t6yaqMgKg0tXu8QhfX8Ai/Xt3J63ao5fd5LI8skhbxu5kJ0cuWyf4a8nvuGs5cnyRlBZ
	 Xre/99JUEyp+hH232ek2ZAuawuN3j8o0qEpW5r2BJeJUC5XqyMHVr8IkZnDTaC8bnlnON
	 c7PSTOxeHIYAOJSFmxvl+grwU1U/rxMVrd3A6U2ysX+C6AXQ7mmA6Cd+KprCuVNdYaHPd
	 eQXnjjR7q7x5H5SsyIhwqDQQRZD3g/rwkpMYFrsnTkRd+pzR2USIislY4ld/WBUfY2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9KP0gbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA28F606A32F
	for <linux-rtc@vger.kernel.org>; Tue,  8 Dec 2026 02:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9KP0gbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A321F0092B;
	Tue,  8 Dec 2026 02:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695309;
	bh=aD7jVLinvCn06kenDKPfcPp6aE8wUDY4KAci+cSmkQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g9KP0gbLkPE3JIYdur8WZv8HAORy4JCcG1pgSwzNP849KOze07UfDw8oomt+mBcit
	 yHCxZ3MfOJs0isN08cOv8y5J3fB1CwcZf8TqP0ImK7hrXfWUgJCzr7Db/rpiXjzmDc
	 iW38QjQgz3/+Qu/vMah3ifpxmTcyz+7Zq2ayZRkEebe06uJoMi6mKNVef8fBKKe9hc
	 iJ6jPgnjBqfwC87q+GJURdL/L4KhEa6DTnPEll/4cd62En/cTvAGlu2dE2o0o7fcYV
	 mmr+G6vWNVzwiHDP6YUsj8KY4eYwL91RGNRNDwWGshTDJqTf+40WglD8JgkOFnImrJ
	 drBjM9Lpwocmw==
Message-ID: <sashiko-outbox-255587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] rtc: rx8010: alarm fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208014227.3891-1-n482525715@163.com>
References: <20261208014227.3891-1-n482525715@163.com>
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
Date: Tue, 08 Dec 2026 02:01:49 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("rtc: rx8010: report minute alarm resolution"): 1 potential
  issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208014227.3891=
-1-n482525715@163.com
