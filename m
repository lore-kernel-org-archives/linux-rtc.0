Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844593;
	b=Ip04BjJhn9iqsFt9nlWsZCE7zleWNHtDhdBEGPh02e25bk6aUGeN709kOybqAYhcJqQ3
	 lUBSlTp/WpYAeT81kF+CQqH1UolVdsc709DbdLs56sriNrqCv6k14stILfr4qT/59c5Qy
	 Tbf5LJJ44EooGqdqIb7e7ZG4RMSKjTCBEQhNaIFzPWJhkPykEQ1c42F4ERMNXC+3olYru
	 6jVngCMD5c2mFMS6VFAnAKxHOO6VpRU1lgijEleQ77+spSV8r4W/9bqGf/jo/gFV1VQo2
	 ziBrPx3aPC+vzszdEGT5C2+92nLYBiDAtoZKVkT3RJib7i/FstUNHqsYWD3BBz/5TQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844593;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=HhlnQfrN9ZIXMevMllguuhQBw4io4m57ZhYGk9muWJQ=;
	b=q+hwzcdGGh2WZibgNg39Yrmo8VO2bSaUUiVzf5V4ta8E5Pr1rG6evE+ai9C984Pz2SSD
	 Ur4VzFZ+IPxYCdEUrPdY5ug6mPWQC/VtlIEmXZSq3vU3I5F2Kce1HH/nxA3cCPrQNIQRs
	 QfsROXfaVFFIz5BQHOL9vowxAhy2YTg1sUQp4DbuFjg2pvBu1IrHFMBLnzecfDPNHysm9
	 ukgx74ZcKiWyUmwRp/Bwguol7KZA8hS3YJf1J+xuvbO15naP3KEc2gWgQsLcTOC6NW/76
	 SxSlg6orDhWxwcWBlk+210xI6Ntcs88Ssb2LINaxEJ6ut8EyqyV105B6ZltZWxE+SXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kM83PF3B;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2BF606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E2BF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kM83PF3B
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C799B1A03D6
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:03:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 94045608D0;
	Fri,  1 Jan 2027 23:03:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 773851155006C;
	Sat, 02 Jan 2027 00:03:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844590; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=HhlnQfrN9ZIXMevMllguuhQBw4io4m57ZhYGk9muWJQ=;
	b=kM83PF3BUGfHM1QdVAl72fOd+uzoE/t3Clau+0yiD2eUSRtcFGmxJQSie6O6+8vC8Jux7J
	5bR79a2By2IJylE01JRuyJ90Uwrnb6LJ3AcI8RTpkwMBeNtltvfTKNhFJTjbTB0b1HV9Cd
	xYwQ8cnMFEIvjtKrANYn3t+1l1R5mD2JsXe6M6PoXc1XuyBdLkQD5E5rxTsSgCse2mZtd0
	8duDfBu6Rjn3bDaAQS9ckW6UuR1A8wpSV/HCplRzMhY/DoSyGbOH9Dk1IfOuPY+rfsOVLA
	mYtsUlpkOKdvSqqJmHqw8lX71TDd8Q6AC0C2QeLrCvvYZGxFbpTU6zKkjiJVew==
Date: Sat, 2 Jan 2027 00:03:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Michael Ellerman <mpe@ellerman.id.au>,
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
	Thorsten Blum <blum@kernel.org>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] rtc: gamecube: Propagate address translation error
Message-ID: <179884453882.3048436.5687621194787921846.b4-ty@b4>
References: <20261109223902.84918-6-blum@kernel.org>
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
In-Reply-To: <20261109223902.84918-6-blum@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 09 Nov 2026 23:39:03 +0100, Thorsten Blum wrote:
> If of_address_to_resource() fails, propagate its error code instead of
> returning -1 from gamecube_rtc_read_offset_from_sram().

Applied, thanks!

[1/5] rtc: gamecube: Propagate address translation error
      https://git.kernel.org/abelloni/c/82d5484b5f57
[2/5] rtc: gamecube: Add missing newline to SRAM bias debug message
      https://git.kernel.org/abelloni/c/3fe4a5051652
[3/5] rtc: gamecube: Explain why fast_io is enabled
      https://git.kernel.org/abelloni/c/80805f9dc655
[4/5] rtc: gamecube: Use unsigned int for control0
      https://git.kernel.org/abelloni/c/4211b9b82f45
[5/5] rtc: gamecube: Use register definitions
      https://git.kernel.org/abelloni/c/38a10b6eac7b

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
