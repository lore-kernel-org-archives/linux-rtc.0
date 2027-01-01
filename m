Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844705;
	b=0hI4asU7so6EfdjG9PZ/zFPh7Q1H3737QQHw4R7FhgStERp08OuvjUmfQGosRAXehHqt
	 I01sq0fVh0SdNxbdwqG05CUqeGJaJ7oz173rGnq29gnjKegmGntRzy225KuUty3gtEeFn
	 X8yXNNnVu5EJsJy07gPAKfvUk4PO5n6xT37Spvf/Hi4rwYN12+oS19SiVLWlAYNHpuI6s
	 /pKq6JDQezCa9/a6RE4qjVZ3Q/zvPPEyS6GgESwlxftdZMIdJFURoICePWTUTJ5pcIzCe
	 H/gLkSb6wTJgmPOzb1Rws2QGkAomNTy1/zhBSU/RT4sOzdn0ItTH9bApUuZTMZUMPgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844705;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=pvOpu/t49hdHVhwnpxzTavs7dZeqvmpkPTsT9CKunik=;
	b=oQQXU0qZ9ryHMcLznLGw6dtvkHIey0vSMszhatXywd71+tWlOiNTmjZGpMQ0R1W/mMNo
	 Oq0iKM1PN6mDL9lCLIcfgqNwBDiGcmhxleQrh8/YfhWIDxWgdZYUNpybFI9EMhxle9NG2
	 joE6+uv0mpRrzEFMdTAWOLsarrMS/jqsrz6QE6jbbfKK/FFcW1mCIPVYNeL60NEeMhHPZ
	 zwSXqIVg6Ulo+8/jHJ4Rhrs7zX6M6f+IzPTxwi2JSXgKmzUK5sHUG0ntu/EP6B9fZFUJP
	 F4HrRUddyGolv1tTnoMR/+hzQ0CSDSIpGzyZM2cZJB2/PhoqRU3JDn2u8Ki6qDPCXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OPLAj3ho;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2024606A686;
	Fri,  1 Jan 2027 23:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2024606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OPLAj3ho
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A1DBD4E4059C;
	Fri,  1 Jan 2027 23:05:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5091F608D0;
	Fri,  1 Jan 2027 23:05:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C0FEE1155006C;
	Sat, 02 Jan 2027 00:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844702; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=pvOpu/t49hdHVhwnpxzTavs7dZeqvmpkPTsT9CKunik=;
	b=OPLAj3hoNJs3xxHDpnJE/wmnPpUFzvAX/7Rxeli41PC0wBbjgqjIDwXVZD59cvFBdCZeMV
	bxYLVf61Q5B3Mv1oXfPdhFgOBqWd6vEo982UIYSNPRaxZc1n8FxrHe7oEjN7kHUfUGcbr5
	H8zRHoo5dxnN3HZ0pW+hdO2O29rf/7XBc/6A5AGC9iw8YMVqlsOdd51u+/lKwqiZipZJEW
	QEt0b1oW/+HeCvZojJoV0dsoE1I0oNxQlxcr9i4n0toDDu4k++c8TdS4odzzDoP3zWvC5p
	1CARTH9XTnXWPN7YawpfyCMMMYRlgexF2/jDmRd36123gaokazD4Z6YVNvVFPg==
Date: Sat, 2 Jan 2027 00:05:00 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, Rosen Penev <rosenp@gmail.com>
Cc: Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ftrtc010: use devm_platform_ioremap_resource()
Message-ID: <179884453875.3048436.9719460758886055692.b4-ty@b4>
References: <20261004220258.401706-1-rosenp@gmail.com>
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
In-Reply-To: <20261004220258.401706-1-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 04 Oct 2026 15:02:58 -0700, Rosen Penev wrote:
> Replace the open-coded platform_get_resource() plus devm_ioremap()
> sequence with devm_platform_ioremap_resource(), and propagate its
> ERR_PTR() directly.
> 
> This also reserves the MMIO region. The only user, gemini.dtsi,
> describes a single 0x100 window at 0x45000000 that no other node
> overlaps, so this introduces no conflict.
> 
> [...]

Applied, thanks!

[1/1] rtc: ftrtc010: use devm_platform_ioremap_resource()
      https://git.kernel.org/abelloni/c/89ce8b662ed9

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
