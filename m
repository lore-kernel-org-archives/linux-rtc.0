Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395311;
	b=RbBpVlZ2oeJZROQN5jxKd+564KF3s60lU01tFk4kBVT5YhKkCI8ssavNEptcxAkSxs5D
	 2bXFM8nYo+oBFzx+spYt8dJCIQFkAu6n6bkBA97oFPRtiGwOxYHKTzOSMac2V3X5CHXlY
	 6BycdnwhOKT9SKOGjEqNB8Djq1JZqs9ttPcjND5swedoMHHDMVIb//NjgglPu0B7+t2sL
	 dnizYncRTfWDkDoyUTpd2VvQnKJgZimBR3wx9V0WIRf5PWDD/RMqV002b/oUF70u/3Xl9
	 whOBRkylRBi9htj+4et2eqihGG20B1ojXa3W8Lxx5LRno7Rmpv93j9ARrg1A2aInKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aYh5Ofso8er00t6MW+FkvF6kDwdnYzD3DTs+FXSXIiA=;
	b=sf6b8IW66i5P7V0RvCZ7WjZwoaC8SBuZTLtBTNrOkcnCnjjy+k/OeK1h4IemIyJaSJ7O
	 tKBqp+NZxg4sT2aoeDb5WbHMqfIpslluHSVPyMo431/ncUxUxQXac1mKs0r9EYW5f8Sxq
	 dijSnTGgMJ7VcZ/60cUgzkZGqV3Vx98DScBlvNK819KiMig9ZtJ/yRpZGc+Ll8XE2vbQx
	 O3C99Ckc7DO+DvHRYveJtx3gmn2pcmS0fNM+t1oeFfnimAt9bHhOo0fQ55SH/qqJ9q1U/
	 UBgkrpO0oalSEi3WT2AI1Ye1prmyk07bQDOGdA3ePKJKHfP7d+OX5LPNjXKhvXDirNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXeLGDz8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D8D606A322
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 14:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXeLGDz8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D7C1F00931;
	Fri,  4 Dec 2026 14:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796395311;
	bh=aYh5Ofso8er00t6MW+FkvF6kDwdnYzD3DTs+FXSXIiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gXeLGDz85+01kYEuGqLmxxCZc5R7wMfly7wIuZNVvDgpi6tvY0fS57j+vomL4J1QQ
	 IIkxPNkIO7ri88Hnun8fQwoW97/F87oWiS5mSdqf2z7pslqcOG/lxFcIDLoh/P0+fK
	 prDDcZWeE/bXlX2T6dRv81lAvMKo2rJnV0dhwMxH2oOyFMFU4k3N3ZSJhgs9Kx9YqI
	 H0/5AGowq1GOJ205Nn3TGXMnTjp4kikJv6YPTFlbHaW3XAzdmcnRS9hmGJ58krzOzY
	 28PTol2FNNzJ4UWLa7HmOnJY4+570qCp2pPy1tpdCNiHklgHdU8Bn/Q6TVmIavu9Ke
	 nVYcCMUvibD0Q==
Message-ID: <sashiko-outbox-250002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/3] rtc: Add Cortina Systems CS7542 calendar clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:41:50 +0000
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
- Patch 2 ("rtc: Add Cortina Systems CS7542 RTC driver"): 1 potential
  issue (1 Medium)
- Patch 3: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-cs7542-=
rtc-v7-0-21a0bd289ab8@gmail.com
