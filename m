Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789980;
	b=p8079RGOy/ixe806+GxpzxXKL2PZnZzQBiTVZpuqk50LZQwVotzh7glPLl3dkQGtKOD6
	 4ChFIsI9CDe0ie+niLQTsNdqWkCkPj533dKNGfOlMFXDea5wyVkMTEYqE0SJ8C5P/ct9a
	 Qp/pv+lwUXhzRuKiuyGrFod0OHv6C9YpXFGPwo2kNfod7BewJQX0/MWRA3q29WYDyBJmj
	 mu9122OrABa2vpCIQrPdjTQyOz8AP/ODmwtF1Sbu6LWRlo6HW6CmLCy9TvAsQSJKs4eZZ
	 yQOmbAtifx0BXj9KC/CDpyX2mUJnRgqUgasvVcJRggDyEZeje5/MPuidlNTLU0szGVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jBCcDnXmjrtvD+TVvCXCRZdSMQv0se8CgL2yF/5R08s=;
	b=SVx5iKYL/RdFt7HnLje36a/c1lZyyVQHuu+/0THfjpXUzWIXrTwNqa8QG9ukDpD+EWK3
	 GHGCJDCpuAqtLMjVtf7WA5rwh+tMmbPictvDHYH5ndEHpso7KDWPyu5iePIHFiTYwlyib
	 k4iRXb2GR39jX4b9P6xkePr8ViiUNbP4Uhb+io077OetCe0ui+PsRVw7cnvDsJ0vYBGsx
	 D4Gx0R76vocBS2J90qcz97qRZY759QAlOd8YTqYccZjsxEi4y9CZI9Dz84xwO8pb/hR4n
	 YebQnzwsUqKDUde8sBqbcvTNaHEQNuFE3zN3CPhis2zBD8bFMs7yYcPzaaVQtq3n34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tl24fS2u;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC460606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC460606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tl24fS2u
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c9b204179cso39216921fa.1
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789978; x=1799394778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jBCcDnXmjrtvD+TVvCXCRZdSMQv0se8CgL2yF/5R08s=;
        b=tl24fS2uNszCxgf9nQTM2Z/Fo7yhe2KZ1LW8GadStXpRCE2oTpF0gpewYOY5pwKouZ
         LEDWHkdRFGMdyxL2oS5jFa5hWQoZTGttjHc4bqZyhHvn1x3BfC5gNFXf9lgZfl1qYvb1
         NpVeHXWPm56IYSaiTL717JVrICXMiQ82cav+vTL9zXSF4nqYW9eanzzEPZlNTPQDt1lo
         gghq3GXwTedDuVDiFlIlBbyvJcgTZiLzW+yKZu5k8C/LHe+9HN64M6Xofd0ezAUdVC+l
         yIX8pfpYhSrTU6W3ad3FfmGfC9LCCN1DdTiyXIuzqGlH2Kk0eN+Bcaa22gKeNmaII1VX
         fZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789978; x=1799394778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jBCcDnXmjrtvD+TVvCXCRZdSMQv0se8CgL2yF/5R08s=;
        b=SXUNuF/TaTBwFDKC7nWLICejkAxgus7Qzp0me7inl5FSXHZSufPZWu0lc9KfqjiA9n
         lydJAaDikC2Uj6qAGRCkyWJ4G48nwY2UFx05LD/0A/u10Q8thQAna4yhaMW/gi+sMqyU
         3IK9U6qhouLu/urkC25gOox835ZSVgkAOTeJyly6XlFT3lHw6tQ6tOQfZv3fKoZ2qCRy
         NAPlgne4Rna1RCYuCJ/L7OQ2yzfwhd86YkNt5gW2hOM5zUJ7s4gN7N8Zahe20OZJ55QG
         JeJi2Gj0tYz+Ta7hUxK1/y5wQfdj/9KoeFfCYmdsoA9optECeBDZWgYkPph1IDLCHmS2
         GNdQ==
X-Gm-Message-State: AB4q+uEqWJQAc2icEZn9HQwZBo2bzQ/fzxMh2T3eN1T0FamrqlWOyzVe
	tUfeTnQan+xNsDF2HubsWKFUL0qfmsSZuqGCoPqwJXvwFFYxSsrgz64BaPFUfiqul0dEKg==
X-Gm-Gg: AZFdTZejmhk/Qm/98pp6vJqE0vuUIYXTVv3itzWT/Bmbpkb8hRoBVO8wYIL74SrJ8EW
	v0e6/zl46MHDx1Vi7xM9OqyjVZ7c3z4g0Q2ukN67D37Io5884R0u6d5ZFc8b5IO6H67Ev1jndKX
	Ga7Fs9ql5OXQu6YaVbphUEUFNJ1eZpWfhSRJbdNikRoxIGlHLr2DiC4kifAV4ntNTFyGz896Lk/
	/FWJ6hFowdQ60uDziME41rC5kDA2qhaBmQRS751s0V9kMfH7dGAIDaxLqsk9uxxBxMgrlkRUu3x
	8WcsIef7WpPnw933JuD+bUVNTeN8x3hRoYLgChAX/MhFdk8gJCxlersFL6i24S65i0fbwOPdUHl
	WKxwl4F7HJX0+FwKuHl78EIZovmR5bNEyHrtfz4T1rqrYpl80kuTjeIpxmFz9Dli/M1oCBOFmkH
	no8AOBxF/cpvVJeGi1EBYHiZg37Ea9ftHt4SS7EZ2ACFwJjFcHbSW8+sMl7yM8W9PQbAMMGPonR
	Zwgk6iU9hiYL5k/OzZ7K8e3cfZSxwUnWhwFRVxN97oRKkhzcM/Di6tv0vy0n+tzhDzFYKXgWol7
	Yr4gdf+U70RE20KNy4ZKDhpyaNAvaFzNgD9o20bCQObFiMEyer0=
X-Received: by 2002:a05:651c:b24:b0:3c3:d96d:464b with SMTP id 38308e7fff4ca-3c3d96d4752mr50146541fa.4.1798789977783;
        Thu, 31 Dec 2026 23:52:57 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:52:57 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH 3/5] rtc: palmas: restore prior running state after failed time write
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.7-4-liu1298662399@gmail.com>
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

Palmas clears STOP_RTC before writing six calendar bytes. If that write
fails, a previously running counter stays frozen while read_time() still
decodes the registers.

Read STOP_RTC before clearing it. On calendar-write failure, start only
if it was previously running; keep the write error if start also fails.
An already stopped RTC stays stopped after a partial write.

AI helped review and draft the changes. QEMU/KUnit modeled partial
register delivery on a synthetic bus; no physical Palmas PMIC was
tested.

Fixes: 0101e53cbb1c ("rtc: palmas: Add RTC driver Palmas series PMIC")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/rtc/rtc-palmas.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/rtc/rtc-palmas.c b/drivers/rtc/rtc-palmas.c
index 64c901106cd9..c985e966bf1a 100644
--- a/drivers/rtc/rtc-palmas.c
+++ b/drivers/rtc/rtc-palmas.c
@@ -67,7 +67,8 @@ static int palmas_rtc_set_time(struct device *dev, struct rtc_time *tm)
 {
 	unsigned char rtc_data[PALMAS_NUM_TIME_REGS];
 	struct palmas *palmas = dev_get_drvdata(dev->parent);
-	int ret;
+	u32 ctrl;
+	int ret, write_ret;
 
 	rtc_data[0] = bin2bcd(tm->tm_sec);
 	rtc_data[1] = bin2bcd(tm->tm_min);
@@ -76,6 +77,10 @@ static int palmas_rtc_set_time(struct device *dev, struct rtc_time *tm)
 	rtc_data[4] = bin2bcd(tm->tm_mon + 1);
 	rtc_data[5] = bin2bcd(tm->tm_year - 100);
 
+	ret = palmas_read(palmas, PALMAS_RTC_BASE, PALMAS_RTC_CTRL_REG, &ctrl);
+	if (ret < 0)
+		return ret;
+
 	/* Stop RTC while updating the RTC time registers */
 	ret = palmas_update_bits(palmas, PALMAS_RTC_BASE, PALMAS_RTC_CTRL_REG,
 		PALMAS_RTC_CTRL_REG_STOP_RTC, 0);
@@ -84,11 +89,13 @@ static int palmas_rtc_set_time(struct device *dev, struct rtc_time *tm)
 		return ret;
 	}
 
-	ret = palmas_bulk_write(palmas, PALMAS_RTC_BASE, PALMAS_SECONDS_REG,
-		rtc_data, PALMAS_NUM_TIME_REGS);
-	if (ret < 0) {
-		dev_err(dev, "RTC_SECONDS reg write failed, err = %d\n", ret);
-		return ret;
+	write_ret = palmas_bulk_write(palmas, PALMAS_RTC_BASE, PALMAS_SECONDS_REG,
+				      rtc_data, PALMAS_NUM_TIME_REGS);
+	if (write_ret < 0) {
+		dev_err(dev, "RTC_SECONDS reg write failed, err = %d\n",
+			write_ret);
+		if (!(ctrl & PALMAS_RTC_CTRL_REG_STOP_RTC))
+			return write_ret;
 	}
 
 	/* Start back RTC */
@@ -96,7 +103,7 @@ static int palmas_rtc_set_time(struct device *dev, struct rtc_time *tm)
 		PALMAS_RTC_CTRL_REG_STOP_RTC, PALMAS_RTC_CTRL_REG_STOP_RTC);
 	if (ret < 0)
 		dev_err(dev, "RTC start failed, err = %d\n", ret);
-	return ret;
+	return write_ret < 0 ? write_ret : ret;
 }
 
 static int palmas_rtc_alarm_irq_enable(struct device *dev, unsigned enabled)

