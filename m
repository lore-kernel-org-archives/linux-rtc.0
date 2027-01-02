Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898558;
	b=SrwRRyXgobrUKm1A5Kfx5FXNbXQHZTrCOziY+5EtJD7oIVTtBP9EtjdW+uQCOgxZCicM
	 +we5/FZgfJwxRypIvyiXGPL4O3WfNdaRv2Ow5mk5xYPZS2QBWy5JET+89DIxIbnoS8eJx
	 BZQXNKTiCEAsRbsG/qi9oSYUj+khlmNSNVngdo+TwsieWRMZO9VpGWgP+GPHBnU1IFeru
	 S3YtVlTqXn+SmQDKEzZX44B7pt8Vt/tsjZuy7nKf8/cmkWhYTEQ2c4hO4IXiqqBiF30l4
	 4ix/HT9lJ4K3fs2hBreS0qCiyhVFSbJlroD1tvYEDFjcRsOr4VPt9r4xaIAwnVWCd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898558;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=csUGPeupXnMwcXLipslspun92u2nf3il+otYTnhaBI8=;
	b=SzVR2yYmk2O6jBtNwg3WB+K2CMJ1MvS6ssom/YmskqAAT0yIp/kdhIwF42NfwY6lTSNi
	 v/vLNdLozL9L5CiStfhwIC6985VoTgYSsRpfaeaewQc+VlzSBj7d69Dg1ST79Am87cqLk
	 gHXD5WsASd2pmAdJNQKmDXbHc4+i3AlhAudhBojVj92ZV4+xgzaC6+/wcHRwbGtWjyfxG
	 UNRHFTaCvMl9y3u7QLs6PR+r62NJwEbAGEQrCo0wteNOZ7Or0aGs86uWssRNjhL+H98vK
	 HhSzi/BOeb80jQmT3Py8qO/nDb5tnFQle66Fl2YzGDqgh6d9TJqREj7Gef9J3QOfA5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="a/v9VFJe";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C82B606A687;
	Sat,  2 Jan 2027 14:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C82B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=a/v9VFJe
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CC1EAC63454;
	Sat,  2 Jan 2027 14:02:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C4E61608CC;
	Sat,  2 Jan 2027 14:02:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3523211550051;
	Sat, 02 Jan 2027 15:02:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798898553; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=csUGPeupXnMwcXLipslspun92u2nf3il+otYTnhaBI8=;
	b=a/v9VFJeDwxo4cIYEodBDCZh18DBVkucXEpFI9CbIoFvAaFsC6jjj7PZUwxY9JmN+1Yhyd
	w8MXU6gDspUqTYRkapDeFE9wqUW5J1InMP+NTf8K7sBXp8vVzzm3EOyy92iKswRwKR9s8h
	V9D4j3BZhiXALurSKkWHibGfyVRoIL2nRGdSuqSgOlnRa6UzKZ87VdhzUwpXajjWZBVph7
	Jw0N7cPkKf3e7XoMNZb9wW6ZpU08dBzkQcmV03gJa3VBk/OelY3m4RoJRz3xXwwrVqJeS/
	D8PMIlgXs/0vkcSmNFsUiruL/51wSDrcPubIfE4rkJM8nZXSgFsIksBlrf0gew==
Date: Sat, 2 Jan 2027 15:02:28 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: niu xiaolong <n482525715@163.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] rtc: rx8010: alarm fixes
Message-ID: <179889853077.3089357.8452290978397199887.b4-ty@b4>
References: <20261208014227.3891-1-n482525715@163.com>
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
In-Reply-To: <20261208014227.3891-1-n482525715@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 08 Dec 2026 09:42:24 +0800, niu xiaolong wrote:
> While bringing up RTC alarm on an RK3568 board with an RX8010SJ, I
> found the following problems in the alarm path of the driver:
> 
> 1. Since the regmap conversion, WADA is cleared instead of set, so the
>    day of the month written to ALWDAY is treated as a weekday mask.
> 2. The alarm has minute resolution, but the core is not told about it.
>    Once the stray 1 Hz update interrupt is removed, alarms with a
>    non-zero tm_sec would be lost.
> 3. Enabling the alarm also enables the update interrupt (UIE), so an
>    armed alarm causes an interrupt every second.
> 
> [...]

Applied, thanks!

[1/3] rtc: rx8010: select day-of-month alarm mode again
      https://git.kernel.org/abelloni/c/b1972af06c7c
[2/3] rtc: rx8010: report minute alarm resolution
      https://git.kernel.org/abelloni/c/f01bc65f59ae
[3/3] rtc: rx8010: don't enable the update interrupt for the alarm
      https://git.kernel.org/abelloni/c/32e01659aa54

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
