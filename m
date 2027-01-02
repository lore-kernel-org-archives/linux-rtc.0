Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881602;
	b=WcZvL4e6ovHeSFqRphHwlx4671sSejQyXiNUes9Sy5zHaGvFl4i+rus81yYLrgM3GV+D
	 XEsrFzIaQa9z/PIrIIZhADhNoEA6kzmfPx/0dpvCd3arQaLqDJA4Gy3W5+F/h23c/WLG7
	 18WAP8SFj2Z/x5/81NW0psA9pCoKHDbmmQ3L21SpVtufyh4f0ELh8MpWcoXGLxXh1NTxQ
	 ZTldEENVsAmVEh7w1Oq5cD8DHZmPOeWqkeB1SCMUOul92+Emutv7IuvGmJunJLC4B6c50
	 7uAFuLKI5HBM/Q/AlysVK2BXtfAPPr0rFOS35ExtHUNFNJal1v+ttpETx4mTi6cRYhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=;
	b=gxEZASmnjrnTi5TKdx23wZ7jp+4bY8ygeMAA9J1V6V2Z7K+Z5/PTCOrmLbxgcRR+mtRl
	 rTvwEbJu+oZtV5xMvR7f03FdAFiasC1XlI4HHpMWIcRi59ODsqKAg1hoxGy0Gjr+w/GWO
	 mr9icqloFIdEjbypeoAgrUDPqheQx93zVN5AoEF7gkJo1gd4wNXEZXpuOA8jugBOQrSTG
	 5tc1alDo2EaBBk/LHrYr+6fpn0JMHLIi90O2R2gvy5WkQTXGpGQXA2l1QsXpDVO/NxNli
	 QmnxFQ611zz2YsKu2lqQb0Q3FK0Zlu/4nt+kZF/THSWe/Nw8tYRUmEc2iGUL6qb6aBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K78GgBpR;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20282606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 09:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20282606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K78GgBpR
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so8030455e9.3
        for <linux-rtc@vger.kernel.org>; Sat, 02 Jan 2027 01:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798881600; x=1799486400; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=;
        b=K78GgBpRYdC3TRi15Rvu4nIUGQZKZzwK+4bj3IwCNAIT788DhBGCdFyACyRTe7hWnZ
         2hFvd5Mr1PY5SKOZTx3hBpLeKht6P9XZVrjTkFXvnQexR2Qur1gMDTe9cUiuHCZFZzGZ
         bVeSrI9J7OB28PsHZuHX+J4Y0ZuBD0E4u5cUVRrIU6L4KSFY764Uy5lCp/fkgtKanylc
         eK2+nAEwbFJNVS3tudrZFBAfC2Lw5kFSCTcrPweWVmoLx11V50fAyggkd8B6HVh/935/
         ygJ9ELga2UTq2eFIQBeoe0lskcs4J4hLLv2plXSiqXL5svUJYQVV+5JILzl9+CM13AcC
         Z3AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798881600; x=1799486400;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3awgF6/vq7ehS2bReB5tTETFaeQY4+L+C2MkvY+IuVA=;
        b=ci5K2PCuQRqKIwK/R1Q40FrafTZbVB7YUJTLjlrwJnqekN/4/zuAf+R9sFEcM1ZCvv
         7VgPgUlVm8WRsHKyGuPIcj0fcp+oFC8/OeyXwu6EwWjHz8TosEC47OijVwEmvHhx8/mm
         jFoZUjSvuSCzZVju+R0lU3DL8uEPq3PkCIivlBC1K00a1LwXloWyLaiUoOU3Clu9CvR1
         ZG35SOY436yd85w27owPBSpkn0Kxysb77pHdRSAcSsRP9VCHP/8K6XOrHJYxqrGZ9Up3
         zrIIQKhExofcQolo/STwqQ28CHI74GZpSqxjpBt5qwIzHCfB5KnuymyHF+WVTACHiZzB
         a14Q==
X-Gm-Message-State: AB4q+uESJwo92b3ReJoJN8BWDEKoiQObp4RE9AXCGCuTBSH5kbS1/dCv
	rsoVUgUJvgRk0BWuYquhUbl+r1CEWB0e9zrYG1Kw+3lH1rAc943m7WrxCvnRoWSP
X-Gm-Gg: AZFdTZcYWV/5M23UsmIrX9h46YevSL4BQvfc5BJbep46a4HOwJ+inKDEw7P1PkaZj8h
	Ne/sg7n/vSSNV8TWKjzLQtkBKcpXyBULfmvOwRnn0sLxTZS+6NR8OZFyfHM7zPe8W/9QDSQVQbo
	M+TwcsIQKrKELa+NvhKosIBYZi59cbR4y8C23JbLkidsEpecRaE5qA5ZJfXNs7WCGYvgcVW/Mrq
	6yV1qFEE0h6X6Wfttz5vYU8nwTSwDXSzOT571BhK7baBol8CdZGove9oslfXp96J90hH6JpPyuu
	Rp1ZJzS1FT/rXT2e7OIG7odCxGj48c2RAKRwdyzb/X8cWXymL8urW2yR9nwA5gwGDvUG7Ylcta6
	hhOkf4p8pWKrOHWvHXxIyzoxkyXBfs/Z4ITZuPjv6gOAiOKdu+k34UF2xfefdYR0WEu4Bt20qk1
	i7qADguTxSIMNs0Z9pS3FHJlga+Pyg+GrH2hp4/a+NN7bptLg60uckYGS67xBtamEP35XkCca07
	bXe9sryZxOr/DnW25TVOx8HnufrCkYHTMir6PW98PtTzZICW6Dc6xIF8zqE1vYjr0e39P/2Tc11
	TN1aAaBqsQGfhmBSXBVs2JCQAnkhECOj6Qjx5FE0aF080USECSyNZ4CGQfrxoITiIzjBPtudjdx
	UHYPpsXL1Ov3g83oaNT0sfKkH7F4NDnoLXXm9DxXHxr4o8RIkg6XDjsd2wkOULPszHJ7A
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id 5b1f17b1804b1-4bdcf8e79fcmr505492415e9.34.1798881600251;
        Sat, 02 Jan 2027 01:20:00 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (94.105.123.252.dyn.edpnet.net. [94.105.123.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm729441635e9.4.2027.01.02.01.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:19:59 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sat, 02 Jan 2027 10:19:55 +0100
Subject: [PATCH v2] rtc: raspberrypi: Use designated initializer for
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
Message-Id: <20270102-rtc_raspberrypi-v2-1-ec37398c6103@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/2XNywqDMBBA0V8JszbFTKivlf9RpMQ40YH6YCJSE
 f+96Lbbuzj3gEjCFKFSBwhtHHmeoFKYKPCDm3rS3EGlAFPMDGKhZfVvcXFpSWRfWBcmtJbKUAY
 bIFGwCAX+3uKrSRQMHNdZ9nuwmateVp6aFP+szWijyXYuFDbz+MzrfnT8efh5hOY8zx9GjMASr
 gAAAA==
X-Change-ID: 20261228-rtc_raspberrypi-81fb3e9f9f3f
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-rtc@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=CmCxRQEHtiRbLsGO2yGqdgdkAhuXDEGW8aL/JZFoRks=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrOME/AoRRzKKqENk54B30yByqlBSZPQsrMNvEj
 07PX6cJ0CGJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCazjBPwAKCRB4zXhFDAXI
 Z9umD/91JG5WsgIlB3glhVxfXAu4gCapubQI6rPEbJicyYaqCKY2rwO8SCy0StqK20A9tO2xwCz
 XvK+wDVzKRxojhGBltRPk6sWIsohysncW8tTWHHH9anE/VE8VOnxVCtsQ/hTOyARGvwrLz3N8uO
 fYdRarpPJR8uuzufnKwFNn8SHL6yI6LbF0wUxuWtT1rZo3U9S5J2UNOmx9bNfBBy/vbGdt4KZXc
 p55vk5kG5hoafYPZO4rgIBu9nw9OR26kPGfc6/AZPvcXc07Lv8U6W1DU9h7Ej1nDUFRZQbHTXhs
 2hEvhOeklCjj9k/EQY1qiMrIEOGaBESm+0ZQTSqrjbXw14MKim0Ku0aVbEx+dt6lpHJ3V9K+hHr
 lpSWRnhdNpK5hE40QEP+wAxu8kN1GxGk7oL/gbAZ57bKNQFvbXv4dzw4m+NaVrZg90+Nmkxb37c
 mhP+RfQr0fZkzSw8mDhAM+ZToOPAquF85EwCmUpn3a7YuksKlUk+zArCg2f6J80FwzcIk2WNAYw
 DB0WWmUe/FBYrUsFgkQWt6vsRIfWeRdVrNkkt99WAzIuccVKl+wjshDUmLtoZAW/cfmAhmMDGqI
 EHrhFqy95TAUkIBfQZTrPeSfDlfGJukoqSNcgCVYzNRtyQRroSRG0GKkuvF1IzKOroXOkaxPENO
 DICQIruBM12gNIg==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
Changes in v2:
- Change commit message 
- Link to v1: https://lore.kernel.org/r/20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com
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

