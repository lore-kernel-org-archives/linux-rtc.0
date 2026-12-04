Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390562;
	b=jI5wIFra1NbOqKKqczCVC5bQegTR6YmT2qfMjWyCKON0BHxufbYXPtr69W5YnVEVjuw3
	 31lRl8gllBnFbah+cTvDndPC0Rs6AGxWQbwSlFQwlq7I4dvcjNxfiFQ5ju3aCTFeMDBMG
	 5T3xAOQBZe1vBgaZ2cqbo7SSr8LdeZrOMkjR1A7hKnMuB4HBOwTN0ndzpQEv+LsobvuTN
	 OOFj035g4Djapnjl3HmA0mLqkhiSpi6na5nZ5ms6R2CEb3sfEOSLuAiLbdIfW6zP1yX9t
	 1rhnw3fDmm2zQfSFxDEZE9wfoh0QV4kYe3GJU/hSxRsP5+7YEp9gQduYvRimUqMICVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
	b=jjYMFQaU6twDsuqeoxpG9ed7Uso+wYVpU6XKP+yYVsYPARCAgZLOzWXkB32UZlJOjj6s
	 nVmy6V0NFfpdZA0/89l4mhW8i/BFuCJZEWaZr4OjGt1N/cXDjjv3Sphn6T8V+dHN/qY0P
	 lo0R7iUQGx3xm5WLhqVivfzsqLtY5k8tqXTQNrvpgF9WJJ64SRKeqNp81jZuunSo4zOiu
	 zQUKYhWqe1JdGju8kT6oJhj8/NOhV3vRt9DcWZlAcrbnmF+7Q0PyHutlfpJqAZMP6j7Hd
	 +i1izexQjbcLca47ek4GFujfwLpZLeap42e7edHenUhTZi/sPo6WfR0oK7NcYUfuhyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38C1606A33A
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 13:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38C1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTnbEKwE
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso1170864eec.1
        for <linux-rtc@vger.kernel.org>; Fri, 04 Dec 2026 05:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390561; x=1796995361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=TTnbEKwEeYQQJ7OSorvy77O3gJp3FddLBwsAEP3QqkIn1YCObiM7Nzhs+K5FnMwZtx
         dJvU/tohZjm+v4xa+/J93XBPOQMD/dhyDTCarrNtDp/UfuO3eYM0vyZUmB8lMlM3856C
         5mDMEusAsQBLx+c1VocqHH0Hg51h1lucDfclwr/PnBNFeqzhb3uO/RjEy/5xJDMjrdWQ
         dsfxq3T5tBQYToQ3UR+OOxRfCk8h6gZBjasvHzuZ3TSqaP1zHOEB2CZE+lR99pykM8fY
         RlLT2mEf4tol3vjyDhIldJjt77MYufW1hbuzBWWbj2hXZBk77S0mlkQsoCfWV2R74KyI
         +gtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390561; x=1796995361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+DQy4zHk9hkQsjKpbOPgm+4LJMhT7+iSwsJ/p/a2HZk=;
        b=GfRV93d+7THhkge1iSj0r9YMMGE82mz8xX5xZHpeklWLUYgrFNyB2OdFVCzqJgyRVJ
         fMIPbJR7YyHSGW3UmtSr19Bk0LKxKTMzXEmmKmGYHpZ4YyQ2Q05vdRC1eYGbMPyA4BWi
         amXoZCEMsArDP4seZbaHnmRMQ5OvXVoKgG9qKBofht05YN8cBbD+N+VqPyfy0VNwl3/h
         aUGf79/Cw7UKV5ckk6zFLYIljObcdqb9uaU+4BKjvhW+0cZXMWak/7X10C93IRtqS4tx
         Vhef71IZ70iLmn45prDMRsjfI7Vxkr0pKm8k8Td99fGr3zQIPJDP1xWaFfPngjldLmjs
         lqHw==
X-Forwarded-Encrypted: i=1; AL+hErG1k/569UxpJdPfKtptLrDoPB7+FNrJxPNCSLYfm5KMnbI6T5icr03MVSviBkKLcr2Leelefg4GJho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRjO9cIPvZH3ew8GtA3BljHLWap50TR0nbaQPltL9z8fBsHr1D
	IPVlqHCL1CGunbf2IdB5uB4jwttnrA5qHCYlCbb8m5msQCT6SrgCQ5U=
X-Gm-Gg: AZFdTZcAq8oP2VHh0i1wTB4z2yBhJfv8KQkRtzbds+zAub4z8/VTO+wrMq4u+lV61NW
	Y6D8YyC/P0nwnHgeAlUg5ZAtk8S37EHO9P6BcyznlZ0wWl7vYf1F7dFcT1UzC63rWqmtfISZaDG
	uNCOrvJITPZAat58MBtK7MljEQvwM4md5ET5OoQ9zJ/RSSNdWBpFC0O+Pc6rc0zwTc9co2hi3tC
	j9pi7/zSOAcvzE7gwyu10Y9rdgtBmX7OmlPywpYiuLtYHBir92jlUv/UB6k1nS164CAxwpHkTb2
	FDMzj/2plbsjXva/fOvtpq7rXKw5qJx6h/z9R95iOJ23M+80kfK0c6ZsXTjm4OtioCS2GIY52mP
	7TU76ZIAhDqohuJYzFq3wnUFeLbxqYWCEcJD/XxXskBnPCBDJbIq4YB0a58ODavxInq158UuEkR
	+cotcgSNSrmlIR37/8ZCSgfywGZKUK6MbBfiKVzMIV6sHifYaFOzMDYXPyrE0/lY+FQQ+KWBvtT
	phnEfdQ0lUetORQ2LTvSL/78eSVHVU2rTWGb6Q4705ctgysmek2O4ErWHLC+q+BxxBt8VkFwXDY
	TXbJKNOk5IGxILg5IuCim0ayhOhq43UPV5OEfg6yLL5+bM/MIMYF+0UE+XmFxQ==
X-Received: by 2002:a05:7300:4312:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-38742d574b9mr7045174eec.13.1796390560687;
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:22:40 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 09/14] treewide: disable other rtc's in t2 macs
Date: Fri,  4 Dec 2026 08:12:49 -0500
Message-ID: <20261204131619.5059-10-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

The CMOS RTC and the ACPI TAD clock don't work correctly on
T2 Macs. When macsmc-rtc is enabled, turn them off on these
machines so macsmc-rtc is the only clock.

Apple also uses RTC to update NTP instead of wallclock so we
do that also.

Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 arch/x86/kernel/rtc.c   | 5 +++++
 drivers/acpi/acpi_tad.c | 5 +++++
 drivers/rtc/rtc-cmos.c  | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/arch/x86/kernel/rtc.c b/arch/x86/kernel/rtc.c
index 314b062a1..90f24e6ce 100644
--- a/arch/x86/kernel/rtc.c
+++ b/arch/x86/kernel/rtc.c
@@ -3,6 +3,7 @@
  * RTC related functions
  */
 #include <linux/acpi.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/mc146818rtc.h>
 #include <linux/export.h>
@@ -101,6 +102,10 @@ EXPORT_SYMBOL(rtc_cmos_write);
 
 int update_persistent_clock64(struct timespec64 now)
 {
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	return x86_platform.set_wallclock(&now);
 }
 
diff --git a/drivers/acpi/acpi_tad.c b/drivers/acpi/acpi_tad.c
index 45459a4ca..a13716451 100644
--- a/drivers/acpi/acpi_tad.c
+++ b/drivers/acpi/acpi_tad.c
@@ -28,6 +28,7 @@
 #include <linux/ktime.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/rtc.h>
@@ -845,6 +846,10 @@ static int acpi_tad_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		caps &= ~ACPI_TAD_RT;
+
 	if (!acpi_has_method(handle, "_PRW")) {
 		dev_info(dev, "Missing _PRW\n");
 		caps &= ~(ACPI_TAD_AC_WAKE | ACPI_TAD_DC_WAKE);
diff --git a/drivers/rtc/rtc-cmos.c b/drivers/rtc/rtc-cmos.c
index fa04ece15..f930a36d0 100644
--- a/drivers/rtc/rtc-cmos.c
+++ b/drivers/rtc/rtc-cmos.c
@@ -33,6 +33,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/spinlock.h>
+#include <linux/platform_data/x86/apple.h>
 #include <linux/platform_device.h>
 #include <linux/log2.h>
 #include <linux/pm.h>
@@ -944,6 +945,10 @@ cmos_do_probe(struct device *dev, struct resource *ports, int rtc_irq)
 		.priv = &cmos_rtc,
 	};
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_RTC_DRV_MACSMC) && has_apple_t2_chip)
+		return -ENODEV;
+
 	/* there can be only one ... */
 	if (cmos_rtc.dev)
 		return -EBUSY;
-- 
2.55.0

