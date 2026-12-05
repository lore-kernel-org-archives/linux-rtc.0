Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796456090;
	b=zaAj5aRslVKK+qK+RCSl5pr6xGv++y1nstv1cEa+/x2slsSl+7JJlP6wyJ42CpYPykQO
	 2UaRpf3suwjWthY9+WiSkjEA2FN/yqYSOWTQrYwMff+M5T9LHOEQkBu6Y21ypOgOGxO+a
	 8V/Y/MMXv53i1n0CS0GWg12Sgo0EEJCElDpvdZYgDCZjdmAB2TKXsa4ZTWbJ3CCFHX8l2
	 faDhSpDApkkmWKTVa6Ij7CJ5bZp8lw8qsZ4JRGw5g6HuzUYUe/I1YaDmuwGlZC67m6/6O
	 n9uE/CYgmL0wO2PgqFuxHWj52gkKhH3TskMVVrVmmtGbnrrqUzsWsS+NgEwhgBpe9og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456090;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=wcnbUGeHjGRPBo+AgqiCrHx951o2kZ+ak0zFo49Nbp7NKN6zh3F2b4G1DY4cryeKreqy
	 x76tzx0dH0wIykRtXsWBCZxJmD0YUUq0rHbTY1eHhAjXKzreUU1QWUVJXu0Zlxw1jAC7Z
	 F4RzTHYw7ErAgbNvxgy0fUA/zVc6Ta4GEJPsnh9tO33Ck+iqD5miXlqcWtIeOVWSmowoh
	 tc1Fwv4luhVovwMOOPs9Y7q6jGyT/fk/YoVg4r3EVjrJgsD1HSiDt9Z2tf6n6sIvvuKlW
	 pE8oK/hL1EaFy5dSf4F8tdgbT4sXTKPA1pAd8MHtcAJHWjDZToG7TrURvuhx6S6kulg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0wn2weK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EF2606A680;
	Sat,  5 Dec 2026 07:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0wn2weK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796456090;
	b=oeh+d6Gua7POwUOzdUhFD6hnxEqyJZBeoGZBS9idFX4Us9HNG/Xv+Ds49un2jVEQcl+X
	 9V2J0ZkO11pzOW9vbUmohJ3z/pfUm3DsYbS9lb7HW4TTZfiix8oXCuZTH5FD6uoJ0RocH
	 m4APlkzsowjep62cmiOr5Jafpg71F4Z1Lq2iC1eB8fNqvlpidlLU1kJnS/d+Dz3l0ZOK0
	 FlDD9WWvTlqJHRC5G2VTVikf/JVh1aX656aPeKsR9+MFRmTvwLF0wga8x5qK21ww+YFTj
	 8yHLsz0pbVT6s5Fgj6oPH2ad6VY1NJq5Y6ramREx+TgY+VDHRUgPM4sXw+NleD8be2g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796456090;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	b=T2pMyJ70W7R3wvijtl09xC32MMXikxbDHzond0BS8Iw6NUqRtv3vK2Tij7mhFPiVsMgO
	 tvg6ibnRCCcpCAaGSMsLAol1kG4qTmoVC0RNJ4m7TMPbgrCrzpFTARZ09AhnD7FxyxVAG
	 Ed1lGg4cMvw6gKPJLjO9hyUnpb023BO5ZbYQDLV/TO0lKQS7W6Ghk2YtVoL/g8L6u+D29
	 oBGJBWGRijyNkxINMchsP/9eypWpkCfxIMFget1wgswdwj9r0D4UrDvbej4DSzexvYnsL
	 8wGf7eWpOOmOZ+ty/4pyNdWzYs5vIREPf8EdY7IFhU3mPHGaArRIpDZCcJFFKreR91g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39BDD1F00A14;
	Sat,  5 Dec 2026 07:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456090;
	bh=Gm/NUiGfuUjNLTgJ02mZua6F7RnfxUj6Ga6r8OmuU4Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z0wn2weK81nHNBspvy9pljFRPMeQYN4QTRfNcQkBxSb1D04aX2dIbRcShqRkjajQq
	 zLoPuxSpaXN7mG+i4QoJI3QcJUuG6r031pk9Tkmyz+UF7LhpCFHpORoGG746xJrWt3
	 hQk2zgzf8iNh4MazAdVG85stT0hvedCQs0oo0UUyccz4OQ5S7P+ChkSJ4WfO8SCe4Y
	 oMo26p/8xdlLD4cW9ZZWXaZBZ5qT6KHTaF3ZKHCPFSjuhGaIzgPl/XwAQAokQR31TP
	 yeBQDIm3ALgzSKyeegPzTkmWLB98OTp2MiOq2g7lIx+y8t9tCTsRoffWwlDPo2sdpH
	 g+KNPAPJaIwnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDFE65020A;
	Sat,  5 Dec 2026 07:34:48 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 10:34:49 +0300
Subject: [PATCH v8 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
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
Message-Id: <20261205-b4-cs7542-rtc-v8-3-b3ee34c6cac8@gmail.com>
References: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
In-Reply-To: <20261205-b4-cs7542-rtc-v8-0-b3ee34c6cac8@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796456087; l=866;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=I7qIYAh4s+zkg3kLOSP9Nag13EmnEMz0ZLmVGnNes8s=;
 b=6vqevMf9vP6rpplNP1X+JmpMSLbdjt2mVur/1eVonYWj7nFfSfLVyoC5xe7uxL+z1gm9KpiY2
 U9HC4pTPs13C2OO68JTOKFJtS7F26ch3c7He0ImDaL90eAaNTDAgka4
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


