Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659843;
	b=ahHgprDjNX0gj64Ky4MhtgX6grmEEO96+kI2wcBBYEB1nCbb2dgDrg3uSimBi1rEP26X
	 LpuCN7bYuXCtidljLNod3Euq+GLyM6owERwOpNObO/HVs6ZjHAWpITXSXpNUaS8gzqjyn
	 4yMdITHrN1Zn9DUT4QIT3whCzkdrgQCKQVpe9MSzbkDqb2c0+lLh40hVJeX4GVngWbAkl
	 n9mW22K2k507ZFXqfrj+z0GY4J1jWwcsl6W/GSDTMigrnwn48V+u4MYxhJFuqnT7YuKS7
	 1ifKMWAxdfWmlfYed/pJ52utqAblJj8X2NGsOkf5+3xmIXutSxfvVwkcXHeWv8Itung==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659843;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=;
	b=eJ9ppg9TGkef1M/1vNGezhsunWwzJkJz/mI4EZt44UjEiZfUn62DSGV5Fy73KorXdga3
	 nGAv6DusOPLgHuuZhq8vDi9wNmfkd9fiRltl0iIFBfH1SgNWXsc3kOgx9AGlqdwwURN6h
	 uGBzUX/dcpoF5s1xIwJ9ffLqd4W1G/HuT9ZXn6PnxQTxWXQeDA58/t/AVPFEd0DpDV05t
	 2lYvuihXu54UOEXhNARbUdDYXMzHOljV55IgNyNt8e1To7qDdBwbWzDhM/YqY3mSvMn2Y
	 3br1qm7Am7xWWqhrX7iBeTU1cbZAXFb5Su2Fdk4djeG8sKmR2ehkcY+a5mp1M0QdcVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMZNvM8R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9438C606A688;
	Mon,  7 Dec 2026 16:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMZNvM8R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796659843;
	b=YXvNBWMka2DVfCSWXKP0Mok5U1o2ATMHxwYbRMohaLzeI2hBKEvcu2a1jfSclA2gfmub
	 gyXLPxks4HCBC6CP98Gctdfw2ap6bjsgOQ6j60p/WG/Vao5Lo/CMvko17dI5Dflt+Fa27
	 H6g+47DbfL83tNiM6qLlseR7NEIazKN/DiIxACkoIZutSgvZy4qE5GOGLjAERkhsd9Dhv
	 +zoi+M+t9zBaCGFjXz/2Je4eb/xoIlE2zKGhOgg5JluC2mXkVwdApuCJQ2pdrekCVEGnH
	 vMF4L47NUaPBTFOuBKi0kgBjrzVICI9FAcol0gHg0wu3c6HXJ+p6PUOX7/CvR72Ytsg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659843;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=;
	b=E36N0f2IHWzgvOkdwXC8lb2BbqtlEAOUSEWIhPGesQaBjImXpFW0spmvSnyEVImAb5e2
	 16HNwmr83Vjv9+NsrcrIz3GBLRR73lzoR1OKSSpbEGgx83YXrMJt9FX5GE+NiJj3RJ9t4
	 Cg0or2DkU2d2IJskX3f2fjITWmqP+6DDMPJJUsI8Ap3zhTPW3vVAKoWciRSdzmgV++Rr8
	 6eaeBWIGPVQKwMCwMV50gBW2Mbk0EZ8KuwqPqNOMUJrIyYqzbY8pJCpo23uRXX3GRGfHw
	 nNP0BA+n1eyr7Ebdw7K+dRlnFu4Vy6zjiOKbnmfeYZ1DzusqbwXAqDuKGeTJ6AeIvew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C129C1F00A25;
	Mon,  7 Dec 2026 16:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659843;
	bh=iUmwQr1PH5gkGeQO0hqFlGUQnUTf5RwdM4lJhaQj2tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UMZNvM8RSsGY9REtxaRSCSmUqvZgOUYrgup7/lTOYJ3k6vIstHM2OHWjdoYWGY5+d
	 xuKogqphTJNjsfOy41q0XhaRNCFmvEn/HfpLPJpVnAP35QYGDYrSaV+o7rSbPM3n3E
	 FAp8xR9wd4eIOF3WImc3dUk09+eVXpJAD0h6r9lSn9ChOkcfcfR199ybx8afe8aibX
	 CTVjxJg8U6ZQMoJO/XoZWb/JlLWQYTX6sJHFvCU/GNTjDo9gZSThMtu222JtgLEBWi
	 9VZO9s4GCmo5sjP5VkhpIoDOSL3DEPgMCtSSZNd5iikFpjPvPI1Tm0bByTw8Z26bWX
	 r/yVjy7g+jpiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5637A50E0D;
	Mon,  7 Dec 2026 16:10:35 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Date: Tue, 08 Dec 2026 00:09:47 +0800
Subject: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when
 changing the rate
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
Message-Id: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659831; l=835;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=la/oTpuxuEOWr3LyemHDkCMjj9muDaLLxOKPRGLduCA=;
 b=TT+vNHGLNVjcflCojNggCAQm37yI+GNOmQjVvH4rTloBQSTYASkGtstw6PqwciqDn09LzFqui
 UDfAZ/cOCwZDoaVo+XnqtNTd3qBUolbCBv2/ZFLOoXpR/sStzB13ORq
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn
Content-Transfer-Encoding: 7bit

From: Han Gao <gaohan@iscas.ac.cn>

Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
needs the update bit set for new divider values to take effect. Set it
in ccu_mp_set_rate() as well.

Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
---
 drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
index 7cdb0eedc69b..e1407e439889 100644
--- a/drivers/clk/sunxi-ng/ccu_mp.c
+++ b/drivers/clk/sunxi-ng/ccu_mp.c
@@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigned long rate,
 		reg |= ilog2(p) << cmp->p.shift;
 	else
 		reg |= (p - cmp->p.offset) << cmp->p.shift;
+	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
+		reg |= CCU_SUNXI_UPDATE_BIT;
 
 	writel(reg, cmp->common.base + cmp->common.reg);
 

-- 
2.55.0


