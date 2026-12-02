Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243409;
	b=uxEaDCKVsogUY/zD//UIioFJmu2yoV4up99tPpuToWUi7jcrfe1Xv+ToP1J41vU6dhmu
	 vAIY46BNB/tNe9/WG0FI6lKtmxKcb0y2xUZbz/d7m+cvvb/yXLqng6z0TJOfwopwzyg9V
	 1KrWOT6rbKt0PS1xhkpvO8uJ8loVsg1DZaiSHYtScP+8z9qoSFnqFngAY/R5eVO31Cjhn
	 DrKOA6nNmEV5IHSVLCkYXxPlyoWiGapLjq/J9zPFzN23mo3zJS3/1yc6li7qiwvvJFmhJ
	 F8oifHk6QhctgpbbdiexA8/7/RsxMm7yNomt+MJdDds0kPbT2wulwNJtHstvCpxXOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=D2qruYCrFPE78564kBBkJAG9JSjzIsayQz54VX9oo1A=;
	b=RGhJpIFwUc40FhrH4MfvbulgH4an60lepUauI/HpFC7+zgEHrQJ0YDoR8ybyStm9bh2g
	 lh0cKD1EoELnVZSbyyD0pdryqYWQbmSL+g81+FajiX+PxR/+Q8zgjVu0u9g8a8gVEJiLs
	 RuJ3gGbxD6DShvNHX+mdfgCzL3RsCmldb0uOpxgsZqaFRICKf3gaVt+/rCyvFpKPG/CLM
	 PO7Cr7OULjgW/kdqYWR3tJia47HBNzPDOc/yPqG2RemAlDWmgsfFoD694w4vpYto2j4zY
	 C15eMCa++oQYbkEI1ll+jtZaMCPIVJvI06W3nG9esyFoNp+m6NHSgxyFeLdNi48lWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6V+s5JQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EFC606A333
	for <linux-rtc@vger.kernel.org>; Wed,  2 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6V+s5JQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758901F00893;
	Wed,  2 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243408;
	bh=D2qruYCrFPE78564kBBkJAG9JSjzIsayQz54VX9oo1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6V+s5JQbWSs+5vlGrNN3kOO83Rzq7KLeOvhcNK0WOUSNFE3dVW/xpJkA9MYZyHa3
	 wM9Eogl2HvZ0hE3nw3J7n1yO13EI0OG4v+X8bxXhOLm70YZOWWoYRl2CD7a6CQXKQC
	 ji7RLaXAR2IoBU6ot/ECNbCFqA0YKEktTfHCGiGzRAEAvRxFVO5WtS5tGbX2jNj6NU
	 YTeVUrlLIiPAthwYD4zF1x6BZHEejg8H3F534G/lbzhVEUN7PEdJTCtLM1nKxiBESO
	 DBUH3IR4Lv6R8yhYL2FI9CKQqNxnhk2W4SpxaBwEBheNRlu35i9eGFIMNEtRgpNHsf
	 +dYpA6aQO95Nw==
Message-ID: <sashiko-outbox-246593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/10] rtc: assorted bug fixes across RTC drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 20:30:08 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 10-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796242916.gi=
t.lee@kernel.org
