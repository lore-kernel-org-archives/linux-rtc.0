Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881279;
	b=V62i+5PexFztT3/sxfWCe+QfBDrWI5Y/EBJzdDYbvHTsxZSCeAkhF8qB9i2qEghr44lf
	 3pJ0wF4ZYcxxuM+t42H2rb1AGJg1W0Sn+IPdoz3gxlobliOXrEhr6cnT7MQOwR1Zoa00H
	 i8IMUxyhAG5rOmL6kXoRvtYa2hmKW8NCX/h8OT7aI4+7uREGpFhYxz2YzYxzmmLYumyVU
	 gLE3226o+Ki/J8XlvZhQAyOD0qn71qiC0YGxcy1puQ9I0Tot/z51z1b7GrfHNpXzHKdjr
	 Zrps/lebbwjC8uy3YVtDknZwjXRzcUmyRlxrOrsGmY1+VvLsXKAPLZB22RkQxtLL6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=;
	b=cy3+HhjoTejnqr8+8jiMxs+++OgD5JwQwIm3laeT+bgCL/L0Y5Q5XJQ0eGaNuqbdaqR5
	 FOD9ygOGZHKQ18Qo9OL6pq0JN4uk07vjKx3IFXB/yZeXfiyGmh10qjedqvdi5ihi8zvq9
	 xAm2vMlky0vjEBv6xlXXsPJgQN0xpIeYMuRQz2i2rrNV9Q2/XiSxXkR17mLSg/fFaQEJf
	 WH3uGrHF0axGYNP1vEY/8YrMgN55W6zUVbjF3wUxilrb9CHnrzKuC2n0hZu9rAQVCYRen
	 JwBIPTSiR+OxOAkBxKWAIZ6SsrpGUVnieVlRwXj0Zjhpxk1XSpI0v3WC4vDlpVhjKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D0X84bcU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B418606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 09:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B418606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D0X84bcU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso55626435e9.2
        for <linux-rtc@vger.kernel.org>; Sat, 02 Jan 2027 01:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798881277; x=1799486077; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=;
        b=D0X84bcUaPC/eknM72SZVFtaCPvdLqETW77QrE+eSp6WCrEiZQPowzzDWDXpk63BIE
         /0XkAseANhagLfzlzn3zQg0tZkyEL4g89IEE5r+agw/ii0RdzmRzhQgxN03w7dA81CX3
         QjuJq+x40OIZy2AsKa1tpdFO5asMGAQEglLSKX9EJuXiD8pfez5UAC+St9tcRXwJfBsG
         ZAYDk+2n2AqPlFhGvebYJcy0iwEdF7ZySdFdv6FmHHTk2SaFzMjHrCm1tEcB6Ld7n2RJ
         9+0B6cNMH5Su+LBbCCUflAYVmAjUeaLW7/bgX0ujQtMYFsFjZv3BCy5lZD/C63aoEdF9
         I0Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798881277; x=1799486077;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=;
        b=jNgUNydG/0iVq/bcELqWZ0MdU8iwway0Nf1xn8c4jtqrevlk2QHwpfx61Hbk2YCGxw
         qU/5ZTfZEK7YXP5pTQ/kjDYPq7Gl1R9uDBdouJOOFI27kyjg4xE0qeRZPkKbyXGzvbOa
         QiL0aT1PSpTCGKFSfYFLFJUKN3fljhQ7A458JgRG+s8tEQMSMSSLnoY4N5mevQJTXEme
         sdbRlahDOJqKr+UZyhaDhpFAUv1Zoo/b4N0ZjABEgywsiU4swkoLadj1brs8WoHyKnF9
         zQhBkNM6lov81tLhFwaszJ1LKwHxkk2SpJLQzXbYPk5HugsSHDbxwhB4hvP35j21xTsN
         DePQ==
X-Gm-Message-State: AB4q+uF49H5GE7W4Gos6fjSjKDvuO+V0J5NdXxBbXyncU7QJ1P/JKTCi
	u5Rd3EvUm3YJFWkEAxs67GsQnKs9h7IhhY8amKk9W2uMt4xksavmmEqs
X-Gm-Gg: AZFdTZfUiGnfbWJABjrkv2aPVFM73Ouz6LFoMlX50Ml9P6EpuPGGTpbboFsCMebHSFm
	1SZlo2EsuRlxhwRWIhYkkE3TGt0EbjzDCf9EkELgJa61fjVicj99XdCldreHsegRE3AqH/2xMyQ
	RsrX4YFEdxZAJITq7Lr2jO/EVnt2SL3KiX05iKek9Ti03yJ8vlza7kd+bOiS1jLJdLWKgP/MvKe
	1ZZPJCiq27ubL3OYBGfsN/mQq7/8h7vHseRntK/mEQuGY1vEiFzhF3j4xP2iZzBiojOM/qyHUCt
	QTd09BYWhgowzcm27cc0Thn12OYxn1m17u2Bs6b+DmTfWUraDrKJ3pUXu5cjytfXoCCpTD3qw+m
	I43VePX9Cd4ds2F/kc95bzXfDPXOVrggEPQUCFdyx0p3VnIgAYxM8ohTv9mWQvm75ZASAOEAgpb
	l1NyTJPc7WT6b1zf17/hD46OK/4vwQVd8doGfgxYMRIS8nkU61ualc/J3ZAb2PoFQjSyV61mD9Q
	AWdZLSfDBmvEwdz73MAcQLtIrNAnWUMdvBSzWSj/ZgNd+yv5QYVgaAx+Z1DL+G4Km/vixhHwBp4
	/OLVcgd34blT7xBIK52xOHKBSz4nO+bI5+8wQRmkKCVGHozIBx6+a+la2ZaHOyF6+ksx8p/ywI9
	FHNyyOAZPSf409StqUJUvNqyJBpXVG+TvH12i1yvQt8J3rlY0VvMBOlVS1PNGV7QE4XVIeEjlzt
	7GtYNgkTkaWmco
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr511943265e9.29.1798881277417;
        Sat, 02 Jan 2027 01:14:37 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (94.105.123.252.dyn.edpnet.net. [94.105.123.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm1095713715e9.0.2027.01.02.01.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:14:37 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sat, 02 Jan 2027 10:13:39 +0100
Subject: [PATCH] rtc: (rtc-raspberrypi) Use designated initializer for
 platform_device_id array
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
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99tAE0GSbEWk+JjR+bFhIsUi7
 l3oWcC5UNmUKzJdMP5q1c+OTL4hzNu4r+x0QSaEV+h8CNHZMb9trGVis19RF71MLSdJ0goaQjE
 WPf9jP9z3A7BSqBZhAAAA
X-Change-ID: 20261228-rtc_raspberrypi-81fb3e9f9f3f
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-rtc@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=897;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=sN3jPO/VXREHFkVzIYFgaNzZ/+LMVhkQwdUCO4bz/b0=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrOL/8Icdl2//UnR6XPDfJnEILYLtqU16XpTeP3
 zj9EL1Kpf+JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCazi//AAKCRB4zXhFDAXI
 Z+d5EACBKHbSR7XDfL/HJ4U55/iW1YRR+fvQ7sIf66MU6qQ6HmIJgRDznHRk34YbzmuFK6AKatA
 3LlaDlsXNHDXnev8ALJV1W4AEhgwiZ/m5r0gUSUsfaombD+dsU4h7q2REf7nSIVC+6YYwdHxFax
 iG9Ef9RL2G3IlrWWhnQ7mMlYfUIbf2LZFMkQPRSrizDKMb7PAwh1lmA1euKFmPCkOc140miZx+Q
 83Ejz/pQQcokmzLsFahTREE3hq4ygDQ5JX6akRYKlmyKXTGPvRaQZZt3vkO1WOVkB/kD+paTsY8
 pbHPCnvtLItN5rhGVLVx8b8yxxZwWlJiFtfvPZVEpI4KTkPMdashSOIQ0jYPh36+QsDX55VObFV
 upc348zd/W48uGSq2N8HKMh+Me5qst65wRKHc5sHx7FTYGEUV5vLj5n2d+L2JdeIdD7bpkfvAM/
 /GZNW+nI8N8iQBWXJbbVEP3/MaGJQhhEsroSMRaPWnowh70kC9o2urGanlxHHvzJ+aLAiV58gPI
 XfqhvlhAWuF/o3zz19em0OcbfGlnVTVVlVlKGRTGNiE1nbhwWBceW3Pzlw3zSYNIpDJEbniV0iC
 HbT/rv6fUnTSDzCIXi8VGcNjQ5JxWUjayVaucIykqwrXsaZYJ5Li/BTAMQ9BcQoQJtGuWmQPO3P
 BCR8wD6A2jtWvLw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/rtc/rtc-raspberrypi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-raspberrypi.c b/drivers/rtc/rtc-raspberrypi.c
index cfeec1956feb..1f303af9fd55 100644
--- a/drivers/rtc/rtc-raspberrypi.c
+++ b/drivers/rtc/rtc-raspberrypi.c
@@ -257,7 +257,7 @@ static int rpi_rtc_probe(struct platform_device *pdev)
 }
 
 static const struct platform_device_id raspberrypi_rtc_id[] = {
-	{ "raspberrypi-rtc" },
+	{ .name = "raspberrypi-rtc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, raspberrypi_rtc_id);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-rtc_raspberrypi-81fb3e9f9f3f

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>

