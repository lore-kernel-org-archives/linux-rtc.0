Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881717;
	b=fBEXhR4C7CltAp1Oodk2ECfPf1bsB0gr/jgQLC64jeyuKWHZfC+OB3YUJ+9vQYb/sPgR
	 BVxSJ4pjWwUqzE9mVCH3okqCZNpsmH+K5zUYUr4Ww8Fd9SmPagkcs0jHtFKbQ1oYLthvM
	 /PaTBxGj2Rz/uKlohkihUhcZ3nVWznpqID5RhlJjlXVPU6dpkSCLWrtxrOJjOaxWYcaJw
	 Q85VHLPginRQnw93SmuchSvBZctB5WkRrvYIFqtjWpq5ILq1SJl++J1t0XAMrs3TIUq39
	 7Cd0EuNmkbu921Cku07IBZFOW15vKtH75HBFurnfKdOWUD8LrjIkUnWlMj3KTNXWPvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AIyEtpZKZeP7Tyct2CSZ3j/KL9qojxkBpOie5vo0MTY=;
	b=GUubEgAY40KZWwW1SpzLIS1i9VD9Lr64xF0V0L25wddYqCIvkiTV3GUOJIUJsna0yF2N
	 cc5hFGeOWF2v7a/k6M0zgkuUVa1mw2JO5t9GeWVoKSFuWGgsDGRaXE/yyE734fvQc0GPy
	 KQ58NyoYJ5sh+zV2iAEvUG9ksOB//3/mXWXsiqGKzqGfL8kitrv+dqZCRT8IMz/697pth
	 QOZPycMt7r2ydDgpzIMGjMbixaULZQXozqANwrxB6JnFbqC00wW1IyF0rPmcZhmB45zC/
	 be8O0YwdPuBeywERMpfqcaLbzBGFHz05kOhMLG+hQ1FlHiLfUDOhtclzpj6M2UE7kow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVLBAlhd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213B3606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 09:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVLBAlhd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913771F000CA;
	Sat,  2 Jan 2027 09:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798881716;
	bh=AIyEtpZKZeP7Tyct2CSZ3j/KL9qojxkBpOie5vo0MTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OVLBAlhdLBMwNdPvke3wh9j6V5coL1MmvWZak+dHk8dJUiAnbJ/Nl6bYXRN44F8lT
	 uVshe/4hBMsoXZrphWMVmZCkct1BFEtGp81LnruHjm6NAWdYA4NdgH1LRGVcVsCMEE
	 hrAO9YtRDBR5xFVWSgtjuFsyOfDLKZVulqpP0vl/Br0y4Alx4jRED5pgbdRXJAhN3f
	 mqn56oZF+BwnEWaxu77cpgtxlRR5n1llkQU2ugNmPuFZ9LNvnkg8Due5opH/EvdWYw
	 cpk2xqOJM8poj4o4DEn2LECwP/J8/Q9VMGKFt9cYcRnM249zYVoU5fu8cv2CL1Vqxy
	 YK/EC1GLG3MAg==
Message-ID: <sashiko-outbox-295283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: raspberrypi: Use designated initializer for
 platform_device_id array
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sander Speetjens" <sander.speetjens@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270102-rtc_raspberrypi-v2-1-ec37398c6103@gmail.com>
References: <20270102-rtc_raspberrypi-v2-1-ec37398c6103@gmail.com>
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
Date: Sat, 02 Jan 2027 09:21:56 +0000

> Named initializers are easier to read and more robust to changes of the
> struct definition.
>=20
> Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-rtc_raspbe=
rrypi-v2-1-ec37398c6103@gmail.com?part=3D1
