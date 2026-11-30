Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017074;
	b=UENTx3TeGX4pYixdDYnX7zL7XB1JLeANT9TF9TiYEq1o/5hh3hxpviAoRc7P5f2tZNGK
	 25b/UDmMvbdj4zTua3GlIFScZcXxPqyPniz1B0M4dvCtMtWpSt3IxFc21ZHBMR8ezGuDJ
	 AsLGGlstIRTBJ337YaqivCk2n4YMfL7TAojw1dPIkztnPzWRypmJRw6tnbfQlNyVTvbL6
	 m2OVuic8aAFOPAQnyvoxkrb10aisuEvr+RJwNrKBOqzuMkkBcUJWX8uuFmnBjB7WIkyix
	 WxW4IPSDefDN1GOuN6DdDn91XJTpLFAGGkl/TpBAfcR7lXy/6gYuFn7cxtMHO9ezbyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WbVYY/+PX4WWQp+HxGDz6F13hLfJEjKw8qH0Biyf1mQ=;
	b=2xfd5kfgKl5VTrDc+tqE9121EJN9sfcs6iTbrgrmnJ1gCymND9A8TuKlg3ISu4hlMH6I
	 N0nVtUcosYj9B3/DW9Qwg6ceuMUgOcRWcTfFj3LPrMORF/KoaNf9bydgOFGJXFJuGD1Wu
	 ZTxplZRRmGFNTE9WDHpZIuFjRAbNVN2o8LWzSsN2+yuNXtCFVrULbXBgx+sPqp3owMqgo
	 wvVdgFefFU+phPeq5hjbYGt16WXPEQN3YWfCLmOVqkKarbeuKWPMmaTS40WnLTpKgJpCb
	 lGQWnpEfwJX2vidOjCjWQGqyApmqwZHIm1C/UAM6ckKMDEpvouXNTc1Zr/dVz0WmyfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdCU6BFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59529606A31C;
	Mon, 30 Nov 2026 05:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdCU6BFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A27AC1F00899;
	Mon, 30 Nov 2026 05:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796017073;
	bh=WbVYY/+PX4WWQp+HxGDz6F13hLfJEjKw8qH0Biyf1mQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdCU6BFh0jWyQDGUxYi90h2rUEfDcPQBmyUHxHNZHqnPWcQ46/sYfnJ7uR4riQ57R
	 Eka6dSkcdZkLOj68L/epcXsHPeG1AHSVdqg2uoSXqKqsMrMXO2Pt5uSlvc9bBasDPV
	 ShG57M7QG/tjxl9X9Tj7EcvyLpwaZSoNYPWIyKFchIBriiq8QYOiGmyfyKTVxtoEBL
	 XUmbE1nof86fgxdeuflBYlHFnrxMgrGF9YnH6J6t+dDA7psVK+W+uUgw+BiDijMjHu
	 bayJJAIq7FpPYQAvfuim3hhBjIcbdUfelmLpcY9oxcBPjJCRRPZVkWYMg2iFM2IL8Q
	 ZLYpiHV28ty3A==
Message-ID: <sashiko-outbox-240406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] rtc: Add NXP PCF8525 RTC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261130052823.3758338-1-shivprakash.gupta@nxp.com>
References: <20261130052823.3758338-1-shivprakash.gupta@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 05:37:53 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130052823.3758=
338-1-shivprakash.gupta@nxp.com
