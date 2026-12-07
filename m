Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659839;
	b=at7Gaj/5hrIx7ohWuLUUAfn8GC2yuA7ZWfLN1T9WNJkIX0fg0qmePfsIAHsF95K/VpEE
	 QINS5FTRvjzjjUbt4G41Q54fbQ3AV2m1HaN0KEJFrvB0naIB1ykRsHHsOvNIwDCgSmIzR
	 lqZ0uwrC9NJOeV+W3ei59VRDcOiISwsnknh/MvLtsxXSlioQbB3loY6GthD1OokWm7X4E
	 A1v5B7lOeZEWQQIhybTR3bF2pTLdHtUklrRcHzCKVDSlNseQLw9hS3Y6S0QUbjJN4h69E
	 PqRUWrSD3kuY0lDMLdtMFidZp4476h1Bwr6SS5jtbaKeNwIgvCoAFTTTW4SgDhf1WEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659839;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zVHh3X6vVkg8dWHK7Uf6p+FI9EY2hozoc6FTTbebrjo=;
	b=v5uuusqQiQi0kJV1PRmq4lhjcIxSi/Cp53bvEI+AxUFyXQlTAQExo11QO6NXsfP+rgam
	 jPALEP4z9Cpz/ZGpqcG8yewMdCs4H5yOpDjihQ3aR/W0o8frGvGgsVB/xbPt5M+3j5ctK
	 i8h6do6a6CWrHJHKODJZ6rgJQ5Ccz7WI2kxsHj07l1R7tyAM6qlRiA9Mu72S/sKy5EOVF
	 pwX2WfpwOBn/nxjOSYZBQDRv6orEvYR7YvMkVxgYncPr9SJaLHjOi9gbkSMxn6CJOS2v/
	 95ULPYdkkyW2a+5JBPaEzoFuoeIPb+EOzN17H0XcT7lpGgkw32h4iGuZxveTa49QkCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPhljSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82B3606A69F;
	Mon,  7 Dec 2026 16:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyPhljSP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659839;
	b=07e0NhOs3/AOCJxm8kDhh/YT2VTHNEltIEiC4+exvLrQfEBgsM35C0HJWPtD24yKfgHr
	 a+HQtKYj1t9hQSSQ9hRMbdThCx6228p1o28JL5dkYOCzZPRmhE1SN7pK6xvOnV4z5/ubS
	 A6wULRIF2FgIiwpNk6U+WxQ41xEuR/Fcbr6RTbHZJEizGuavk9gzegbvmgp3XfnRLUCYi
	 d2++E3OF9sCdjbeem7HlaPLISfc9Vxf7He2yhHAuFnndTIaIjnzv8OpD1qdYaDAg0Bgfe
	 mdO800DS5o784Gw1yFm5EIGYXCEhl0CeKNgQfZZFIs0iOtYSJvXP5yzMQ1yPNGpyXrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zVHh3X6vVkg8dWHK7Uf6p+FI9EY2hozoc6FTTbebrjo=;
	b=fcbQ7PoWis3MNIUsLtAgMlLsy4uhwssoQuDFKSiO1riWtA3ZsfP7oH8QvO0ZmzjBOfNs
	 SpZTo9uWasHI+j/P7IjDjPgDozAeLm+PVSkktJRpPJI4qv9LlbN+WelsMjHVNx5zmcBd/
	 EYlxvnWhuU1UARfno7MzqplFYW7+pakEA3+AcNuoa14wnO/0wDAwbIgYhDjX+QPNBlSHB
	 cvidAyLxjj29pQAuDh9DfzZKs2m+IQzh/Flm1Dp2MWoiOUg7zSVU2xs9MAhNwezD6T/Ow
	 Yzv8bL9P46DLx2IGKl4YZ4M+fBd1s4yxJXUUPZvTD9nsiA/whW5z27Jg3s8tdBMTfvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19BBA1F00A1C;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659839;
	bh=zVHh3X6vVkg8dWHK7Uf6p+FI9EY2hozoc6FTTbebrjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FyPhljSPoHMNJT8J2AOvAjMSLtCzTdtXHYS3IKEfQieHs2YsVuxXrxAIfZxIi/nV/
	 62mviMSVC9Oit8DPQPJihtMsApGN13phTyr+PJhSM8MttVsCuDxAp3okKvr/Ty80yb
	 PzTGHQaCeml7L9H0mqlG5ha2p5VGwYzRHmM9qUgvZTT0z4FJlkczdJJTmHPphcm6+P
	 3HwDYz9oWOG9hCkbEHT51LJDLmlM9CLMYxaJnbI6C/7TrbNSuMvgyKV0944nERZP7r
	 Q1a2g96ZXPur7MZ1DSe+z/1Uze+iZt+6+5K+w/G3zoxkSk2WnxD1UrAljQfv05Inoo
	 lKBIQjkKHfgSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BB6750DFD;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:43 +0800
Subject: [PATCH v2 04/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT MSWI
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
Message-Id: <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=1098;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=4Sb1GhCE/u8H/+f0Pd253Gu/WloBXTGRW/4lWwphtVE=;
 b=sfFXAVwPoCa3QyDm1rFJRJLnbYDw5T7zRxEnCI855MlY+BFCTtnFWCrU9DzVuwUKnJggtJ8kG
 2HZxBuD5XWuAV1dpkF8TMyuNxJ52058B4zwVp/4HET6q7KYdP/xoPRH
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

The V861 has the XuanTie C900 CLINT. Describe it as ACLINT devices, as
on the SG2044. Add the allwinner,sun252i-v861-aclint-mswi compatible with
thead,c900-aclint-mswi as the fallback. OpenSBI matches the fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 .../devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
index d17f5613612c..fc7fbeebd9c9 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-mswi.yaml
@@ -15,6 +15,7 @@ properties:
       - const: spacemit,k3-aclint-mswi
       - items:
           - enum:
+              - allwinner,sun252i-v861-aclint-mswi
               - sophgo,sg2042-aclint-mswi
               - sophgo,sg2044-aclint-mswi
           - const: thead,c900-aclint-mswi

-- 
2.55.0


