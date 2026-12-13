Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153840;
	b=rUOwRR66jlgB6eS/YifxKk7Rw0nhjMl+GyETDZcTbGigCpywmks2kzHriO2wWCF5R0wV
	 pTyUC/jgvgeWF9WqOlFgInO8UfR5do048V3VS1jilJm8VCpyJGh7X5VQh9Kjvv6Qule2s
	 bMP/MFbIaf3noHXOkQ5N9bPsXC7czXMG+Q/sw9lnMneyjd3mSi/U5BfkvbfvmKFQP5/F0
	 nTyXEN+6D+tWiEZubS5s+kYTp+LJsnKL4T9r1IyIM7xFEmsrnrWMl3dKBf9ANLEeKp9uW
	 MIJk06YHvQG3AApDKy8pDcugMz1LVXh3Xzbyj5XrQjYGptfYSduDewtRLnblgHUl+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153840;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ROUugyLdD/LJ8n+EEULD0Y9Kwy0sOq24xMacMnvuQe8=;
	b=HvVaxe7QWDtbIixO4xtwx+3YuDAJptTG7JK/cVFxBQohHju0nKuiFrTSh4pGBBqLxWyy
	 jteJHilBlN6jrNFSwPfwilxv7zB11qhdtGV5f27aOGlld69lRvfRTQeGGyV3B0gtVFwPE
	 Ptx9QsjPdlUkWJqBf+Dq9wgpkYz0Vx3JGN/jgBqBB3v+KEYZFNT7ZwtzJDp4uD3dB9UML
	 vMwZibAOTJ1pgwm8KL0pUK8JuLBguLk14IowEp56YNvaMpbJTDCz1qmWDHDIvzvnf6rbf
	 sKthcIH8AmiyA+xG5eaNX/VufLUYbXCWP4GNZ5JXJNTxx8yFTt9qsIdcGjckcaE/MDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDKn662B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4231606A31D;
	Sun, 13 Dec 2026 09:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDKn662B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A8A1F01562;
	Sun, 13 Dec 2026 09:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153839;
	bh=ROUugyLdD/LJ8n+EEULD0Y9Kwy0sOq24xMacMnvuQe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDKn662Bi6aDDtZFR8zADCJbqgkZghQJ69vrvzPVome1mll+RUm+IUW4ztaM+rVVq
	 h9u/2WxNEEeedRqPVRaw+D9w1nVX5f9pD2/ujFCaKnKVHstIHxJuGe9vrC9koVRMwK
	 JDLsc9aMVTn3jloOIw8MvL8+Zah8MZAfYI78OW+fhAS4bx59LhuNegM3UJcUb4yTaB
	 h6BdrXF98AOONCkMo7qceyA0CXushizmMcBv7+mO0K77KLyHCP5L3l5EMRMz5BrYyz
	 KVs8v2annm/NQuqDQfKzqi8ScrIxkfPSGOlwPyA6H6kYbYgJMyoWUVxFzYeE2Qieeg
	 6C03a4luNyUdw==
Message-ID: <sashiko-outbox-266552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] rtc: mt6397: Add the MT6685 RTC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-rtc@vger.kernel.org, mfd@lists.linux.dev, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:23:59 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 1: no issues found.
- Patch 2 ("rtc: mt6397: Allow other spare bytes"): 4 potential issues
  (2 High, 2 Low)
- Patch 3 ("rtc: mt6397: Add a year offset and alarm quirks"): 2
  potential issues (2 Medium)
- Patch 4 ("rtc: mt6397: Add MT6685"): 8 potential issues (3 High, 4
  Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-rtc-=
v1-0-f47b95696e4f@yahoo.com
