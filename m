Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550998;
	b=mbVn9YN60Ib2HGTOI0b5fqy6FehJQs2CWs5xTeWgzODfxznNTBKH4xiJdPd5ui/wWmIU
	 XIDdsM82qb+3WAStfboev8pqxRwVXmQ/qVNI9KCk7m19pfEhP6I4/qJiMvKCGKDV88NnN
	 Vl1rcP9QpfMJLBynLfBxlniFgytR39bKw6jbbQwY1VsSsHwtQdkJeVN6MkRGA8a2s2Bpd
	 XUT9GV5SVrgGvn81YLKoiupLetQJp4pmeV35zJ++UIwej4oNzSgcEqDoRwByysxIfJLhm
	 9F2vLkIwIX3DshlLD1/Vw4FE5tkUldjJisT/Bc2YDh197z0ctmndwlcZMQpXXN902DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550998;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wFQo9SeLlvakWBH5niRdBPoRAoheOQb5viU9DZ/3XXI=;
	b=L7HLQGAsrJC+3GB1bKZoCNeQyO2UERANStZLPvuJluwbKhoUVNxp/HtVgmfojuQ79eDV
	 SyNkJ5yWzDuVhWa7BDTvKhkZC5qZFyhzd1YKBTe6UaVTU5RBPRfl/kjRZlV/O5jsls0BA
	 sToQGZXG+60pP+RFa+ub0hVXndMNBZkx9a1yM5VkbwI4PuhmChW/DjLH80irYAY6aXhLZ
	 XTXTnnvNuvN+P8hjbIlU3C+g3KRV8y/TZunMSP99MRnrRTUmMdfP7DtekiBsWp4Wv7obF
	 VUHU/tqaD8EiN6d2pFaAvUdh0wUxlVpruWA5+YdAgFNkpPs9GffDa9kGSo6N2LLy/Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FQ/MQOJq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C22606A31F
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 13:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ/MQOJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31D41F000D9;
	Tue, 29 Dec 2026 13:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798550998;
	bh=wFQo9SeLlvakWBH5niRdBPoRAoheOQb5viU9DZ/3XXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FQ/MQOJqUu3XlAdfN6k1JcQSEAuN289NwiVjM/h1WLtXv7145CxvtrPBmu8nQXmgy
	 INfAOynGBu5KOX31hJxRQ0Jke3RLHcLOZ71z8+7btfTh0fk0oXA7BFoRtFuSjZxCiB
	 vDYysw1iaNM95VATzl++d/9c2FwWFfEpCy6bs+sCNhMXp3fVoJsWgP8lITWHZsAN69
	 FQZ30Ghk+2XPbqPVlBZyRuUX7EaYYajmJ22Z76e3lNvh1R+vOtLBBgqDbQ/JD0Zfhs
	 5OkrYgeqqiQwfObHKRh9+GURGhXYToreEoxikayeap+PUAqnkDJsNQxr2DP71hnvgF
	 sv91cRIVxtDog==
Message-ID: <sashiko-outbox-291589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: hym8563: report the alarm to the RTC core
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Grec" <alex092lap@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229132211.1408577-1-alex092lap@gmail.com>
References: <20261229132211.1408577-1-alex092lap@gmail.com>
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
Date: Tue, 29 Dec 2026 13:29:57 +0000

> The interrupt handler clears the alarm flag but never calls
> rtc_update_irq(). The alarm can wake the system, but the RTC core does not
> hear about it: a program that waits for the alarm on /dev/rtcN blocks
> forever, and other timers in the core's queue are not handled either.
>=20
> Report the alarm when the alarm flag is set. When it is not set, return
> early instead of clearing it. Writing 0 clears the flag, so an alarm that
> comes between the read and the write would be lost without a report.
>=20
> Tested on an Orange Pi 4 Pro: poll() on the RTC device returned nothing at
> the alarm time before, and returns the alarm event now.
>=20
> Found and fixed with an AI coding assistant (Claude).
>=20
> Fixes: dcaf03849352 ("rtc: add hym8563 rtc-driver")
> Signed-off-by: Alexander Grec <alex092lap@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229132211.1408=
577-1-alex092lap@gmail.com?part=3D1
