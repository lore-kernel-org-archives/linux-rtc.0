Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540194;
	b=vrkCbhsli6xY4dTFCYz8oU//7L7ZT0XxRsnrYse6Ogd88M524QCSW/w5DeJUdqvbwSfh
	 GLwzyw4tbucbMHUCqYgD6YfE5HFyQh3+LZhwhbpVwSYaue/uDhGjYGZDiQmffKViUpsW8
	 sA8jgo4qPLUMEV6YPOwFIV0/kOZ4PlTVhRscFqg2zJ6MFUlOf4rzD0dpWKaOBVCyOjsv5
	 bwBTnZvxZmGDObF2pdDU7i3dBe9AT2VQDK4JzHgtxXxjfWR/QXf75UkSQarwWoErV6Vla
	 H5Kvqet2FHxSFxpmh8g8eW2lGAg5pnVFB7lu4vFGFSPdEIaWN7ZFgHKaYj+Gtuvciyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EsM01ffgDaXtt8R7zldnrFNcQAtbkY1KksDUXsy45D8=;
	b=LObxsKsoV1S5CnG3m9i7odxwHVg4wJFH14gKkb9FSVkyWLFZ0TaY7B/mBU1c+cCp2kIW
	 Bge9bU1drTjVqu+KiWjA1QFWyEZeldNl7cTFJPwydwujEoXpGGLh6BnKt3k5ycxhpAZ0g
	 076hLpSPHhJixUg8TpsyILAbq8N6zEtpOCey0I1J6KwmLweI5WH6RBKB+l3wZkBZOcdtz
	 XldE4bru+zbnhqXD7w/+n5551rmVcw7cI9rbWstzbd6Q+ZQXoZCQdxoSEHEMDqnHWE9S+
	 M2R7DNTjgbPAhstEo+sqbx2/A69lKW6N1yGqz/1TUWZzUu+ZayKA23Qr6nMOG30AYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS2MzerE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600F7606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nS2MzerE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E6E91F000DA;
	Thu, 17 Dec 2026 20:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540194;
	bh=EsM01ffgDaXtt8R7zldnrFNcQAtbkY1KksDUXsy45D8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nS2MzerEjQ1yeQak4ZqsvNCi6Fr9rz1X4u5QlApY8lwjjm72XZl4l06Ly4p4R/Zs7
	 j8oCQXFcFMyB4jTqPmq1xL+EnkRLsGx8EYBQ3txlVQtZfPvt3dBA+ZvbbHAyR02tv2
	 jl2gZZiMvvoX8Aoe0d5sPLZcGGxJz0cbvj8F1s3dzD9BYNyik3AI+32ZX7xAxIIdGm
	 bgYY28a4lJfYZ9oikg36NCG4znJ+wvM6EGN8OJvDsiRlQal42VgQM4XGa+k6JHS9Ix
	 R5rHlAFgxOL+66tT1IMU1OFiLuCk/gKeA11H0OzfZOzhfcZTQrIBIURZRGlpsQKmyk
	 1wkwjY5xjP0aA==
Message-ID: <sashiko-outbox-276196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 00/10] rtc: assorted bug fixes across RTC drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-1-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 20:43:13 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 6-8, and 10: no issues found.
- Patch 2 ("rtc: mt6397: handle non-DT platform device matching..."): 1
  potential issue (1 Medium)
- Patch 3 ("rtc: ma35d1: allocate RTC device before requesting i..."): 1
  potential issue (1 Medium)
- Patch 4 ("rtc: mpc5121: get interrupts via platform_get_irq()"): 1
  potential issue (1 Medium)
- Patch 5 ("rtc: m41t80: use devm helpers for square-wave clock..."): 1
  potential issue (1 Low)
- Patch 9 ("rtc: omap: prevent NULL and dangling pointer derefer..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2-5 and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org
