Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979982;
	b=Ox4VqQt5xch1RotCChKhuELAd/KuOs8zlQ2U3JHV+2SAiPbfCRz2ws4fuBxzn0ypVC6m
	 qdNWGogd8RDnqwPYRJE8lwlZIuSc+06WmMrCsaMUsKLbKUaEI5ZrJujMynXVm0shFInMJ
	 cydE+xWp7tvi6yHreLACUuPxnK7WEC9zeP9zCb/8JZv5vt2qhigKPHPi6y5wAygMpfQGx
	 s1Q3BWMrAi3+lKOc+Dw10DtrLPh37lEGTxu5a2ZqyQIwFUNVCbtl5JBdeY62/ZJTOLYIr
	 M/jiCuclFn57OuL+b+7gXgaRlnrOglBi4pm3ig7u2QDBM9fCzqY4RAT0BxVCUjzNNgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979982;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u4dtz1ttkCoBjtx8AjHjEkah4ee+oCk0ywyXDpjjSlE=;
	b=4ezQagST8n2Z8a2f3UfgnYiPY/A/bwc1gFovyBQKSTn+eUltZtuIlvi/Mbjgco7mBFRf
	 JSK+bBxVNngk2sVLzvSj+0CfWpEW6YqXN7Oy+nu67fWcrzZYfNkY1Ms1bM+jsUfIa90wU
	 AeHZsRy+wTGigXjh5yATSeVYsoreDh/hdzm8MeY6IMmBWiQAz51p9VNG93eBQTxfjdCkR
	 G13rot2RL/jQnxicy2lW864lqdD3oJai1btGb+/1uM0W2kvzAlUz0xxmTOsWF5zF9XfYW
	 MG8Vgqy159Bly6/LMRvBw+a3h2zkTKXleTTr2iFblTBQjiQOuoyEJOgNoeHB94OmzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="uG/fmu2t";
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81866606A685;
	Fri, 11 Dec 2026 09:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81866606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=uG/fmu2t
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796979969; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=u4dtz1ttkCoBjtx8AjHjEkah4ee+oCk0ywyXDpjjSlE=;
	b=uG/fmu2t0kgV70ORZ5Aibk4wTv7kicyP9k7mOAr1sRq5q8xq4GEePyTgYwkJg4F0qHs7vd5i/XD5wsgCOUCuq2ZnyPI3jP3J/ldlDTqU4xZaJ9mwaqTCWpqPBT68r8ncaW24PSeApac9JHuwk2Gqu8F+7KA26C6exiw+n8l+E3o=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07519828|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0238163-0.0011546-0.975029;FP=10901660196792876199|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kLW3jOt_1796979968;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLW3jOt_1796979968 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 17:06:08 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	guozh23@xiaopeng.com,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org
Subject: [PATCH] rtc: ds1307: reject an invalid day of the week for rx8130
Date: Fri, 11 Dec 2026 17:06:07 +0800
Message-ID: <20261211090607.1807148-1-zhugl3@xiaopeng.com>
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

The rx8130 stores the day of the week as a bit position rather than as
a BCD value:

        /* rx8130 is bit position, not BCD */
        if (ds1307->type == rx_8130)
                regs[DS1307_REG_WDAY] = 1 << t->tm_wday;

rtc_valid_tm() does not check tm_wday, so the value that userspace
passes through RTC_SET_TIME reaches the shift unchanged.  A value above
6 encodes no day of the week, and the driver stores a bit that no date
can match.  The shift is performed on the int constant 1, so a negative
value, or one of 32 or more, shifts by at least the width of the
operand, which is undefined behaviour.

Refuse the call, as the other fields of the time are refused, when the
day of the week does not name a day.  RTC_SET_TIME requires
CAP_SYS_TIME, so only a privileged user can reach the shift.

The check is limited to the rx8130 on purpose.  The other chips take
the day of the week as a BCD value, and ds1307_get_time() reports a day
of the week of -1 when their weekday register reads 0.  A tool that reads
the time and writes it back unchanged must keep succeeding for them.
On an rx8130 whose weekday register reads 0, the same read-modify-write
now fails with EINVAL as well; the register holds no day of the week in
that case.

Fixes: 204756f01672 ("rtc: ds1307: Fix wday settings for rx8130")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

---
 drivers/rtc/rtc-ds1307.c | 9 +++++++++
 1 file changed, 10 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied; the check triggers only on the rx8130 variant, whose
set_time path cannot be exercised without the real hardware.
diff --git a/drivers/rtc/rtc-ds1307.c b/drivers/rtc/rtc-ds1307.c
index 8ab28cc..03efe96 100644
--- a/drivers/rtc/rtc-ds1307.c
+++ b/drivers/rtc/rtc-ds1307.c
@@ -356,6 +356,16 @@ static int ds1307_set_time(struct device *dev, struct rtc_time *t)
 		return -EINVAL;
 #endif
 
+	/*
+	 * The rx8130 takes the day of the week as a bit position, and the RTC
+	 * core does not check tm_wday.  A value above 6 names no day of the
+	 * week, and a negative value or one of 32 or more shifts by at least
+	 * the width of the operand.
+	 */
+	if (ds1307->type == rx_8130 &&
+	    (t->tm_wday < 0 || t->tm_wday > 6))
+		return -EINVAL;
+
 	regs[DS1307_REG_SECS] = bin2bcd(t->tm_sec);
 	regs[DS1307_REG_MIN] = bin2bcd(t->tm_min);
 	regs[DS1307_REG_HOUR] = bin2bcd(t->tm_hour);
-- 
2.43.0

