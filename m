Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201610;
	b=Jv85fHdPJ43g6FsIFCZJv4fQHi6xfwihHr2D59CwzeW2klirWdV9GpsimXFovkJAjPrt
	 bpdYTr3mRSsGLyoCH2YN5xgXyi08TtFylBIdPAjNJ7PyJvDNzgYLKFXCR30v/kZTBjdj1
	 HtvMJd67Nla3e3WnfnmMZOJWppdLMJyBPIv6XjT876n0PeJq1cJ+ITScHGZ1J/R5SLWeN
	 ANrvIbq54Fm4/L5Twg2A/OAQuFEYXsqxdAhY9B3Qgx3361QiUVbUiExYGEBHcAWhLFGBK
	 76sXefxApTxtJijLUmx6HVNrW+kqCFcbbb6FbXT4ZIHasvk2hxO5gCLDglxBjr9sL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201610;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=U+0sP0lcrG86jdNg+ENWRxn872e9Z2ZnN1l2CYLqc3k=;
	b=ZzBsEIU+QDLTz/FVAUETTjbExsuS2JQRxsPlG6rrl3kid5NHT/zbZgXUgqQ/lgTsF6xQ
	 oVzCxPtTgeOSadwmvgAbyHMyn3AdqfXuZNRDWgiqOUECfm4hGdN7ElIpmwgIxpXPgvNoF
	 JmNx/h0/lJjizUpoEW4ErJW59TIg9oGSQxFdOB8Fq4bvHtBQaOgnt2/7CNo+tzm0oOIYJ
	 /9nWIO0uMo2nruEEx9flABjHTK0eoBmC7+V2kzUc9E3cOKFEKIeRZcW7BailXKa+6keDG
	 opaWS0Eu69J8oKN1CTelBMtjA1pC4JHIH9sZVXJ4krAYN42nDGIdcMPPQKfpjm6Hj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F7cdbxHo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517AF606A32C
	for <linux-rtc@vger.kernel.org>; Sun, 13 Dec 2026 22:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F7cdbxHo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 225E64E419A4;
	Sun, 13 Dec 2026 22:40:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CBD3E60887;
	Sun, 13 Dec 2026 22:40:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85C0211ED2ACB;
	Sun, 13 Dec 2026 23:39:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797201605; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=U+0sP0lcrG86jdNg+ENWRxn872e9Z2ZnN1l2CYLqc3k=;
	b=F7cdbxHozzX+jNY0cDhhoV/FH6Tu0mcTh/VQEuxP/tAPDZjm7f92mDN2kRjCv5dJELzLjW
	fcDXwixUT/eljwRqkYJB8iCEjRJtaGlSsVMkOISI++vzmjw7eFzrNWCE+CjG4qgGuPcd8J
	rSGxwRIAvqIrSUhX7gzfGoYwpzNld4WoiZZyl+piZ+BBC/1DlZlUfXXr4ufUAF0Obi1N5r
	t7UXMVTSsdN0I2cZcGt+VgxTErgBGQY0X6A3cVR9JbREokuCIPvuzwzTTOU4y22NfT14uS
	BBqxVWXI5VJDS2bfXUJhatO2QcfdcWIpzEVJfquPrNS+PWx0HNpxvXii4JZbJg==
Date: Sun, 13 Dec 2026 23:39:58 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: venkat.yadlapati@yahoo.com
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, Lee Jones <lee@kernel.org>,
	linux-rtc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] rtc: mt6397: Add a year offset and alarm quirks
Message-ID: <20261213223958f0b42b34@mail.local>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
 <20261213-aries-rtc-v1-3-f47b95696e4f@yahoo.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-rtc-v1-3-f47b95696e4f@yahoo.com>
X-Last-TLS-Session-Version: TLSv1.3

On 13/12/2026 14:04:17+0530, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6685 RTC differs from the MT6397 family in a few ways:
> - its year counter starts in 1968, as set by the vendor software that may
>   share it, instead of 1900;
> - the alarm status in BBPU must be reset before the next alarm can fire;
> - in one-shot mode, the alarm enable is cleared before the alarm
>   interrupt status latches, so the alarm never raises an interrupt.
> 
> Add SoC data for these.
> 
> No functional change for the existing PMICs.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/rtc/rtc-mt6397.c       | 49 ++++++++++++++++++++++++++++++++++--------
>  include/linux/mfd/mt6397/rtc.h | 11 ++++++++++
>  2 files changed, 51 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
> index 5bac0836f4fe..840617635640 100644
> --- a/drivers/rtc/rtc-mt6397.c
> +++ b/drivers/rtc/rtc-mt6397.c
> @@ -38,6 +38,21 @@ static int mtk_rtc_write_trigger(struct mt6397_rtc *rtc)
>  	return ret;
>  }
>  
> +static int mtk_rtc_reset_alarm_status(struct mt6397_rtc *rtc)
> +{
> +	int ret;
> +
> +	if (!rtc->data->reset_alarm_status)
> +		return 0;
> +
> +	ret = regmap_write(rtc->regmap, rtc->addr_base + RTC_BBPU,
> +			   RTC_BBPU_KEY | RTC_BBPU_PWREN | RTC_BBPU_RESET_AL);
> +	if (ret)
> +		return ret;
> +
> +	return mtk_rtc_write_trigger(rtc);
> +}
> +
>  static irqreturn_t mtk_rtc_irq_handler_thread(int irq, void *data)
>  {
>  	struct mt6397_rtc *rtc = data;
> @@ -52,6 +67,7 @@ static irqreturn_t mtk_rtc_irq_handler_thread(int irq, void *data)
>  		if (regmap_write(rtc->regmap, rtc->addr_base + RTC_IRQ_EN,
>  				 irqen) == 0)
>  			mtk_rtc_write_trigger(rtc);
> +		mtk_rtc_reset_alarm_status(rtc);
>  		mutex_unlock(&rtc->lock);
>  
>  		return IRQ_HANDLED;
> @@ -78,7 +94,7 @@ static int __mtk_rtc_read_time(struct mt6397_rtc *rtc,
>  	tm->tm_mday = data[RTC_OFFSET_DOM];
>  	tm->tm_wday = data[RTC_OFFSET_DOW];
>  	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_TC_MTH_MASK;
> -	tm->tm_year = data[RTC_OFFSET_YEAR];
> +	tm->tm_year = data[RTC_OFFSET_YEAR] + rtc->data->year_offset;

No, use start-year in your device tree.

>  
>  	ret = regmap_read(rtc->regmap, rtc->addr_base + RTC_TC_SEC, sec);
>  exit:
> @@ -120,7 +136,7 @@ static int mtk_rtc_set_time(struct device *dev, struct rtc_time *tm)
>  	data[RTC_OFFSET_DOM] = tm->tm_mday;
>  	data[RTC_OFFSET_DOW] = tm->tm_wday;
>  	data[RTC_OFFSET_MTH] = tm->tm_mon;
> -	data[RTC_OFFSET_YEAR] = tm->tm_year;
> +	data[RTC_OFFSET_YEAR] = tm->tm_year - rtc->data->year_offset;
>  
>  	mutex_lock(&rtc->lock);
>  	ret = regmap_bulk_write(rtc->regmap, rtc->addr_base + RTC_TC_SEC,
> @@ -166,7 +182,8 @@ static int mtk_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alm)
>  	tm->tm_hour = data[RTC_OFFSET_HOUR] & RTC_AL_HOU_MASK;
>  	tm->tm_mday = data[RTC_OFFSET_DOM] & RTC_AL_DOM_MASK;
>  	tm->tm_mon = data[RTC_OFFSET_MTH] & RTC_AL_MTH_MASK;
> -	tm->tm_year = data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK;
> +	tm->tm_year = (data[RTC_OFFSET_YEAR] & RTC_AL_YEA_MASK) +
> +		      rtc->data->year_offset;
>  
>  	tm->tm_mon--;
>  
> @@ -202,7 +219,8 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
>  	data[RTC_OFFSET_MTH] = ((data[RTC_OFFSET_MTH] & ~(RTC_AL_MTH_MASK)) |
>  				(tm->tm_mon & RTC_AL_MTH_MASK));
>  	data[RTC_OFFSET_YEAR] = ((data[RTC_OFFSET_YEAR] & ~(RTC_AL_YEA_MASK)) |
> -				(tm->tm_year & RTC_AL_YEA_MASK));
> +				((tm->tm_year - rtc->data->year_offset) &
> +				 RTC_AL_YEA_MASK));
>  
>  	if (alm->enabled) {
>  		ret = regmap_bulk_write(rtc->regmap,
> @@ -217,7 +235,8 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
>  		ret = regmap_update_bits(rtc->regmap,
>  					 rtc->addr_base + RTC_IRQ_EN,
>  					 RTC_IRQ_EN_ONESHOT_AL,
> -					 RTC_IRQ_EN_ONESHOT_AL);
> +					 rtc->data->alarm_no_oneshot ?
> +					 RTC_IRQ_EN_AL : RTC_IRQ_EN_ONESHOT_AL);
>  		if (ret < 0)
>  			goto exit;
>  	} else {
> @@ -385,6 +404,10 @@ static int mtk_rtc_probe(struct platform_device *pdev)
>  	rtc->regmap = mt6397_chip->regmap;
>  	mutex_init(&rtc->lock);
>  
> +	ret = mtk_rtc_reset_alarm_status(rtc);
> +	if (ret)
> +		return dev_err_probe(&pdev->dev, ret, "Failed to reset the alarm status\n");
> +
>  	platform_set_drvdata(pdev, rtc);
>  
>  	rtc->rtc_dev = devm_rtc_allocate_device(&pdev->dev);
> @@ -405,10 +428,18 @@ static int mtk_rtc_probe(struct platform_device *pdev)
>  	device_init_wakeup(&pdev->dev, true);
>  
>  	rtc->rtc_dev->ops = &mtk_rtc_ops;
> -	rtc->rtc_dev->range_min = RTC_TIMESTAMP_BEGIN_1900;
> -	rtc->rtc_dev->range_max = mktime64(2027, 12, 31, 23, 59, 59);
> -	rtc->rtc_dev->start_secs = mktime64(1968, 1, 2, 0, 0, 0);
> -	rtc->rtc_dev->set_start_time = true;
> +	if (rtc->data->year_offset) {
> +		/* 7 bit year counter starting in 1900 + year_offset */
> +		rtc->rtc_dev->range_min = mktime64(1900 + rtc->data->year_offset,
> +						   1, 1, 0, 0, 0);
> +		rtc->rtc_dev->range_max = mktime64(1900 + rtc->data->year_offset + 127,
> +						   12, 31, 23, 59, 59);
> +	} else {
> +		rtc->rtc_dev->range_min = RTC_TIMESTAMP_BEGIN_1900;
> +		rtc->rtc_dev->range_max = mktime64(2027, 12, 31, 23, 59, 59);
> +		rtc->rtc_dev->start_secs = mktime64(1968, 1, 2, 0, 0, 0);
> +		rtc->rtc_dev->set_start_time = true;
> +	}
>  
>  	ret = devm_rtc_register_device(rtc->rtc_dev);
>  	if (ret)
> diff --git a/include/linux/mfd/mt6397/rtc.h b/include/linux/mfd/mt6397/rtc.h
> index 0f43ae61af52..019e473d6b09 100644
> --- a/include/linux/mfd/mt6397/rtc.h
> +++ b/include/linux/mfd/mt6397/rtc.h
> @@ -15,6 +15,8 @@
>  #include <linux/rtc.h>
>  
>  #define RTC_BBPU               0x0000
> +#define RTC_BBPU_PWREN         BIT(0)
> +#define RTC_BBPU_RESET_AL      BIT(3)
>  #define RTC_BBPU_CBUSY         BIT(6)
>  #define RTC_BBPU_KEY            (0x43 << 8)
>  
> @@ -80,6 +82,15 @@ struct mtk_rtc_spare {
>  
>  struct mtk_rtc_data {
>  	u32                     wrtgr;
> +	/* Years between 1900 and the year 0 of the hardware, if not handled by the core */
> +	int                     year_offset;
> +	/* The alarm status in BBPU must be reset before the next alarm */
> +	bool                    reset_alarm_status;
> +	/*
> +	 * In one-shot mode the alarm enable is cleared before the alarm
> +	 * interrupt status is latched, so no interrupt is ever raised
> +	 */
> +	bool                    alarm_no_oneshot;
>  	/* Spare bytes, if not the ones of the alarm registers */
>  	const struct mtk_rtc_spare *spares;
>  	unsigned int            num_spares;
> 
> -- 
> 2.56.1
> 
> 

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
