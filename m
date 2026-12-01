Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796102885;
	b=1nVBww+HqBOZn7RTzT0ZjLk4EIoSA2P9KsZFSsExdesbuLjnmJgC6YNRl4p14qKH13bD
	 kPRN7hcQsOZRc0SX5eMqNdJ72IxyTCATR9vJZN4lFikZqYSSVyvbCixLHAmRfSuXk5VIU
	 pE6zKKGLgVNaOCT0i0sMHToIsMqbnZZ9Ql7auXXKuD2zyGLEqpfn0rrf41Vi0E0SCnPBB
	 pboFMr4tq3VV3re249wjbvzIboitRziF00zCda6pGUxMBL13RIqxOYiUbnB9t01voMNAv
	 Oz7NRWA3MVlabtOaJT0+0y1T2AG9W0fsbPO4KeN3JSuDDpFYQt+XKk7BEK2dfFF/5Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YstasX83SpUpR7sJnrgBdW2Exikec0Kt7UwYg9xB36Y=;
	b=xOz3Acx/OeqkumVt8kLOXt/ak6FOLjRqzAC7I2QpPmWm08CM8mZzf3OGoy63PxS8ovgR
	 av7+gSzF8j6ZJQK0C207BW2A2zwiYTqLOdU++os0sFYb5KfeVzJxeaR9BZvNxahFpxp5U
	 P5j27cB9Y63H98gA0bvDtBl4JiftQe3mL7WOESXiyAIqpE+J7pKrUoX0VN05G/NT6gVsA
	 r1bHRTYfxi0cyr31IgvlWt+xFu4U5KEym3jJL5nei71/Vt/J/zXhMgyg1xm5yHGtpGz1M
	 5fea8tqzreWoXx5XqLgXwRoe4xjTVJU1HzQklf1y4Mf+t8kdXUTGlsyjBQ155ODvN0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYlshASt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304F1606A320;
	Tue,  1 Dec 2026 05:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYlshASt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796102885;
	b=sQYhFwIfQk52jNkH/1LjI/NA4uGqiyxYXJsbokJ2WIKXPaIjg7O4zwf8W2eJeffkmYkx
	 bCxzXiMBUi0BviXrqtVxzD4d+sHw5URGIDIznFkG+RJA7cQzZRr1sfPRG15ZvNA8iIiTH
	 rFig1pPLloH4nun607Q/MnTyOpRr6Mj2zwdOsxlO+JQqFlAZQRhgr/gdFKBeZsKT1Rpbo
	 43/rFPsOxSvPtyYuGpXe4vTHzfvPbbuOB5xPfgB105qmrSXtiUxZPFMonxxTaCXpbyDdS
	 zg8ifIXBbYbZW6IRsT6priLMeuoiJurBeNUlk/T5ewS3nn4oqpyYadi5DkaeuT4ifvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796102885;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YstasX83SpUpR7sJnrgBdW2Exikec0Kt7UwYg9xB36Y=;
	b=EHt+3nXgp6H+oiUQp+aHHWFgFkfSBJblTr/o4zisWHR/BhzgwWwjY0aOYGTcnngXQBtb
	 FtWG6mWVk7VF6IVKkqF0eE0beolRmZUBZAV5diyjiBKnC4qHqQQrdBEEM56OAoMWv10ZK
	 Cj61xQj5DZLVmUrtJ8vGAZPIOcbXAIto23EyzScUX+YUm69N2CszrXm/G4urtxmi5Yn+M
	 WNQxessXGqCzV/HQr3n4QG4sDlift7UNfwkTuN9yWAzGCgoB5Fw/DLhODA3dtHo9rDEtf
	 iAPajL1edyN96N0RKII/Tt0iWkF/MXpJmQlkA3P3NF0dsWeaCEomvTRYrgZLoi6dK7w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6495B1F00899;
	Tue,  1 Dec 2026 05:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102885;
	bh=YstasX83SpUpR7sJnrgBdW2Exikec0Kt7UwYg9xB36Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NYlshAStiE0dXa0m3Dk8NZcY3c2UwSfMySOAOP0b/0Ta40egkHCSbsXDpvUiBxl7w
	 IBrstBJ3H9ggM25bQoMvwniK25rU9YiGD5OtotUmeSJEt76ilYeY4/1PEvC4a3tSsw
	 9giC79LGfkZrUl17a0SjKCHIhpPPEInea+D0RQlG8BYG11MLaPRVJLTHX8K5mcpXY7
	 vtp7LeLo3rbUns1VhhGauO6g0G6qw4+zJvfA2inEczDKICZI42SdxmaYaXoiTzyGfT
	 MXkdRcHTpC3OgHmH2tGsBh59/CINRIEHOAo04873OqiNLX7tprq8GylvWShgTd7s2H
	 tZqI3um79XMDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E494A4EBE5;
	Tue,  1 Dec 2026 05:28:03 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 08:27:53 +0300
Subject: [PATCH v5 3/3] MAINTAINERS: Add Cortina Systems CS7542 RTC support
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
Message-Id: <20261201-b4-cs7542-rtc-v5-3-4a86460e1fb5@gmail.com>
References: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796102882; l=864;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=V966SZMepm42nKofeQHA+zZwJm4nGNGjIsMkGKj6kQA=;
 b=nFufR5LWJqxp2wHouOQhMsuTnYjx4VUaLZMbnu2Ei8YlaHP6FEwbWHUJ1Cp2ujAvd4fj56PTn
 7xKs5pMRCkUAzhUa5N5wxTFjTqEel73RySSV0mtojOlH9A2+071/xWO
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
index 44540a1eb..e7f97fb96 100644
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


