Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901784;
	b=Gx6EtacACWiXDWWDxaNkIKel/Nsw1syRGR/R6PqPt169Hf6v7quU2X6Cspf0Iu2RD3uj
	 Q/uiVL+KQeRp43DeiLMF6/SBMePDBFQh8AOdif8KF0+1YaXlr0za6dQwy4sSWGeX7zeyW
	 jGw1zqgD+1p78s0FV8bisbp0UhpINddaQ1IRc2w0QwzgBZr0zMLTvNTdQjlrqAmkj84Ya
	 fai66yjlC0GiIlbSDlVcBM/UZJDHRNNTS7ntP3UqRBLPOnZ2IWMUYQoxrL58mLiGkmE9k
	 TZQf4Uy+dUP1wrh3aZ0+toyLme606Dl4HptIk1lAmE3VCwE8LoAIIEaAp8Z7k/vInxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901784;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=DB9lN6UgKVdejBIJO6tQvK4tFQktgMvmRPcUtQgbE5A=;
	b=k9Go5DD1P3L4duPJKVCs1P2YQNHYZDvkr7mEBRnFHBcImCFtfIzApBH3ufYNfLgGUQJX
	 GaljnR7EuB9CgjZpXNXs2WiQ7NZjgqLKpoGXu9U5JCggU7Bo6uR+QsoqpdlISfrv7STpK
	 3mSqtyNYm01SOoiXBPOepJD90ebzFPgJEr5upF26JSwa2W/wlCIuqJjAn1MVHTelPOW9U
	 v4N8V19P0qPtaxR3JObTnQn/IdEKrmChNq+QHJbKzrAO8VdQRJynEdGwD4Bwjl5umZvVR
	 z1eOYEIBr1o4gQCkyATb3ZgGeMUglTx+izjJ7D3Aq8v1+oD6QNtt9VYddfBo5ugWBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FfOSMxfx;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3B5606A31F;
	Sat,  2 Jan 2027 14:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FfOSMxfx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CFAC64E405FE;
	Sat,  2 Jan 2027 14:56:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EBE5608CC;
	Sat,  2 Jan 2027 14:56:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8CF8811550051;
	Sat, 02 Jan 2027 15:56:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798901781; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=DB9lN6UgKVdejBIJO6tQvK4tFQktgMvmRPcUtQgbE5A=;
	b=FfOSMxfxySVhLp/iqqAmrw/c+II1/HKsPnoADf0egu0Bo/gvhSoK6M0hr8tVZikEUbfWCw
	9nndeeK6vx8zMJFdOAKlLk9ETiylUcAaXFYFa4ZekDqmGTA6uuQpDRK7fb5TChbYM6RMgU
	8BmCi6ILZwwZ8YDaHlIX350ZJHsx7p9qZHjMvHO2Zatr2cz4n8r8GWNL0p7eIOZ77s0wpw
	MdI4YMgu4O8OP5NenEvpedXEK1Tdb1fgtku4szpU4ppwuaVeO0GmivPUq4xo3G0yzxrPY/
	q+PNxM5XBunuS6jbJztyJNvgAiAfPnCaqWbbBOfHJmYQsPprOurXmumZtI3rrQ==
Date: Sat, 2 Jan 2027 15:56:19 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: interface: fix wakeup source leak in
 rtc_timer_do_work()
Message-ID: <179890175727.3129387.6238262457316861521.b4-ty@b4>
References: <20261112002125.24566-1-jesse.casco@gmail.com>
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
In-Reply-To: <20261112002125.24566-1-jesse.casco@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 11 Nov 2026 19:21:25 -0500, Jesse Casco wrote:
> rtc_update_irq(), rtc_set_time() and the -ETIME paths of
> rtc_timer_enqueue() and rtc_timer_remove() call pm_stay_awake() on the
> RTC parent device before scheduling rtc->irqwork, and
> rtc_timer_do_work() balances that with pm_relax() when it is done.
> 
> Since commit e8ba8a2bc4f6 ("rtc: check if __rtc_read_time was successful
> in rtc_timer_do_work()"), a failed time read returns early without
> calling pm_relax(). A single read error then leaves the wakeup source
> active, reads of /sys/power/wakeup_count block and suspend cannot
> proceed.
> 
> [...]

Applied, thanks!

[1/1] rtc: interface: fix wakeup source leak in rtc_timer_do_work()
      https://git.kernel.org/abelloni/c/d14cfe449a71

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
