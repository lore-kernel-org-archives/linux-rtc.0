Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504542;
	b=N5M+FKsshmEgMwDp79Rvk/xGC8M0rrIrd8NyRcSF4BIA6DDSY8LbFyEdxK96pfFrSbaF
	 Drdponrq9UjDQKShP4GbVCxeE2mT0IWb1j3LYunZEAIyIs6ENiqIvYxSgi2cAal9xqHnB
	 oo3+jAdTePHnY227KLgcBUyzplp7cL4XIPvxqTN2MXuVyuua9TkT96DWN4CVPumWNUb5a
	 c2s55it8sZG75erQnjrrxAsvCYpjJQZXHiltBXLyIqlyJ8SsjAr/+iVafa5K87f/euldZ
	 x20aKTfnKfb8YHMKmMwBAEXmHqT/eHxlE/tFXViCiICdLi5TQSOlas5rfpsyNIU5NxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504542;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ne9flb4j7k8JEXVATHKmgAx/bQusBvFdCAsQSMYX6aM=;
	b=qLW7+wcUdeHd747C8dM2zc2rk7Ey1FLS+0HcpYfTYg/PEj3CycdS+lh0blu3VByse3ai
	 OFjA9qQX5VUy8wUBcIUQVC8Y7H+ylemQ9L6/Mh2pxRe3NKeuvxNO4gVm6YqIOAeQ1Z0kh
	 UklO/qIAur+DOnndJhDbeKY4bhiqscN1t5H2hhJoEP16zZm1LIaLgaMDFO3KtLuVw+V8a
	 V1/5H0wKihXlqM735WYaTX9h1xQPqvESVVMI4kV9dwCv56CNhywpxbsTQzA2t4TTEhSki
	 RkxrmghF49QqUDlFytuCv2xczDPM5j4+9tH0tqHB15WQZcMIGlR5xjHRQrG5PbJyKZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="AUq9G/HA";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8A8606A31F
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AUq9G/HA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C8BFAC12D6B;
	Tue, 29 Dec 2026 00:35:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 69184608A6;
	Tue, 29 Dec 2026 00:35:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3B1CE11550051;
	Tue, 29 Dec 2026 01:35:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504539; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=ne9flb4j7k8JEXVATHKmgAx/bQusBvFdCAsQSMYX6aM=;
	b=AUq9G/HAZwQN6IZGn2igeAk6WR5CfDW2FH4QKvziY2Lu2S4N5ddqlKAkLEpxq5xyCw8mpL
	0DQMc8gIA9J/rzn6vvENWByvRJsV8myiMyXHTVAFUT4c74LGxFQlcUftd5D9jYsxEpCgF8
	n+qK4pMmz6CNo0btYa/bQFuQ3AJNHwjyjmDHAU74jrGXhfpRC2DLbWXfLGW4xyyrJESa8e
	/tUNulMTJidb9DP4hUR/7uOIAJ95EHr/Idyw1mzJKxVDs0HYo0zRooSMby47gmiSFatili
	txPuQi7g3Std5M3eIKxsDUzXUMUJrQyGC8yTSTV7+N5iOdqHA1vnUH3AEoOGgg==
Date: Tue, 29 Dec 2026 01:35:37 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	bruno.thomsen@gmail.com, giampiero@sferalabs.cc,
	p.rosenberger@kunbus.com, antonio@amsobr.com,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>
Subject: Re: [PATCH 0/4] rtc: pcf2127: add support for battery low voltage
 detection
Message-ID: <179850444180.2685085.13963098161459381260.b4-ty@b4>
References: <20260311200237.3531981-1-hugo@hugovil.com>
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
In-Reply-To: <20260311200237.3531981-1-hugo@hugovil.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 11 Mar 2026 16:02:26 -0400, Hugo Villeneuve wrote:
> From: Hugo Villeneuve <hvilleneuve@dimonoff.com>
> 
> Hello,
> this patch series adds support for battery low voltage detection configuration
> for RTC devicesm, with specifc changes targeted at the pcf2127/2131 devices.
> 
> The origin of this patch goes back to the initial commit to add support for the
> PCF2131 device. On the PCF2131, the battery low voltage detection is disabled by
> default at the hardware level, contrary to the PCF2127 where it is enabled by
> default. Because of that, a lot of people are stuck with a PCF2131 RTC device
> using a battery backup, but unable to use it!
> 
> [...]

Applied, thanks!

[1/4] rtc: pcf2127: remove redundant break statement in switch-case
      https://git.kernel.org/abelloni/c/c6b661ce3327
[2/4] rtc: pcf2127: add pcf2127_pwrmng_get/set
      https://git.kernel.org/abelloni/c/6ecd6f0f5550
[3/4] rtc: add battery low voltage detection feature
      https://git.kernel.org/abelloni/c/e3e4ce2c49a3
[4/4] rtc: pcf2127: support battery low voltage detection function
      https://git.kernel.org/abelloni/c/d06168a93339

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
