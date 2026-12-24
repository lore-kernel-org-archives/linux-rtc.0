Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112804;
	b=yB4NTDv6smyxjtrP0fZ6rb7V70aBKO+MAGuNeh1gNhbXqlDoTEUPQhat8ZsGwJg6nqs/
	 YcVpSXlM1GICpwbrqrX7e0Tu//hgPsl6XVRjWLTESE2P3XaeKfDT6k+/Y2JI23F6nnjn7
	 wt5an7mg6TV41sUgRMTnOlHoxiTOPj+aI6VyX39zk/oJ8tQukBLW3wSP/cr/hxOg8uvIU
	 PnuiBl8coUsy/uTkLS6qpynDgZWKTc+AqWwJ9MYsWaKXyBgnTFZ5rxaRq/Q5QPfQLvNu/
	 3bjK/PwRoKyb1D9tPDnsf+2xYqTOqziMCdvyR8gHyMvjoSW61kXsiqR8pVA6Q9cGicw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b3MsJpSFECcHyrcdMxeqRcbwG7J5DqAhb314QiL09v8=;
	b=lKc0Z9LxkGo2vB00XvtCJaZ0BgksCT+WJOYUzHa3uVPLmrWr+u434qAeESjMxwdN0G8r
	 ZpP8JZlGeME27t+M3emQS+Q3yES/lS7w+iqJJW2Z7H3lyApmpE4h/ucsghTfigz6ua4bs
	 lEI90e4SAbc9Bac17Ra90cBENiC7yNmqp0mBX+FtLc/etteAhOsbeumY0QCFpSuGGc9D2
	 pRVBa9JzL7snWERFF+1JeukS1r3sJiBxr5pZYgG4GA3iRqQIh1Cf5EJF65vgDx+gKqGkO
	 PuonHWeNpIz4RNDC6uOwIDJQfX64RcyFTfAdIS1vcw4PZfSuGI0rUQOJ/yHfH8VphSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsoYggiJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D7D606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 24 Dec 2026 11:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsoYggiJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89E9F1F000D9;
	Thu, 24 Dec 2026 11:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112803;
	bh=b3MsJpSFECcHyrcdMxeqRcbwG7J5DqAhb314QiL09v8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PsoYggiJR5x6i1UEGFiLPkGWuO9MTJ88nev3IuJxeNmthKVUTKjhNovdS/qIQffw/
	 eCLYRM8sCpncAzWjIUR3w0e4T0c2OAyCZ3l9IsRmEYksk1AkdGJGEq1bZ6JdBmtzsH
	 FAyptavoKZmU7UV99odXn3YKn7Bvc/trwMdeN6p7ojLQScvQNsK8I0R88m6KNwyuYR
	 1CTsi66VjJ2T9NEcvuUXh21CpoNAcdajU215cojSHM7HEkyORx9slVITOWy6QlH1Dy
	 5mGOWzJIJNKTLnHsnrhu1G9bMbrSvXWkGuUNeALisTteyVjAbZxQGbTpD6R+eRAzb4
	 a0gzcDDdIbEuA==
Message-ID: <sashiko-outbox-287258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] rtc: test: shut down alarm timer on detach
Reply-To: sashiko-reviews@lists.linux.dev
To: arifbalik <arifbalik@outlook.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <GV2P189MB3078E3336AA2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
References: <20261224-rtc-test-timer-fixes-v1-0-b942bae2ecfb@outlook.com>
 <GV2P189MB3078E3336AA2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM>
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
Date: Thu, 24 Dec 2026 11:46:43 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("rtc: test: shut down alarm timer on detach"): 1 related
  pre-existing bug noted

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/GV2P189MB3078E3336A=
A2C4EA4F7B8FA5AD26A@GV2P189MB3078.EURP189.PROD.OUTLOOK.COM
