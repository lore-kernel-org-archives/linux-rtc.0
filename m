Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729844;
	b=xM1xfyShwxPReowiWa0fPrJgjQowZqyWaNM6zTrQCCpF5vS/ezRVhvUucbpumLve0ffG
	 AHM5DnGAo3xHEMJfGwG0a3lWaYZaknfs93oGVG3B4xR1cJwnG+5Rux7WX0yIZhJGsCof+
	 kyxYAb7PRFAT0iFCanNYJjPyjYRif+TQo7A59XR457xGovWnPBi8cYGesiwSuRPqFPMUV
	 vONr0HUIuyWzNtOzWED2ESXeHmIxN5kFyX2ZIi2ZTNd55C/7dQOXKKtbH1RSska2H47bW
	 +YlpBRbO6ftZ1jG3Lp22ljOTWSdvgnuhCu+M/6bmFms7Hz9SqCR5U0Aa95LX7xc/qsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G+/528VzRfmNUagPRxQhOtbGCasV+qho26BzphMR2l4=;
	b=zHBpALX2H+xdNXwRMkin1d3Ybw5fbbLUedW9tHcFOZDVm7ytc0YWrfk1bvZBEb5jxbpW
	 sH2wqgE7auJVisARvIX4Ny6A/mvS6+N69J4MCgdzkoqqp8pewGP81QpqW1bOdFESIfKE/
	 O0XPcJxH0lJHXjeoIG4w7Q0vQPRqCQXTCy0qykdwoVWjJj9dnlgj3VMzcfKDS5PV5OBag
	 IoMEX1KfswnZ+bsR7y9ewCVP/vuSz5VM5G9AqZViyqibUwskeAqJBtOtlBZugAfkzahGX
	 Oj7lDh3iIlvzPuXM0NFRIjagW9dFf6iGrkKUbFO1ipDqnhcac97m0FrC1gA1t/i6MQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cstVXXBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F42606A31D
	for <linux-rtc@vger.kernel.org>; Tue,  8 Dec 2026 11:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cstVXXBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D041F0092B;
	Tue,  8 Dec 2026 11:37:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729844;
	bh=G+/528VzRfmNUagPRxQhOtbGCasV+qho26BzphMR2l4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cstVXXBsPp93wflmvd6Ykb1ZB/BVrX87kbDbzzTw7udl1q+kGgZh9+NkmW1u57t3W
	 mrViILhABpaCe0oY9BwzA6F1kg3doQCWLYwSOBPfkgTztLkAhkxw0mt8XZEDXQsGSW
	 Dn2rpRzzHZ8zTRyBwqnhVmxe592PYf376wEsnczu5hq6fSOLtYezha1orQkQsMO4v8
	 dQzg2hoGxVrdExbdHGSDFbWcuLJutQYA5kiUvAU5nkjUWr9c1gZYQ6FSgb+EXUy9Jn
	 PIIbne6qJxvDabrtz8gOiWCyU2VoxCVMW1cu8wcucir0DLxL7SmCh8m8Wmjb3HlYc4
	 MgypuWXTpU78A==
Message-ID: <sashiko-outbox-256300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 1/2] dt-bindings: rtc: Add pcf85053 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208111209.681606-1-lakshay.piplani@nxp.com>
References: <20261208111209.681606-1-lakshay.piplani@nxp.com>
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
Date: Tue, 08 Dec 2026 11:37:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("rtc: Add NXP PCF85053 driver support"): 4 potential issues
  (1 Medium, 3 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208111209.6816=
06-1-lakshay.piplani@nxp.com
