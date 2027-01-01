Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790565;
	b=lLTz0v+A57bQ+bOXDx05KyJWimllSvz3i/trNQG06xm9BHWSn9VFYqeGLhQIVTp7S2qJ
	 AsXTlGiZPv3fUDTaW9ugyeayNId85TdUyzWm3X1O7CyCwTkYfLfj1083B/Xk5uebXsNeW
	 xaHiBt1xZEG/vnLjurGLGAhieACzVcBlNvysE8SnRNvTNuaYfT26Exp9GBG5gB9U2MK5l
	 iLvfpBOZ4fVC17IhEi55TzPcgU8iF/1nF04cjcWikNy4Z6rQ7TOrDUXtOYEF1/qilz9x/
	 lQ9Srjc0JejXkxwE9GSuKTjUqlPq0dL7r0+L45+GbXPhUS/pk3IQlvHoIO3poXxsaFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZulbAHkSvwWliK5uHJ7WHpbdI+p8PmyCOSJ/k737LUI=;
	b=Ah6d3UgByPq8DWcodhQYUHD8kS2rtHgXLSxJ3w1PLQR/Hes5ziw0/XE0vVTntEeOfzSC
	 pXIH5aicn6tDXgtmmqewLWaXApTb8PXZO4zWAhuhWNUbyiI8weOpSWeECnO2wtiLz4x2Y
	 cin+ZkBhZY6gXYP+OT8uizFL31+d0KFnzZT2McNWiJihLHuSezGGferg5ji/6dKjdV+ep
	 7J2TXDxHdjroWKZIi4oD1aqmPWXLdHiytiz+ss4YBtcpW2Sc55P8gCmJQAV5Fhjaes4u7
	 Qdzp1fB718jsbOPhC60ya54hoCwpKW9b9F82wSFCI6UCE/Jr5mzxOx7PJ24LqpWZBFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QC8/yzEn";
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75B7606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QC8/yzEn
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3cf7885586aso881661fa.2
        for <linux-rtc@vger.kernel.org>; Fri, 01 Jan 2027 00:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790563; x=1799395363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZulbAHkSvwWliK5uHJ7WHpbdI+p8PmyCOSJ/k737LUI=;
        b=QC8/yzEn3OofUM1XPLWZbQcfqNrW5xcBKU18kkUtI6833f9dyB13tmbOSPkoHFvb7i
         fNOBMRN+ouPtyikz+FU4fv4iB81bg9UspSFe/hunbfVEuGm7B8vn938+AhmT5q4Ts3Mi
         P2MmykpfE+r+sBh8a4BB72GjAR6FOjHa4Utc/5qL4rOfdtBanGfEosLTzvH9QvuzeRKg
         KBxyKAY4G6Ed3B6O56Fbv4ytpitydewLBfx4XqisYso74cIK1lbcbW/V30HWhCZTuvWi
         F24HD5XNaX6TPr9+6IObLIiM9ehbPoO8zlbNSEjmONJS0c33l8RFBUbdfuIF9clFamnl
         vMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790563; x=1799395363;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZulbAHkSvwWliK5uHJ7WHpbdI+p8PmyCOSJ/k737LUI=;
        b=ZqWbxkGOdEQyYRxUaVs/f+ngL1SU7xpuQGcEoPN2DSRGvsMR9OjifyYoVPRDsqbtD8
         NlsaIBqgZHWfh+ktAbGUevnnI5av01gWiPX3iuJ67j3TPVFV1hkuVCS7kqSP8L49G57y
         u5Q1dhdVjrjqfEeo+TwFItwq9EiQ5nY3QS3vzLZrFIUdcsQUyqc3s25Es/Cze9BbYMR5
         uNWbcBBxvVgUOztgY4LfJXSUgQvQOz5U0xS9tQBELDe5j0H5LwBZiomB06WXbF+HoDcu
         xthgc1bGQ3zgkUpeJktPcCJzfmIcnG7ZYqVxuVZqEfwG948dopRY3GH4uvesCGRDnRho
         WmpQ==
X-Gm-Message-State: AB4q+uHsV/wS7NpqpQr6UD+6FqL1MC+0ZLodmjDv2X8M7X5N+5evqZwn
	T/dPMTZSUkF5hA9hSWgjQuKNBMy9phBWmIzrcyvVHOJf6uiv8uEUpkPBSzZ2YC6arXR2RA==
X-Gm-Gg: AZFdTZdr+JV+bZd0AIjIlRU/cxttgmmoGbzxzNcgd0rbN8Hi4PYxg3eoRNasA3PXCn7
	hiw6GcXHkUFcoybltM5FaFE99uedjZDaqK8GPrYSa8bSuoo8ytOAhDe0vHxnrNeTZOjxVR7BF9u
	ML5vnMQ3XWRmIKWgHrw7ReLyGTuSsnxuwzDesB4p9hk/VnfAsLQ1xHoWmcUnojHo6qtx0bdBlUg
	gRqst9R0cDPQOBaSroDJZxPYpgx3RVjORDapinj6TUhPqkO+d8v4uipEUetFYSRv/RDn1dm6S6N
	p8r7eTeHdOBQVZWLN3Grr+oQpEaK/BXqt3EprzfE7E9UtFZ2z3uv1iumrYw1VUuqzqw4RcO6xYE
	fCV2SVl6C3nQD+OCssRgcw9XBsyPWouFHz/tt+aeJ6qNJMhYxz4Qy6RC+uHIQAZ7D3cCNDdIbrp
	GNG1gQQEa8JakTbsiQ1rP8TQrORNgb2LvI1vw8Ld0CKq6fBTHDZwYabfZG+l1adjp8M+pdeg5oW
	PjdWgwDX5sYh/awp00O4p4Vbb5XRbXlfnIDmQT8yaOPB4kISvNd4ViU9WuB2YX4/yceEahaH4yM
	zvLmS82fc6O/58lufreBHwLCU57kE+3f3vpqMSCRLgT2tGVXpKE99+5Bmio1fvnUGrH4QYgt
X-Received: by 2002:a05:6512:124d:b0:5c3:bbf6:48bb with SMTP id 2adb3069b0e04-5c5a3cfd9bamr6804229e87.11.1798790562975;
        Fri, 01 Jan 2027 00:02:42 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:42 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: preserve set-time errors when restoring update interrupts
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.548-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

rtc_set_time() disables UIE around the driver's set_time() callback. If
the callback fails but UIE re-enable succeeds, the latter overwrites the
error and RTC_SET_TIME reports success. RK808 provides one in-tree path
with UIE and a fallible I2C set_time().

Preserve the set-time error. If setting time succeeded, still report a
UIE restoration failure.

AI helped review and draft the changes. QEMU/KUnit used fake RTC
operations to exercise the core function; neither the userspace ioctl
nor hardware was tested.

Fixes: 7e7c005b4b1f ("rtc: disable uie before setting time and enable after")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/interface.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
index 96626f8068f9..3353cf6cc088 100644
--- a/drivers/rtc/interface.c
+++ b/drivers/rtc/interface.c
@@ -125,7 +125,7 @@ EXPORT_SYMBOL_GPL(rtc_read_time);
 
 int rtc_set_time(struct rtc_device *rtc, struct rtc_time *tm)
 {
-	int err, uie;
+	int err, uie, uie_err;
 
 	err = rtc_valid_tm(tm);
 	if (err != 0)
@@ -165,9 +165,9 @@ int rtc_set_time(struct rtc_device *rtc, struct rtc_time *tm)
 	schedule_work(&rtc->irqwork);
 
 	if (uie) {
-		err = rtc_update_irq_enable(rtc, 1);
-		if (err)
-			return err;
+		uie_err = rtc_update_irq_enable(rtc, 1);
+		if (!err)
+			err = uie_err;
 	}
 
 	trace_rtc_set_time(rtc_tm_to_time64(tm), err);
-- 
2.34.1


