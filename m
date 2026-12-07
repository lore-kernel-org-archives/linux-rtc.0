Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662492;
	b=17BmNGZgyejJNUMYhm3qRuxaze7Om1ufNQlrWsZJosZElu/lc2MuG9V6XR0nlWk/AUAS
	 0M6iyCH6owCzR02l6FKh9K/AX7KYx1vfJXqczkJgDXNjFlEgupGVEsn5gBXnkjgBqBTmm
	 6lPcXpzJN1G+ndiRxmUTzairszxTgQi7LBvCAGoIayLAsb4WqqiE38OO1dErlHjMVRWbP
	 DIi0olzfv08IQmqCmRM8oAMkSc1DEp8ordIxKpqq2ed0acmQ1T9P0btoYiw6d1zieoHe2
	 RaF72aEAgHrluuZS5teH7y/vZrvEHC6xgA/DZSX8V3iVpz+dE4A+0OebeXKr0oNdcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tbIG31TR1iH2aCCJ2gTNIBCG+4P5IOVZkFZFSzXVEFc=;
	b=mBWE5SvzWOX0iXF2pJbxH17NYrVONj5CqZAni09zy3s6iiMkClCzGRJEdYkGuxS8jPuZ
	 GIvHaObMnf+UyqqexRpCKS2HcDhlVUVNNmxWEsP/N96jfOk+DqvCssEtw2BQ+/G23bA3X
	 JGepeKl6U1QnKmJGWKD7Ajr46cVwM9Fx13SPKNlA8WFPdYPHNth8KNFGCsJmW+fYc4+KM
	 rlNzkLYaTTEZArhayLptLCs0/xeLo4j8FonI7S1anfrrSU3G88zVmjz0sbDVZ+Tn7jT90
	 rAb7Gx7jz3Un7ve69pjfSYgRYs1jBQhBeoaXvqyBC89dDhB0Z/XSuHVMyFS/Kfo0ImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOHweDKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C583606A31D
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 16:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOHweDKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904211F00936;
	Mon,  7 Dec 2026 16:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662491;
	bh=tbIG31TR1iH2aCCJ2gTNIBCG+4P5IOVZkFZFSzXVEFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BOHweDKjL15PUU/xipHTpg5ljAibTzLk2+qB6ZRysLwjlnpOTyh0s3QzKyud7EIr0
	 KtMSNCPPRDooBe+Id8DodjTipX8Fvo6nJjggb9oaoNMUvvCoGIIs35xvFEMMCqeW2t
	 hn1fAsDLtF/b6Wi6epHg1TlUHWEKBiky66AI/qddc8tIjNtxYtdVp03JC020sNvN2L
	 ngP/z4PLNhpHqLTo5GaJJl5Q0EiqNuFlgcagqcypToqSVMkNkK3/ggaSnqJBz1Gu5K
	 BAkrbUs0LUsQLVipRTsdXHLwJo+oALukCGamYBsAhjNALsf6xWQOR1yyyyZnck9frr
	 mZMKZYrM7EHMw==
Message-ID: <sashiko-outbox-254524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] rtc: rx8010: don't enable the update interrupt for
 the alarm
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207153247.8939-3-n482525715@163.com>
References: <20261207153247.8939-1-n482525715@163.com>
 <20261207153247.8939-3-n482525715@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:54:51 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: rx8010: missing Fixes trailer referencing commit
  ed13d89b08e3
--

commit 54ccadf5fddae258447f714ab03a35c8903781c9
Author: niu xiaolong <n482525715@163.com>

> rtc: rx8010: don't enable the update interrupt for the alarm
>
> When the alarm timer is enabled, rx8010_set_alarm() and
> rx8010_alarm_irq_enable() set UIE in addition to AIE. With UIE set the
> RTC also asserts /IRQ on every update event (every second with the
> default USEL setting), so an armed alarm comes with a periodic update
> interrupt that is reported to the RTC core as RTC_UF. On a system that
> uses the RTC as a wakeup source this ends the suspend after at most one
> second instead of at the requested alarm time.
>
> UIE is already handled separately through uie_rtctimer. For the alarm
> timer, set only AIE, as rtc-rv8803 does.
>
> Signed-off-by: niu xiaolong <n482525715@163.com>

[Severity: Low]
Both (RX8010_CTRL_AIE | RX8010_CTRL_UIE) assignments in rx8010_set_alarm()
and rx8010_alarm_irq_enable() were introduced when the driver was added.
Should this bug fix include:

  Fixes: ed13d89b08e3 ("rtc: Add Epson RX8010SJ RTC driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207153247.8939=
-1-n482525715@163.com?part=3D2
