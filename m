Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048735;
	b=3fZpEpFmNZ1t85COMdm0T7iAgT+s7kn/QAs4MWxxpEPtzbssxuLymprsvSSTFCI6i6Re
	 gQiNN3BZfA6EbY/4eWVFrO2/ekOjh/Gn1HZ1BuFEZ2AkN/v0tGfi1DCS2MBIgqVfCYStQ
	 qTfXglIFTi7OhVJgrGGQneCUIEfB/qd/9ZFSa3NFXgXfh4rlwUSbgUrdFU8Jl6LFGOz5s
	 hxMbusQOM2l4zg0DKnnhFEXV+1CvhzGyH5mzV5JrzjuixlWfVpeHyUdxoQ6YStIQQj8Pk
	 C/K3p7+B3u4x3EsdeiV3WQKMWhtT0ysscV5uINLRNDBWHfebNgYzdVmgHhDCa+HEy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LauTN339WtnUYO56f/iSDU9doJSMj7tAz+AUUlHQQqk=;
	b=b99WtUZ1/vX3LwFnzFxU6mxwyva0G2WOQgIFwyMk+5krXtYajkASmtLm0Lk8W3DIee1q
	 T1aqTVtA3YYpmEKCOTVOfQglKMAQ60gds3m00TivIf55Zpi3Mi/LVn+yv0a/087E19FKa
	 blpJVHYUEPzr3SQzv6Turm0HVWjinREmFykaWw2GPk7SpiJPePDcMwf17k+wuoKa+Sy4O
	 8rDlojtItHV4WUYoJloMy0XvUiMc2CvyxA5co5IPNzxi2M9MDhsQzn3MIIbPRiWa+J8B7
	 B192uqtuAiyefhxEoCvJxrCzrTl+AH0Dp0n7n/iTwQBkTwte1W0m5DjudQCtQ5aWx9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLGaVeuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6F0606A31C
	for <linux-rtc@vger.kernel.org>; Mon, 30 Nov 2026 14:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLGaVeuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2963B1F00896;
	Mon, 30 Nov 2026 14:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048735;
	bh=LauTN339WtnUYO56f/iSDU9doJSMj7tAz+AUUlHQQqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YLGaVeucxrPD51AoVvQ9ECRwyRfukuL+6SBGVHZ49GpOqqrSt4lEy6d7G8arclepT
	 CNkKQ0mWm7bFFKXoH2zezmN5tjsIVroEWIoQKYBIbg+s8bE2/njjmBQB4B2eyoLE8v
	 wRs/vS5Jh41KTGDtWRTQ/l5hyuJrB9i2C11Rm1wMopFdaG3SkaeZhgEnULL53Dhe7U
	 Gq7Diwu6I3isFjvBOm6Us036tIPU9Dmubc+6cOJm0mF37V75HMkaajqZ1RChmeWqSf
	 mL0KhRsiqSCrFwczrNUwzE+Mt0aSXethmyRuiSe0wj/AgFIF9BP63l6re4zB/7p8Ky
	 CH/928dREvUrQ==
Message-ID: <sashiko-outbox-241383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] time: time64_to_tm() cleanups
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
References: <20261130-time-time64-to-tm-v3-0-f68748ad4118@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:25:34 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-time-time6=
4-to-tm-v3-0-f68748ad4118@linutronix.de
