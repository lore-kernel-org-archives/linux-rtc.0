Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979976;
	b=T1Jbu83mSezsBO0QX77D0piL4vSu1qs06HrCMBxeoncwilRsjXMZp/uYbUp9qyvZNb0Z
	 EaU6OCG5coTPkoJ/JL3fLiJ7Qa4FGdBgMMKfNWCKbEUzMLnNfug4PS+TfFlvHyXTPjo3M
	 jR7akcz7sdS7Pis5DehFWRTWzvlMIRSUkUSj1yd1vKj/OHEISvKip324IQzbUmYfspBcF
	 s4WPYfmDh6KpgZqYf6d+LaPwpUdgeQm3mppR+iVWZAs5tUh9xT2ewCReAsiUH1y7n6kye
	 cM9sxWFbyeDn/s7YlMdiKhA0Y3VaNkZnOxUaXClFnPbrsMOcZcfcWNAIAs+F2CvQSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979976;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r8Ws1KOd0/ko/5SyP+S0sKE3LU9pC3JFXmPuyErbURY=;
	b=1AO1pr9SUlqv9i+ny1DmPK1ekEjbU58ljvOE2+YvC+HPI3OU5Cu+3t9wtMd30aDrgFih
	 uRBmbMeT5DUzDi4C/YRjjVzz4VZplIO5O/JEf3TlnBBATt6zDCb6OmoOg4zEzT+AGPpI/
	 MyVa1Y6Hg48Rih5uEaOL5jYMXGZcPXFHFnp0o6rgen3c/bMfV2JSU368WPCxoNx2UHIub
	 HRyUMvi676OnUAJg/7pgyub8+YEpSBc00aIzXkltyHcYe6DlVqARAwGT9QBJk5bw0nGEz
	 olnWMnr+o21S1fdlfCxO5BIoRNoRyV9OUcXnhVdVbfdUjcT3Bg1J/vJFgqblGS8LkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=O9faMW+M;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83B0606A33E;
	Fri, 11 Dec 2026 09:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83B0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=O9faMW+M
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796979970; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=r8Ws1KOd0/ko/5SyP+S0sKE3LU9pC3JFXmPuyErbURY=;
	b=O9faMW+MdPUOPLQxtShS0/pIntyu/gyyrFPatxGTnDOqT1Kj/h6bbac5ZOJNnzRC02Q4O0IRDFNO8e/Gce+oDD8A5LmMDhY0F2pMVIgzgVZX09oBlaUjvgZ9u1Wf4ZqSS976icSV/3bJNbrZWq8d8QSfuQgOQb2O5SBQL4A/H6c=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08178311|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00915847-0.0012473-0.989594;FP=11660198966253399256|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLSiKww_1796979969;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLSiKww_1796979969 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:06:09 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org
Subject: [PATCH] rtc: rv3028: fix an out of bounds read of clkout_rates[]
Date: Fri, 11 Dec 2026 17:06:09 +0800
Message-ID: <20261211090609.1807182-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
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

From: Liu Chao <liuc63@xiaopeng.com>

rv3028_clkout_recalc_rate() indexes the table of the clock output
frequencies with the divider field read back from the chip:

	clkout &= RV3028_CLKOUT_FD_MASK;
	return clkout_rates[clkout];

FD is three bits wide while the table only holds the six frequencies of
FD = 000 to 101, so FD = 110 and FD = 111 read past the end of the
array.

Both are valid settings of the chip, not reserved values: FD = 110
selects the periodic countdown timer as the source of the output
instead of a frequency, and FD = 111 holds CLKOUT low.  The CLKOUT
register is one of the settings kept in the EEPROM and restored at
power-on, so a board that disables the clock output that way reaches
the out of bounds read each time the driver probes, because the rate of
the clock is recomputed when the clock is registered.

Report no rate for these two settings.

Fixes: f583c341a515 ("rtc: rv3028: add clkout support")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

---
 drivers/rtc/rtc-rv3028.c | 7 +++++++
 1 file changed, 7 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied; reaching the clkout rounding path requires the real
rv3028 hardware, so this was not exercised at runtime.
diff --git a/drivers/rtc/rtc-rv3028.c b/drivers/rtc/rtc-rv3028.c
index 44afac8..9750e2d 100644
--- a/drivers/rtc/rtc-rv3028.c
+++ b/drivers/rtc/rtc-rv3028.c
@@ -728,6 +728,13 @@ static unsigned long rv3028_clkout_recalc_rate(struct clk_hw *hw,
 		return 0;
 
 	clkout &= RV3028_CLKOUT_FD_MASK;
+	/*
+	 * FD = 110 selects the periodic countdown timer and FD = 111 keeps
+	 * CLKOUT low, neither of them selects a frequency.
+	 */
+	if ((unsigned int)clkout >= ARRAY_SIZE(clkout_rates))
+		return 0;
+
 	return clkout_rates[clkout];
 }
 
-- 
2.43.0

