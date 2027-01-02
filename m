Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881410;
	b=nvRGTiALY6mZcD3z5wyrS10QG4dHZhCZy6fYva1K8g0GqE25gGtUPWuHpmeyD00DQDVc
	 22hsynDXnvbNRRyawNFI0ykHokfRjgv+sBLQ7JLAk9M6TMzRKBLFsSuhWDVAKCHnv8szZ
	 CLyHpiOs1q/fkgUx2Sckn8+nkUd4qgpnlNnzW+noSCfKWKVjjAy57CXrLtgle+/bp7JwV
	 xL/GmaJWRpTAfqAPtMhZR7DdlSqfW+HrKKYp9e4D1+6FIn0In9TMl5jZ0D6OJelblDHFG
	 h3RrJOuXQR7EEuQFA3P5JxkYNzE8A68em1mQwTIMHCadtLohgO9lXTfDb/8eNNvzkGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hTolGRTyCLYOWEjUWuRllYUAb1vL6NnUiU7C3EiwPa8=;
	b=Gaup69nPn8E441+znQD++HGezS7LvrBewsJHEen7K57LVp83MpPbUhm19QplKXJ7Pv1J
	 c99QxgQeRkGZKgzPw4WdFUsxE7A4FOx7SpTpMMxecugABS+cew2hB+BnCX2QLmiaJRN0B
	 LVO1lgY1hSJ22pZsnLiBqXreziO6wpHZTTVghzrwFqCNsr4aKBKqqOMNld9SAJX0yM3NR
	 nvDBw+pfR9aCv6FvVZ3dHoBzJkXdqzIU/8FezkSQwRAz9sD6AvECXjLFz4yIPgSCyCuqU
	 vj2Bk+ck0CH8HexdEqTQa78BJDGW+D0M/iYDoOjm3dJkpimN8cBgjjwKEicV4+QeicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx6GJ1LF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A14E606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 09:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hx6GJ1LF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDA21F000C4;
	Sat,  2 Jan 2027 09:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798881410;
	bh=hTolGRTyCLYOWEjUWuRllYUAb1vL6NnUiU7C3EiwPa8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hx6GJ1LF2kFrui4FnQA6QN9tn91/jQMpK4AaPOpZ3USKcfYQO1ViS6Ah2xE0w2UsI
	 5Du6CnL2ezwT0rGvjvRICLdPJm4E0Rd2LTKffvgXEtxA2MHOnuGFZ6W8QYAQAPrMJl
	 2ZFwYZoVaKCYE/93kUMtyHo2+8e9Eewt39b/cd7gKLAnKlqrbl/Wb3JcRw+olzLb01
	 bBiQkMxrBBI4khR5cS494JRoOJV8RaUWD49hXzM8zUBz8wcZ38weMItua67ju0nHJZ
	 /6f2FxX3C6I1qhgPRi0U6gAXYhUZ8RRriUQ980K1bOcdecqBRL2xv2HqwpxLcaMFsF
	 X8JPqtKZHm4RQ==
Message-ID: <sashiko-outbox-295280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: (rtc-raspberrypi) Use designated initializer for
 platform_device_id array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sander Speetjens" <sander.speetjens@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com>
References: <20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com>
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
Date: Sat, 02 Jan 2027 09:16:49 +0000

> Named initializers are easier to read and more robust to changes of the
> struct definition.
>=20
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-rtc_raspbe=
rrypi-v1-1-e3daf836c257@gmail.com?part=3D1
