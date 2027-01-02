Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900632;
	b=BxDbyIqSOLvKGGVwolDYiPWsSGcBP3T2uRlrJeWs5nElq28baBFv1cVFQmVuEiXyJpoj
	 qK6phnkn1JNTuHiKKD3PDhLVbERvbMkf6C+1dtERU+18AcXnfnWnOLrXSVAFTOr8gGvZM
	 bkDyv4LjfsZncq+AsLOlce1moeAiVjH7f6hfeBLqO3D5CGJY4HAwxuTivYVpHg/8/YAvz
	 Uz1exMn3kYrDINbyWvVPHkm5CxPgvSYs+TZjfugSLf0WoEnR6fegpnXyqWNcry9sMAv06
	 xPc22WS3RHtGRzylt14bdHIDQJjPrM4JLmmhg6aEZXirtzFnhvUm9Es2i5PcN2N5/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900632;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=Mva46u7yCya0ghfw2ny8AUBhINJRtlR/IaDXl0HiXg8=;
	b=nO+9V6sh+st9uiILkXw+/L+onv2LH+0J9iapaBmXYLB6+MI/jKo2XP4eLjshmiW8We0+
	 bFHljc0ueOpeEO5nGNmQDLdv9vplSEI0EEKcG2Bexs3hXvQHGUTfiV9WwcxtxF+ZaidVk
	 /vwiTFHXZpVdRA/a1W70c5xa/TyTRe0MlDTUJ36VZY2fN8HD/lOsPc4QGNhTlkdyA2g7V
	 dryPX5Bq6QgSSQkatmtUVEbU+nq/O0poBZavYwfPsVNGl2Kgi5GmepL9rsoYXqpdB4aDB
	 Aed70/w7/pb47E6QLKBgaIMRj1j89HkRHawXrEi6I+8KchvVmLn0cf20/Mr6d9jzJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zBoxFNFM;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9B0606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 14:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zBoxFNFM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A5156C63454;
	Sat,  2 Jan 2027 14:37:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B4673608CC;
	Sat,  2 Jan 2027 14:37:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7190511550051;
	Sat, 02 Jan 2027 15:37:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798900628; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=Mva46u7yCya0ghfw2ny8AUBhINJRtlR/IaDXl0HiXg8=;
	b=zBoxFNFMCvwlAlknZzOcaR0xE+A53DT76DJtZeRPJszRk+lUF+0pBJaVxunSQneDH8nVAO
	qKgrszc5Ipd7/TGSuT810Mb+G4g/ahSebo6qdOmXpgigvHagd9ITAsfG351TNPneAikI34
	DRn03BBrgixlE3Oq809voWp4tqIqzFfs3BUwL30ECoiBoKyFXAvsTxgZHDIssIpN2FL32P
	LD6IM6op218QT0/uOUos8Xvb82JMEGCht60/5+VTUFvJT3/n6+kblEg5+c9jewL/+eE5L9
	fVCZ346qf7yBW/VrmdTOTBQxt+OMUX7MsyzNdn1mfI8keRZ7QExbR2/bdZV1eA==
Date: Sat, 2 Jan 2027 15:37:05 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org
Subject: Re: [PATCH] rtc: ds1307: use IS_REACHABLE(CONFIG_WATCHDOG_CORE) for
 DS1388 watchdog
Message-ID: <179890061881.3122963.11629520836257477102.b4-ty@b4>
References: <179635076106.74470.3473459520065643348@163.com>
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
In-Reply-To: <179635076106.74470.3473459520065643348@163.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 04 Dec 2026 10:19:21 +0800, Pengpeng Hou wrote:
> The DS1388 watchdog operations and registration in the DS1307 driver are
> guarded by the built-in watchdog core symbol. They disappear when both
> the RTC driver and watchdog core are modules.
> 
> Make both guards test reachability. Keep the existing DS1388 model
> check.
> 
> [...]

Applied, thanks!

[1/1] rtc: ds1307: use IS_REACHABLE(CONFIG_WATCHDOG_CORE) for DS1388 watchdog
      https://git.kernel.org/abelloni/c/5291da6cd889

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
