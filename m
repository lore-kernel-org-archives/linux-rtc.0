Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696453;
	b=IlzZDkJHMXDn+o7MW8Kp3fdmCAEdgHYHhK2I0zc+qYYJyRwFkvfzhOgB5ktv1va65GT+
	 qMmI7JkPYGXq8uNyCf4resF8XN8KlbqMyqsI6VWEeybwhujOxrGAOgy/SNx2Pj/AFA3Zm
	 zp9eRNofyFS6P+1KT0e5+xbYaruUtihjSXX7b93sgB6AsmzZ2hyw35mDwl0MNMyVvGJEY
	 imRpDcYa4CAPzFfHblJJjkyqS2gbmJ36OaAjlGAblo9Mw60WXKZKmjh3W3Qdl1kf9MIDm
	 d3W97wPirCkFEdJBJPh6+Sj79Kyfcu9cRlOq9jDZ9rlNt4I+Om/t3ntvdsjuVD603Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fT3BwYax990Jo3VFxqajzfQk51Xmvo25TgqhY/8WCf0=;
	b=p1/1c3MetLCgHo0Ib/i0ZT3PWhw3gFAHyhgjBXdvAAZjRFO+S1vHRBpe4XXCf3YZKOBf
	 og2ceLZB/sdo0SzXBu9EFjZM35u4asuT7QF3xsOzj+LK6mnA0dMfiYECfJ6QxDCgRp83m
	 XI9AmMBxitx/At3gGH3KpxuE3/yIbPE/NWBzx28we79qxSC6t6BDHIxfxKhHXs0+M3PF8
	 DH4N10gXplY3SEzBY5DJdi+R+ZflQhmm6luOrTgd4qSQrNvyJkZQxsDA/PLGW1rGmBna+
	 8Z/9YJjv227UFqT9AefsLMJ8tqq2DfBMezkirHk/6cfaU9avfifOIKG319Mg+Nvv1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLfTZJWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660D3606A336
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 16:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLfTZJWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DDF41F000DA;
	Sat, 19 Dec 2026 16:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696453;
	bh=fT3BwYax990Jo3VFxqajzfQk51Xmvo25TgqhY/8WCf0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YLfTZJWim5cMTocC+oLonAuhNWHooYbHNprbqVjWBm9iUTi8KjnnDeAL2LV/rSePo
	 G9t+x7InEUl5ba18IMaXFviGfXSRYkWlfG4/2GJwAQgBg0nJg2nh5mxOlZGlzyk/TM
	 6pnSzFX6CQB0H5X1fJawq9J8UUBCXqeDGfJRjLdwz7/M5o9/HLHSy7OwfxPz+EXno8
	 NyHSt879XySj9hjWwahRy6DeQZGes9G5RsdvSHogeyZiC4j0FT+rCkhY/JjFhxiqXZ
	 4Gl0HNjhAVTHpwmRDeh9RwKYOjOFiSXX5cta/mtA+sOah1+FA372yLm3yEz2imln6L
	 6iIWkipVCm0lw==
Message-ID: <sashiko-outbox-279657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] rtc: Add StarFive JH7110 RTC support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3dlbiBPJ0hlaGly?= <oo.hehir@gmail.com>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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
Date: Sat, 19 Dec 2026 16:07:32 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 4: no issues found.
- Patch 1 ("dt-bindings: rtc: Add StarFive JH7110 RTC"): 1 potential
  issue (1 Low)
- Patch 2 ("rtc: Add StarFive JH7110 RTC driver"): 1 potential issue (1
  Medium)
- Patch 3: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219155654.9792=
7-1-oo.hehir@gmail.com
