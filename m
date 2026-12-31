Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738026;
	b=BlMv8SZwz3PtqAVRSM0jsHTOrCHpOyn+fqVKtXIh3ydENk0kbphm5NWiAgo2gbezAeDX
	 ewF3gM4DqWXLdTV8xNhBTuBA0ZjCAnn6/t5+/xEDEGaWZxqHXhNpCI2T13jNiWWexS1PW
	 G6Z7JlDaS4Tx6fzOpKCTt5MiGhyKKn3zR0W0jPp25bQKkw8NwDFwgv0UFDJ5n4cyI7AL6
	 jacY/zZBvTNKdHW0D5zV+3U2iHHXorI08RSHIY9oA1PqanOPgN96JX8Jflxu8MNKTxpJm
	 PNqvUPdKOJ4eKsXYfgashV4NJVkd2s4zFqX0ZflM3KDJ+oXwV2XFVPQe6que1tHALVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738026;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=tllluvijBF8G/Wu1Eow2EijovA2R6tf4hlW9xGnFKTU=;
	b=UIrrPJiUa6x+D/A+UiCr5lPNhvMvwm/8JwmKPaqrmyotb24FOBImwVS/XWLPNaW1pSuX
	 RXTAQvzf7+h8FiJwaBHspeO4qI+M+0Hr/Ar8C5pf3WeZLY3SOte6XuWmgUoqyWrHaU0du
	 M2twr+aftViLJhYTsMqBBZ6Py+kEhEbElt7C0BLSzDAu1EH3CN74pKHqyhIIvBKpGyEEs
	 b+zWBXPTGQAQKjNnFPenTrZ7EX+MruLhUmZ2GLF+Z16veKLlTc5/D3ekWuyLUGr6qyBRe
	 ++RyFpi2k0QbAbH9J4pFR2C0LwgHrAUpXLtN7bEdzjC3sdoSgj2UQGw08NT5hrvy8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJvEp1Wo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693A6606A31F
	for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 17:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JJvEp1Wo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E6A8C4E403A0;
	Thu, 31 Dec 2026 17:26:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A5CD4608A6;
	Thu, 31 Dec 2026 17:26:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5C6B211550051;
	Thu, 31 Dec 2026 18:26:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798738013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=tllluvijBF8G/Wu1Eow2EijovA2R6tf4hlW9xGnFKTU=;
	b=JJvEp1WoNL7Glb4YOiz+yuzKwfQwbrILWugAHeu2tJwxuDbnBuU8DiwPhtfryDqXxLM8uk
	Z60g+osTOVnD3gfiMVdmBX2BAA76gXT7CkZZLX6XffJxFVjFpSegeRy3vKGTGBKy7nbKeW
	fDG6YmGntGTV3kueIw28WcVC3QXIGx5G6BQoCs/iipJ7OsUt3uMiUThAnW9+vF597/2Ups
	LqeTh9RwykaWtrwXJJTRS7707Brr5BilD5HugzRjPHJrmEpnLZWHIGWcpM5svrordZDtkt
	pHm9c4sDKZJ0ll5h2yOzLsp5kQe+Oy5agxteRrqM3TPl+5MSbQHA347r48d9NQ==
Date: Thu, 31 Dec 2026 18:26:47 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Kanishka Purohit <git@1nfr4.red>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Heiko Stuebner <heiko@sntech.de>,
	Elaine Zhang <zhangqing@rock-chips.com>
Subject: Re: [PATCH] rtc: rk808: Only correct for Nov 31 bug on affected
 variants
Message-ID: <202612311726473eb9e4c3@mail.local>
References: <20261231104856.2345078-1-git@1nfr4.red>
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
In-Reply-To: <20261231104856.2345078-1-git@1nfr4.red>
X-Last-TLS-Session-Version: TLSv1.3

On 31/12/2026 16:18:56+0530, Kanishka Purohit wrote:
> From: Elaine Zhang <zhangqing@rock-chips.com>
> 
> The Rockchip RTCs in the RK808 and RK818 have a hardware bug where November
> has 31 days. This driver previously erronously applied the fix for those
> to all Rockchip RTCs. Per a commit in the vendor tree, this bug has been
> fixed in other variants.
> 
> Gate the compensation of the bug behind a per-device `nov31_bug` flag,
> enabled only for the RK808 and RK818 variants. Also explicitly handle
> all variants during probe, returning -ENODEV for unrecognised variants.
> 
> Fixes: dc79054a64b3 ("rtc: rk808: Add RK809 and RK817 support.")
> Link: https://github.com/rockchip-linux/kernel/commit/c44e5e04a470d8aae3d24cf29e83afd02cd42aba
> Signed-off-by: Elaine Zhang <zhangqing@rock-chips.com>
> [Kanishka: use bool instead of flag, handle variants explicitly]
> Signed-off-by: Kanishka Purohit <git@1nfr4.red>
> ---
>  drivers/rtc/rtc-rk808.c | 36 +++++++++++++++++++++++++++++-------
>  1 file changed, 29 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-rk808.c b/drivers/rtc/rtc-rk808.c
> index 718f19b59..37cc3133d 100644
> --- a/drivers/rtc/rtc-rk808.c
> +++ b/drivers/rtc/rtc-rk808.c
> @@ -54,10 +54,11 @@ struct rk808_rtc {
>  	struct rtc_device *rtc;
>  	struct rk_rtc_compat_reg *creg;
>  	int irq;
> +	bool nov31_bug;
>  };
>  
>  /*
> - * The Rockchip calendar used by the RK808 counts November with 31 days. We use
> + * The calendar used by the RK808/RK818 counts November with 31 days. We use
>   * these translation functions to convert its dates to/from the Gregorian
>   * calendar used by the rest of the world. We arbitrarily define Jan 1st, 2016
>   * as the day when both calendars were in sync, and treat all other dates
> @@ -136,7 +137,10 @@ static int rk808_rtc_readtime(struct device *dev, struct rtc_time *tm)
>  	tm->tm_mon = (bcd2bin(rtc_data[4] & MONTHS_REG_MSK)) - 1;
>  	tm->tm_year = (bcd2bin(rtc_data[5] & YEARS_REG_MSK)) + 100;
>  	tm->tm_wday = bcd2bin(rtc_data[6] & WEEKS_REG_MSK);
> -	rockchip_to_gregorian(tm);
> +
> +	if (rk808_rtc->nov31_bug)
> +		rockchip_to_gregorian(tm);
> +
>  	dev_dbg(dev, "RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
>  
>  	return ret;
> @@ -150,7 +154,10 @@ static int rk808_rtc_set_time(struct device *dev, struct rtc_time *tm)
>  	int ret;
>  
>  	dev_dbg(dev, "set RTC date/time %ptRd(%d) %ptRt\n", tm, tm->tm_wday, tm);
> -	gregorian_to_rockchip(tm);
> +
> +	if (rk808_rtc->nov31_bug)
> +		gregorian_to_rockchip(tm);
> +
>  	rtc_data[0] = bin2bcd(tm->tm_sec);
>  	rtc_data[1] = bin2bcd(tm->tm_min);
>  	rtc_data[2] = bin2bcd(tm->tm_hour);
> @@ -206,7 +213,9 @@ static int rk808_rtc_readalarm(struct device *dev, struct rtc_wkalrm *alrm)
>  	alrm->time.tm_mday = bcd2bin(alrm_data[3] & DAYS_REG_MSK);
>  	alrm->time.tm_mon = (bcd2bin(alrm_data[4] & MONTHS_REG_MSK)) - 1;
>  	alrm->time.tm_year = (bcd2bin(alrm_data[5] & YEARS_REG_MSK)) + 100;
> -	rockchip_to_gregorian(&alrm->time);
> +
> +	if (rk808_rtc->nov31_bug)
> +		rockchip_to_gregorian(&alrm->time);
>  
>  	ret = regmap_read(rk808_rtc->regmap, rk808_rtc->creg->int_reg, &int_reg);
>  	if (ret) {
> @@ -257,7 +266,9 @@ static int rk808_rtc_setalarm(struct device *dev, struct rtc_wkalrm *alrm)
>  	dev_dbg(dev, "alrm set RTC date/time %ptRd(%d) %ptRt\n",
>  		&alrm->time, alrm->time.tm_wday, &alrm->time);
>  
> -	gregorian_to_rockchip(&alrm->time);
> +	if (rk808_rtc->nov31_bug)
> +		gregorian_to_rockchip(&alrm->time);
> +
>  	alrm_data[0] = bin2bcd(alrm->time.tm_sec);
>  	alrm_data[1] = bin2bcd(alrm->time.tm_min);
>  	alrm_data[2] = bin2bcd(alrm->time.tm_hour);
> @@ -386,13 +397,24 @@ static int rk808_rtc_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  
>  	switch (rk808->variant) {
> +	case RK805_ID:
> +	case RK816_ID:
> +		rk808_rtc->creg = &rk808_creg;
> +		rk808_rtc->nov31_bug = false;
> +		break;
> +	case RK808_ID:
> +	case RK818_ID:
> +		rk808_rtc->creg = &rk808_creg;
> +		rk808_rtc->nov31_bug = true;
> +		break;
>  	case RK809_ID:
>  	case RK817_ID:
>  		rk808_rtc->creg = &rk817_creg;
> +		rk808_rtc->nov31_bug = false;
>  		break;
>  	default:
> -		rk808_rtc->creg = &rk808_creg;
> -		break;
> +		dev_err(&pdev->dev, "Unsupported RK8xx ID %lx\n", rk808->variant);

This message should be dropped, the code will never be reached.


-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
