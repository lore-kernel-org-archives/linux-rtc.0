Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669280;
	b=cWXB8yPF0GwxLOfnjGdh9ChqAw0fpnIq0YTo42cxsr/uFkjN6/ty9nlDQbqKuVTcLHxl
	 jZ/gy2fviCWVUvipsEr4FgXUJ1T7WFAS3h3gYBa09Izk4t2WP4FOVxBaqi0vb48uFAF66
	 Wx0PEfkByDMPovSdJiz/lGCctxWKC+SUoyYJXqssjKTQ1HDi7GqR9txNtQsmS6Ct8ZiJT
	 blLJlOjEmRVySHDJrNGPgFYIw/z4+OmFn76vcZK9cSskdGBSDo8yRSCuC9LTBto0YDtzP
	 ScQaTELo0AbL51zeB4RUZgniyyrmhdd36XHFMU4YYuylX3MthJ0UkDkZt3dqXA2pyZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669280;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qKBzC0M403RIqcUxnNfhsT0NCbsuQslWmrdiVkEMFWk=;
	b=iTNYi7TGKqmkNwdiCrj84AHhGZV+jhBLLuen1iupxfvT/XC64JlcmQT7ZFGmpjlqHzEn
	 c1PddkbjCIQwWS473gMsKEbh0h0DWYulDTQvzR4VJXzpHKp5MCAqoC+l+ADWE5d2aONkr
	 yWbcXC2zYEkyhspZq5jyub8/VTduguLwxQM8bFkL8VAVlWDCXKqCaDaoncKsBfS81Y7dr
	 DmDCBuPrwjgpMLMMbVMKIcZB43hdAvvXrhnwFSOw/oY2Iy8TFWD2/ykDu1jRHKuaqRyym
	 FGzk/ekITxj+vSJZNmm2gDJS8QzPSZjPZmHRXTbj7KhRVJ58TciLIWSi5I/DqgLwjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBbuMJig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23276606A31D
	for <linux-rtc@vger.kernel.org>; Mon,  7 Dec 2026 18:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBbuMJig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54101F00A04;
	Mon,  7 Dec 2026 18:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669280;
	bh=qKBzC0M403RIqcUxnNfhsT0NCbsuQslWmrdiVkEMFWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aBbuMJigRTtAi4X3ElE/wq7DfqeamFqjBVK+0cQ2PWcN8G9x8orOLJI2eYAtXhEYQ
	 e8W3unPL6jt/f3aLlKEiLX9Nxd7fh8EE08iLNrU8a3OXfQ1gbaH/WYfceiJGz9Nzk3
	 KygZvLEwMxMQ+BY7SYxUHDjTmiAk+yfCVI3HhpcRRw8wFpYlp1OYw20uzyknykzxb3
	 6FfMdxQHj6Xz9yG527R3Y0FFDtSzMSkrVVyjmgfcr7b79Kz0uZi3W5lQdsiavKw7wE
	 cN32+okEgOlYPM3ZhSprA6yS1u94txO09Xb2FSfqUQGF4UjbyWGESZO6WXXXZxCXQP
	 N1gg21pznHJpA==
Message-ID: <sashiko-outbox-254780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/17] riscv: add initial support for the Allwinner
 V861 and Avaota F2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:47:59 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 17-patch series:

- Patches 1-6, 8, 10-13, 15, and 16: no issues found.
- Patch 7 ("dt-bindings: clock: sunxi-ng: document the Allwinner..."): 1
  potential issue (1 Low)
- Patch 9 ("clk: sunxi-ng: add support for the Allwinner V861 CCU"): 1
  potential issue (1 High)
- Patch 14 ("riscv: dts: allwinner: add the Allwinner V861 SoC"): 2
  potential issues (2 Low)
- Patch 17: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 7, 9, and
14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-v861-v2-0-=
5f227d05c20a@iscas.ac.cn
