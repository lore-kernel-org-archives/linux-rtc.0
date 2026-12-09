Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804721;
	b=4No3vLgq4SDzgqC/HqPYcYLvQMLsOi5sJOMqE98qdi/aITgpzhQMFdYRp3vCa/qE3+Cn
	 mo0DOhLziFHIX/KmxTSe2yP+2uLB1Foa+knqRg13gUu68yryHyWiJ0xbYaSPdPbxSDkb4
	 W6DDcv+GkXPwtVVEv71gQc5RRRWIHYtfBe5UDK1XZPoqipn7hKKoF6gU9rIAn6PAum02l
	 6JRcBAANTB3DQTx2hrzWRNxUoZOc/1eGwLYBf6SWelmkRdyFgaHXa/mUz9x403RACr4Y8
	 Q4oB5H8XdVXh972EQVvMwmPnv/2/m+/rKwj/M6JEIScmIsUeONNAWskooudVP6ZQZVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804721;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SpTPRrCQZMqgrcVz6vvqcKR3v9AQGC3G/yG70HjL4lo=;
	b=g+TmvRSvQwgsb20RdtTTOj014Hx479CNV+M1ys+Bqjus5VllnOkx7MC34V2ArN+tJkE5
	 awJoF3I3iroOTY9Vejv81R+YX5NRg7Kr3eyEOuYlk5At3DecO3wv8fQSEW4x6AKD9eNEI
	 13niK2JypdguIM6ODgLywFdlXjBZd4Za1EDF17bAHyHAvpFSZ9iA4Tl8CsjWncre9e3tZ
	 +1bAUC4eJaPRYaZ6O7xE0xQ+S8rSP2SbqTJ+Wgjn01QczPYLzoiJYbrOJbl5ZJ5z9XYO5
	 1cmJyeNpGsT0+FG+foZJ5L5uqm5KfhVjKHBGBnYVhRLGwRCrJUnKRnvQcpB3Yn79wKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=iIPuWEj+;
	arc=none smtp.remote-ip=92.121.32.54
Received: from inva129.nxp.com (inva129.nxp.com [92.121.32.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C86606A31D;
	Wed,  9 Dec 2026 08:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=iIPuWEj+
Received: from localhost (localhost [127.0.0.1])
	by inva129.nxp.com (Postfix) with ESMTP id 1BAA26000289;
	Wed,  9 Dec 2026 09:25:19 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva129.nxp.com ([127.0.0.1])
 by localhost (inva129.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gGPVk3nFL9tS; Wed,  9 Dec 2026 09:25:17 +0100 (CET)
Received: from aprdc01srsp001v.ap-rdc01.nxp.com (aprdc01srsp001v.ap-rdc01.nxp.com [165.114.16.16])
	by inva129.nxp.com (Postfix) with ESMTP id D9D9060000BA;
	Wed,  9 Dec 2026 09:25:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva129.nxp.com D9D9060000BA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1796804717;
	bh=SpTPRrCQZMqgrcVz6vvqcKR3v9AQGC3G/yG70HjL4lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iIPuWEj+iFQnP3Iv5nWMxK4FUHkdnwTK56aZ2CD7k/+z5IDS0Om8tl+szQYmxEAhF
	 c7sXzoAe7fa3Y1g7bk2BmZx5jYUS6EzIBjiL6854ZZUFhMD0mr+sBEkEWkA/PsFRUU
	 09UsBxFT6qMo88K5bPMMu81PMNtvMZUjHmAXTTzEQnlykij32Pz2+T64JF16vnoyXZ
	 gIIpdCv236QFBbTEYh857hemNyzLtBF4OoaisaMv0NGg0Cm4o8i4Th7pXK7NaoX/25
	 aeKbIvjdaafwQkVWxaCHdB+VktdCmrpKlheTJ9nHCmE1nn4YNR1sfWtVzRsITbeuUU
	 Of85wLzIwTqCw==
Received: from lsv03900.swis.in-blr01.nxp.com (lsv03900.swis.in-blr01.nxp.com [10.12.177.15])
	by aprdc01srsp001v.ap-rdc01.nxp.com (Postfix) with ESMTP id 04D0C18000B6;
	Wed,  9 Dec 2026 16:25:15 +0800 (+08)
From: Lakshay Piplani <lakshay.piplani@nxp.com>
To: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	potin.lai.pt@gmail.com,
	changhuang.liang@starfivetech.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org
Cc: pankit.garg@nxp.com,
	vikash.bansal@nxp.com,
	priyanka.jain@nxp.com,
	Lakshay Piplani <lakshay.piplani@nxp.com>
Subject: [PATCH v15 2/3] rtc: interface: Add rtc_hw_tm_sub() helper
Date: Wed,  9 Dec 2026 13:55:07 +0530
Message-Id: <20261209082508.2006858-3-lakshay.piplani@nxp.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
References: <20261209082508.2006858-1-lakshay.piplani@nxp.com>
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

When the "start-year" property is specified, the RTC core maps times
between the hardware range and the expanded range using rtc_add_offset()
and rtc_subtract_offset().

Drivers that compare the alarm with the current time in ->set_alarm() may
obtain an incorrect time difference when the hardware calendar wraps. This
can cause a future alarm to be reported as expired (-ETIME) instead of
being rejected as beyond the hardware alarm range (-ERANGE).

Hardware timestamps alone cannot distinguish an expired alarm from a future
alarm across the calendar wrap. The comparison requires the start-year
mapping maintained by the RTC core.

Introduce rtc_hw_tm_sub() to convert both hardware timestamps using
rtc_add_offset() and return their signed difference in seconds.

This allows drivers to perform alarm validation without duplicating the
offset conversion logic or accessing RTC core offset fields directly, while
keeping rtc_add_offset() private.

The PCF85053 driver introduced later in this series is the first user of
this helper.

Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
---
 drivers/rtc/interface.c | 26 ++++++++++++++++++++++++++
 include/linux/rtc.h     |  2 ++
 2 files changed, 28 insertions(+)

diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
index 96626f8068f9..70190342cad2 100644
--- a/drivers/rtc/interface.c
+++ b/drivers/rtc/interface.c
@@ -64,6 +64,32 @@ static void rtc_subtract_offset(struct rtc_device *rtc, struct rtc_time *tm)
 	rtc_time64_to_tm(secs - rtc->offset_secs, tm);
 }
 
+/**
+ * rtc_hw_tm_sub - Subtract two times in the hardware range
+ * @rtc: the RTC device
+ * @lhs: hardware time, such as the alarm passed to ->set_alarm()
+ * @rhs: hardware time, such as the time returned by ->read_time()
+ *
+ * When the "start-year" property expands the RTC range, the hardware range
+ * wraps and a plain subtraction of two hardware times can be off by the
+ * length of the range. Convert both times to the expanded range first.
+ *
+ * Return: the signed difference @lhs - @rhs in seconds, computed after both
+ * times have been mapped to the range expanded by "start-year". The result
+ * is negative when @lhs is earlier than @rhs.
+ */
+time64_t rtc_hw_tm_sub(struct rtc_device *rtc, const struct rtc_time *lhs,
+		       const struct rtc_time *rhs)
+{
+	struct rtc_time l = *lhs, r = *rhs;
+
+	rtc_add_offset(rtc, &l);
+	rtc_add_offset(rtc, &r);
+
+	return rtc_tm_sub(&l, &r);
+}
+EXPORT_SYMBOL_GPL(rtc_hw_tm_sub);
+
 static int rtc_valid_range(struct rtc_device *rtc, struct rtc_time *tm)
 {
 	if (rtc->range_min != rtc->range_max) {
diff --git a/include/linux/rtc.h b/include/linux/rtc.h
index 169d93520dbd..551bd27ae5b5 100644
--- a/include/linux/rtc.h
+++ b/include/linux/rtc.h
@@ -198,6 +198,8 @@ extern int rtc_read_next_alarm(struct rtc_device *rtc,
 			       struct rtc_wkalrm *alrm);
 extern int rtc_set_alarm(struct rtc_device *rtc,
 				struct rtc_wkalrm *alrm);
+time64_t rtc_hw_tm_sub(struct rtc_device *rtc, const struct rtc_time *lhs,
+		       const struct rtc_time *rhs);
 extern int rtc_initialize_alarm(struct rtc_device *rtc,
 				struct rtc_wkalrm *alrm);
 extern void rtc_update_irq(struct rtc_device *rtc,
-- 
2.25.1

