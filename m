Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663607;
	b=cZlGGs24ymOIzO1DrS86LfRLqD0wPKdbSnGM6O/hu1WuzaHEzZgtMlBqZUu7twXTFHW9
	 pbCQUOlx1P9LPVuTUdVisr8b9wLdV13NCSXkDEQuF4njCHEZpR5fmQb+x0CUos8TsBAZx
	 PvgUTiNA77xdI1ERTJsAbuuzO/KJjX35bbI2T2aRMATxGBLasz0JEVZ1NUV0amaDsEXiW
	 fbz+vlQZ9AAsgv1c5X2thx89V3Is9jqqLt4ZE2Q4S1bpu1jcUZ8I4M8513iAUW6vsvgj5
	 xlEA0o8A/Pm1HGPcCfjTf4ej6yBVHTuaoc1GBInrR56dBAopuTwe5kalfuos7yno8Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RmpjGGbUsptTPpVuwMOQDik2qqDefigOstAkWjTIHEI=;
	b=HDTqZG9wUBkrpdX4z1u3UQU1JvOQ3m54icTeAm2n4Q9q7GW5kmFc34gblE3vrE6Ww9o4
	 YPluMgG7O/iUVaFR4z/WRceutoS9wvCOjHMZOqhYUGhcZ/kb7jM/iUqobv2M3l9cAA+aF
	 CZNW4nNx4vJhP0ROCrhIS2tA+M0AtDIM1oTyX+YTFm/q8I2Bq0IrmtArtlDTwfyUw6PkO
	 ldU70djDC3Fgu/Pl81fMNbsvfaWWY/NqOdnFLCDNnxIfJ5uVU77BGfZFBjO/fY0CDA8GA
	 1jaswGY0wEfdw5sO57DqZfXXtSZrLUHKysLptxGeAn72k3aw1hvx9GeDHDDQUEu9n6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKM06ZsG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91367606A321
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 17:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKM06ZsG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5301D1F00A07;
	Mon,  7 Dec 2026 17:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663607;
	bh=RmpjGGbUsptTPpVuwMOQDik2qqDefigOstAkWjTIHEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VKM06ZsGGUy6AqBQAhLFDLdFoW940n8vvaYhS4ANzWfOxbvf+6zYzyQ81/n0fXZhG
	 5ZAhUSeL+EyOkq+9sR2PVc8SulYcOxpdg93Jnk8HjeXxh5ON168kdYWuYjh0rqWjwA
	 2skNui7iCgz8ihRA+YRX13n5xLSvCZYEA/Mctx9y5kUcJbcZKcjp4FFzFnsrcb1b61
	 BHrM5sLoR3lrFCWjbK9eTOJ+rwpOvaxiAnQt3K8vxMScors3t7wp2H2+v3s5GhXazT
	 1vD6jSN2PpfiB84flU+rxtRAagGrbmIlBOeQpwDs5F9H9qLJp/zVTit5IDOVQpRR3L
	 KI6SjlqoJISyg==
Message-ID: <sashiko-outbox-254563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] rtc: rx8010: alarm fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207153247.8939-1-n482525715@163.com>
References: <20261207153247.8939-1-n482525715@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:13:27 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("rtc: rx8010: don't enable the update interrupt for t..."): 1
  potential issue (1 Low)
- Patch 3 ("rtc: rx8010: report minute alarm resolution"): 2 potential
  issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153247.8939=
-1-n482525715@163.com
