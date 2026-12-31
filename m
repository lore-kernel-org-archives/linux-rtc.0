Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746625;
	b=Vo2X9ePq/j5q47bvFQnumAj2E3676pJZHpgoNVzzikLH1wSAzSUuJ1LgEOKVATn4j6xw
	 MDopr/4YTUSpZ+cWF0vWi8Rrie93FcX7MDp4Cz/NIC/TUSvyNbEsX/u34wa1/3+kAQ7r+
	 UBWGC/6L94/j1yZg9l1NpaBnUZOPLi8vrfSrBM1ipjKN40uCl0+uyolozTSh4JOx2FbyA
	 UtkW6L1SP+Vxd/ocf+crcQBdIKS43vfQ7+PL2BOOdowHS7uk9vTtpWZSO5XXTSkHtoiYq
	 Ljc3VjA1eXqRFViMxpv8wj11tcmN/ZyVHVmtlJfrpnySmlteuC/LoTwTVcPkJb/48ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746625;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-Id:In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam_score:X-Spam_bar;
	bh=TWe4CGrvbaRzfYXnunh+yj9Qs3xPiaPz0NyP/lH5Nic=;
	b=O54cMyFzG6Qu3yufB61JawT7CCSfab8HP6R8FWgST+x9Aa5JQgESTnv4Rl6NeMMua8CH
	 ++wIss05w++W8hIYQvcEUagJCg35b/IWkIZadgh56TmTuSpfgIPJmXfDeq0S4snVFXNB6
	 /BQnPiZ6nl2hJRaI5QXPasKxppIbvJX5+ief6hEbYskMDllQyLpTQYPidedAF6UumQ7Uv
	 SWq4mWLNURqOIjoCd8SaEbSvRxhE8bCLbvweXNkjQrWoA8CumCfdgkF4qsZwPRWdnduei
	 YjsYvEUk7zr48lumTWLijoPBKN71V0rJ+wmaUqkFKtrt/g5XPtxIhe30FVtG3lKZipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=LqiKD4WM;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBC5606A31F;
	Thu, 31 Dec 2026 19:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=LqiKD4WM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:Mime-Version:Message-Id:Subject:Cc:
	To:From:Date:subject:date:message-id:reply-to;
	bh=TWe4CGrvbaRzfYXnunh+yj9Qs3xPiaPz0NyP/lH5Nic=; b=LqiKD4WM8z2RNo6d3Dlgi9jvFN
	ow/3YuSqbO1z+0VPyALjsKiBjUmlKL7vfktZwZsf7JxNoxL9I1lqWO79QGK8cNWfEq10E1iFnM3Il
	Pypvi40o3jEheqHvcLmaPwdmgftncALFJZ7kBac4N0XBZJFOVHZlaCKa8MM39sRLDvfs=;
Received: from modemcable061.19-161-184.mc.videotron.ca ([184.161.19.61] helo=debian-acer)
	by mail.hugovil.com with esmtpa (Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xjLV2-000000004Xq-0rD0;
	Thu, 31 Dec 2026 14:07:44 -0500
Date: Thu, 31 Dec 2026 14:07:43 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
 bruno.thomsen@gmail.com, giampiero@sferalabs.cc, p.rosenberger@kunbus.com,
 antonio@amsobr.com, Hugo Villeneuve <hvilleneuve@dimonoff.com>
Subject: Re: [PATCH 0/4] rtc: pcf2127: add support for battery low voltage
 detection
Message-Id: <20261231140743.f7924e68c84b712b9206a7f6@hugovil.com>
In-Reply-To: <179850444180.2685085.13963098161459381260.b4-ty@b4>
References: <20260311200237.3531981-1-hugo@hugovil.com>
	<179850444180.2685085.13963098161459381260.b4-ty@b4>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam_score: -2.0
X-Spam_bar: --

On Tue, 29 Dec 2026 01:35:37 +0100
Alexandre Belloni <alexandre.belloni@bootlin.com> wrote:

> On Wed, 11 Mar 2026 16:02:26 -0400, Hugo Villeneuve wrote:
> > From: Hugo Villeneuve <hvilleneuve@dimonoff.com>
> > 
> > Hello,
> > this patch series adds support for battery low voltage detection configuration
> > for RTC devicesm, with specifc changes targeted at the pcf2127/2131 devices.
> > 
> > The origin of this patch goes back to the initial commit to add support for the
> > PCF2131 device. On the PCF2131, the battery low voltage detection is disabled by
> > default at the hardware level, contrary to the PCF2127 where it is enabled by
> > default. Because of that, a lot of people are stuck with a PCF2131 RTC device
> > using a battery backup, but unable to use it!
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/4] rtc: pcf2127: remove redundant break statement in switch-case
>       https://git.kernel.org/abelloni/c/c6b661ce3327
> [2/4] rtc: pcf2127: add pcf2127_pwrmng_get/set
>       https://git.kernel.org/abelloni/c/6ecd6f0f5550
> [3/4] rtc: add battery low voltage detection feature
>       https://git.kernel.org/abelloni/c/e3e4ce2c49a3
> [4/4] rtc: pcf2127: support battery low voltage detection function
>       https://git.kernel.org/abelloni/c/d06168a93339
> 
> Best regards,

Thank you!

Hugo.
