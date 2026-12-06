Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598336;
	b=a0U0XJuPO83/57vjT9HOHrl2XBr8cX6oVDH1Pe10DmcXH0Q1vjjnYDNSw1Ntui7MazWD
	 gdqroR1LaBRssuKuk/CzoBsNVCFjhFrVb5hjkuQSj9MJqkq5SZe9ZLMKxjAA5yqsYu9gS
	 Ic2nED+Y+eoSsfxlEdjRYpaedEFSlEuSo1xT29tQHbFZPzzE1wdu+ddVHhLC4AtKqje1D
	 YgcNViMzLvP/yB+iUxLSGrOO7T3YtdwTiKNpNhIg/zlz1ZJRrBJ1GulyNsoi4rGd6BM5d
	 yPfJOMqnx2PdkA3mY9C2SEfceP7VNBp0Kuty7RQY1AZStm4lm57gWiqrXL9p17QrYag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=+BqBtdWos3Sl+/c2NqwK0wOQGBj1WSlxyEE4u+2t2UA=;
	b=r+K99JJdHZk+vQ5VNGLdt/gJ0Bfy/ed90pEIdslsNAhccxMTQdjsBjbmurEWKN4qT1ja
	 SHrpgcNT06rIHOl4BrPCo52oL1UHY/ZajuHcP3v3kgRgNciRfSdD4NJcKX7bAIqg8VwhN
	 +Mka3tRFGfH4wrFzcMHxk8t8ilRU6nowmB+Gwfwgi8cXal+nFsDz4JUe7OzHFQnLBkgqV
	 5FHryVPUYgD8hTlgEIXnuNVHyknptiP6p83opaXjOnELfSr2EVuIPHHWNVHXSO7mIv+Vm
	 Tw7+I+XZ/03poGA0B4bCcrNGDi9sOWfr5dYaQp9/Lsg9GsGQfMpdF5PO1OrB8xS3W9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3jifOw4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A747606BF69;
	Sun,  6 Dec 2026 23:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z3jifOw4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B67A1F00A2D;
	Sun,  6 Dec 2026 23:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598336;
	bh=+BqBtdWos3Sl+/c2NqwK0wOQGBj1WSlxyEE4u+2t2UA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Z3jifOw4MBB+EmoK0c0N7ABl63brl5YfSvqDFTFs66I7P496iZVCjXeWbYl4AK/qy
	 JoXtLahDdkOqW516IH7ryo1jPMYrXRopo9AojvbYC3QH7FkCdI99zFBVjv4gjPSZK0
	 GqFsYHYC4uKYj2OF1azhspmPkvfgZKOeeFbYvdBljxgu1eR0ClHov5Q/C0zbKs6Miv
	 rXs8JK86PuQL83IK+JBaqFBxI75P0DajoEIOgdA1lzd2E3Ts5MHYDGE3I//0vcLZhh
	 DGEur97HLYkMwYA5Ks/q998xrIGcZgzkcrF0+KT8Ft7XXbD/CdiKtnCJZWs+iyRgRG
	 KXODvZ94LLqvA==
From: Thomas Gleixner <tglx@kernel.org>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, John Stultz
 <jstultz@google.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Igor
 Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 4/8] alarmtimer: Register the platform device without
 a parent
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-4-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-4-b2c69721e489@iav.lv>
Date: Mon, 07 Dec 2026 00:05:32 +0100
Message-ID: <87fqwako1v.ffs@fw13>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Nov 16 2026 at 00:25, Igor Velkov via wrote:
>  
>  #ifdef CONFIG_RTC_CLASS
> +/* Suspend state names as in /sys/power/mem_sleep */
> +static const char * const alarmtimer_state_names[PM_SUSPEND_MAX] = {
> +	[PM_SUSPEND_TO_IDLE]	= "s2idle",
> +	[PM_SUSPEND_STANDBY]	= "shallow",
> +	[PM_SUSPEND_MEM]	= "deep",
> +};

Why has this to be copied from kernel/power/suspend.c? Just make the
array public there and avoid creating the link when CONFIG_SUSPEND=n.

The links are useless when suspend is disabled. No?

Actually the whole platform device along with the PM ops for the driver
are useless if SUSPEND=n. 

> +/* Bounds of suspend_state_t as integers for loops, bit masks and indices */
> +#define ALARMTIMER_STATE_MIN	((__force int)PM_SUSPEND_MIN)
> +#define ALARMTIMER_STATE_MAX	((__force int)PM_SUSPEND_MAX)

What's wrong with using the actual type for the iterator?

	for (suspend_state_t i = PM_SUSPEND_MIN; i < PM_SUSPEND_MAX; i++)
  
>  static int alarmtimer_rtc_add_device(struct device *dev)
>  {
>  	struct rtc_device *rtc = to_rtc_device(dev);
>  	struct platform_device *pdev;
> +	int state;
>  
>  	if (wakeup_ctl.rtc)
>  		return -EBUSY;
> @@ -96,22 +119,30 @@ static int alarmtimer_rtc_add_device(struct device *dev)
>  	if (!device_may_wakeup(rtc->dev.parent))
>  		return -1;
>  
> -	pdev = platform_device_register_data(dev, "alarmtimer",
> +	if (!try_module_get(rtc->owner))
> +		return -1;
> +
> +	pdev = platform_device_register_data(NULL, "alarmtimer",
>  					     PLATFORM_DEVID_AUTO, NULL, 0);
> -	if (IS_ERR(pdev))
> +	if (IS_ERR(pdev)) {
> +		module_put(rtc->owner);
>  		return PTR_ERR(pdev);
> -
> -	device_init_wakeup(&pdev->dev, true);
> -
> -	if (!try_module_get(rtc->owner)) {
> +	}
> +	/* Keep the device after the RTC in dpm_list, so it suspends first */
> +	if (!device_link_add(&pdev->dev, dev, DL_FLAG_STATELESS)) {
>  		platform_device_unregister(pdev);
> -		return -1;
> +		module_put(rtc->owner);
> +		return -ENODEV;
>  	}
> +	device_init_wakeup(&pdev->dev, true);
> +	wakeup_ctl.pdev = pdev;
>  
>  	WRITE_ONCE(wakeup_ctl.rtc, rtc);
>  	/* Hold a reference so it doesn't go away */
>  	get_device(dev);
>  
> +	for (state = ALARMTIMER_STATE_MIN; state < ALARMTIMER_STATE_MAX; state++)
> +		alarmtimer_link_state(state, dev);
>  	return 0;
>  }

Instead of cramming this all into this function, the whole pdev
management wants to be moved into a helper.

But it's going to go there due to the SUSPEND=n cleanup.

Thanks,

        tglx


