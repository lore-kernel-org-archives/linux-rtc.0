Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881911;
	b=U3JFZG7wHZLGomrkY7WYvJf3lHYihCAedIZH0dPCpDlLxnnz+bN5G2J5a57g0aUTJ3N0
	 Ce2a/XDHN/YJJdz2XG5yoL3UBAG32tlNZ9DOX0qExkyG8h7DzCat21eKYhaPOXjmmxp3u
	 0g3rcqwljBuy9DGPsKqDTIIUo0Kytw/Mv7grZAa6tFf/ZnqhtdSS+fRaZkD5GGnPIxr3j
	 MTciU30gYKs9rJFjv6ezUq8lIKhEDn8DS+wOTfT2f+GhLzk0GJy5u65GnL0REF3fUnwGm
	 8B/vf/gbiK8yhfoBklZvhu7ycM+04ALzmiTR154RaCneVhgiDh6+oHjfd6seE7adPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T4O+p6QuUPyLNIbKrKnXD3+upbB1hS+Z8SBRKBL77VA=;
	b=Ntr54OBwd7H0VNRxjGf/ZcRwRFm6kfYo1vbdzCv7za4qU6c6o55p5jLp7rJPHCiD957l
	 XaLjB51YJ8JQ2ypeUvCLIK0XDKssk22zKUSJTy8lGZ0YbPpy+bx3V4CMQG1zM3vTOcma9
	 XgGIOZwuyPoIgpE9aR9ZtCedSBIJi1rctwL7geAhjmHoyaJRkqUA1HAYwg6yPgc2cXDi+
	 +Ffcc+eCHxehJD76SW2kXuX2Y12d8kwy6IHoWq7PA16GvNkiT4atXiuhNzpQAQxFDCh4W
	 +ax45bL+5K/qmRUP7BWrvtQEk3FtSB35Uzy83ubFNiXzrRdxwN+XuWKUZsmyeW2b59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZbuok8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D4C606A31A
	for <linux-rtc@vger.kernel.org>; Mon, 21 Dec 2026 19:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZbuok8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341C21F000DA;
	Mon, 21 Dec 2026 19:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881911;
	bh=T4O+p6QuUPyLNIbKrKnXD3+upbB1hS+Z8SBRKBL77VA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZbuok8jCFPvK38lqFMndI77LXWZezBkMSdtE0Zfkj2m33p/vb3MQanRgkUnW9q5+
	 p9wlFxU4ItxMYTRn7nufyIFB47G+Yy4rICHUpZvEC8ENTNw7W6I2lrdHuDXk72MBuJ
	 h9DIrmtOiOCqvQh3JexlKEljvLD6Dd0XLgZaMUaDfOTjxYtgrYpmTCgDW22XgwKHqd
	 wSdbjaVlMKWBLbacHQnn13F5UJ46ukG/BajDYYZ8k+hWepkfuOVREQtUdUanTfAki3
	 v+0zoVpZc8AakLkfDEqENeAy/rO9hJGy64kqfBNVWOBL40bQ0oPWnBaJ33gCgaxebl
	 V2heTUoYCZlfA==
Message-ID: <sashiko-outbox-282951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] selftests: rtc: fix flaky
 date_read_loop test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261221171316.1184659-995-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-995-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:38:30 +0000

> From: Wake Liu <wakel@google.com>
>=20
> [ Upstream commit 82e7babfb39fc5a4f58f2fe725876363810f35bb ]
>=20
> The test case rtc.date_read_loop in rtctest.c fails intermittently because
> it checks that the RTC time does not advance by more than 1 second per lo=
op
> iteration. However, the loop sleeps for 11ms via nanosleep(), and if the
> test thread is descheduled by the OS scheduler (e.g., under heavy system
> load in a VM), more than 1 second can elapse between consecutive RTC read=
s.
> This causes the next RTC time read to be 2 or more seconds ahead of the
> previous read, triggering a test assertion failure.
>=20
> To make the test more resilient against OS scheduling delays, measure the
> real elapsed time between iterations using a monotonic clock
> (clock_gettime(CLOCK_MONOTONIC)), and compute the actual number of seconds
> elapsed (delta_s) between consecutive RTC reads. Then dynamically adjust
> the assertion to:
> ASSERT_GE(prev_rtc_read + delta_s + 1, rtc_read);
>=20
> Signed-off-by: Wake Liu <wakel@google.com>
> Link: https://patch.msgid.link/20260929152212.2092062-1-wakel@google.com
> Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-995-sashal@kernel.org?part=3D1
