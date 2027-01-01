Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844691;
	b=azBM8LqlzvfxG3YS7ZLPU4wB8P9IparyrQGme/KBt5rjknBLzONQFrWgW+236hYQb8ji
	 4uouLV6ZMGhNTd3lL1FRSFRZZzRpFb8renDWHEv13FWg51amLaS+Q0Q5KTZjbdiBA3CyN
	 YahT9krr2iZ+uFaSm5u/LU9M1N6bh0Ft3YVEcq8xel+dDSr8i5TV1YUp5udI19Pvpr3BG
	 dCNhZdZxhLFvdBCqnOWSnVBCKDtzLF5qKVTkw/qG29YNndPcZi2816ouATWyl28wZNhMV
	 +Ba+xOFwFENrkeIB9S3SBQhJg25ck5x4fZKD3xet5wLQQ6U1uJXGGlpG0mz0OJCEdFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844691;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=tbUFjLRVw/RFPmbBhwVSp0xV1VHsLHybL0xhncROGpc=;
	b=BMzAxaEdS0+qHB4QTnxq2chP63RdLqUJsh8TrjPzypfW/8sULggsWK9TX6GGbCMal8IX
	 OprYIoCuLn/c2GUAXm8Kr9jylPdiTEK9YmOvHKMGFUG7HaUKwcKlJmTL8FzFGdmSbITUj
	 j2TK3XeHZWuRbbyn5E6HYbPc7A27nb00hJJDdEluoelGsmMzrM7W7QfrHqJXM/pGcBXDa
	 aHaTdn08i3ybB6SoLYGzsAeNF1xv9F9HzCJErXGpSw1kudyoJ0Em6SWzEPzSmAidq0QqW
	 kLC1BQdV1WycxnC/8qNwKcLUHSU/6Yt20hIppzoKKt4vJvsOczF7MGbg9KMAc7u4Beg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cjp09YSc;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D56606A31F;
	Fri,  1 Jan 2027 23:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Cjp09YSc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2886B1A03D6;
	Fri,  1 Jan 2027 23:04:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F1C1B608D0;
	Fri,  1 Jan 2027 23:04:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ACA7C1155006C;
	Sat, 02 Jan 2027 00:04:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844689; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=tbUFjLRVw/RFPmbBhwVSp0xV1VHsLHybL0xhncROGpc=;
	b=Cjp09YScmme8dIMDgssfsbzN6sMs8B4cMC49maL+H3bqJigMYVYcVXiiU1v3qNXtN0ttUX
	VeQYWHv3M8O59LvTb2IaXiA0gu6ETf5ufQ6ZZnRYZiKnbiXerBTUHUVOO9HsMSYVgJazlf
	DluhgHkPKHpAunxBuxq+SGUyMODDfpDcQDxAAKTB7HPslSH9ZGNbEge7tB2m7ClzsAJaZx
	cWbSrKRMJY1Lwa3ddcI0cI2X6k0wWPro8NiPlzrzIVZJY0e9ujvU+IVBHfCZZpjNCtpEio
	yQvvc82Qq+R+pgsryoenisuJ+WLTfsKn3Gic/W/n/RUYe7MMMwhdMLriO8iXhA==
Date: Sat, 2 Jan 2027 00:04:47 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Liu Dalin <liudalin@kylinsec.com.cn>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Deng Yingchao <dengyingchao@kylinsec.com.cn>,
	Qin Yungao <qinyungao@kylinsec.com.cn>,
	Luo Qiu <luoqiu@kylinsec.com.cn>
Subject: Re: [PATCH] rtc: rs5c372: add missing error code for unknown RTC type
Message-ID: <179884453872.3048436.15648752196758119959.b4-ty@b4>
References: <C18300C5767FC690+20260827015846.3314353-1-liudalin@kylinsec.com.cn>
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
In-Reply-To: <C18300C5767FC690+20260827015846.3314353-1-liudalin@kylinsec.com.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 27 Aug 2026 09:58:46 +0800, Liu Dalin wrote:
> In rs5c372_probe(), when an unknown RTC type is encountered in the
> switch default case, the local variable 'err' is still 0 from its
> initialization. The subsequent goto to the exit label then returns
> success, even though probe has failed.
> 
> Set err = -ENODEV before jumping to exit to properly report the
> failure to the caller.
> 
> [...]

Applied, thanks!

[1/1] rtc: rs5c372: add missing error code for unknown RTC type
      https://git.kernel.org/abelloni/c/feeae63749d0

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
