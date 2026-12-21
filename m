Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811907;
	b=jv0hHv+cAAAAyR8rpjpxHQPTi0chg/tJ/2W1/ZYRaxFW7SDSsI/QGybq56M1RDp8hWyF
	 09LUAj1G+d/37NgCsfTHo3XFE6+QLE1Sqk/IvdYOpBPKtM+eeRm5JXY7tC+e6h2Wco4SH
	 B4VFnvyd8S9q1dAOzHvlXW/mWTaDoDOHPZzJyejsMeO6MVdqJRBBFga8fr4LEt/TPnnF3
	 b3nxYS24Cu6ZWiMIhmvE5Blh3/1VmWGsJGWtxY/k9Vv0qFGYn+c7GzHCIc9rfCVZrrP11
	 wVHGwvxsbkxtC/EI0q/1TBoD9PvvfkETdRGndPos7cMah/zqevZElbjO9pmKv+4TESw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xUTjqcwRgFzmhG9cndQTYda7CBkCl0HdEK3SK8QS/mc=;
	b=RfT/+CkRhNPBW0M9NY6wmQLOqOVgibk5hvvG4Gj8Y0Of7LmyyqdP+miPthmaYsd9CeqT
	 UMEvNifZn4ghHNsBjLRIEpeO11HTW24sXp9AQYp6e9RjHJUNioZO0p3AXUyUdpr3H8xIC
	 HdaM4sWDMKO3dkIgysf4nBAl9hIdEWam4g9R19URlZtnFA7QEkPGk6p3i9QOwmu0lIXWy
	 vgg7PyAn++YzBJGe+c2RL7QGFTCLzRhTa+Icmn8z1b31QbjCO4nG8NoSzc7m1wjWRdWDZ
	 9V9ihdzpfOkNAFMNTqsOpM4W/61rAow5K19BMYlf/OXq8NDwRnuyfwdIhA1D7ZMJeKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TRs6/O4+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70AB606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 00:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRs6/O4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766A01F000D9;
	Mon, 21 Dec 2026 00:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811907;
	bh=xUTjqcwRgFzmhG9cndQTYda7CBkCl0HdEK3SK8QS/mc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TRs6/O4+nj1VhgocBR21NahBO3zOavQBNgGJsVpprIHFKdnakBeFET2Lwxf9oUbCY
	 kWR25S7s67x2nx5vxP/fUJfohRD7YURmtmgWa5qFAoTxusrvq0Tyi4KFMal8ckR4rl
	 NGA0JqMRo2njgbXC+flb48++w0r3jkiqkZeh09VEKOUe88TQze8hLyjx5/lV5RwVbu
	 t7xJ8NoNYLAX0h4yY5bYD7NEQsRimVV4Jki5IXA8Mx9KoDD9hw8nu8Mc9EFXvjREHx
	 HNuavpXHYiFppi+J5f1tRF3QyTYhtD1SxJpIh+YXBmpwBSgUPm0UaZz6o/GYpwz93R
	 Em6qKpG6dQl4w==
Message-ID: <sashiko-outbox-280731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] rtc: rs5c372: add ROHM BU9873 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Tatas" <michail.tatas@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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
Date: Mon, 21 Dec 2026 00:11:47 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221000500.7651=
93-1-michail.tatas@gmail.com
