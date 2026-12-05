Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456992;
	b=ZTJpntaNIpkXPKv+M8QSZKKGzgYzu4bRlncyCXBhNdLhZVVhCknjcDzXJXWftnCIL8cv
	 h9qEPNX2TvrZxdpnLOu2yRWWBtoVGCIOJU2E4fZJj03KSB7tGb3FTDmLu6RKxrohoEonk
	 RFZNIEDj7XPkXFQ9+UZkr+adJ0Y81yYh2gEG0XQhL5UbnfP5lHJcBV+vZ/Ckcpxsh/GZN
	 Rzysz8njYOea7T9/TdPh1weOUmzRqLCj/QB3qXc4qbppqw0v6aUhitEuRdDxGVIP4wEAf
	 Ed+tr6yVMvqMwxFM4vPfUmovOc49jHCmjEwri1UGHkzKw4qyDc8dAWz4fY5YgjDilsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456992;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jURKbpG38mcWke+63U8qpG8rlI8eGWlYXjNqCVc2i3c=;
	b=CiMYZ15SWzKaAnLcwElPCFfZSQoVy7s7dX4GfaNUX/VEpgQDePYyy+QA7s9ONdcQZ3RB
	 dfGPGsDSmbdLFYvURaEuBIwFul3mnqEzSap3rpGp8E8Gzgiv6M+BIi83Uu+MRCxLfjYqQ
	 tSXDUT/BvuSpw3pXtPGMLeRDwRUIgad2OWwO+q+FcGyWI+F00V33j/Cxji0Qk5xZHHLfT
	 HnLt6HaBNN3P4iwJsMe1D78wQw3VE/0AEK6fiIqLDbRGXueGmUgI+k6IWhA+BxgQwW05l
	 0Nx0t3axCnpvXtRvQb6eWAOiE4Uilip0eG/v5AWwBrb8Heof/PHOj8jDSOJzqKCC+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3QssA9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BED4606A322
	for <linux-rtc@vger.kernel.org>; Sat,  5 Dec 2026 07:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3QssA9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98C831F0092B;
	Sat,  5 Dec 2026 07:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456991;
	bh=jURKbpG38mcWke+63U8qpG8rlI8eGWlYXjNqCVc2i3c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a3QssA9dek9gzlhi3pKixQIw1vKIP+y9o6K4MdsdzXI7sA5ueaA2mZDGV4j7CVOw8
	 tC700ACfthpvl0dSqAapdL8ohS11LOPI75oAfwOKLxBFn2vhedlRQhMMhtGSckhmM0
	 ah0JuOPCzNH7bYfMXH/buyAt3Myr1UxTqy8hhMmSyoaGAHITpazb8W4E6lBNYDPBXS
	 RGUmJY2pKIZLsg16fMwMVurajQ7YB6hANnqjqg5eqEBndmpxpIh5FZc3wWGcBGk4me
	 xQMs2NzoEvsWIRCQDpbZSCq1GaF1LxfhZPLWBDoUMxAOj1z/L+5YmO5SfkpOaQA2Es
	 tuprjtpT3te/Q==
Message-ID: <sashiko-outbox-251248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 0/3] rtc: Add Cortina Systems CS7542 calendar clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
References: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:49:51 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3: skipped (not reviewed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-b4-cs7542-=
rtc-v8-0-b3ee34c6cac8@gmail.com
