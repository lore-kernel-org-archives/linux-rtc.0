Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691170;
	b=OROk4OlH92NLh1wnUk7smY5IHMnJyUhKsblghMOlW5xneUpRtzf6vDQviWy8n6HXkhb7
	 NvcOMVcKR9OiTswBzZmELduneBTh/xfVLz94b8FaiFOHMS42UYVlNVsLM/4mcFWDCrqWu
	 YrC9IG0VVrH+d5GwlqRVP5rN2kXvf0WwgA37BrdhR/8AHkIFunL3dWF7nXlbYFVSK8JN8
	 EPOVuuX70gz+iz3dpd90cQy0O+IT/lSt8jrq6N5AzE32MfRaziiAvB+6gSw9wjM6HPdXt
	 nZlgcpgLoouKgNRz3wH+I9fIgxYTGtqBxTBFBsYSGi8hKZ87TVmgrka5fNoVAN8bOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VBvBJ+JeP08KHXn1TFF0wdNSlDuMb9t45dHXGp/iWXI=;
	b=QsHMkQiUXVULfYLd4KrUMvt+RQlHDJcskt2g5fA0dHVkHpvL+bAvHZ1YXs+51ItIKz4b
	 wwX6FZJgBjyp6/oWWyvippqHg1G22grOdVcwLYXS+bIDnwx4b0442Y5+DLyk8ZHTvJwft
	 MZC2X+UuWXFW+YKz6Hnxopgj4tkigcWwoxZoooduMKxl2iSjVdK6vGyzFkhLyIDEIn4gD
	 VDw+eA7CTh80K2+ZtTO+7sq1SHeOvv2RSwO8k/UBUWGbUsKOOz4bN6uqyGCLQ4m3O+hav
	 kqT5bp4L0OiE8hdT37DbQxrYOGlbzkcyJLpAVtAdjiIvr430oHUt7t+Dn86XH0Psr0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIR9bgAR;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F24606A32F
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIR9bgAR
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b970c6b56eso1403228a91.1
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691170; x=1798295970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBvBJ+JeP08KHXn1TFF0wdNSlDuMb9t45dHXGp/iWXI=;
        b=XIR9bgARrju24k2u/h9gSZjwKxTNuMkrTtD1Pjtne3per3p+2W3JLsYsxU6Mtgj6NJ
         2H4YbaRtkEAlM18Eg3pvQ4FRB9wlrjMU772ZdqSNvch+9MggqHA4J27Inzexb86Wg/3T
         lxlLQ5jZwP/A3mPvcL9pvTPoCbJEq+EUQok2VtfapQ/3hwquGJ51lUD6UvYmTVbsR0bS
         WO+Ytz6aYTujwkBjQXRNWNjTZuKMVCI663QJS4Ord5g3oKB+fZjR1BTrOpMME6fVECuH
         YXPkSWeqwQ5GCtX7yOBC5VzY4KdjxsALkiwICKd6Y2Sn6OR3Zs4DVANsN78+JPp3JoVG
         aAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691170; x=1798295970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBvBJ+JeP08KHXn1TFF0wdNSlDuMb9t45dHXGp/iWXI=;
        b=E9DkA/6+FLWYO8ENGPHJUT3UzhaVQ+jcuZbipvd5ZWz/ShmOnWUKZc7Ls1OJtAac4z
         5iWGaeTGJ2hXmxwNqqkdIDyG3ChUyhv2ouOtsOdgXtf7HxjdHQ+newSlConNpg9aD1Wk
         vw5GFEQNMybMki1NElqJRIx8ouA3QAdty+iJlZw/Qf9hjA2KYboGAgQVFG3Mvge0vXWl
         KeuYHpXVSpyxD6KZJoN2RlaioejDNag58da1MNJcRqRRMsUWZn/XwLVgBIwxfDe5XLvg
         xgFZpR3itKt2kFle87tUHMXOy1/un2bycI7OnSoKZy/ODwTzJOpzvgrjl9wJKvltrgmi
         HaCw==
X-Gm-Message-State: AB4q+uEooYAVU6LYgE5724fdKzVzs5bvMxEUVWKrYLh5guBNXLs7EHHi
	akw3SrNlPvMRWrPXcG09pXIn9JUbNiZhQVr/73CW7iOZqmSWbLq7jfm9
X-Gm-Gg: AZFdTZdtWbvrx6shp6iIJGVGTFpuRpf5pfbfsXqJAbOwSDmzNZOU8cRbmr2dvDZK8cB
	h6eIji/c6BEdDpZQtfQtxJm7HZFj8ykUqfl1RfEVC6Rt2Go/j3F6k5b4nffDi2tIn8XIgTmBlPy
	TugY0cYUJ4ZdeQmjUNXi7btG/Gz1SJ8wRVDKJbpFszZA+htjN7WhlttnNNWeSTw6yf0BtC2Av4y
	0ciY2vrhHaUf3KiSqVz7eleuRZS4Mzf8VblATK4QCXyLfAsqjViasn9MoMRb3jmdArO0mpyrnqs
	RbSKEV0ztOq+t7JO9fGehR+399R5V19fQFV6wuftXzJ01akd7I6GBY0ER6bNZu4Cxl/vrmktLKC
	ZT08pLsfJIfw8Rrw6QE7p/eamAIiPPKhg69b3foXXye/4w7LIfPSxdGReXkygXVFaP2nk2XU3EE
	2xgFSBOL1pUPaX0atBT/AidPrRMuUhMkaC8CnccKi/UODa+Uu4pfisTMG9i9YuVAVDVSttwh3mJ
	3vMAUCGTaqn5Bvyq4MdTO+eSQPtbceu8dRU7LuyJFCJRnzDTjxVp60a4XaWCtI7tEEf+rb8vQuS
	Q9cPjEVPY+P7M5LEDWzNDbUWDXxGkuB9Blo3+Hg/jpAZDnzdS4Tnz0P+LIgp8OQv7Ird1ByOY+6
	vqZ4mNatrM3uzxP4kVIZZt6Hp6ATEvGdsuuHMxsNBPSZMbGg0PfT9kZjvZj3urKYWnFYZSGOaCM
	KgwMNsQRaiYX8DNoSXhgE=
X-Received: by 2002:a17:90b:4b88:b0:3b8:a6a8:e89a with SMTP id 98e67ed59e1d1-3b9b3ad6a03mr1504552a91.36.1797691169762;
        Sat, 19 Dec 2026 06:39:29 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5118778a91.3.2026.12.19.06.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:29 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	clement.leger@linux.dev,
	linux@kumba.dev
Subject: [PATCH v2 4/4] rtc: moxart: Include the leap day in the day of year for 2000
Date: Sat, 19 Dec 2026 23:39:09 +0900
Message-ID: <20261219143909.1935-5-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261219143909.1935-1-carsonwhite060@gmail.com>
References: <20261219143909.1935-1-carsonwhite060@gmail.com>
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

The MOXA ART RTC decodes the two-digit year as years since 1900 in
the range 100 to 199. Its leap year test excludes multiples of 100,
so it misses the leap day in 2000 and reports tm_yday one day short
from March 1 to December 31.

Replace the private month table and leap year test with rtc_year_days()
using the full calendar year.

Fixes: 453b4c6db59f ("rtc: add MOXA ART RTC driver")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/rtc/rtc-moxart.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/rtc/rtc-moxart.c b/drivers/rtc/rtc-moxart.c
index 04c965253443..87fe1ccd74ee 100644
--- a/drivers/rtc/rtc-moxart.c
+++ b/drivers/rtc/rtc-moxart.c
@@ -60,9 +60,6 @@ struct moxart_rtc {
 	struct gpio_desc *gpio_reset;
 };
 
-static int day_of_year[12] =	{ 0, 31, 59, 90, 120, 151, 181,
-				  212, 243, 273, 304, 334 };
-
 static void moxart_rtc_write_byte(struct device *dev, u8 data)
 {
 	struct moxart_rtc *moxart_rtc = dev_get_drvdata(dev);
@@ -221,12 +218,7 @@ static int moxart_rtc_read_time(struct device *dev, struct rtc_time *tm)
 
 	v = moxart_rtc_read_register(dev, GPIO_RTC_DAY_R);
 	tm->tm_wday = (v & 0x0f) - 1;
-	tm->tm_yday = day_of_year[tm->tm_mon];
-	tm->tm_yday += (tm->tm_mday - 1);
-	if (tm->tm_mon >= 2) {
-		if (!(tm->tm_year % 4) && (tm->tm_year % 100))
-			tm->tm_yday++;
-	}
+	tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year + 1900);
 
 	tm->tm_isdst = 0;
 
