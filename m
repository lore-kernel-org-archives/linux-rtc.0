Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594872;
	b=ZCHrVqVhgNBOfPWz/7En5Uks2e1VCXn0PMSaOd+Swbybx6OjtU1iyYPzphCY/D6IxG78
	 y7B1ExUCXiKDeNdTuEuXJJjjWJFDXey5JYuDh0DjKZvKnrlu1nMNptV+uO7rXTOkXrhaJ
	 I0Pmqm6/nFsb4OSiUNexwyo4VgPUkZh0R3atfj76XKKqjZ+y2hbwdCuh3qfD4LAYtbE2W
	 g/1ZmsbbJWmZTnKGAXdknIIn/39gimnj3LWL019Tp//PnZWWHyq3fHHRYQBeOUJkkkaio
	 nkLA2vXAy4c0c1mCPJpKe9kVKE+bS1y+8rAsssaa/8OWI3nLWKvJ25NtD6tFpkTEQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hlNXOSO2WZUVgZtdYEKqJe6gGsqgW/rgXVqbOJBZHlc=;
	b=fec8yjFCSHY0MKXLLSsT2HPXIbel/INJWRcRggz/TKv3qmI8CHOjR0JCz1Ii+hyozUv4
	 dZ4MpcJ0Zs7BjVBD02ZCUztcerBFOljJ5QGdK14cMHHi5jE62a7o10BqXF6kFvRnJTXEE
	 Nw9KFiWOtxkKuYLyMpjUU5G572k+QAoVAA6K2qFCDOZ/qPyphBxlDveGeiMQ5waUYwycP
	 GclBtrvWQ4E0EEK8t5z5DJ08GO5lhhYNnEvY2f8K9Mq8+CsSdGGVDnyiFRnp5P7JFomx1
	 6OMr6FnRmFw02cvHmfMLhHKtAUR4oBj1rEkywjXgkiivIui808j9/9wsKnYDltfx9JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBCUQjB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908D6606A32D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBCUQjB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA8D1F000D9;
	Fri, 18 Dec 2026 11:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594872;
	bh=hlNXOSO2WZUVgZtdYEKqJe6gGsqgW/rgXVqbOJBZHlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DBCUQjB+kkiyhQ8YIpsEoeg1XSzFP+BA1W9u15cuS/MLHO6DQEu3lDkC9/aofpmi9
	 gbbLGLJKepnHJ/UjH/izwkYVl7Tm8urbUmyJHU/2CIPtv/qCz5prIjPNYwq70RXXQ1
	 20zFAB1tdOX6+Nvde1kNhnxi3PGT/J+aAleJUCrQ6QXJmz4EhDD4l+NwcDgNswb6ZA
	 KJTKSXJcsSizKr/c0+Su1jymo1NkmHFG/OAo6ly0hHT51zZJ8hgJQoq1cKZGyDfVV0
	 U6+FLurMylAPeRg7+zxYtrk9uPrCdkRRKxs5bWxjy+thoaoEjgXYTVVBFGclkm8xzU
	 kFwx5p1tbp8jQ==
Message-ID: <sashiko-outbox-277521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and
 RTC driver using it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:54:31 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("soc: qcom: Add pmic-gio GIO framework driver"): 1 potential
  issue (1 Low)
- Patch 2 ("soc: qcom: pmic_glink: Add GIO pmic_glink instance"): 1
  potential issue (1 Medium)
- Patch 4 ("soc: qcom: pmic_glink_gio: Create RTC consumer once..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gio-framew=
ork-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com
