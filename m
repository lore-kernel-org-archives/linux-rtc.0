Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248389;
	b=tPjJRw8+4IyLHVsBwJ22ZiY/G+lk/MyY2RwaMP0vWH6Zk/SbY02oB/Ddh0wVXUI3R49J
	 hWcUOP24RnPEWDvFuL0Lh/L5hNgRqxoj5oVxXmsgPkIePbod3ph81z59QMwrKiOf79h1i
	 VsP6C3VZ58Gd2P9MiBL7AaxWJV0P3dLq78o3tMJw2R/Cl/Dt5c5fq9W5+eqxO58iwu8hQ
	 y1rlseYAJ7ORCe0uiuKRubyeSK5ZkHsNoa86/C610QhVWpnXZnvoUewi0xCgp718IBFIy
	 68MFuFCF5iPFX+zX5TG38GDidrCG5wSM/2dLIuK+dDAl7sd3QhJHwH7d5Rfn1NhF7cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
	b=LCwABfrB4GSWKiqGc/q3+kfuTB5PkbyREwB8F3n/QHgxiEkbja82XQf7qA3Abv3rf8Bh
	 KWLWfH7Vnoq5Ystv1idMqsEimxhdybKulzuCk3IZw+wF+6KgWcbAv5BWJ7TvXXBQayYEH
	 fLdOyxJO87GHcgkunjz/mrSUtdGxkNlGleRjJoyKNs1JWn7nbNBxm65tRPxaPeGv2fwly
	 MqAUrY3iRHsXSx5sLxDx53zuTP5GRhBcJjZq5L94gl48eRtZ+4tgjsAy+WCj3DBdCQ3ZH
	 oNlu5haN9p/MIQbqPdqty3UCF4GAmiTpToPeiVgokxo8CE4QpNNGuq1jfji0UpzZdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C05A606A329
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 11:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C05A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+Ne7cQl
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd69954c755so2401895a12.3
        for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 03:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248389; x=1797853189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=f+Ne7cQlvzXkLqg3hUkBHtXonC42f23VTtMe7ocoHq3X/SNGBg59KRpVj+l6/PWKUs
         eL9/cOTwUKj9e3WN/3vDfCXgeY8na/qQnTHamVrr5ztIlLfx5BYUjk7QWsjLVLgO0PHg
         c+o9zKJqArhBn7yNu4APVAQzSznqWPuavwk2TZILYplds2oq4RAKC4VoOEI4cKqNClrG
         E6g413e6KkWz7bKQV2tYscVMlG0qqDhjt/RJ6G/aLVgaWDt6c/eGUZbThgJfZJRkTTxV
         cM21kCuJKfA3ZXK+rBDZxrLOAGtOsCXIv57y+O0W3s/gdAaLv9ixpmydRK17jFnz4mSj
         lNNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248389; x=1797853189;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRQXgRAon/lntCEvy5oN7L4zmK4GzbQdHtcj6sN3qHQ=;
        b=z/n5zsQO75jn5rLbno1A9hZ+P/sTOQQZOwwKi/hczzLFEDLpdIGBdsps6QVNP2D/ve
         X77Rz6wT4K5ERx2DSccthDAcyyymQMBabC+P/J8UTX8pWDdciGKxhyK48YmexznkbP8X
         MXGU7Afg/hHeDE45h6AlCu0i1VYxoE5zDu25E0rDLywnuDa6n9IOlod1WAaj6vQySixs
         LlLk9PPNxc77fq5IEWdFSN3+SWJPyma8TaecXdd7DUn/zzwkepM2YkC83uDt1vDKrbzk
         WjWsg+Y5lUlfBOd+EqY7fvb4A6hi8GWkcHoxXuSmRNwwchxqp8awFHU+75H/L2OuDC7D
         hHUg==
X-Forwarded-Encrypted: i=1; AL+hErGQNo2N/qckMPfwWoZpIcsaOLlkLKkylSVCTpTYmGh9wNEM6Ewln2Bc1NhaIlX6j4OMTPTBCY67/Tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiWSu5oeoMUAxxSkJAt32q+5URMWpPzaVxAVvPIM2iiPjnDug+
	Q6YlI4NJ9RLJHY2drJFuVuJgcR2Gq/xpknp7cu8fzwCEXfJTXgy6cwAA
X-Gm-Gg: AZFdTZcUbD5NN1zKy68QJct2bkF6MYmTOxgX2VAFfd3PNy5S1w5IJxoHxZm0ZvUXDey
	Q4q6kTCY5PfEZCgMSkaQOHCqKQ9ZRgmc5VVjYbEtsx4Rdch9gEa0RnlA6Vg3BjSTTppjieV9LPr
	PJvsDVLoZaqdjfvY2G3NTHSUho5SDkhYtg4rDsjJ0wfPsnV4l1a97Q9kEh3+z4ho1GMNtPyYXx+
	heHLOw6iXhJNZaAx33aJvHXzaU/+ueetysYr4R+I2A6u7c//QqOctDNv/+GizV4HDdDWwhhGTJZ
	8N7EklF20SVZP19pjbZXGENz2hyb2LFSZ8oMFu9EGWKj9i80K0DDSBbZAzrYNhgBtbbYRyR8C84
	i+pYE9Uo29JMO6XmAHvKGFmB1RfWE8GWeW8tExbpuspl4+yuXp+meb43SC38PC7Uv00Bmzqq9jy
	Sj0ndbe7aDVfBlvRQ/PRwVfEspnQBxWnLeWg7RUcE7Xm4yHDtcq+LWRFHwdTrPtJfjnVlIbHdN4
	fifGq9itU97sRlYyd3oLsTbpRYbV0VDGveFFgrujo8IxDq/bNqerbd/cGh3yAEhYYiQeaSDd/Pl
	zjMnKAYblOO2thEBgqo4F0E=
X-Received: by 2002:a17:902:d542:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f4a92b56e4mr48445195ad.26.1797248388716;
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
Received: from server-31.. ([64.112.43.92])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307aa49sm42798565ad.25.2026.12.14.03.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:39:48 -0800 (PST)
From: Teng Wu <wutengaa@gmail.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Teng Wu <wutengaa@gmail.com>,
	stable@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] rtc: sh: free the alarm IRQ before disabling the clock
Date: Mon, 14 Dec 2026 11:35:57 +0000
Message-ID: <20261214113557.1247693-1-wutengaa@gmail.com>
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

sh_rtc_remove() disables the RTC module clock while the alarm interrupt
handler is still registered: devm_request_irq() hands the IRQ to devres,
and devres_release_all() only runs after ->remove() has returned.  An
alarm interrupt delivered in that window runs sh_rtc_alarm() with the
clock already disabled, and the handler reads and writes the RTC
registers.  On SH/RZ the RTC module clock is gated by the SoC clock
controller (CPG).  Accessing the RTC registers while that clock is
stopped is not allowed, and may hang the bus.

Free the IRQ explicitly before disabling the clock, so that no handler
can run past that point.  devm_free_irq() also removes the devres entry,
so the later devres cleanup does not free it a second time.

Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Fixes: 0209affa6eef ("rtc: rtc-sh: use devm_*() functions")
Cc: stable@vger.kernel.org
Signed-off-by: Teng Wu <wutengaa@gmail.com>
---

Tested on 7.4.0-rc6 with the driver built out-of-tree (RTC_DRV_SH is
limited to SUPERH/ARCH_RENESAS) against a stub platform device, a stub
gate clock and a software-triggered alarm IRQ, widening sh_rtc_remove()
after clk_disable() with a kretprobe.  The unmodified driver executed
sh_rtc_alarm() 250 times inside that window with the module clock gated
off; with this change the same run executes it 0 times.  Not tested on
real SH/RZ hardware.  Builds cleanly with gcc 13.3.  checkpatch --strict
reports two expected warnings: Reported-by has no Link: because there is
no URL for the report, and the Fixes commit is missing from the shallow
test tree.
---
 drivers/rtc/rtc-sh.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-sh.c b/drivers/rtc/rtc-sh.c
index 49f737206..c4d205dd6 100644
--- a/drivers/rtc/rtc-sh.c
+++ b/drivers/rtc/rtc-sh.c
@@ -450,6 +450,7 @@ static void __exit sh_rtc_remove(struct platform_device *pdev)
 
 	sh_rtc_alarm_irq_enable(&pdev->dev, 0);
 
+	devm_free_irq(&pdev->dev, rtc->alarm_irq, rtc);
 	clk_disable(rtc->clk);
 }
 
-- 
2.43.0

