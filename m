Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242984;
	b=WzZ1gxg8nEuH1wKIBH/ZLaExMUGokk7lSpweI1uvMgMfzzmCh/4N3aQK2C+/YEIV90lZ
	 MmpSSUSF7AsWPuHE67k0IcG7KSL1ZsFEbLU8kTF/tD8nTeTW8ms4glPiGSEo0NZEdMLEy
	 0F6rIylJyXtjzGi+4SAKNbRa1sTb6mdT2XMLcA0WmJh5ZqNOXXeabpFQ9Mrk5i+WSgqr2
	 DYaKO2/HrH7WbcRcegLZ85Iu3uf3J6gugO1qdNQTCg6ZUOp7bY2xst+RdcBh/p97CpQcU
	 gLfqFEAw9Oa1LY217LG1pmDMEZOPBbXjXJFo8af8908nnCN0yQclsQxdqLIevd7V9cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4EsEPpO6J2ZXXNLvE/fzciAM0u7i8SJ3Kn9N4+xDqUU=;
	b=xq0bVTsPrU8ITZFjMFDC1uruSik4lJz//QwM1W+Vjz7HNaQXoNUpzJNquiud7MjgRx6s
	 EorZuytbD8XCRL6jNUzafns/T901l2IHtgzYzGLRsAoPOo+oLqaWaIyN6O3W20zrfohIg
	 CkoEuXXUl51d59PZLlyxBPV0DNmULwOlLn2dZTygTjoG/y0mg/Kyg7tgPZWyQ+0mfX15B
	 TSGO4Z4s/4vcPNaCNiqVcj876WvVZRUk6vkpGLdLU+2kCL7saT1Iqm6HrNcKwtb9rKquW
	 neTsu24q1K2mrEBe66Kg5NKgwGn0tnEtE9of9qC84apoydWJ4VFqTYPY6t+pXisoBpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOTkA+I5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F71B606A332;
	Wed,  2 Dec 2026 20:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOTkA+I5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F771F00935;
	Wed,  2 Dec 2026 20:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242983;
	bh=4EsEPpO6J2ZXXNLvE/fzciAM0u7i8SJ3Kn9N4+xDqUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOTkA+I5VfsG6CUyZtj4Lwe6zZ7vTu6180bt+M5Xq4+1IbLCtCrnvRdZisuE6L8BF
	 H06nUOyomhp4iL2TS3H+vp/SNNQeSUUs/ERRrzeBVw2vcdt6tM2420mia3R1QuVDky
	 Y+bz/1hRUb/J82i6cRazSTUyuqo0+fq2hIdTVR/x5oRqlwn5Vd3nnQrS9oMR8Z8pIe
	 grIUBwA2CQ0lYLAfDFJzjRNAVuKbeqCr4mFhRGpiw3hVdNyPWSyR+XGR8MufiOKK2Z
	 ruWNxugoAXC6VTMniY3Ke6Go56KqrWpn0D6MRm6od6MNtbnqWALuV5U3p/I2vzhPE1
	 veI/O46i9eLXg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Eric Liu <liuer@nvidia.com>,
	linux-rtc@vger.kernel.org,
	Medad CChien <ctcchien@nuvoton.com>,
	Mia Lin <mimi05633@gmail.com>,
	Nancy Yuen <yuenn@google.com>,
	openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>
Subject: [PATCH v2 06/10] rtc: nct3018y: fix clock provider use-after-free and leak on unbind
Date: Wed,  2 Dec 2026 20:22:35 +0000
Message-ID: <dbb030117caf109fc25f3e5bfcbaa92b360fe300.1796242916.git.lee@kernel.org>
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

nct3018y_clkout_register_clk() registers the CLKOUT clock via
devm_clk_register() but adds the OF clock provider with unmanaged
of_clk_add_provider() and never removes it.  When the driver unbinds or
devm_rtc_register_device() fails, devres unregisters and frees struct
clk and nct3018y state while leaving a dangling pointer on the global
of_clk_providers list, leaking the provider entry and OF node reference
and causing a use-after-free on subsequent clock lookups.

Use devm_of_clk_add_hw_provider() so the OF clock provider is removed
automatically before the clock and driver state are released.

Fixes: 5adbaed16cc6 ("rtc: Add NCT3018Y real time clock driver")
Closes: https://sashiko.dev/#/bug/linux-9509654b-12c7-4bd1-b189-f52692af9457
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - No changes

Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Avi Fishman <avifishman70@gmail.com>
Cc: Benjamin Fair <benjaminfair@google.com>
Cc: Eric Liu <liuer@nvidia.com>
Cc: linux-rtc@vger.kernel.org
Cc: Medad CChien <ctcchien@nuvoton.com>
Cc: Mia Lin <mimi05633@gmail.com>
Cc: Nancy Yuen <yuenn@google.com>
Cc: openbmc@lists.ozlabs.org
Cc: Patrick Venture <venture@google.com>
Cc: Tali Perry <tali.perry1@gmail.com>
Cc: Tomer Maimon <tmaimon77@gmail.com>

 drivers/rtc/rtc-nct3018y.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-nct3018y.c b/drivers/rtc/rtc-nct3018y.c
index 194ba077363a..caa2b21f4002 100644
--- a/drivers/rtc/rtc-nct3018y.c
+++ b/drivers/rtc/rtc-nct3018y.c
@@ -479,7 +479,8 @@ static struct clk *nct3018y_clkout_register_clk(struct nct3018y *nct3018y)
 	clk = devm_clk_register(&client->dev, &nct3018y->clkout_hw);
 
 	if (!IS_ERR(clk))
-		of_clk_add_provider(node, of_clk_src_simple_get, clk);
+		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
+					    &nct3018y->clkout_hw);
 
 	return clk;
 }
-- 
2.56.1.911.g883d8bcb20-goog

