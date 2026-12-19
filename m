Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691167;
	b=ugnvs4JpszzNPCxek8s8326ifRXIuXqFAEY4aHd1+n+0gEkdkiTEkKLQSkTl/ujRHBFi
	 4nIhs6yVcx/QSK06uZE4wCNNwbVF3sYaAjcFTAe3XR7UODOg8ChlrNf7kA4MqCwSg9sPf
	 PN1+Gnp8zODnhcqwSll186F9M4jO90DUz+UtwI4y+O0n1foNkiWxqodXrGJ+hgksPTgy8
	 amc+A8VLhIG0rApIdj6hbqf1m5wJO17Mz+kDWR1batg2Mc3tKuvlzU+a2X9Dw2sLz841p
	 WOjEyP1+7vi6y4rZA7P8+GS/+EDd6IsRPv7cCXZKI1jU106hzdFk+Ht/jphbLDHh7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0jUZTrWXspDdL93W5UNpiFbD6Ocx9idFBHV/D9UKnJA=;
	b=to7WWKd7RRcI00ns3CR43hr8MthXpP9UVX7UdDqORTXS7bjbw9iEV1Lg4dKk9LgaKTkw
	 yl/JrFhGXJxzEYwp8bJRUrPFV8pRwHIUlxuxUjJPzbnOV77Zs30StJJJeNCierU+5FnQz
	 sNa41su3wcbqF8OYyLLdPhliXuzt4vz7Q8s3IRofJ85nDUe40PKXghNb67rDo5VT2qumT
	 HnZ9aELPEPvU8UY6qcCZRGOI595x3FFdp/zSD96T8kBujlsPe1U45wazqLuYrVSeEm0Qf
	 PifBsQFjSB36kFa/Jbg3CQNCfboAOsi4dPwakyRBn+QQS9YMaeENheHp/9Jlm9KmfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2yq0pJu;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8A5606A336
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 14:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8A5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2yq0pJu
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso277564a91.2
        for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 06:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691166; x=1798295966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jUZTrWXspDdL93W5UNpiFbD6Ocx9idFBHV/D9UKnJA=;
        b=t2yq0pJuT9+XfPn9CAgxTU7kW3ro2xydeFup4476f6bhZiAEjxvVhXW77l4okZqcSF
         Aqh/LIZeblWYXdz8vUtKhPpBpwJZqSUPgy2dtln1l2Us6vJPMMKhm3inbPPvQ+Ou/kAH
         +n6V+QcZ5Dgbwx3le/zpnkvdqU6EgJFaQ8S8Fqbc9su8mqcWtDklJko9C5iOFguG7VbL
         EnjaRosKeqyQnlVAlKxvhvAgbmuEkleeakisphunwPeznjEgyRiT9msoY82oH7aHN129
         +i+GSM1561/XOSGy8Xl9VkHWBkKFiG81+UIT24B4XkrwG4C6vcwl6ksLr0RxDqhZUHLq
         rS6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691166; x=1798295966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0jUZTrWXspDdL93W5UNpiFbD6Ocx9idFBHV/D9UKnJA=;
        b=tz2tr+OqRrVgeYAwX2WdjRbZP4P3RzKbND+F/r+iU0VJ4YVt8MmS3mUERL5pfxATDY
         6wRu94yXkziUAZm+9Wg2SNQrqR4izyDB/6DsZdVdBgO3x6SwgB8To7RyneRSJCm2j9Lf
         4K+aCf0X03jtFb+uzycThRCg8KIuOzjHDKkYUzLqmWgYvmIq0q/7da9QRILUsI8tGEId
         3QEO9O957076YIWFzUFFlP/FdaRc9lp0z8Qoka33MIxRZ2H+c1D6ca1dv9QKFefLtGqr
         VZlWG/+aQIcq4s7fdZc0DSCa0AuHNPKQx7OINaMU5KBmXFuGZ6V7X0XW96YKz6olsMQ8
         YscQ==
X-Gm-Message-State: AB4q+uEIBxTR8XUIojZE0IynAFrJrBvSZHEOEQ2BYgnig8Fb/yJ0sgR6
	I04NLLIj/xdKAO0b+I5yDy3iFpFwDHGsXLQg8v8CA8QcqMwCavhtxxZH8UVkzlRAba1N7k1G
X-Gm-Gg: AZFdTZdhudBeWE00ogP33agl59ufWyZdCoyC3DobNZN2uu0srI4YrqcNygmKKmlI4Gb
	Sa+3N3/Og43hHQu5rFp3qdbzcv9++rKjnyaycohCCNFdXGn42gFaDuzPxBJxWfx9QEzeU8FVkwu
	xYQIYNW2dRuebyLOB5PyvhSudgBQOPEUfDShgg7lWoC6xNBnkSmf1aXxvZGZjUcixAw2yLbvaVW
	b0toBzv8l4pOY9cYVXorzgc3V4N3K42pM8KYWsJErbfDY9ERSLLBwfjULcmXQlK7udQNzspDLr7
	mxVzwuk4tO1voAdF8BSIng+dQ4ow0lJ8fq/q7WO6tI3w1Yj5UlJpAae9Zy5RU4AWQ5Uia7IwZHS
	xLl+6YKDgNbO0oPQZpuMUW6gtUj7mVjEXnkDeHdEXTbp89ttVgiGtf83TbOer+wMljr32Az2EAe
	z4Yu9IE70vdoNWYKxIlv/aG07V/E62XN6rLsHj5zI/Q7gmVLIQXtrPBxlAXEOR7zUDqzlcCcyqC
	KH2oFhagkyYc0jZQhgfAGyk6xC9DvCXeamlQeAr/TNde8XOy5vVOsV+MzeqyhLvoNR8TxSq95D0
	ctTAr1YOv+mEqhdij/nlDFfMSYiF3FA+YKyeA57PY7uJArriHeuNbDlC3RpV3wh6hNAi7imeTzl
	hjkqCq5sG9u9nXrOrEyHYWASx/BuexQfHwYIsmAjwLe8fDw4EAvOXBFk+I0tOgFryvJeIZhwCIw
	==
X-Received: by 2002:a17:90b:35c9:b0:3b3:b6c3:ff5b with SMTP id 98e67ed59e1d1-3b9b3af88d5mr1739582a91.36.1797691166224;
        Sat, 19 Dec 2026 06:39:26 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5118778a91.3.2026.12.19.06.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:39:26 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	clement.leger@linux.dev,
	linux@kumba.dev
Subject: [PATCH v2 3/4] rtc: optee: Use the calendar year for time and alarm day of year
Date: Sat, 19 Dec 2026 23:39:08 +0900
Message-ID: <20261219143909.1935-4-carsonwhite060@gmail.com>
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

The OP-TEE RTC service returns a calendar year. The time and alarm
read callbacks convert it to years since 1900 for tm_year and then
use that relative value in rtc_year_days(). In 2000 the helper tests
year 100, so both callbacks report tm_yday as 59 instead of 60 for
March 1.

Pass the year supplied by OP-TEE directly to rtc_year_days() in both
callbacks.

Fixes: 81c2f059ab90 ("rtc: optee: add RTC driver for OP-TEE RTC PTA")
Fixes: 6266aea864fa ("rtc: optee: add alarm related rtc ops to optee rtc driver")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/rtc/rtc-optee.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/rtc/rtc-optee.c b/drivers/rtc/rtc-optee.c
index 256f60f1800a..ba5025b0f8bf 100644
--- a/drivers/rtc/rtc-optee.c
+++ b/drivers/rtc/rtc-optee.c
@@ -184,7 +184,7 @@ static int optee_rtc_readtime(struct device *dev, struct rtc_time *tm)
 	tm->tm_mon = optee_tm->tm_mon;
 	tm->tm_year = optee_tm->tm_year - 1900;
 	tm->tm_wday = optee_tm->tm_wday;
-	tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, tm->tm_year);
+	tm->tm_yday = rtc_year_days(tm->tm_mday, tm->tm_mon, optee_tm->tm_year);
 
 	return 0;
 }
@@ -315,7 +315,7 @@ static int optee_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alarm)
 	alarm->time.tm_wday = optee_alarm->time.tm_wday;
 	alarm->time.tm_yday = rtc_year_days(alarm->time.tm_mday,
 					    alarm->time.tm_mon,
-					    alarm->time.tm_year);
+					    optee_alarm->time.tm_year);
 
 	return 0;
 }
