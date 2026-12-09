Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808294;
	b=c2ga7AuRcZ5apC4jPmpTcx5QFniiXAdDBSN8rUdezzW8ZAX2qjweqwoayDwSiVPOMs7A
	 8dlAvY8MxsGApXy7F6NGAtRe2sp/ooGIjCBeuIiSyGsbxxkhdCa2lFDtHzDGq9ucuXF1Q
	 KJweg19X7MGS9muqROePNNlqYDmL1yYQzeWvIG9pmyu00llx6YTndyYVHiBnM3jsST2fl
	 x+j6PYTEzrUOOEpb61cMidlqXEhb0O9I5VuKKWXLPVW1vb+k6mZBypalmw2l9i+tB9Mra
	 zoSkxIH+DF1dWy5C++N6CHHgDDXhcDN88db5SrbaCa6/+xCLdtEEpp9O+5WipJg4Dzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EjrGLzCSpT4Xc83k3unudJ7PxGWbPAO/WBlh0owFS9U=;
	b=Mk0aR/PdJCJT8u007SfwsGox1d/HLhA9jwBavo9AOFSjhT+9UN6oWU6yVuWjxSFBPP4D
	 OK50Xx/oeJYVxidatIyZdUCvXBbo0pgz6ACBWYhgKvZgOg4S+giHicpEYQ67LMXIl/5ef
	 g0iFnuPYL9qshKwbvs6fAA/oZcapU2tvzCjcteaGeXQGpn2Sutfj6mfrmdXvx2cU1M7Nr
	 fC93VRNSBu86zm6Q70Zq3twjKKOeKP6vE484p+B5YYA+DPy7b+uTevbYI3wssYC/HjhOy
	 6iU2lVYTB2t6/DEOKHWK227WjLtEHVFB+tF49ojfrl6s95+Vj9dDUTokFSAlhElgCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSPgxcp3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB48606A330
	for <linux-rtc@vger.kernel.org>; Wed,  9 Dec 2026 09:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSPgxcp3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5351F00A04;
	Wed,  9 Dec 2026 09:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808294;
	bh=EjrGLzCSpT4Xc83k3unudJ7PxGWbPAO/WBlh0owFS9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YSPgxcp3FFOhiAwUhDjO0XGHlTx/GLsE3cKqAH3Jlp2tzr9k6LueqXrX/rBZEX0xy
	 sx8j0pCS1ByCw+vu9AmNv8RqPDZGqtEL0XSlKOzZ4xOE8CxuG/1YClQ2Mk/YZLn1BV
	 bw/Xo+XpoZXwYIHi3Ng/rsFcwwU/Fh+CIS+/qGG86NcRQV8RWb5Dm1caA4Q37OkSK2
	 PCK1hcgHpiMscQ1y24J6SzPNQtbIsiOscxBLjWh87fTIA18/WoJoGBXH+tEhS9AHp1
	 uwpnZk0gDXRAI3Fzyr6TcNYhSPPcJ3ml4sGoq5AabbIq3YQZ8PByavYDFNCmqQ6p5v
	 ESgoJ+GGrZiJA==
Message-ID: <sashiko-outbox-258388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 0/3] Add support for NXP PCF85053 RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
References: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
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
Date: Wed, 09 Dec 2026 09:24:54 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209082508.2006=
858-1-lakshay.piplani@nxp.com
