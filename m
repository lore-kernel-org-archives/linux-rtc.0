Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792621;
	b=sQVfBDkKuQ/l/xjGuIQZl1/YtWS+059PKcRp1OZt1SziZbkvQdJ9bnF0M5BCINXQL7K/
	 8Bjbk/bt7bMfY1vG0UFkhc9Le4wqmdnUatPFpI/kAHujDPglX5i0W/rb1IgdOMkqR/oh+
	 3mymJu789K2LIx6+Ilgy1CWKwnzt77irWdrFkYuXAn3e2CMYlRn84G/sFMKXaWgwEcWAa
	 jcVNrC8mxmXn+B0TBXSeLNhOhFBLa26fxOxgaA/v57qgxBvhxJ7SLk/GU3qPvyGkggC+/
	 vSs8BgxNfSwqdtzo78J2tX0CeatvEWVTo13s422ckpeq7b0FpWYO5rojOx0zxjZmV+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wTSldGCFvma6z3ylaC9lZD++sDIC7e2W77oOgE0bEiA=;
	b=E/jkEmBNOVTl/tpHp6/Y67ZGdAT5hkMOzGN7CtUUijGbpZoH/HbxuItJTux7bkeKhcfx
	 cux42C9INH0NqhXMw4gQBSw3bi5n+9V/+W8L692gf7R4sWkCObcmT9+9JL334MIBlwn3r
	 U83y33L8SLua3xIQN1UqjwKjqloDX33UUgjm+dDCaipqA3EAVT/3liCLN/J2pzn1APl+a
	 tGNpjGqKxrO1oxH+p//nOoZvqMKy1JY2KDOE8m1WOaw/0kfsr44XudYTFhBSn7aZSQxti
	 pd21LtlmszXwLQ6uMgvzRLsMk3o1s4HEi0RNWJxgQU9UDEkhMFlTPGG3lCHJrbik6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="acJK/keF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE31606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acJK/keF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93131F000C4;
	Fri,  1 Jan 2027 08:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792620;
	bh=wTSldGCFvma6z3ylaC9lZD++sDIC7e2W77oOgE0bEiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=acJK/keFStKVmCicnYmXAowhgIBQCW6EVWUJgVPDiUoq8oTrdEwYniXXVIWATnG6C
	 mIbAfJPT4J3ExeBUK1rlWFwNtxstGEDGMjBg62VrWE7pvvQ1EHyrF2Dcwjr2F4ZEPJ
	 hYWKSDrqVftYmSnQAN9TgKnT5d+++5lRFhDjRyzNw+zqfLiShWSDwaqaxVlSg+0Ngm
	 F0XeqcUU1MwAbn/rXP/QQbC63iOuHp7hW1tVmELJ91MjyJ1WnDQKaLdp8N73RhfWos
	 0zwGvBfxnAv1iwRNBRiZW/yMLGdOrS0bcxUgSCQTsjk7zV7asUeWExWLwhYrkmgujg
	 m1BmLetgjtHEQ==
Message-ID: <sashiko-outbox-294587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] rtc: ds1307: check DS1337-family control writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.44-1-liu1298662399@gmail.com>
References: <20270101074555.44-1-liu1298662399@gmail.com>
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
Date: Fri, 01 Jan 2027 08:36:56 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.44-1=
-liu1298662399@gmail.com
