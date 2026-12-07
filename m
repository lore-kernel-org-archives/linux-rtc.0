Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641627;
	b=huZzvxoY07bDG3R0o8fIU5go5mhd7myhQ7ktJObC8kHBbmvHyfbTnNV1cY2HEaMAI/ww
	 Vad6IEXkPFM75lJsEU2r5NR5JGrmn69fL3QHheh5XpRo2qAUhtCiuI3q/P9qz/Q6dOYuF
	 pYnhd7k5syJNjOV0bSDKxfOHIT1gp1WjsetyOrXQMaVYSQDWfWIqsqFsjLizi74+IAri+
	 GzgRQmNeS5vQZ9XcjfolHyR1psWXzWgQJpFHZJ/bdlcWkJFb1IFYHT05nX+VRkHOcCGd7
	 TWceL7mHTASXo2KTVewZJI4hgikN/DfYFRRAE1Jjia1Lr0ov/VYbw9mKzUJb95TlOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=WpwKkbPa32AuSqwizK4B09YnSgRpBGW0b/QlJPZOTbg=;
	b=D+6Cimb0/6Rr0p5wtysXjgPk/ymMV9R95NGr7vdAJN3kHt6GE1QIovrnGPIqptIJ9ZfZ
	 cLvnHHbEmPep84U/NYQtzKN9ZV8KxfmRoAWSTYcg6DC20/+1zKBmj96L/Pl/kJ2n6Knwd
	 JdSGM6XNs5r3qi9Yxn9udl8zl/2JQh9KquRSx/UAyG4/H0MS2ee1gVXAkDQsCkQES0SGI
	 Dj14c6/tpiUTdqaDMz5FhhHO8SkV6/rzeogPrKSAUbYuODG+fxA2WJF0AwsJd89a/Nq9m
	 KzCryrvXrYLfdRu+mvLULZ9zdWaSNa3FNUDRmyamd39TYG4GggzkWDEDk4lYNb/p2cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aULu+dlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569B9606A322
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 11:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aULu+dlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB771F00A07;
	Mon,  7 Dec 2026 11:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641627;
	bh=WpwKkbPa32AuSqwizK4B09YnSgRpBGW0b/QlJPZOTbg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aULu+dlGqYkuBr6VgZchFknhvTKMyDNxD+417Vh2M2cHYKtqv4EZ1ROzT3Bu2Wxox
	 PB75RFBwOhsQRTLihBCh1Qp7E4cQjUJde5NPpuU45KeQWqnKiy38J2kTXvSV4AwUDG
	 BYH+rDQIXWeslmCt2en2q2iMMxbu6b5vsHQNuyzhtuZ5EM+c4BsSwNJL3gDCn2XZs1
	 219S4Zg9XtQocSA/z3UPUZyP6jValuxIExON1bZ91xqdvGbgkxnEZ1bgwnHzBjAJg+
	 K/+LjxrhgFYCGrFL/AQlU+fexiTwCy3Yo9F9d1yB7ET1HKr1XonT/Cipqt8NUuqBqu
	 zhOqT6Ep8Vwmw==
Message-ID: <sashiko-outbox-253853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 1/2] dt-bindings: rtc: Add pcf85053 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261207104101.3113844-1-lakshay.piplani@nxp.com>
References: <20261207104101.3113844-1-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:07:06 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("rtc: Add NXP PCF85053 driver support"): 4 potential issues
  (1 High, 3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104101.3113=
844-1-lakshay.piplani@nxp.com
