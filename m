Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900812;
	b=mML60yE8JI92uyrmp/sObVF9KJJlCLfOgHga6v5rZEU44w+ZbujRoHe66AHv2tTirR/6
	 rGxx3GWtmoB/8O8q3gm0pZ38502wznxVOtExWntZhz265Thl71wD86Lw3HcuCHkGvfbxT
	 MgY2AI3Ce31c4JWrQpQj8LNsxITv1WccvbOPOfvdfFYiYWygIUarLTch1pnn7rYf50A5j
	 FtvywxlPSaLMDBVAPddIJ1DsmicKpEiMiyWByPSL8XOZ/7hFWj4pvjJpE2YE09j2IYjUy
	 ZsR2B3HMgewMPEWrBK3sbW9TyIinWulNOL300/osPDanRC2NVc4uHSt4wjQ0p3TxBTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900812;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=USZNqyXMBzPFZp8k4Q6RArLvpQVoD+PpseLTgiRHOhc=;
	b=TTd28ZgtXTCHzlW+BiHTZgXvOJn2CB4xOg3ZMBEyTvTCJm5+F4EOmXpNrOEyQcGPA+GZ
	 ZIqCHxrnT9D5rVkch8bu8JhdSh1pAfIrG2bUwGJPt3xDglhf6x0YvFor/kMy2PqwJa2AQ
	 /0VpJhDNPS1FJqQvCFTuoIPrsDpwaH6WqTxBXnmSInxpxgnxaB/w1A3cX4woSXQbWT8f/
	 RFEegBsG2Cv3kTsy4w0VlNwO1HJxTvP+eWEOhcPblPA/Mm+ntv/vFjTeFXYaQuGORXsDO
	 VJMCV8ZQwD/OJkwGPhDdCWDKcgHdMD2nJGnp8SW7vw66YwgmVkOPbQxMk6bqtdrjdGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d9pA13bw;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD337606A683
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 14:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD337606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=d9pA13bw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B46E94E405EE;
	Sat,  2 Jan 2027 14:40:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76DF6608CC;
	Sat,  2 Jan 2027 14:40:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 36AE21155006C;
	Sat, 02 Jan 2027 15:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798900808; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=USZNqyXMBzPFZp8k4Q6RArLvpQVoD+PpseLTgiRHOhc=;
	b=d9pA13bwhJX6y+9pqp6puqkfZWVRphQqYt8czyQuj264EmxnwtrHEeS/sLzGAUMrNZZ2wE
	+W93sPi4fJ66nPp67klpPbZNgLa1UtXI+Fd32O66O0E6bmlYnfrYQifu5lKBgAwywGh8DR
	b1hNRR0K1wLo6jN1oZwCC251qHg3y2wFhzjZGArgF0KZLR/rs/oH5TU8RImsYxKRVEs616
	NWd6zsLOyD/VLINSrV0bKsdNXZnMMo1BjzCJcCh7Fkb0oEFX3wjuHFa6tW3j6pbE7SPUDq
	W1isTB9TPppv5HSA6PqdaL15Tu77DEqy3uOWrychLbXaiE4lkAbK20w/8N2Iaw==
Date: Sat, 2 Jan 2027 15:40:04 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Karp Arabachyan <karpacho8@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rtc: mt6397: Add alarm_irq_enable()
Message-ID: <179890079812.3124083.4926849256480444412.b4-ty@b4>
References: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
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
In-Reply-To: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 15 Dec 2026 01:46:20 +0300, Karp Arabachyan wrote:
> The driver has no alarm_irq_enable() callback, so the RTC core cannot
> disable the alarm: writing 0 to wakealarm, the RTC_AIE_OFF ioctl and
> the removal of the last RTC timer all leave the alarm armed in the
> PMIC, and a cancelled alarm still fires.
> 
> Add the callback. It sets or clears the one-shot alarm interrupt
> enable bits and commits them with the write trigger, as
> mtk_rtc_set_alarm() does.
> 
> [...]

Applied, thanks!

[1/1] rtc: mt6397: Add alarm_irq_enable()
      https://git.kernel.org/abelloni/c/ac1cba58bfb8

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
