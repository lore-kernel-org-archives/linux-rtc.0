Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242981;
	b=wdfZxf4xEa8Fer7mhlCYNmZrVSzg/0/acJ4M7pbvX0wJB5ktcYTXiELPjMWPlSu9va6i
	 5kY0SmZVcgA6CAj7UG89esRoMA3fG9M9pjOXptbMH6IE+q02Osan5dKjy52JCeRaM6c/j
	 rADWDLEM16QjafLYD5LGdb4rKfbZS4G/x4wCcdvaJPk0+y3K4ByLjvEpGieD6zFI1DINs
	 o/6hZkZSATMveVZU2c9I8R/4ZrbnG8LrpNuJFxQI7x9R9/8FquW1LrNXkNWP8r2IU9AIj
	 0L5XDa+W3WKktwc/tbvfhbNtxHHIUmcccwXQ6gp5/tauM3xxMxM+rhWQ5pW5QO3CtLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1HNADMvQRWQwJ5ca6Gbd2RiUxve8SHIFF+3PcKHXEDs=;
	b=FvCA8UnBXN6MkAzPEwsONF6nMouXsuoX2wPmCLnPMg0YgKquD0XOPBfMPQJ5Y6Sf6Cma
	 SEceC6gBINRQ5fWd9p2RCIWRAtd0oo8R2A5mB6Lc9V84I0VvJCSdkoh2H0CuNk+am9Lcz
	 t31I8MHtLUePSeXp2xzuAzB7Hu1ew5AK4YgtajiZ7XCxXRTMGTSclCn4+fq7ecwM2CG5I
	 ksURPdk4jeThJQyGvpSrhxXFscpxATtcsTLpbg1eqSyHWOtS1oRt1DYXNZJ3J9s6wC6d9
	 /X8nsW7d4dHQmhRufRL2H6MpYYR372vNgrX9/leBz5a/KzceDIgxz44Pu/q8/K/UOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKPwy+oo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64579606A681;
	Wed,  2 Dec 2026 20:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKPwy+oo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 351B71F0093A;
	Wed,  2 Dec 2026 20:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242980;
	bh=1HNADMvQRWQwJ5ca6Gbd2RiUxve8SHIFF+3PcKHXEDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iKPwy+ooWW0sD4b542RvTXpUZZlK8HKdU5Ize1w7sKDaeIwrn8Cxc69VBCWvq6ouT
	 9A+BVFB4W7X0kqe3GaV0uJqJY8wSrSeYk2LNgY+GM90sxUk+i4pixiydpGpu63CyT9
	 sRQpN/lFhhX+nTXfJA1wJ1/g4Eh9qn/iwVkIswk6rjvopjHs57nzOuSkj8Dd9Dg/Ph
	 A8vAJQ5y2H4mqff6xO/0ITppbOBvbnnn48tsX2AUEcm54EM77vKyJVW/OdQxS4S2kA
	 Rp8fdqQrz32XzZratQHE/DkKWHBm0ylVAEPx9L+GuM4KJmfXDPwpZFjWJLn6EzoHIN
	 6OK7su0tYJ8cw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"Mark A. Greer" <mgreer@mvista.com>,
	Alexander Bigga <ab@mycable.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	linux-rtc@vger.kernel.org
Subject: [PATCH v2 05/10] rtc: m41t80: use devm helpers for square-wave clock registration
Date: Wed,  2 Dec 2026 20:22:34 +0000
Message-ID: <60f1df7bae6f4a373512a76238ea4adfea55da17.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

v1 => v2:
 - No changes

Cc: "Mark A. Greer" <mgreer@mvista.com>
Cc: Alexander Bigga <ab@mycable.de>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Gary Bisson <gary.bisson@boundarydevices.com>
Cc: linux-rtc@vger.kernel.org

 drivers/rtc/rtc-m41t80.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
index 1385cb43864b..f2769ac94acf 100644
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
2.56.1.911.g883d8bcb20-goog

