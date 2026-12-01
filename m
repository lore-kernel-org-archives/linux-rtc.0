Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152359;
	b=HWr06adImiikuDHYoGMDFsilH1Wrp70MhG68bdufN0maxKs3IDmUfFk+u+7pYZ+FQ3+G
	 FF29R4Si+qsmSogF8XKTGjJti7a2FwvMTVvj5yQSNIxxx2Em0AFFSUVJrdxR9hzkylAxP
	 7SkImJT1oG3B2hvsagp3SMtxnv8QjNbwmK2VlxUnPGIqQHGeM630XW9q8clT5eGjRc42m
	 BPl7+o8drYfiYJknnIE0HcOuova4BDP0yBns98N13M+K88yPNqYmDQTvMXuzfi1S4GtFI
	 +INek7yWFpjmVn3PaQVWaaTfLP5mrXy/ecU4i/T7baIz1NiP5cA0kBXwuCUNmgi78Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152359;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eMaL1L3z3wxOs1ZnuXchM7Fudbg/VHrpMpdsdk0TcXc=;
	b=chaz/bU6fotgKHOI3ncaKxqTFvWcL+wtqf1tX1AKfliPDRyb01TGeB6x4Fxuie6On0fk
	 Xj2zNuWQ7Pn1pg1B3Ba3zZIck4LDAMH5I/ruV6j8DN52Dg6Nm/M4oQjhvFz+5byn3kF5X
	 SHr60YbQFEyU6fgUO+CyRywlL9iQt8M/yT6K5MEiIm9A6GVDAolvgKbQ6sORIMqFK+C9U
	 HcERSWmOm80cAMlGNzAtXD1sLhives8YGhZkTKdTPcYLH8GsMMLCliKJn++GEETsmb/wM
	 40qgQVTJcOa6H2GHSYNtd682lbBEqYaVMZGgXoum3U/NmY4ACJLo38N+fQ3EgIok6Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INpVaAs1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA955606A320;
	Tue,  1 Dec 2026 19:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INpVaAs1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152358;
	b=LECc01Hvnhw5xsAlDcQC0lBHmybxWarXV2bqHKBtYJaTupWdawDU7bBmBiPjeQNQmmPQ
	 bHjRhKZBo2vYQ21ff155VC+63Dbc9R+to1CYEQYFytP2TXpMRGp1ZBoI+1VoFgby9noIR
	 eMW4cTAJhYpYF0hjZhfGSXIPjTzy/M6k4CRRKB/4wkLFjVKCLD2TCiBh5zpvbNHOlYrCz
	 rjtjwOEEMKZDtVg2rc6LulkIaf6C4C1tbahhzH3gaCzfyXfXZF6KjxNCXlP9dR70blHQu
	 sXulMxVPUltNJPnc7p7RZW+friyYOJ7vz0pLdNJ9ay2sn48RqUpO78qfJhqS7kjYr6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eMaL1L3z3wxOs1ZnuXchM7Fudbg/VHrpMpdsdk0TcXc=;
	b=PjBaosAELC0u6LlhX5TWO7fETQT8O83zD34KrVfN7TucRa3heslv6ngFbpJZB1t2/aIS
	 Sa4klmbcubTnwbPkWwY4vo4+igzZmf2noQicYxbBkTv7SJFltJLfUGy8vD+X//ljRTIhI
	 1xsrh399WC6ki3PtiEM5UiQk9mNMfGHe3kqJpWNJl1QuDSGVq+WvkPyIDN99LVwSnKdO0
	 M913qj8qhRGNTmPy94XijZxhrXNfESIgKIsudupYp3Mutw8kmhddH9kTCmQ2zqZmLXu+S
	 vZY2RWexadVSv4BZTw03/rSb5dFC2tcHTTfTgPQU+juTQ7pPGKYxhz+lLr+/xHVobmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B63931F00935;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152358;
	bh=eMaL1L3z3wxOs1ZnuXchM7Fudbg/VHrpMpdsdk0TcXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=INpVaAs1LBJIHTjnhn9kTZw5Acijp3aUlSSiRpbTZgR4w3FGUMN4OuP44mlSP+uvs
	 d+JkVdVlk7XD2BLxlgxfCPKJTMSm+qHvG3gni/bvzBKp1q3jAQn+zB71/k9pdsC9xo
	 KcuWl/JO/BBsqr36V1YHyLSbX4sDUh5Dz+11x5MFhWpGkA8wxkDdVual+qufUzKgs9
	 B6YV8wVZ+jNtaeHbXvfycdXAxcAc7/Rr50xjwCfatyGZr6qHlRRbyZGWqrlCyZK+cf
	 0jZUgpeUDm0yl2Gkoa2+rjtio8fxaB3KAWxgu5zdtUvxkjnL9THGWAhnQ8UYPA63wD
	 Ig1hiyA//8eNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 44EB54EF7D;
	Tue,  1 Dec 2026 19:12:22 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 22:12:22 +0300
Subject: [PATCH v6 2/3] rtc: Add Cortina Systems CS7542 RTC driver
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
Message-Id: <20261201-b4-cs7542-rtc-v6-2-6ada0a6f6e1b@gmail.com>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152341; l=7847;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=XXd393cSrXNL4qxqcB4eit8OGo02U8aJAmYrjOsgSAg=;
 b=gej3fpi31bv7XuLqWi33kE7ibzKMdxvSa9gjG+Vox5ljVN3KFJy6EpeT6/6i41b6LfFqitjFN
 Aepf2jjaqqaDL27wnpWSj+vAbaz8dtaBd8gREVJyBJJZZ+Dcpgra7ZQ
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Adapt the vendor-derived OpenWrt calendar implementation to an OF driver
without a platform Kconfig dependency. Decode the four-digit BCD year,
retry reads across second changes and preserve RTCEN after programming.

Leave the RTC control state unchanged during probe and reads. On a warm
boot of Almond+, RTCCON was zero even though the calendar was valid.
With RTCEN cleared and CLKRST deasserted, the raw seconds advanced on
each of three consecutive samples. Allow reads with RTCEN clear and
continue to reject time with CLKRST asserted or malformed BCD. Let the
RTC core validate the decoded calendar after applying any offset.
Enable the clock and clear reset when setting a known time.

Describe the physical 0000-9999 calendar with RTC_TIMESTAMP_BEGIN_0000
and RTC_TIMESTAMP_END_9999. The vendor BCDYEAR register has 16 year-data
bits; direct-callback RAM tests on Almond+ verified year 0000 and early
century carry/leap transitions, plus 1969 to 1970, in addition to the
upper-century and 9999 endpoint tests. The core still validates normal
reads and writes, including the default rejection of pre-1970 dates.
Only the separate hardware fixture bypassed core validation. These are
targeted hardware checks, not a sweep of every year.

Alarm interrupts and suspend wake are not supported.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/rtc/Kconfig      |   9 +++
 drivers/rtc/Makefile     |   1 +
 drivers/rtc/rtc-cs75xx.c | 170 +++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 180 insertions(+)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230ed..e8d6aaf37f 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1463,6 +1463,15 @@ config RTC_DRV_ASM9260
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-asm9260.
 
+config RTC_DRV_CS75XX
+	tristate "Cortina Systems CS7542 RTC"
+	depends on OF && HAS_IOMEM
+	help
+	  Support the calendar clock of the Cortina Systems CS7542 SoC.
+	  The hardware's four-digit calendar covers years 0000-9999.
+	  Alarm interrupts are not supported.
+	  The module will be named rtc-cs75xx.
+
 config RTC_DRV_CV1800
 	tristate "Sophgo CV1800 RTC"
 	depends on SOPHGO_CV1800_RTCSYS || COMPILE_TEST
diff --git a/drivers/rtc/Makefile b/drivers/rtc/Makefile
index 46f1a0fc24..516cc6c9c1 100644
--- a/drivers/rtc/Makefile
+++ b/drivers/rtc/Makefile
@@ -45,6 +45,7 @@ obj-$(CONFIG_RTC_DRV_CADENCE)	+= rtc-cadence.o
 obj-$(CONFIG_RTC_DRV_CMOS)	+= rtc-cmos.o
 obj-$(CONFIG_RTC_DRV_CPCAP)	+= rtc-cpcap.o
 obj-$(CONFIG_RTC_DRV_CROS_EC)	+= rtc-cros-ec.o
+obj-$(CONFIG_RTC_DRV_CS75XX)	+= rtc-cs75xx.o
 obj-$(CONFIG_RTC_DRV_CV1800)	+= rtc-cv1800.o
 obj-$(CONFIG_RTC_DRV_DA9052)	+= rtc-da9052.o
 obj-$(CONFIG_RTC_DRV_DA9055)	+= rtc-da9055.o
diff --git a/drivers/rtc/rtc-cs75xx.c b/drivers/rtc/rtc-cs75xx.c
new file mode 100644
index 0000000000..c51dcbd127
--- /dev/null
+++ b/drivers/rtc/rtc-cs75xx.c
@@ -0,0 +1,170 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/module.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/slab.h>
+#include <linux/platform_device.h>
+#include <linux/rtc.h>
+#include <linux/bcd.h>
+#include <linux/io.h>
+#include <linux/of.h>
+
+#define DRV_NAME	"cs75xx-rtc"
+
+#define G2_RTC_RTCCON		0x00
+#define G2_RTC_RTCCON_STARTB	BIT(0)
+#define G2_RTC_RTCCON_RTCEN	BIT(1)
+#define G2_RTC_RTCCON_CLKRST	BIT(2)
+#define G2_RTC_RTCCON_OSCEN	BIT(3)
+
+#define G2_RTC_RTCSEC		0x24
+#define G2_RTC_RTCMIN		0x28
+#define G2_RTC_RTCHOUR		0x2c
+#define G2_RTC_RTCDATE		0x30
+#define G2_RTC_RTCDAY		0x34
+#define G2_RTC_RTCMON		0x38
+#define G2_RTC_RTCYEAR		0x3c
+struct g2_rtc {
+	void __iomem		*base;
+	struct rtc_device	*rtc;
+};
+
+static u32 g2_rtc_readl(struct g2_rtc *p, unsigned int addr)
+{
+	return readl(p->base + addr);
+}
+
+static u8 g2_rtc_readb(struct g2_rtc *p, unsigned int addr)
+{
+	return readl(p->base + addr) & 0xff;
+}
+
+static void g2_rtc_writel(struct g2_rtc *p, unsigned int addr, u32 val, u32 mask)
+{
+	u32 reg = (readl(p->base + addr) & ~mask) | (val & mask);
+
+	writel(reg, p->base + addr);
+}
+
+static void g2_rtc_write_enable(struct g2_rtc *p)
+{
+	u32 tmp = g2_rtc_readb(p, G2_RTC_RTCCON);
+
+	g2_rtc_writel(p, G2_RTC_RTCCON,
+		      (tmp & ~G2_RTC_RTCCON_CLKRST) | G2_RTC_RTCCON_RTCEN |
+		      G2_RTC_RTCCON_STARTB, 0xff);
+}
+
+static void g2_rtc_write_disable(struct g2_rtc *p)
+{
+	u32 tmp = g2_rtc_readb(p, G2_RTC_RTCCON);
+
+	g2_rtc_writel(p, G2_RTC_RTCCON,
+		      tmp & ~G2_RTC_RTCCON_STARTB, 0xff);
+}
+
+static int g2_rtc_gettime(struct device *dev, struct rtc_time *tm)
+{
+	struct g2_rtc *p = dev_get_drvdata(dev);
+	u32 year;
+	u8 sec, min, hour, day, mon;
+	int retry;
+
+	/* Clearing RTCEN does not stop the calendar counter. */
+	if (g2_rtc_readb(p, G2_RTC_RTCCON) & G2_RTC_RTCCON_CLKRST)
+		return -EINVAL;
+
+	for (retry = 0; retry < 3; retry++) {
+		sec = g2_rtc_readb(p, G2_RTC_RTCSEC);
+		min = g2_rtc_readb(p, G2_RTC_RTCMIN);
+		hour = g2_rtc_readb(p, G2_RTC_RTCHOUR);
+		day = g2_rtc_readb(p, G2_RTC_RTCDATE);
+		mon = g2_rtc_readb(p, G2_RTC_RTCMON);
+		year = g2_rtc_readl(p, G2_RTC_RTCYEAR) & 0xffff;
+		if (sec == g2_rtc_readb(p, G2_RTC_RTCSEC)) {
+			if (!bcd_is_valid(sec) || !bcd_is_valid(min) ||
+			    !bcd_is_valid(hour) || !bcd_is_valid(day) ||
+			    !bcd_is_valid(mon) || !bcd_is_valid(year & 0xff) ||
+			    !bcd_is_valid(year >> 8))
+				return -EINVAL;
+
+			tm->tm_sec = bcd2bin(sec);
+			tm->tm_min = bcd2bin(min);
+			tm->tm_hour = bcd2bin(hour);
+			tm->tm_mday = bcd2bin(day);
+			tm->tm_mon = bcd2bin(mon) - 1;
+			tm->tm_year = bcd2bin(year & 0xff) +
+				      bcd2bin(year >> 8) * 100 - 1900;
+			return 0;
+		}
+	}
+
+	return -EAGAIN;
+}
+
+static int g2_rtc_settime(struct device *dev, struct rtc_time *tm)
+{
+	struct g2_rtc *p = dev_get_drvdata(dev);
+	int year = tm->tm_year + 1900;
+
+	g2_rtc_write_enable(p);
+	g2_rtc_writel(p, G2_RTC_RTCSEC,  bin2bcd(tm->tm_sec), 0xffffffff);
+	g2_rtc_writel(p, G2_RTC_RTCMIN,  bin2bcd(tm->tm_min), 0xffffffff);
+	g2_rtc_writel(p, G2_RTC_RTCHOUR, bin2bcd(tm->tm_hour), 0xffffffff);
+	g2_rtc_writel(p, G2_RTC_RTCDATE, bin2bcd(tm->tm_mday), 0xffffffff);
+	g2_rtc_writel(p, G2_RTC_RTCMON,  bin2bcd(tm->tm_mon + 1), 0xffffffff);
+	g2_rtc_writel(p, G2_RTC_RTCYEAR,
+		      (bin2bcd(year / 100) << 8) | bin2bcd(year % 100), 0xffff);
+	g2_rtc_write_disable(p);
+
+	return 0;
+}
+
+static const struct rtc_class_ops g2_rtcops = {
+	.read_time		= g2_rtc_gettime,
+	.set_time		= g2_rtc_settime,
+};
+
+static int g2_rtc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct g2_rtc *p;
+
+	p = devm_kzalloc(dev, sizeof(*p), GFP_KERNEL);
+	if (!p)
+		return -ENOMEM;
+
+	p->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(p->base))
+		return PTR_ERR(p->base);
+
+	platform_set_drvdata(pdev, p);
+
+	p->rtc = devm_rtc_allocate_device(dev);
+	if (IS_ERR(p->rtc))
+		return PTR_ERR(p->rtc);
+	p->rtc->ops = &g2_rtcops;
+	p->rtc->range_min = RTC_TIMESTAMP_BEGIN_0000;
+	p->rtc->range_max = RTC_TIMESTAMP_END_9999;
+
+	return devm_rtc_register_device(p->rtc);
+}
+
+static const struct of_device_id cs75xx_rtc_of_match_table[] = {
+	{ .compatible = "cortina,cs7542-rtc" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, cs75xx_rtc_of_match_table);
+
+static struct platform_driver g2_rtc_driver = {
+	.probe		= g2_rtc_probe,
+	.driver		= {
+		.name	= DRV_NAME,
+		.of_match_table = cs75xx_rtc_of_match_table,
+	},
+};
+module_platform_driver(g2_rtc_driver);
+
+MODULE_DESCRIPTION("Cortina CS75xx RTC driver");
+MODULE_LICENSE("GPL");
+MODULE_ALIAS("platform:cs75xx-rtc");

-- 
2.53.0


