Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598832;
	b=TS3Rd9OesvzFUQiq/7L8aArfsTA3Baun8gNEAWe+3CACXHmIj7KZoBLGjbs+2kXg4B1r
	 SBv4f0sPWsP8SWokjNTybyADZbZWtd0O6PcGio0ODLZ+cNra7s29AcxtMImFypCzH0m0f
	 iN46kD+RSY1BBSA0llRLnyoGYK1ivWmcpU0S7dH9gs51i426cYxJYeVsEEdvTMNZrdn4A
	 sMIWVAvRi9oWGJLJQ1s1GZTDVRt+afQDVuFz6nlRKCk1BFVZ5pGf4yj2BB0CERtp3MZit
	 nNdo2ydvlIH+KY97tbEzNlpZQULjmMQUuD6yQZ/wh5DZjDzO9Z9LoiBgd7pGfok8OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=NBuPKXt0laVJGOh1aSqA+6T6b/IUT69Fiw3sStz5Hus=;
	b=tKZQ4Yqa3Lqlh9VAaOKsxN9SrhzRQOWzQB6306UQixMGF7zDmhQ9ExCNXugjaFGPwzoH
	 Fv29s2xUudC9NJGnmOBO1T7z1fy5SXU/CXNq+uUF4Nsp2qhKFX9A+0EhejuoM9QZCeFUE
	 4iaT0/giVWo9re1PxQA6n5d+TQgVIWNEKCFh1xxFYpHAAOpPGAIQ9t0caxbLnqSl5C6D3
	 OT3mGtag+25EaQM//x3ukzmb2b5SAAV9iutNdVsQGiRxDEel5goCgMKy3BkfNVGfiqpXD
	 0onSDaETKACxIhaqFyiIlZnJfdbYMaAUzYUv3kMItpM7jd4YstjW/Z2DiXyhx2wNYbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUkWlXoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06974606A321;
	Sun,  6 Dec 2026 23:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUkWlXoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313AD1F0092B;
	Sun,  6 Dec 2026 23:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598831;
	bh=NBuPKXt0laVJGOh1aSqA+6T6b/IUT69Fiw3sStz5Hus=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PUkWlXohCj9t2zCcIfQulp8AS4FIa5k2ILcXtv1A5Q7BETu2QSzsDMYqNSaF/pHY8
	 dMuozmCTLU71Yxv/2F0sWgcYYXMOQVkOZFOZ7YcUYhng9ul7Y09o7HM5K1pRPC/pD8
	 nBGsvlx/yzsNH8JJHr6kxki3G6myokbA/xreoNX1nk+L5jruA9Qpl6RoKMdO97NsoJ
	 J08dt0Mf55hRFc20QCBbRZFtc3YCN2IksYw5WUlJcO2P7p0nNhUif8AA+A7WRQ9Pgi
	 G1Z0P572mITHifFrrgALH/E3XiWUEZYisT6+qiDmNYQbV7h/zhGyBKky4n6vx4wbjV
	 IU4FYMYWjeJ/w==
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
Subject: Re: [PATCH v2 5/8] alarmtimer: Keep an RTC per suspend state
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-5-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-5-b2c69721e489@iav.lv>
Date: Mon, 07 Dec 2026 00:13:48 +0100
Message-ID: <87cxrekno3.ffs@fw13>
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
>  struct rtc_wakeup {
> -	struct rtc_device	*rtc;
> +	struct rtc_device	*rtc[PM_SUSPEND_MAX];

  rtcs[PM...]

>  static int alarmtimer_rtc_add_device(struct device *dev)
>  {
>  	struct rtc_device *rtc = to_rtc_device(dev);
>  	struct platform_device *pdev;
> +	unsigned long states;
>  	int state;
>  
> -	if (wakeup_ctl.rtc)
> -		return -EBUSY;
> -
>  	if (!test_bit(RTC_FEATURE_ALARM, rtc->features))
>  		return -1;
>  	if (!device_may_wakeup(rtc->dev.parent))
>  		return -1;
>  
> +	/* The first RTC for a suspend state wakes the system from it */

This comment is confusing at best. Something like:

        Check whether the RTC wakes up from an unassigned suspend state

perhaps?
        
> +	states = alarmtimer_wakeup_states(rtc->dev.parent) & ~wakeup_ctl.assigned;
> +	if (!states)
> +		return -EBUSY;
> +
> @@ -255,11 +278,6 @@ static int alarmtimer_suspend(struct device *dev)
>  	int i, ret, type = 0;
>  	struct rtc_time tm;
>  
> -	rtc = READ_ONCE(wakeup_ctl.rtc);
> -	/* If we have no rtcdev, just return */
> -	if (!rtc)
> -		return 0;
> -

Why not keeping the quick check

        if (!alarm_has_rtcdev())
        	return 0;

and avoid the extra work for nothing?

>  	/* Find the soonest timer to expire, frozen clock_nanosleep() included */
>  	for (i = 0; i < ALARM_NUMTYPE; i++) {
>  		struct alarm_base *base = &alarm_bases[i];
> @@ -293,6 +311,13 @@ static int alarmtimer_suspend(struct device *dev)
>  	if (min == KTIME_MAX)
>  		return 0;
>  
> +	/* No RTC wakes the system from this state for the pending alarm */
> +	rtc = wakeup_ctl.rtc[(__force int)pm_suspend_target_state];

These force casts are completely pointless.
