Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568241;
	b=V9WSGAc4+5hDj01TjIPvOzkK4dMsIal35u6/9/0IaoSu1/PRyBLelCR3/jWPRVeM+6s9
	 pWAoqdwVf9/XNY3uwf54o76j1OB5539MuOlNercqQep3fXABzYYhd005LwBaEl3OBvvXo
	 ZkfDs1xF5ebXonA1bavw4NeHZD7/oXGcbcZuYFyjfG4BKpNMvgEtofa9GJTaorh7YGMlx
	 lapyOI2yAEvlWBQ22wYB/2FAa0iA/GL/ChC1S/Tcm/FieJBUSTjsnE8ECT8Wv7f8YvvlM
	 xcUGfUeJBRjCcyvf7P5n+w7k0ZD3njvJ00Wnr4b3Goj6DAyTB6F1hXc+pudB1i4wOrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568241;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fAc1AU5FBoTkKGqe6nkpxr26ne2lZLMG8osstUneU8s=;
	b=VJ7od/JZLp6tZw9Ktw6TKpHoJrG+m+L4QDC06seWk5WKJ6lEbWaCQQ0XRXb/MEqei6+D
	 VqIfNhZCyMB+B/k9D9DfhSJEDkuXjAvFKnVW8CyLjoqi4kvVzIRywKCq20rnfieAMmKzn
	 Z+ezd6ND5Yt9YS7ymvqceaptTIjUAjdDjjfnD4RW4aA35zlZis/xhtf/2vDXE0nvzZ5Cr
	 p8ElQDWDw77KcyYDlbPapXi2CiaPB3kjpACBfcZf7hUwh2qbnADvDxtRja0A8fDDaUNWF
	 8RV118QrIXgBUNUxtln/aZFO7CvwT2egY4DeX/fPhgRnQ4W8eHcvmQO4l5n0nduYXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8s18q80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D5C606A32C
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8s18q80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3601F000D9;
	Fri, 18 Dec 2026 04:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568240;
	bh=fAc1AU5FBoTkKGqe6nkpxr26ne2lZLMG8osstUneU8s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k8s18q80z+gQjrgw2eOBsT8ibuuVwSFwlbq8Mk8x7b0dPSfk2yx+xYfPOlIo9mxQi
	 chGuUcS9bUyoXUSBtU9pvPB3qs+DL5dTvxunepYc2tgJuEowXuHxH4jwGg2slXriMS
	 /6azIGkZanQ6hOq5uSP3SV0xsLuB1y9qYKdesjb1QUL4tCA+tstM83+wMpUjGPsDJu
	 bipX0BrGPEHwPivf6Qm6QDlYfOBgkB9SZ27uLIunv3BdcZp+6ephADbZ2Jw4QP21+v
	 LjOo6ivr2E/fnIej/CqrA8Yhk3GnorB+a0nYeMcoLVnnwpFB+vID08kRjmieTXHmRP
	 zNIhXJ/Uy7mpQ==
Message-ID: <sashiko-outbox-276698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and
 RTC driver using it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 04:30:38 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("soc: qcom: Add pmic-gio GIO framework driver"): 1 potential
  issue (1 Medium)
- Patch 2 ("soc: qcom: pmic_glink: Add GIO pmic_glink instance"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-gio-framew=
ork-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com
