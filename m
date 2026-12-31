Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706136;
	b=EezlnkqYO1DGjCmGMKP2sCRRG4I0BtGbe6yuq/eBRlwTkX8Qg0dyUgJf/wwJaE9s8h89
	 8xcjFovJ3wU4j+NbOLi06P+v4GDbGc6IeueJyUioRzPgxsYARQZSgM0At2itNwytgOKLD
	 fHbsN8lT757wZ5V0Mcd+LahvRvD5S8CB3YFAvGxZfBLxmIaysaQ7rv7uU9IQXc4rxSwu3
	 hkJLJWkX4f4gl6zrBxL4Y0j7N0DI5csYp+5gssB1ciIoruMiffLpxqwGVpKyo48z00han
	 uUMTK167PZehjqFeOFU1xV4DUjO5Mfa8juC6LacbFYo0xx/ATZ61Y1HbD5mF7dqvVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ei6QEv/c+bjQTnDQN3U+WJEufohZp1qzFLRDu10Mw0I=;
	b=c3v2w6JkQ++hCIWs45dZs5baWm3qEKS1qajKhTDNDKSQjHSUJERy3ru1xcLurWdvVk67
	 HoGCVOvl/lZqzSlKgzqXqInO9jmZBhsyFHjobnVzoiWKm5ilN1Ly6r6KIT1e+Y2vYBzqG
	 W4JYbYkihaSVeYE1udlLHaCNTFC1f1uAZJ520m3H4SyAx7VMNEG32lc4g/IKyBtGpSlJN
	 cLJL1ZFQvY+g9Wu4fheFSwq2y37Jb1+lv5GD7ydvtzh5XaAeul8MzGW9FMDIJ9e50YiN2
	 yu1/gF40H2W6RLQmcTYE8BCS6dhDjNTHaevGWD1tiCSrH3wqXU+uG4fG1+lZSUGXyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oo/+CGwH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B43606A6B3;
	Thu, 31 Dec 2026 08:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo/+CGwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BBF71F000DD;
	Thu, 31 Dec 2026 08:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706136;
	bh=Ei6QEv/c+bjQTnDQN3U+WJEufohZp1qzFLRDu10Mw0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oo/+CGwHJjChc2A1+qAGBaa5LQ3jL+3EPAqaw6/IBC/vf7wTy++an86IROo8rPAo9
	 /td0ZK3rggQV3dqz55OaQkZD2R6B/mFXGfTHhngUDT978SpM9cEm8jz/m52ajnSLyl
	 pKUkYkLww/G0DYVubpc9ttmn2Enw6g4UFS9DG5uGqveJLjD+b5Kdq4+n9NAQdQ5WRf
	 MTIKNqLE4bF/S08cEyDjfLbNhEcT6L5o5Gu2IOHBR+Q46xX/WGumwmojUm266aAIBD
	 aM9tfOtWVFRzcver079jNh7YzFtsm80kFleNc5qCkxm8SAjbYwmP9g3HdUCJwrm6Iy
	 QYlVFSnUgSdqw==
Message-ID: <sashiko-outbox-293739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/4] rtc: Add NXP PCF8525 RTC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shiv Prakash Gupta" <shivprakash.gupta@nxp.com>, linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
References: <20261231082247.1969688-1-shivprakash.gupta@nxp.com>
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
Date: Thu, 31 Dec 2026 08:35:35 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("rtc: pcf8525: Add NXP PCF8525 RTC driver"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231082247.1969=
688-1-shivprakash.gupta@nxp.com
