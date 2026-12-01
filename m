Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152699;
	b=CL9J3jlPvmIdvSrDIunSSDdUr6jBwtZdvhgTaK5/h1Q8rAguYRURSoa/8805VVB6ichE
	 gsxuMsuKFbVd7DPYO6MqnPksdh1CqDCffF7kAIn360URTJ2bCZ8HO/0Po463bsxWM89V1
	 kPFR2crKFGl02x4t4vVbnquIdPrGDHP9PfY+fcDvCLLg/ZiiQolo9Hn3zsNwCrzxeBMGR
	 j0bejc5k4Vb7e5vI62EhR5FLyAWUbfs6rvLKe3W4jj5urw4e6+zCYdEqykieJzoOBwqVB
	 k7v2nqQndXAGp+azZgncyiBX8Xwly5SkhXZKXu1ShTTb+PX1BkelPW7NcmXIpwqv2ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152699;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/nggVM3ePlGsyMdqdkPYh/fMPI8ZKZhO/sROd2hRDic=;
	b=s2igktY6hKv/q+5dSS82ubeMfF6cx/e9D+dLpr1C7j+AMYH6VLscLtGkX+g3ig7PY1Zb
	 gmojHwKtMsQiWWhByPu7LJYS1OvmlMiOG+Rc2sMYatq9wGVyG/b5avLBG/oCMVvJLmtwc
	 dGT36q37/YRjIJDVA6DPCN3dychZO4RMYkCuucPhf8sjlsVq1LudWg8PYpnStVUf8sCyZ
	 XsfcJmwv1WpBSq1nwlIW5EYmyekWoau6Jgz7Cz+3gHmEbLTN6SYd7bXf9oiD8FXoMaivt
	 nd1DMgoPLXyJKECt72xAnhVcsM0OsShScFhcH7PPNcZqQXCKww6WMnf2A9sseXYmh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4XDZYfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC66606A31A
	for <linux-rtc@vger.kernel.org>; Tue,  1 Dec 2026 19:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4XDZYfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D62F1F00893;
	Tue,  1 Dec 2026 19:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152699;
	bh=/nggVM3ePlGsyMdqdkPYh/fMPI8ZKZhO/sROd2hRDic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H4XDZYfn2Eyj/65Tg4lgX37jT0wZYW0KaFuiGgYIyMzkmHf0Yr94wDX793ONPRF7U
	 kZaDEOsUnNbXLccAYgqg/PZeM6LcCcIKRpoomVg9aq7IKtgj23EMgdcsNA+DY+m7WW
	 SxZcuD2nc3d+eJFNUTJ9n/wsRP8GW4/3qLSJ7w5ZWPo6lxkj7FOvkUbO32Tx6nsmvz
	 eOhTr4Ae83frHg5X04LrFfzK+Jy347Fyy9WKln9vHlrQPRYZGz7XryShMdxfkWqwQ4
	 wMJ4DzNSYHVrHAPDdXPxriEXGiw9R6KyqHKMPLOMkNpZv4Gg4WaVZAUi1kKwJm3RGO
	 Ji62S70IZiR2Q==
Message-ID: <sashiko-outbox-244030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] rtc: Add Cortina Systems CS7542 calendar clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:18:18 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-cs7542-=
rtc-v6-0-6ada0a6f6e1b@gmail.com
