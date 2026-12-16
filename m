Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434808;
	b=Gt+1maGAnKvk1rrUO0wXdcXvTaJVIcptNA5jDKQvLy7EjVpRMekG0OWxv0Jw6SGpLoYK
	 RjQ3ovkqA6YXKjoRLmFLeyjWzSYcWXB9ZMSoKXcLVmtObFApgHFhiWTCs7ArKRUUQ6pjc
	 DJfrvlX2MozMAbnC62qd2+uh5gGxFdcoe5TO2Tq8pC4ve6XpqZD/HxU65C6WDhNe+PiQp
	 PCBSMHgUTNJkB2kJ9GAF7R2JMv0N+oE4f4MhEPOIto8NoATSqsKiqT5mcIpJseDe6RhL/
	 mL2hFYnzJDPDYS6GfWAvnD89YLY69y8GAuZHZgEVEC9VWOlmb7iBVC0IBnzUyNiV8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
	b=VpTTXfYWGMzk82ciIrqAvZAnSAtFy5xujH3PHtg7EkCopuuUjN+/AGCYNMvorxpWBeHT
	 y6yo3cj3wH5xY7xNNM+s8wy+n2YWB0uq7woaBNDQwZgJFe72hbahQz+ysvDa6rpzeGwm7
	 L0jX8/WJIn7qhhgZz/ELKk1jUNtDndWdQNQDbNO8hk5fZedq1y1FeohiJHcDg4zGUMF0K
	 s6jglRx2MlMnt77FYd9jxMevpjYCGd6stO1bkCio49YxSfnv+cSBXygG+a1UCEXLgMgJS
	 F2if96RjeHGV7w40+vaBvqhP4vsqaV9C62L04afHMFpytEFvpp7UQoPhug59K+Yln3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615CC606A326
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615CC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso142142eec.0
        for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434807; x=1798039607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=BNP6VlWek870oBy5tExpgonjAiITS2VzTL65P3Lg61g14n7y3H/OBOnmloCJKgT7ZJ
         5pa87REN1gYeIu7SATZMuEvMqEPihhzCK2UwZB5wmmTLq2ryzrxBCIDsMYgZhT/IzZ6m
         6mzh1SEGQsPE8mZciV9g4cFdhLRYwouKWdjgQZT9YhrM6No3a4BZQaEUv3By/Wmh8n9Y
         sBXVje56b2WwP4Hv7crfyKHZzcfTsXMTDn/BfnNnm/iRk5Mb3X3QDPBMzXOZS7I3MOBV
         mAGAm2UWerh8K4Kb2obhv7SW4m83Dv16UNHYjeDV0dTg4EZV/o+yilx0FKvttEn7C+K6
         EPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434807; x=1798039607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=X34ZwRX4oZCsVGZUX6oEhIveRD5TfKQQhE6r48+UwEpMYQbGw9zo6/2xustBitLu4M
         XSfOPHVJguosSX18nNInEAfNU0XxLqH87DhYNjAH+evdho7d6r3fabg42pVf/FBK4P10
         z5RS7fmQac1fME5qRq77SGtQqRRFzoLj+aJOAyzGKaEpH0WTnW+dexDdydwYJHs143td
         wcT3jjWAiEbjpz4M3DpSlXgNaCf3JXbSBNpgd3dKpuXg3iOW/ZdF2JmkYtphLPG85vDw
         KVpN0i3bbhTz6jrdCVm0Cr0yW446ZxD09ZNk40abRX6ZTPDsEf6KJ+o3E+bxI4sW/nBN
         zYWQ==
X-Forwarded-Encrypted: i=1; AL+hErEbcH4dyPepRBm0M2nqYhQxcctzLHjgY05n8W7P6MuZOb+Vv2m7kHHkBsLyaffr8fTnxQbAH7XOEQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+C7WRuZA6LEBbjVVAk+uFO+xGnXKyP1SYzDc+5GFE/133QVvj
	0N4sm++/Pgnf80mIqLL6GvIZN+QXrCmv55gq2oVbNUKDnhLbrV6LvSgP
X-Gm-Gg: AZFdTZf11C6Pc6J1WYosVgy/apK8QpvF3PiJKM7EMbLC3EFwy583dPjOVLeNIpSMwa9
	FWmt8Oq45PaIXs5E5pvBeHFgqNfrxoL4f9lXS6aXYswKzOYK8PaadcpVXsYP0ZReQKNBzxEvLUF
	OUROhWSY2cFvsq53x/UsO0x5cGfrJ5XcGmNYbr4fs5xCrdnMHvMCleyYVyc33S/cznXUdYy0gVI
	rsWVUo5UfGddt22DXoNYLgYB+EN0uVPj0EdkdSs3qTYO7m7hjwTUovClooYhrgH2ku//qDYAd0H
	ZkVuqoIl9GCp7d/gacPyi26uenOcn0M0svFUta2k7fEtS60dipfMHeq9EyHJBg8oHgrzl05CM3N
	n4FIW60dtMQ1px7ecAmelcWXZE27ApOj1f7Iak9YQdt/qhML9f9RW9/xfZmQpHPQ2rhEh9vxHao
	qzxtrvX8WuM6RSZi9wlGyzqMFLKHv6QWVDeU18GPv6sXpvCZa0Ibuo9Yxll3bdRcwbVsGofuJ6G
	detkZ/WAKaTHCYZuI+Tcl9fDaBL7h78sBldnERM08s2ifNLfEULOtQdu60r94diWPs0H/6vDK2Q
	sIHTdJ4vtCBbabSiYDNJAWTJdV9Cpe/bQMWid1krVfQqsw53w1q91KuIu5iywMfbITew
X-Received: by 2002:a05:7300:ec11:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a6583457emr420225eec.9.1797434807116;
        Wed, 16 Dec 2026 07:26:47 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm13711255eec.10.2026.12.16.07.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:26:46 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC
Date: Wed, 16 Dec 2026 11:26:28 -0400
Message-ID: <20261216152628.3413013-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With /sys/power/pm_trace enabled, device_suspend() writes a hash of the
device into the CMOS RTC before each suspend callback and sets
pm_trace_rtc_abused. Until PM_POST_SUSPEND, cmos_read_time() then
returns -EIO.

alarmtimer_suspend() ignores the failed rtc_read_time(), but
rtc_timer_start() reads the time again in rtc_timer_enqueue() and
alarmtimer_suspend() returns that -EIO:

  alarmtimer alarmtimer.0.auto: PM: failed to suspend: error -5

So while an alarm is pending, which is always the case on Android, no
suspend can complete with pm_trace enabled, and a resume hang cannot be
traced on such a system.

When the RTC read fails with -EIO and pm_trace_rtc_valid() is false,
suspend without the RTC wakeup alarm and say so once. Other RTC errors
still abort the suspend. Nothing changes with pm_trace disabled or
without CONFIG_PM_TRACE.

Seen on a MacBookAir7,2 and a MacBookPro11,1, where every suspend
failed while pm_trace was enabled. Tested with S3 on QEMU q35 with
rtc-cmos and on the MacBookPro11,1.

Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/326
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 kernel/time/alarmtimer.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index aa80f10b1..e7e8801be 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -21,6 +21,7 @@
 #include <linux/alarmtimer.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm-trace.h>
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
@@ -299,7 +300,17 @@ static int alarmtimer_suspend(struct device *dev)
 
 	/* Setup an rtc timer to fire that far in the future */
 	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
-	rtc_read_time(rtc, &tm);
+	ret = rtc_read_time(rtc, &tm);
+	/*
+	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
+	 * the time and rtc-cmos refuses to read it. No alarm can be set
+	 * against it, so suspend without the wakeup alarm rather than
+	 * failing every suspend.
+	 */
+	if (ret == -EIO && !pm_trace_rtc_valid()) {
+		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wake the system\n");
+		return 0;
+	}
 	now = rtc_tm_to_ktime(tm);
 
 	/*
-- 
2.56.1

