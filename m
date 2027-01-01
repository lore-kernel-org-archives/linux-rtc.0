Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798846356;
	b=NUtbMI3NY/8lJ3BUaSZkQoFSygswHM7tMRK6qkiiut1KfY2aD+0YG3G4Bf3UKaRol4xl
	 SjW+00/Qwy5vHyNHmwe3lmZJfcRBkvaRxq3ipFNYlprHBNIRk7hANdGRAa4+j3v8sQsCU
	 dn+DBfaccXuZl1wZhjHV8THE0H/5anyQdhF8AtIlLKmB/B8E6rfxbSAPxWZHcFzqfSn5m
	 qwu6qz8Rv4wiqhzt43Q0bSj4+b9+5VNbrL1hDn/rrHkXBGUIE3dgZ8PwvbrQjbnkLLNXy
	 yVYctwTUr9URAsz66W3roN7lDQv6ngcNs78ddCIFf+is9KpOYCo0+xXv+nqkouEhYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846356;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=f4PpSev6tsyKLwyv2YcC1h0MatSqf0BQi+Xl4q69Yew=;
	b=z0e7cyqYwAm35TTmo4vK9bZ15VO9wFyjbMTPpLZ9aPtWuRzD9qVUYHQ+6tsn5mk30AhI
	 /ahqENdgCYKcSzSchMHLZzzeIgabTblnwFi9EvN6D5BIF9B9aNP9DTh6Fsem36RweKmGz
	 c/7LxaRFBhT5Sj/tFD9sG3nfDUn2DLDFUJEnOJGzI+bveyjyub0CsW1PK3fjqEeXUeGtJ
	 qgob1jt/K0b+XlbZGl/j9JLh8ZgB7pWTL7hMFrtH0g1X+hBio16dRIMgqqI83dIml8TYn
	 Ny8d7wbLx12xcw0o8wc8y9uIHs/TTAY5a+v5IzMqFHE25lDdhlJ/lRt6irgEPGiqfwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tmilL2ES;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54979606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54979606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tmilL2ES
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A7CF1C6344B;
	Fri,  1 Jan 2027 23:32:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8F5F0608D0;
	Fri,  1 Jan 2027 23:32:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 159BA11550051;
	Sat, 02 Jan 2027 00:32:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798846353; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=f4PpSev6tsyKLwyv2YcC1h0MatSqf0BQi+Xl4q69Yew=;
	b=tmilL2ESls7oT7WBgKA48bVWa4hkDxKtf7PexCnBt4hqtGOe90WxwdPpMy0HArXsYHarnK
	Masx4rU9J+IoE7IXt7Owgr9KJokZh/F2U6D7cohLnowA1y+XICG+w92LUQdImU4kG0ZkHu
	X/AijPA3DYOGmIXsbcnnfs5rBfBUL77eUViVkluuqzv0V5auiEDH74HflaPtKpsYgllnwE
	T6hNnkuiGJCtDauAhcnDK15767+soILF3OcVMVjjDZUtuuLABGopYQJ/QMYLUTUFAk2LGD
	BpUieKzlyXZIQ/7R21aWFPF8bRTNh3rP4FdGsi/Ur7DTUH7dzCHdG4a/+KD2Dg==
Date: Sat, 2 Jan 2027 00:32:32 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: =?iso-8859-1?Q?T=F3th_J=E1nos?= <gomba007@gmail.com>,
	Bence =?iso-8859-1?B?Q3Pza+Fz?= <bence98@sch.bme.hu>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-rtc@vger.kernel.org
Subject: Re: [PATCH] rtc: sd2405al: Fix BCD encoding of the month
Message-ID: <179884633933.3057784.1096952494707903499.b4-ty@b4>
References: <20261124134110.237481-2-blum@kernel.org>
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
In-Reply-To: <20261124134110.237481-2-blum@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 24 Nov 2026 14:41:11 +0100, Thorsten Blum wrote:
> The SD2405AL expects a one-based month encoded as BCD, while tm_mon is
> zero-based. Adding 1 after converting tm_mon to BCD incorrectly encodes
> October as 0x0a instead of 0x10.
> 
> Add 1 to tm_mon before converting it to BCD.
> 
> 
> [...]

Applied, thanks!

[1/1] rtc: sd2405al: Fix BCD encoding of the month
      https://git.kernel.org/abelloni/c/05c0e2cac0f3

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
