Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539296;
	b=TurDYrFLPQgZ7YXjn7qbcPhZaZDuBwbR3q6BXd8RxwCHU7MmCSkvHEJpvylb/HF6c/AF
	 pZmvqZnVO722flpKmQmvmBAkT9KlRMpw2Eo0bLT9qQeCCs2q3ODTRdGjCmiyJK602+/Y4
	 oq4gnSCJhRbg8RHqXvLoKkJKTSzFq4kDMIkOOINEBkvJRsqOGAl3SNiZbveKFi2nd1x8I
	 wZg425acIffVdUfQ8XNchcPqvMHPXgNrAI45vsHY1gYdYQ/lZDiQnTa7ysUDxKIkh+Vl7
	 hs9iPFPrYj7GA38cjiYYkqAN2acxaMFecnCR7UxxGJlHDIL3PPp5VHUHsdGTa/279ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LJABtT8uFmk+eMBcVc7ZvXRySr8QijwKqWVe8O8RLmA=;
	b=jgu6DXTo33CdvP3+sQGShCtKHmBCLDndC7lRKlCDQuqmb80qAsXrk5sq41KR1wGJ0Ciy
	 /ouWS7/1vJlP7Fihkx4zkTQ+9tlV4bZjME6lSP/hmiNdB0ElUgYvv8y6gIY/sbXkST634
	 +ClIEBv1o90P4y4U1LNO+UtCArYcdIOP33PhQCztngjDn7aSPoLB+toY5/TJs9dV3Trcr
	 6G+2U0f4Y3cNAXA1Mx6zoRkFJh3hFsA82HnEvFB+LRUsyeGn7RPzOXX41GuT2OZ9WN9LZ
	 y51GBAsiOaBPExoXNqUEd8mu3DKf4QeJ40+4dXlbh+WPvfTKeaWjEGlwvxLB0FT7GWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdfwr6hf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB3F606A32C;
	Thu, 17 Dec 2026 20:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdfwr6hf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0081F000DA;
	Thu, 17 Dec 2026 20:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539295;
	bh=LJABtT8uFmk+eMBcVc7ZvXRySr8QijwKqWVe8O8RLmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jdfwr6hfesaMCLF7FlKJk1KGrVUr0equ4SXPVDz8gqIEJtVvKufxGCWu4JfmIVLZQ
	 qs9PlGDsiSJpahytXcurKcFxFfw0MS1UA3OgDW2e9HQDRTGZTtU5PY/d7HnPe9sxWC
	 S4MrO09E7E1jemId2mDF4l5PVNG+76xKdx+yV760SfUy00TDttdlKUTae+Qckbuvkr
	 Tb2tJRWNnVPBfjDnwV3Y7GaQlrfMDE7yuzEs0o2GGgd1wIrEKlfFH5UFWyWZ8v8FxB
	 l9x9CzEBWqJma8jrcTcyhZ0YiwG1Y8g3gT+sFfveCaKuk5ZATIt+LOCEwnDuSrsK9+
	 XkvK7tZNTWcQw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Alexander Bigga <ab@mycable.de>,
	"Mark A. Greer" <mgreer@mvista.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 05/10] rtc: m41t80: use devm helpers for square-wave clock registration
Date: Thu, 17 Dec 2026 20:26:28 +0000
Message-ID: <20261217202727.3810229-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217202727.3810229-1-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

m41t80_sqw_register_clk() registers m41t80->sqw and its OF clock
provider using unmanaged clk_register() and of_clk_add_provider(), and
neither probe failure nor driver unbind unregisters them.  Because
m41t80->sqw is embedded inside the devm-allocated m41t80_data
structure, unbinding the device or failing devm_rtc_register_device()
frees m41t80_data while leaving the clock and OF provider registered,
causing a resource leak and a use-after-free when clock callbacks or
debugfs clk_summary access sqw_to_m41t80_data().

Use devm_clk_register() and devm_of_clk_add_hw_provider() tied to the
I2C client device so both the provider and clock are automatically
unregistered before m41t80_data is freed.

Fixes: 1373e77b4f10 ("rtc: m41t80: add clock provider support")
Closes: https://sashiko.dev/#/bug/linux-4d3dfb5c-0f65-4bb5-94e8-653bc0543df5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Resent rebased onto latest linux-next (no functional change).

v1 => v2:
 - No changes

 drivers/rtc/rtc-m41t80.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index cfab27aaa518..5f8d6dcdeb5b 100644
--- a/drivers/rtc/rtc-m41t80.c
+++ b/drivers/rtc/rtc-m41t80.c
@@ -604,9 +604,10 @@ static struct clk *m41t80_sqw_register_clk(struct m41t80_data *m41t80)
 	of_property_read_string(node, "clock-output-names", &init.name);
 
 	/* register the clock */
-	clk = clk_register(&client->dev, &m41t80->sqw);
+	clk = devm_clk_register(&client->dev, &m41t80->sqw);
 	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
+					    &m41t80->sqw);
 
 	return clk;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

