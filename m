Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659842;
	b=EjIaSNSiUHEp8nN/fTp81Lh4rkZSF2eGcoeoSI38SSXyWfbSRilCagR8F7FR2qDxWGPM
	 z6Idb5MBLAbONjB9gxn8ci5Lf/EOi1vnk/KkqrlWMVrXhJO0pnfEi8qELkH4YNMunhGU+
	 drszkVbKWqUIJk4coGN4IdIKa449ZMDGrCM7MLTPiQInyA4pTnkxUSUIkkQYgTgvOEB5w
	 TMpZ0xGCWiYqi/lUabG7kSto7zTjQWZhpVH3r4Ump83MBT40UQmxRha8QIA164ZjAUkrM
	 y4R1OAfKn49hSL8QlLNuU7XNL/AiE0Vtcu3c3ebGWuI0L4USrLTwTwSrsE8kj54LU3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cXC/S9xf6zahLxf8hrJIuBSYXecx7HaOWRxjDTYBEnM=;
	b=ruJc8kLdw9EHxNtsXJ/BEHRekqLAF4ezIT7xRiGgPF98l8xYzilUbsRaF1q70vfnRH/L
	 fTS09FlVASLf8bLrsM3nuswLTQSPssBh4x45bs/UW9fYRSkoV1vi2VBomsclN2dGfnqSU
	 Bf22hXxRc8l4B6p/lUOOMDRfQRJm+IJ4aWaelQmKMwBZHwH6hbLdqz2Vp3oiHlbUO/grB
	 rf9rsnfJ+UPK/nCizjea48u8/ceY0e29/aovFn37afd+mi0buktFteMK68/H4DFyk56AQ
	 g6rhyXr2Hsp4ZBoe1+F6ZSbOso3IOXxHaTN9EEhva3IoZYHzar+F1Dp6iNV+LJFpxuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/mTploO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA045606A324;
	Mon,  7 Dec 2026 16:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/mTploO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659841;
	b=3QqgpHfXbmO1GuYeuDiJZlzt+otFoS5I1+f1renxMr5j74TQR1vXCQ/MoxlHDUrpUeCG
	 EEVcQPM4CkJQ9XKVM5jS7+cDNwQqmCpP5LMauKNg05hsHikw4xHimlgqecsY9JSUt0DvE
	 F2etDVpaT6pEofGtP+ProzvsIII64Rm1yTqiGOMy5yWagreKPejfT7uhGGWvPOahLkbbT
	 +nzo+qkJXuwjSbQYexS/ADS4jurS3Yf0grXOeCCjaJJ0Hp2Uia4FcsQQC/YAUv6/MwtaM
	 HTyEOtql0++mcGzG1oS+AKfQ9FrdY/xbmbgCS7uEU//u3dFlkMSmhem86OJWps8jOgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cXC/S9xf6zahLxf8hrJIuBSYXecx7HaOWRxjDTYBEnM=;
	b=fHpHrFSrtvq5lr+JgMyjHWcNoF6L5MZDXGckthtF1iPh4a+n4KZh6WsHou2njHuCqq/b
	 I1ZHRGQxRRAEgQEMRVSjKuwGFg0bfrXc8lOY357TJJvEwKNZuN/SU2nZp/92utlo73ZDQ
	 lz5w0auM8bmaWuzs1L/TJUeOEzwrg6yIXBwnb6txZua0R/vpVhhup/BfujDx2B2Zg/bM+
	 9jMFO3bI7QGAnM+7PE3qHaY5ZBD1dgO0l+snNJJU9Loxl2ke3dXHayR6y42ULBUuDf3XV
	 h++FGp5YS8Nu+vRyK4QlZV2iR1nGaKioj4Ym9/991Cxm2u1owFWGCASYtXFhQkpKUIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35D4D1F00A1E;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659841;
	bh=cXC/S9xf6zahLxf8hrJIuBSYXecx7HaOWRxjDTYBEnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e/mTploOCFvx/PjHRw9VhGjHzwRpH2giMxTIER/Y+INtKTZjC2I3Xe64SaDpf16PM
	 BXBtdfcGeYOPqQMu+yVKZJ9bSc8XuB3BC4dRDDlR1EAREEeZqQ04IURnXseC1Ndb1p
	 Is61tgHbqOca3/uVlILfB75nDvF1LClKdAB/kVfbB8h26UHta7vXSyDgivDRNYbeO0
	 CLPPggwBWrZbC3p3BLCxiw33IpEZ5ER+YkRwhunEDfEL/04xnEs3Yct62F0s+W6Ix7
	 DlnxoimPY0D9KNkAdJLbpLg2E/8hsdy4b3OozZ+u3vzioScGFEO6IaS6uEAABKi6Nn
	 bigC/OdF4QhiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F21E350E05;
	Mon,  7 Dec 2026 16:10:34 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:45 +0800
Subject: [PATCH v2 06/17] dt-bindings: timer: add the Allwinner V861 ACLINT
 MTIMER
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
Message-Id: <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=970;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=W87LM0tPoSHbrpBbow6PBuhPCLyfdD8dEHf2JgCZaV8=;
 b=zp8GAn7HmfhhN3Dehc3Wc0OW+qevQ3RaTzKGfx+K4B9o5iKz8x9Q+HhytpCXa+l+Sy9QDSsqq
 +5uFH5jw8FiClW1JfWk/mQZp9O25HXnmDNIpLatiTCJLCwEDSPVgt1Z
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Add the allwinner,sun252i-v861-aclint-mtimer compatible with
thead,c900-aclint-mtimer as the fallback. OpenSBI matches the fallback.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
index 082378b04d72..be73581a7589 100644
--- a/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
+++ b/Documentation/devicetree/bindings/timer/thead,c900-aclint-mtimer.yaml
@@ -15,6 +15,7 @@ properties:
       - const: spacemit,k3-aclint-mtimer
       - items:
           - enum:
+              - allwinner,sun252i-v861-aclint-mtimer
               - sophgo,sg2042-aclint-mtimer
               - sophgo,sg2044-aclint-mtimer
           - const: thead,c900-aclint-mtimer

-- 
2.55.0


