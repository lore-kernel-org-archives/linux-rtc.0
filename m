Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844713;
	b=QHF8DQJUjM9Jckdag6FS3C9rlGtSQ29BLs/FYKNma0eGFwXO6Tw9eHVsvZfe/6ifptVz
	 DA7U/y+SyPIzLBc11l8aGPSTlcC0pMZp9DoJtk66rndWeQQcLSr+58iJKjGxsZRE4zyXy
	 nmyfUWM06z09Xobb+LWyLjl5JRCMvsH+nKsDaxG7peNjz4yNlRBVBqJwveHKlDc8s2e4I
	 T47Mt95y90mUdjEMU6lPgdEkYtHsBdyht/ePRhiUwQE/XySOMqBVZI2oxYN+NBjEsF50Q
	 W6tA86rAZfPkn+I8e+stwOZUTDoLi5o42fpCjdTEr+0XjrZ/zjV/KV6Tiw4UzKUBpMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844713;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=LalxOaovsPk9DwoADtvGlMXXqUAcaazGTvr+c7cEXZA=;
	b=Pu0SZW+1vJ+KL3rTMOsbRos67IcrCmU1h9Mkuq8IWVr2vUepPb4ci7T1YxR8hhKE/UQ+
	 DZU50AeRvsouFdNIFEo/i+ZrB3IkG8oTA3u4SwgnL5MzA0v2/iKpu+94TCHDNotOF5U96
	 l8n6sU3157IUAfrpuOfdzCPoFM39+MqvA4DXKptwdMSKlmX6bmA+zDdoLZemzX1i1adGS
	 P7D9DrrAuToDzxvmaxsomV+kiprP1t2SVreVfU+ER1tCsnr0ZvFjii/QJlg5YxSsSO2t+
	 TxTirVHlg6c4mqcLQQEYvTEVLdF9yQgK/PZMFL90j8WWUdRyE20CCSKAN3w/HjY4t2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zM5SVByV;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76599606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76599606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=zM5SVByV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2E10F4E4059C;
	Fri,  1 Jan 2027 23:05:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFCE9608D0;
	Fri,  1 Jan 2027 23:05:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7C7C81155006D;
	Sat, 02 Jan 2027 00:05:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844710; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=LalxOaovsPk9DwoADtvGlMXXqUAcaazGTvr+c7cEXZA=;
	b=zM5SVByVTlxOJSx870fHW+ngrjMyOv3tul4RbGccNQ7J0UQ2ktfV/B5R9bPHG2Y0YtnM26
	yo4uDcEWOjZKxnhLUCTsOra6ytNGN5RThPItw7ORsmG++EfXitghfThWcerCiqiE0nRQWx
	JYnukg78Xh1DTnFeQub3mBYWK5u6YUU8+z9BlILqd1+Q3cbzp6E148r3QblTuMSutz0V7i
	d2P0KW0/QMUd93jdF4GBqXdkrdAxkTM6t+uCVsEO/u+rtZ4y8sW0/lThB80ZEHK1Djd33x
	uesYZkvs/6h+xzkVbEwd8d6i9b2eIre0OXE/XO4Mpss7JyjgO79227K2mx+WdQ==
Date: Sat, 2 Jan 2027 00:05:09 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Shuah Khan <shuah@kernel.org>, Wake Liu <wakel@google.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, linux-rtc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] selftests: rtc: Support harness test filtering and
 arguments
Message-ID: <179884453889.3048436.1858475945202313003.b4-ty@b4>
References: <20261110105158.975652-1-wakel@google.com>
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
In-Reply-To: <20261110105158.975652-1-wakel@google.com>
X-Last-TLS-Session-Version: TLSv1.3

On Tue, 10 Nov 2026 10:51:58 +0000, Wake Liu wrote:
> rtctest implements its own main() function with a rigid switch (argc)
> check that only accepts an optional single argument for the RTC device
> node path. This prevents kselftest_harness standard arguments from
> working properly:
> 
> 1. Passing filter options like -t <name> or -T <name> triggers a usage
>    error because argc is greater than 2.
> 2. Passing -l or -h causes rtctest to treat "-l" or "-h" as the device
>    node path and fail with access() errors before ever reaching the
>    harness argument checker.
> 
> [...]

Applied, thanks!

[1/1] selftests: rtc: Support harness test filtering and arguments
      https://git.kernel.org/abelloni/c/05b26dd3dd0e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
