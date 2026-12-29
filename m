Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504505;
	b=c2Q3XMER6acnBGVbU3ikSXl8z2iAA5HdXMerDgE6N+2XJpzr+k/WZxAY3j6E0wZNMwmX
	 Xy06MszdJCzWxlpfL9cRLKRn8eE+vAt/HEYVcFpFTS3edgXR6/AudpTHSKk8KVz4YKM1h
	 KlqTtwzH94OOARERcFHJQsc37qTNZPYGUUS/TLrAe97j3pJTseTAWKpHRELo6AlOEUxvh
	 i2uF5O+R/WnBspRPjLJsWTCpUOnBpnfFxR+3hjwKjS/cr99ipb51SkcgF5FWOERCzPEv/
	 6DX1GFJNwGz4xpPhA0Et0VPm7gW3YBr5D/NGAISx8sGlo/s21khWAAXwsk5oaffhNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504505;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=HcMUe8f/Fq2l02LHOfajPUwD0ltx4wFYbV/UAO6sdY0Cd6/NNd+wbuIEDWGKDK5vfM4d
	 LDmDEEjXMaSZcyxfD3HZ5+Gdx2EZjiipOA2zocBZvnxtn5lOE0fNCganmlXwv2Jm6XZFD
	 t4bWMlozfClKkVQeJJUuKw06dlS5F6Omu+OlA3UwegvJSEALa6HW67NgF15odvytxLgqT
	 k/iMVh8DUT0eCFLe1ha2JaAD9MH4IT+Tfy8A5mUQihxMxf28xGYEWwZfjJNH2vYjGsosD
	 nrUfDVOkRKaArK0X8jp1PMfRfIZIMDwJJhRy0ilUTNGcpEgj6ZeLJ3d5bQ3TXStbpFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6ED606A684
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 00:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6ED606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2KdwbsEV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 15C9A4E41B15;
	Tue, 29 Dec 2026 00:35:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D4367608A6;
	Tue, 29 Dec 2026 00:35:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9D27111550051;
	Tue, 29 Dec 2026 01:34:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504502; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=FG8fL7ZiD5h/dlfN0eM0YzsDvr9gWw3jApkgVmeu8aQ=;
	b=2KdwbsEVuR4SC4e5SQzwh3B6VIgoVpdqGJEv3T2Qk0y3xm7kzbbBYigWU4dDvzqdPE2q30
	ziKHhqcMxIbfMOVB0tqBVZDZ6Oz/LrbZZbZ6DNa5+3Q2ZufwASJ40MxqUNXEWFHihmazOI
	skpIZmknAE/4zPcksfakGc6rJuJTKkvsCz7ubbxSq0cb1a434OhP1JAdptXhFYXwFHrj2U
	BgAl6Mj8/TebsYRF9hwP1yaPUQxE2mWuXyCh720wMMBCzADB1ZecmtQgqYann6ziUpbeHE
	z+N6XhOCfwBu0pTZbddq1PrGpqNjDA8tR+cydIdN4NWc54HW145KMU588R+FaA==
Date: Tue, 29 Dec 2026 01:34:59 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-rtc@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: mxc_v2: fix clk enable-count underflow warning in
 remove()
Message-ID: <179850444193.2685085.290342511370898065.b4-ty@b4>
References: <20260914132505.2356970-1-congnt264@gmail.com>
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
In-Reply-To: <20260914132505.2356970-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 14 Sep 2026 20:25:05 +0700, Cong Nguyen wrote:
> After probe, pdata->clk is left prepared but disabled -- every RTC
> callback enables/disables it transiently around register access.
> mxc_rtc_remove() calls clk_disable_unprepare(), which disables it
> again and hits clk_core_disable()'s "already disabled" WARN().
> 
> Use plain clk_unprepare() instead, matching the probe-failure paths
> which already do this correctly.
> 
> [...]

Applied, thanks!

[1/1] rtc: mxc_v2: fix clk enable-count underflow warning in remove()
      https://git.kernel.org/abelloni/c/17d76ce69b70

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
