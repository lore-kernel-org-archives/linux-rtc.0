Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789968;
	b=ZJvrwinNHTtD4XZR2nzUzC1jE5QaldW4piQcnMOsgjBZDsY16EvC8ZVD/NVq9XxYdZZl
	 IxcAOk/v1LYgfasgKO7YePPfZfddi9nF6hjsg8nd7hT+Ffu3UpSmlzlrc1OgmdVkRKtSk
	 Q3bkU92Nt3JPOifce/ypRPyYosVhfvHnjvn88tGX4KcIxzjLt3YJBZDVLMVyh7zEkTH11
	 RfCBPd1IPC9Ffuo86VOoeOFC/q/mZQjjDURq0dAEThzvZUgvbxM22qEXfSgYqPA9UsyPM
	 DrLW8EgAw+A7P+crz+bhRt0xDYiLauaqHGdxU2Tkic2I99x1Cf7JLFari5aLSoYU49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OEMba5agVSeVwfRI8KBb28Qc0vbdG+HIikQpTk95rSI=;
	b=QczRZCGQ43V+yEqYQ8fC0EebavFp4XWxup5VFNiecztTk2MY1FiFjKlCA9uvsFZEH0YH
	 SHTJcSsVshwSJezAKPxxJlPF240hly5samKNuttHQDcRZcCZLG3kg59YVAG7KNh9XVrk3
	 BEC7s7Qu5lwcFnnRsp4xTMqKisB3YEpUdJASWNM+2yepm2wAMoENpx6mLpa2EY8pvxkQZ
	 8XIWHRIaSnBQRU1A647f5jtk/snsu0/lUez7bLZuAqcfiBwEACcjYF/q99y40+gtSFXDz
	 c/dXlYRjUIweHeK3dwSjusX0GQmBEHadXULWZohhE1hMMxm5Z0Sicm+XrlaCS4CD4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/x32eJN";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5168C606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5168C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/x32eJN
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so59826121fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789966; x=1799394766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OEMba5agVSeVwfRI8KBb28Qc0vbdG+HIikQpTk95rSI=;
        b=s/x32eJN56B1pZ1xVMTUOkOtpUUREXhIaNMeQ1xIRDiL/RovPzje1m+Uu2e+QLAB4J
         PvaNBksCOwHC/w8LkQR7Tu6g8Sw8cD4Rm6Tc3F+NbJEUQiOkHAbna6Mm8WW7LXKAREAU
         0d0cU6D0oJqah+gv5NEwwW1ji0qzhEKp5Rmqo7fZNLcVRKMQykuDFPIqjF/TTfn72XJI
         KyRiDF99SmWeaSclvHd4YFgiG7VwNsERXwsj6O7pBz0HH327aHRJ0/6lZCCxH9uhtEnZ
         aYRpE+v6qWRJl7hhtynOnO5OnNBA0VrMESjxCnN6m18HL8+aH5klABnL+8bXnNhsNbqv
         +4Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789966; x=1799394766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OEMba5agVSeVwfRI8KBb28Qc0vbdG+HIikQpTk95rSI=;
        b=0uU5dlQlSXJJCmLt6AMctrIzy0JTCrRGJk1TMkl2WahEbzSNjI9i6m3qqx8blRAZ4f
         Ltbg5PniPQDJnuNzVYtet1iySkmU9CBpnG+xeexzlVAIxGFtKOt8W05owaUAGaPxHpyO
         6/X+HOGQAeBQjpsrkUu52l2lQxWKKzi+MitJv9uiossRdSSEP5DVxCININF0PSBiB4bB
         wtgbTqux8MEMCS9mWv6Gm5914hzkfl+m899D8ivARBjoL6bXR/jdd7P47DEHazCSsNOk
         /gC35tGSe4OIv7QnHyko72p0nWDGvRYXIx24q2IZilO0CWDrd8A8eV3eEdOowkMGKRFg
         iEdQ==
X-Gm-Message-State: AB4q+uHNllI+NJp8Y7V/xJTa7zM+GLMyHDcAvArnO+KSK5UtrFfX5h6I
	nqq6+8kS75VFIBehXQ/lhNY5c04KYj/OCk+ZoX39NQGn36VKZm0ILfmg
X-Gm-Gg: AZFdTZctx7Bxqyw4ssjf7KxtbHjXycMCLv/UrCDEZzt+Wo0R861bTW/SKoKYLzZ1Ra8
	4OX+A1lHpSBD2RUnHzL4ZIJIwE7QWgQov8Xhjc6xvjd/IixIClxfFg6or/wpsIc52xLlITVIk+I
	Og+yoaBgWvOw/l+LUbJdtYbEbl7vBel7y4ARHb47fNtOFSJZj4Hc/cePMca415beeqEUwYEIis3
	K3kn7BeIoWA+5hyUggslLoT2ucDCa/JfhtuslDMXdgru8aXBMeUnUSIPHW+aG5mFAQfxgvfpRHf
	fCq2awjsHd9giazyOFzCgVfoWsk4aqUTDaiqdq1l6+hLAfqc/M4ptgD7ikg7wOzGp7BwnJptlq9
	+LN5jBugXQTVMdwLK6wKxDbssJu2gubb2rNHKre65KSeDCATRstyF12sRAQ88CMx60YY410zteE
	NGUwE4jvlP0mntODzU+HE5NETPgPI8Yj1CJOFDBOWlB8GINDejJD0edN0CScTKWaltNwvRtmQ1F
	Ubh47pIVPakLof+kVA2GRYyslP4K6Q275nawb1BmTmkGtr1pBwYUxiVyyns+ENa9tlXrfMvJmdU
	/ObgoUGCxw8vS6TYgrinceoEXKnaLgzeH1llf62jXhDKfypDeY8=
X-Received: by 2002:a2e:9a10:0:b0:3ad:de02:e9a6 with SMTP id 38308e7fff4ca-3c254523282mr68652591fa.16.1798789966345;
        Thu, 31 Dec 2026 23:52:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.52.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:45 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 2/5] rtc: rk808: restore prior running state after failed time write
Date: Fri,  1 Jan 2027 11:45:52 +0400
Message-Id: <20270101074555.7-3-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.7-1-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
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

A failed RK808 calendar write leaves STOP set even if the RTC was
running before the call. Clearing STOP unconditionally could instead
start a clock whose calendar was partly written while it was already
stopped.

Read the selected variant control register before stopping. On
calendar-write failure, clear STOP only if it was previously clear.
Preserve the calendar error and report a failed recovery separately.

AI helped review and draft the changes. QEMU/KUnit modeled partial
writes through the production RK808 callback on a synthetic bus; no
physical RK808 or other variant was tested.

Fixes: 3ca1e326f595 ("RTC: RK808: add RTC driver for RK808")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
index 43ee263ee175..6f2b1a7cf5b6 100644
--- a/drivers/rtc/rtc-rk808.c
+++ b/drivers/rtc/rtc-rk808.c
@@ -147,7 +147,7 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	struct rk808_rtc *rk808_rtc = dev_get_drvdata(dev);
 	u8 rtc_data[NUM_TIME_REGS];
-	int ret;
+	int ret, restart_ret, was_stopped;
 
 	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
 	gregorian_to_rockchip(tm);
@@ -159,6 +159,12 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	rtc_data[5] = bin2bcd(tm->tm_year - 100);
 	rtc_data[6] = bin2bcd(tm->tm_wday);
 
+	was_stopped = regmap_test_bits(rk808_rtc->regmap,
+				       rk808_rtc->creg->ctrl_reg,
+				       BIT_RTC_CTRL_REG_STOP_RTC_M);
+	if (was_stopped < 0)
+		return was_stopped;
+
 	/* Stop RTC while updating the RTC registers */
 	ret = regmap_update_bits(rk808_rtc->regmap, rk808_rtc->creg->ctrl_reg,
 				 BIT_RTC_CTRL_REG_STOP_RTC_M,
@@ -172,6 +178,14 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
 				rtc_data, NUM_TIME_REGS);
 	if (ret) {
 		dev_err(dev, "Failed to bull write rtc_data: %d\n", ret);
+		if (!was_stopped) {
+			restart_ret = regmap_update_bits(rk808_rtc->regmap,
+							 rk808_rtc->creg->ctrl_reg,
+							 BIT_RTC_CTRL_REG_STOP_RTC_M, 0);
+			if (restart_ret)
+				dev_err(dev, "Failed to restart RTC: %d\n",
+					restart_ret);
+		}
 		return ret;
 	}
 	/* Start RTC again */

