Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659850;
	b=cIBDROyBrZReGBeH2l9Hxs0kPzjsH2zyqhnrNWN2AcAybd3Wc+F7RcPubp4x4xvylaqG
	 FO90n/vKcgP1boN76kamzl8k75bglyEM3jXTlRnBMQHIjWN+jF07U5zq03rh61hVTsM0m
	 hb8KAsEJD1MqgfIpkCG4qTX7iRyoOTeBNeKdJsxfmkF88FqsBfa8FFCi/X4/FRL5Jje/j
	 ZXRsGs6npb+tZ+ENJr0DwOMO9FZ6DvT1J7n5Zgu5AmiaKhhjUZEKnvB/t0TSKW2iKZWqw
	 lLOwMRiI29fINsdX0mHgTuHqpLU15BebGsTaLvx22ODfqsUjpxYKLT65K+S01iiKwOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=udSnv82VJklW/ystwauK7QvJ9Y8dvFLIisDn/uvXi7k=;
	b=ZVQ/3mOag0xJuEnvaFcTUFRIuLF4KIdVI369r3sAv4uysnb5LxXDl5JfHzvq4SM3nsRD
	 NotxrZdjh2x0WisavMM4fS/SZcAPbTdXaAMXYN14G871B0Em1y9zQAibiJTs+0VaqF1rX
	 +tl1WHsjxBN2pFiLZ6QL0dBzXqaVzSPyCF/oOa6+gBrd0nsUofsaKKi7vux7nqy2pixQU
	 ZkTrjFyDZFCPlmiheMnwv6Yd4CIq2k8dYi92hhFFIFyuocfvP03oCD8kXioIeNssYf502
	 3oho3vIdFkTUV0PVmP0ZSzTQVlBMqFevJgOW3JUa50WMHho1sexWvUleDPPjRAzUzvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MTFKvA/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D3F60A263C;
	Mon,  7 Dec 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTFKvA/E
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659850;
	b=Ef2SuWxnMkzkJDS8pM8a8yah5x/HxhauWn8X37C/d1Ik+gxoWo/bjmhpgXJNHnNuG4SS
	 JE0aY9NBpmqDWQy5z7tV/QRieO7kO7BnuOyiKimugbv0ROA+68vrQoaCBLOhvQDCz+Hu2
	 capLe8gA0Dg9dhlzxgUKge94hih3SqbpHbNPGljdBWl2vvZsMAgGarYpIxK8XdbLZhL2X
	 U2lV4UQnFARPRw4dnk2NGHY+PHUpxhLafQk9mHkYpHDH/V2p28ARV9sa5syy+J4YiNmri
	 i0n2ZBgaYsxMy8f06NlOqgWbILsar/tnutXlOdKmxhfP1EzpEN0BcjzdY8vSPdFHgSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=udSnv82VJklW/ystwauK7QvJ9Y8dvFLIisDn/uvXi7k=;
	b=NVbbwrwJHjHX9Bd0scH2P5xePDssXPGYT+GsU/0WTg87kzqHwLpuxt7zyk6rj0vueK5/
	 80k+tvht1rxfzFUDn3k0qKeSl44PEX/27toju3WZjxiTnHbYCRCYcBkLrZqldvNObWWQc
	 HOr6/O8+mxpyEug/mCA7T3/ivYNGbbJyIz1lLSi/SFVUhbXbK/XmEFgqsvkzSljGFUQg8
	 VS3MU6AAOL43m6Cf3XAPY8usyaDLF2oWkYEdz5VPMajxDyxDItQl8qi+hoGGpsvIl87Cw
	 sj+mwJ8rcHu+Q3OtXy30zcWaqyuww0ROXnBye2vtZMoTaVbFktk3X0kq+OyJq/zbWvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC3F01F00ACE;
	Mon,  7 Dec 2026 16:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659849;
	bh=udSnv82VJklW/ystwauK7QvJ9Y8dvFLIisDn/uvXi7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MTFKvA/E0OyS2MscwvSu7FB7yIeTMX9HTA9DWtn99fBABk0epOkYvEgprZnBeb1M6
	 kXHn1M5PiicBPMODdEd1YXQtLM8JuLv294vg5/yhVwx+VbE0DeTx+rBnpiOxOuF+5k
	 amj44/pQIR5+z3jkQGnVkTq4wPzylntl2iZfvyql4B4r5SlIxJV438llUKBZrG38Dw
	 aCi3wnZ5qDy7XYhZLNaVMAdKK8/HCguougQfr2CdK0FbWdXK7CwtOqG3ql7H5iJXuN
	 SdyBlsJNq1v20OcNZM1D9xW5dNd/3BvxnELgjEJdh0vb2ILbi0BqVHItyx4TIDZ9eY
	 VhBHNv63JAAOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F20E150E30;
	Mon,  7 Dec 2026 16:10:36 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:56 +0800
Subject: [PATCH v2 17/17] MAINTAINERS: match all Allwinner family numbers
 in the sunXi entry
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-v861-v2-17-5f227d05c20a@iscas.ac.cn>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
In-Reply-To: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Han Gao <gaohan@iscas.ac.cn>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Paul Walmsley <paul.walmsley@sifive.com>, 
 Palmer Dabbelt <palmer@sifive.com>, Conor Dooley <conor@kernel.org>, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-rtc@vger.kernel.org, 
 Icenowy Zheng <uwu@icenowy.me>, Han Gao <rabenda.cn@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=678;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=aAG6LBm3lVJ02TlYwc9zFM2Az57K7r8gFqdRe23qR00=;
 b=J7McMu8/6eD/ESyl1/DXjyi/PTlvFBhj2Waihs+0ih6gTRzEmPKMZysfVvNN4+Jyv41I54u+i
 Qfb/Ax+u8qoBMpYZmAHzjsLiKScQqzQYi/LT/NjGUsp1iEWcgiIAz61
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The sunXi entry only matches sunxi, sun4i to sun9i, sun20i and sun50i.
It does not cover the A523 (sun55i), A733 (sun60i) and V861 (sun252i)
files. Match any two or three digit family number instead.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..bb2f34af0e65 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2605,7 +2605,7 @@ F:	drivers/pinctrl/sunxi/
 F:	drivers/soc/sunxi/
 N:	allwinner
 N:	sun[x456789]i
-N:	sun[25]0i
+N:	sun[0-9]{2,3}i
 
 ARM/ALPHASCALE ARCHITECTURE
 M:	Krzysztof Kozlowski <krzk@kernel.org>

-- 
2.55.0


