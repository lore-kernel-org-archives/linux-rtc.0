Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844655;
	b=JlML+jvfKxMPvP7qF0OxFTmgZ1iaNE/udn6aU2Pzn5YyH3Sm9ZH/GhFL9uRQNX8PoiCn
	 OpR1be1ATswDRbtRp2hsVt8JB9TUVpcp77ANF9JjJZSUoiH0mVn1SxuFoQPwGy0bOgTLa
	 T6x5vPoE+iXjVz3i7cphN74MmujazFVViBNUMGTX8NNvtdwFdY66OJxOgodnQ5Ty2CvRf
	 bT976IitGAfH+NvF864A3/c7h82Su4peZEfos/qb8m/ffFAVDMPQourp2DdMc3sIuMpBx
	 t0tTrcXkSgTQt7fAaH/K9UYxGT4zwNRIxkGs4NYHTGCgcT38K4uXH84g1Xnz6LtjiIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844655;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=oilWhhERllQUsJRB1I+dFtoyF9aHjtPbiFiD4GQiHgTXDeUuIYwsu9YwS/It2jOElmSL
	 IGhxwUmandgSGxjXMgx+H86yIfZLoF8ZsFeweJnHR47NPaVCVz+Av1mi2DLNutfleDVpO
	 UlHH2sfyNfx8ZmWZkNylQZKeRO7RQCWQle7Jle0kzfCXzauWnv1qMr9rcU+xpbOrkrAVP
	 6m7i9lhW4IgSh+9WT2gGbGTAJuNg0Z9K36TjVdzaNKX5L3wrpiXgDuo108JNa7YwnL63h
	 2MWVSjZD+ASDJdKzT88AOo31Mw8UqssxcHLKaxQHg0NDqOrJAuv0V9UCLu/6Iq759Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA1B606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FA1B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jrs9PK3e
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C8AE34E4059C;
	Fri,  1 Jan 2027 23:04:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9CC7A608D0;
	Fri,  1 Jan 2027 23:04:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BA9F71155006C;
	Sat, 02 Jan 2027 00:04:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844653; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=AagSOThZw2iOo+JufFozU6OA5OBIHA6hSGQYHmvqcnk=;
	b=Jrs9PK3eVJxWC55MrCDgbM5CaJNLEOUHbtGx3H+3CDMsI2JHaoYcQ+M+Ot/ZWxJ873lk8S
	TrfZ1PqKbxDuc/+WP3DEuK6w0b2IlfN9sCVjkN6ZstZdJ/w3UGxQ28XxVuxKOzLjS9e0k/
	6R8dH6mqcOQIqNgLbLH7NPWwnFie5sRpDk+FHIA0TfXXaeDBucfsYyC/1PTc/I8Ajl6Ncz
	9MIJftwSmfhu4/6A0q4LcFCM5CG6QOtpLX2koYQXjWa1sqgW4uiD5+5T0m8QdDfynmBO0d
	u8/gqX/zIvbk0KE8scJ9mjljw2TcWJRrhYwD35oQEMi2qR3dHUh8CEQyTuLnWQ==
Date: Sat, 2 Jan 2027 00:04:09 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org, wim@linux-watchdog.org, linux@roeck-us.net,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] rtc: m41t93: fix missing subsystem dependencies
Message-ID: <179884453906.3048436.1990394980603963698.b4-ty@b4>
References: <20261130133853.87210-1-hppiscas@163.com>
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
In-Reply-To: <20261130133853.87210-1-hppiscas@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 30 Nov 2026 21:38:51 +0800, Pengpeng Hou wrote:
> The M41T93 driver creates an SPI regmap and, when WATCHDOG is enabled,
> registers with the watchdog core. Neither provider is selected by the RTC
> configuration.
> 
> Select the SPI backend first, then select the watchdog core conditionally
> without silently disabling the watchdog functionality.
> 
> [...]

Applied, thanks!

[1/2] rtc: m41t93: select REGMAP_SPI
      https://git.kernel.org/abelloni/c/37470489e87e
[2/2] rtc: m41t93: select the watchdog core when enabled
      https://git.kernel.org/abelloni/c/fb76f0d3e0b6

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
