Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100385;
	b=WOCwGiIQh/eLM6rJdO8JxM9oNZy2dzpfB3S5UYf4kjx1PWV6jT2AZh96fH7OoVCygjF0
	 yzA4xUZ7MWeRwMYEIPSHlflduKQsHY0PJz9bH+liqpP6Bj7WMfEGc4RpVt+Y44Bgqm9Jr
	 nAqW1HwdcWCo4FB01D5XXhRsGF2gvXmkEzELhjI8yFNy0hHI+c5h5N6DWe62yc0warnQt
	 pJOUkNSA7LvDF+9PVHe5M5aqkDsGKjS/dPpxrtsUhZ7uehXjpckIpbiUuqeJ707kTGIx4
	 kjcvGWBUQ2Qcesmv/iKexNie6IfHfNGIPFBgQgIBqlSJdWRJ1H0Vq9moebk8ABrDJ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lqeZy4T29EnW2TzLfICoJmdOjXKn/8tBdXu7MGuQ9aA=;
	b=U0IRJG5jwg3QNmBPwvxc7xYRJ2SitPMZEbFCz2464EyEgL8Xl6+LeA0r7QSene1/AePd
	 ltOcG7CJGwkWxe7UQCw7ZIcuVir+ExiobISQBdZf3ppQklLCDGN3Nt+J1NMHHas+V+NoQ
	 6SZYqCU0jv/AzwGm1yhGI+Qrqkguv2Qb7vGfo7+jXttET7iUgagIqnA8MuSX6E8Yk1g/G
	 5HI2MdORl8gWUOVxap59dt16vrt+6ogFvAl2Sdn5ClrmbmlOH6qTpiHPRfLP3nWziQ/X0
	 0EbVIdPYaHFZkWvikfQtnzRbPlCCzU2YuxwmKMSsrFSWPzE5VNJCgolx/sdu1229Zmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keGB4awf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36429606A31D
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 18:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keGB4awf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2271F00936;
	Sat, 12 Dec 2026 18:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797100384;
	bh=lqeZy4T29EnW2TzLfICoJmdOjXKn/8tBdXu7MGuQ9aA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=keGB4awfuoRdTro4UkR0p0hD5BGTS7fCh73qt1pxoBGqFSFDIY3srl0HICgxMa2eN
	 aMFZ00NnSrhPJ/f9CmpsojjRAQQhXYwiGA5787aII9YD/1LkS5s7kWiPyDYEidbtla
	 /LbdBT+UoeGWwdLLEND3I/C5bXfw5hvYla7MNrDgcgzKsMP3KeuM7n6DZK+V7bfBfu
	 nLTZow33pRYV/k9YPjAGMu0mw94Byq535Dz4SKXA/Q8mTyYk/ShfpJZvKeS9bQTahY
	 UYUcA5c1mQSt2Opg8AlTpZvgKtsw76+9qsUyisPx1X/apqfUA9xWZFQdegvmUyY1QH
	 8OCg2Q/6pO0jg==
Message-ID: <sashiko-outbox-265894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ds1305: Use %4ph to dump alarm registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Gagos" <michal.gagos.dev@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
References: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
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
Date: Sat, 12 Dec 2026 18:33:04 +0000

> The register offsets DS1305_SEC through DS1305_WDAY are contiguous
> (0x00..0x03). Replace the manual byte-by-byte hex format with %4ph
> format.
>=20
> Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212182832.1273=
2-1-michal.gagos.dev@gmail.com?part=3D1
