Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793832;
	b=Dj9ceq+gmX5cRSm/ME0+bdVr7s60HYwuAcFiH9paGdq07zr5odEabIbxmpP78vy1QOKr
	 7Vw9BBObfx03S9Z4oZQw1vd2Bx9l3D/ENI8BEQPNamZUcCCDahVD3RtFG1lSDZyTo8R48
	 qMWDdcUu8x+oIIL1KkWCfkRTJ6KYLqpIxixiR4gy02zf3guXRAZBCHOGgWO8EGFkXhpjK
	 DRRQ5RACsGw2jaarrH8DcM5F0VtmfwjanE0W5AiKrKY76uXELyEaxVT04zrLUcwAJsVfR
	 S0dKxko3PASnnrKxX0Q22zvfqur7N8eWR0ivhh214L8EMG/U/GDyOFNCYiMXoUIDYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O2OZDAt+lMKpM6k5Zu/ThjfRcxLH9Y2keVR5qKNXe/4=;
	b=WxigThFw9OQs4rQmhLBWT60EfrVVeTNhfmTCMlGMmlJCpui8UatQ8QsqIkyKalGJPv+H
	 SEksfUOMxyDp/33p02j5XAolCMzI7nD3Nw9SlprI1SN9JkKv9BzGpg8eNkI/oqfWZA2E7
	 z6/ytcHeH/lce/Nmf71ccOJi/CY799aZvYSXMPq/t32G9jm6a52QWRw3SuyuZd1s/o67n
	 HDTX0BNAx6FYMSA4LREwgm2wV1w5kNxJg2BULgtKmJSpZq2fPac4L+UivLFdZVlLT7Ecc
	 SaSLFVDP0kTpxKXynpCk1GrHSjuwq9SFv4jbXXUj7cP8LUHVjMFz0h0JYZBNZ646CnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjAUGQCm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84692606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjAUGQCm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF2181F000C4;
	Fri,  1 Jan 2027 08:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798793832;
	bh=O2OZDAt+lMKpM6k5Zu/ThjfRcxLH9Y2keVR5qKNXe/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RjAUGQCmP8ZxcC4aLpivCs38PF08AlUA84+dk07mq/XJ8pioBraiHzg/pkvy+sR+x
	 Udx6TI/338a8zveBnsdcGnCHRZ8VAIVeuttEducD4Mwt4RhFwP0n2VgaPglrvD/MqG
	 OdJLWMtjdAofqzqIrV6LofpJwXWYQFkQWjDwVY1MmarBwqEL7v75VqM4012Jc40Tc6
	 R87wu3cHTy1u4qi1/eRAr132rurv4ocCcL8Uv8IaGdw6n0ZkLIqDJJAXGJ1USJYO4U
	 CyxpmDAMxfrRogGgHovp7JGaHv7FjVf7mCs2/w0Pp2teCxGvYzmpD1owXmNZ8yuuCA
	 7b2omHMzBiHig==
Message-ID: <sashiko-outbox-294603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] rtc: pcf85363: bound calendar writes and recover
 STOP on errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.66-1-liu1298662399@gmail.com>
References: <20270101074555.66-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:57:11 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.66-1=
-liu1298662399@gmail.com
