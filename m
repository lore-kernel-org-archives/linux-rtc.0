Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393058;
	b=qeKG4OJ2Q2UJu/Mc76XUzkLunFG6EGpIw7p9xOnJOPyarLy819B1UZ5UP/AJKfY96TWQ
	 oAn4JdLTngb/qZq7u6b7XnHBZIbUFCe/kSi2ruBBJtbNMyvJlqArB9stieC/RC/BHupMy
	 ym5olwwT7iSKpShnLPL+T4gCkp8l6ZQsV8tWbRSbrBwy+rCNqWyW4L0PV770NKsd+BFlZ
	 iL8qScIwPR+sF4PLA0pz4/srnwboE58tyjUiReHDjad5eurrjIzMmwdPD2rw7fYxCyGJD
	 wblsvtHFswhNOVaAcj5wlKDWrA0Jt5iyphKoHXwNPPXCosTfa3YaQT65aT4e19PzYeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393058;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=Jc9jvqkRVMACiiEqadcUunExBYH1QoYv4axe9oMeIifGK2tAMOgDNP3P/Xf8x3ph8pN5
	 A2rm56AJhKUYEg1S5vAO2ESaljqg5Q4QWK7+MW1ihynSy6+6Ii9Pcv6j69lfulXG6U4Fp
	 u/IaHOc+Bxhm+Xrg7bkMIEBtQbudYB/rdr5yEXAufs9IKIh4P6epXykhYabVNMhMUwCP3
	 zzgGKrNGSJDOoQtLxyv9kJjn4D5WyNvzK38psFgkkHIvBy17+JJIbDhcgZOZDxL2LIvQG
	 G5DG6T7nwojVHJI/EjkneRwGHiddh5vMoMkrRoHyJAPhVmpgB3CYpboXRPJkaIvBaog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUDd9962;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC9A606A33D;
	Fri,  4 Dec 2026 14:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUDd9962
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393057;
	b=Ey0geST/b8SMbfJuHnl9cRxvMrlyFaK6XkpqS/v3Q7SXLYguNKiC8/OtBmNI1Cpb9x+r
	 smWIdZKq9S8x76WnkFDf+cUX3XE6/Rh+2cXKS7zC+N8R10sVF1gd7okkdcziFCIGfFxMr
	 OQB2evmsFvYFHCBUeVRcct32QZBaXStUOU6QNYZsjxYrq2h/6K8ALQLE4ecBVWuXlEvMk
	 Y2xk5uab2wiSq7eqQxw0KEoWuALmyUQvNafPi65m1xsUho7RQ+m+OppDWc5X0I5bm2E93
	 2N4sm9lMe4Aff6qC7ugbe4f1uHnAmv+JueGfXdos7CPvpuaqI2bQm/IxBV5MmlO6J3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=qwRNbBTrg0uuCF2NnnqJQ3+oXV8R9ycQhyoIDsIrxjIHCi6QhiRswKEk1ZgRqIFLpKuQ
	 XyHXF6+Coos5pV4Z9mVPnOaj9YKcmFqcXuPdohVtNrx8sVyHpjjxJ60+4fhjqV48dZ5fY
	 g33eS7NcsGf8GN/pqpI4Iv/pp2p/x9U4w+efVWnqlUDYXUow+UZ7+tFEm9gwQc1IvCHIo
	 PMta3zqn3HXU3J48BnUX/bwf7f5bHC4WNZ4z2X1eWQFEWgZLt3UazDraTtRMaMohWms+O
	 yzMCoHz46Qh9+C9dFnCwa0P5qgwPYouHMvdczFuw/bs9XdcMnf6fvr6S+jjTD3QqnSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B00F01F00A0E;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393057;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JUDd9962MGpj9KHO0YYXaCt57MMOfCzeAgOJHpX8oFTqjBYe05QXhm0S+p84WssCN
	 HjzTaVyMZy7a9WHqjkwY6+ka4q9L2BH8or9oqibiD/+Zx/4m4IyuK8L4wb5pMzC0zj
	 W0/gKjFx8xgEVReLjtQAM5XhJupQvPw6Q9cH6RmgENgqEFZ0cAqTGO4m8DvhXJQwdQ
	 VJzC5L6gPy7NB8rJ3i36e1LxHWYxpFdmXDnR2qeWB6Ky3rYFv2ndbw/m2/1GYaR73z
	 HX98MGpe4yRz7V6QHJizx6+m4OLtcWOM/vGYhNwEeiVLQ3co5cSHuowbmVbxubniKL
	 t4LX4nC92Jumw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89F184DB40;
	Fri,  4 Dec 2026 14:03:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:59 +0300
Subject: [PATCH v7 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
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
Message-Id: <20261204-b4-cs7542-rtc-v7-3-21a0bd289ab8@gmail.com>
References: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
In-Reply-To: <20261204-b4-cs7542-rtc-v7-0-21a0bd289ab8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393036; l=866;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=I7qIYAh4s+zkg3kLOSP9Nag13EmnEMz0ZLmVGnNes8s=;
 b=r8UQVYGX79+aUMp8c95dTImJy9HycduwzoxD9oeYYCwRyWXIP0iwJfmdcOJBczLHJbcLQD8DB
 7190Gtx5smmB0YREANfTw19gc+z6JnMglFYV6qyY7Bjl2XAoEEBrMIh
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Route changes to the CS7542 calendar clock driver and binding
to their subsystem mailing list and the platform maintainer.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 44540a1eb2..e7f97fb962 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,13 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS7542 RTC
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/cortina,cs7542-rtc.yaml
+F:	drivers/rtc/rtc-cs75xx.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>

-- 
2.53.0


