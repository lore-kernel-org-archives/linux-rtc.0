Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288780;
	b=bSSh30X/8XbBfZOxcskGS+gpot6JLCxw7udBZcPeW4Lze1WvaOC9UH5rM1urM6dJvq6Y
	 jB6zrxCJadzx6ijIJTLo0CYbDwmtWqS36o1ll52YTHfFVFL7LLa/NUHNEMvcihULGXB0p
	 jE+Nraj+F6CWT/+ysWm6p3PwNpsBncXxE9RSFMemEdjgqYyEWRXlFlR+pqcjP1+EoN9Cf
	 ZFjtOFMqdpOwm6jwgA1lySazw1Kir1vaiQNBeJaLrKQbJz9Y994n798ZRls0CQVaE5O8r
	 emgyM93XTVc3K2KfMWVPbZhDCOXtlhm+mBao0zr8RdaZDRNcM7xMLaziOUWkwt7cM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OwKjZZBU8Sz7gduc4OYgpg7/oZoF/29wW41Xe4oW3cE=;
	b=TLuOkiQ9JU3EFsgHO1cCem5TI3+aMhLkrsUcnKf08mgufLlGg38Upkez780Ch3/YYGRM
	 XKOflcFGx5I5g7P3bLUVAuw29PSo/zSOxAzY0mRi2tffMjmFKefP1jxtm9463deldc4KM
	 /o5BoUdYr0JqIEBH9NvKAiAHL/Hf0eVVZWP0nE038wPj5MBt+l5ua8chw/7JuPAs5EV56
	 dCBpbb4Zbtr4Lk8cWXjRRBs2fE1kIQ+AhSkEBifjM6uDqjls8K9X5Q8UGGivjykIZ2k2o
	 aost+Ejcxy5eGTF0yrVVVxTfLgr4lViAWws0BSWRcxod4gW0vdnDjDAF/LBeLYz+MHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSn5vXHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5A7606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 22:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSn5vXHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FEB1F00936;
	Mon, 14 Dec 2026 22:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288779;
	bh=OwKjZZBU8Sz7gduc4OYgpg7/oZoF/29wW41Xe4oW3cE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KSn5vXHvGQdzFZbzh8GGvATd3PPEzVGRGCKX3sWaElMPZ9gbhbU2qQB2M81Ql7v2T
	 SpZAYwl44SIP96w9FwSmUHehKnuGO0CVpdtQgfe0E/+elM6n3sEphp2wMyZmM7S47t
	 sESCs+9V2SsMvzsd8GyaI0rsHRctbhrsDZ2DkUSb4dLrYlJdoKjNlaO7LG9CM6v5lf
	 lnnVZDwrEvMS1jFy3BkbebuJL8b7u92qIug2nxkKScdtZqw8IGgDPUDqlDFZuPVYjw
	 TDAbN08eYOELzx9VUrW/59jQyPEesNzKbevyYN363kXranwEMao8CmkJU/0Na5Ynbn
	 +qZZrJ7I5XL8w==
Message-ID: <sashiko-outbox-269584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: mt6397: Add alarm_irq_enable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karp Arabachyan" <karpacho8@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
References: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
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
Date: Mon, 14 Dec 2026 22:52:59 +0000

> From: Karp Arabachyan <karpacho8@gmail.com>
>=20
> The driver has no alarm_irq_enable() callback, so the RTC core cannot
> disable the alarm: writing 0 to wakealarm, the RTC_AIE_OFF ioctl and
> the removal of the last RTC timer all leave the alarm armed in the
> PMIC, and a cancelled alarm still fires.
>=20
> Add the callback. It sets or clears the one-shot alarm interrupt
> enable bits and commits them with the write trigger, as
> mtk_rtc_set_alarm() does.
>=20
> Fixes: fc2979118f3f ("rtc: mediatek: Add MT6397 RTC driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-rtc-mt6397=
-alarm-off-v1-1-9e06fe9bb62a@gmail.com?part=3D1
