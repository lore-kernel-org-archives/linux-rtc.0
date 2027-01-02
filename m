Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902682;
	b=PhJjFtEgp1XlmvHigVGjBpfVjMcH9J4R7rSdMhkQ0ibK6dkt5CzP+oxHH1KDEM5IRbPJ
	 JWDxOUjyMXPoFvyB3maNVQHIVmIKuxH1erTqZV49KJqArjPVuxy2jeWSR0h61yNHel7wS
	 E1vS3FWDVWes38PI9PKAUkc8hswJQ4nh8TTxhWKsNLtftF1qS4NIklG/N/IXR0hfs5YhQ
	 bsjlNUN0ot2ORGTnVgu4hMgrIR0ork5vBCGtEnJ7OcFt3UzVh7jtuS0TOTYnJRBNa9s+R
	 DReyZpAp7HQow0ggieB5VK9+/9wAi2zbFCf6QEEwQ5ohiBFXc3+HCMHIJl5mBDWOsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902682;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=RdUdFFDiDGy1GymbW0g01JebRQuS86d3kX3rH6f/YFU=;
	b=yG1o3JwIs9KF2xWIuEH+V642GyuB7ztJvAwpS/1FrF4q+Cmnu+T+GNlA8dc07hEmlLQw
	 LxqDPOmA9jAKZ8SFnx3TDzeENfB3Wnap0l9VvSWiiqH8rLn7t/+jRHNHxifI9arJZz+W7
	 5EN3VD/jsWhjGx+UuziNG9zzXnWESOoLemZtW62ad2PcuyCOubljUKvLyAYIMG0p7w04A
	 d+N/EAGDUHNliUy2ZnjpZJd31es44Hsx1VCOaNIUAA8hgYVPcT6BStLJT/9/Rlm1/YKZc
	 Z27RmnN2FMMyBF2mMZ3laY/oNuxsqMPf2bKtYELA6WGdhdpuPJmx0QzSXURpNwyL+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bEvs4Xpo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4596B606A31F;
	Sat,  2 Jan 2027 15:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4596B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bEvs4Xpo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6E09C4E405FE;
	Sat,  2 Jan 2027 15:11:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2CFAE608CC;
	Sat,  2 Jan 2027 15:11:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8EB0B11550051;
	Sat, 02 Jan 2027 16:11:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798902678; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=RdUdFFDiDGy1GymbW0g01JebRQuS86d3kX3rH6f/YFU=;
	b=bEvs4XpoEWsW8byizqXoZhMAHUKxRfKPJhhw7x5zerrK/B2zHp/QUMKlCN18rrXr0x76qd
	jAHN/3Om5PbA25dAhKW5bFVJ3LchCbQ+JCZessCEaBI1GAITCOwtab0RsrXGMMYbh9BGb1
	otuuiasQAn/39CSy1j1hYDEcu9x16UWzXUZ34jqtWHBguqBygJnQTL9XJuE517JqeVklrF
	15QoVjik1+e1mIt6kMl9RztvU9/zeUYV3kVMEObdqVUbDsS9JZhXK1JIqjHwr87cGLI80b
	2WUgeJkm1pVaCLrPHiGRurERJAdhQqG8vB3cReVOBQngE9YqX5fq2hcF2wYXGg==
Date: Sat, 2 Jan 2027 16:11:16 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Daniel Nagy via B4 Relay <devnull+andy1210.gmail.com@kernel.org>
Cc: linux-rtc@vger.kernel.org, Daniel Nagy <info@danielnagy.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: interface: Release the wakeup source when reading
 the time fails
Message-ID: <20270102151116b5fd3629@mail.local>
References: <20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com>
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
In-Reply-To: <20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On 02/01/2027 15:55:37+0100, Daniel Nagy via B4 Relay wrote:
> From: Daniel Nagy <info@danielnagy.dev>
> 
> rtc_set_time(), rtc_update_irq() and rtc_timer_enqueue() take the wakeup
> source of the RTC with pm_stay_awake() and leave it to rtc_timer_do_work()
> to release it at its end. When reading the time fails there, the function
> returns early and the wakeup source stays active.
> 
> On a Microsoft Surface Duo 2 the firmware returns an error for the time of
> the EFI RTC. The wakeup source of rtc-efi was then active from boot on,
> which blocks every read of /sys/power/wakeup_count, so that a user space
> suspend daemon could not use it.
> 
> Release the wakeup source on that path, too.
> 
> The bug was found and the fix was written with the help of Claude, an AI
> coding assistant.
> 
> Fixes: e8ba8a2bc4f6 ("rtc: check if __rtc_read_time was successful in rtc_timer_do_work()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daniel Nagy <info@danielnagy.dev>
> ---
> Tested on a Microsoft Surface Duo 2 with v7.3.4. On linux-next this is
> build-tested only.
> ---
>  drivers/rtc/interface.c | 2 ++
>  1 file changed, 2 insertions(+)
> 


I believe this is a duplicate of https://git.kernel.org/pub/scm/linux/kernel/git/abelloni/linux.git/commit/?h=rtc-next&id=d14cfe449a71954bc146314a92debd0c348a361d

> diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
> index 96626f806..59fbbafb0 100644
> --- a/drivers/rtc/interface.c
> +++ b/drivers/rtc/interface.c
> @@ -980,6 +980,8 @@ void rtc_timer_do_work(struct work_struct *work)
>  again:
>  	err = __rtc_read_time(rtc, &tm);
>  	if (err) {
> +		/* the callers' pm_stay_awake() must not be left active */
> +		pm_relax(rtc->dev.parent);
>  		mutex_unlock(&rtc->ops_lock);
>  		return;
>  	}
> 
> ---
> base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
> change-id: 20270102-rtc-wakeup-source-1605fdb4e92d
> 
> Best regards,
> --  
> Daniel Nagy <andy1210@gmail.com>
> 
> 
> 

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
