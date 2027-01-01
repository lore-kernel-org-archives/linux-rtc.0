Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844583;
	b=zR8wttcfK9VayLFQECPNeGouNUso767RRZ8g1ZJCM7LTtH/St/zoI+TS+wsiH+AyWxiB
	 HEs48fXUIYGnz2FxZpQWqruquF4uinBOLeooUmZxMqWucVPBq6Ez4+C0u+kC/GpAm9Lk8
	 X7cREGbO0+qNaAL3pzSThst/I0TCSUuIBSN9bYaqXKXvi1LF2M8ZwAEO4TP1zhCUW5CUL
	 eeBwiOF0HYmeRcl/MYSDAMJ06sIM1u2IgSR0f8NJD9v62CHLnJWK57oQXUda55FR6brj/
	 mhI16xNxhE1bzKymZQuGoliGdyLL4U8qelyvGgMLcqYO9stgE3J25JTNtaEH3t14jlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844583;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=URMqi0WIh3gC49n12KjnjNQdVCZCd7tAzOuxaQABlOQ=;
	b=wGNqqviGeZN6Dbi1BvDLaGe0yejQohjQ3k8EXlDj5dSPVu4rQmzg0rEdq9H2zxX5F11m
	 as9t/rBNwfMa7cSQ6Fw7KgOzwTwrPHxK5AvOp2A4fk0FHhDxq3JXIiUIZzk0HpIdEUPCC
	 qVQtGjnuln7D4MdOCO3H3ah4l7Rj7ntm3Nnv4WBPPlQFK+7BBP+NTG9AKe+LpdZ+UOQHu
	 vDC3n1F3cFpC9FbttFgb1AnpbTS21j3nZYG45poyxY/c8IQyaJCL2c+Zi6U87hv6uUdPM
	 73I+zwZ0wb/IXNHQIBEdvL9B+vJGbqsyvCFB6Rz/1edSzc7yyNj9tR3smPs/BzLf+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f8UxTT03;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB25606A683;
	Fri,  1 Jan 2027 23:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB25606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=f8UxTT03
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 45C9D1A03D6;
	Fri,  1 Jan 2027 23:03:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 121AC608D0;
	Fri,  1 Jan 2027 23:03:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B70451155006C;
	Sat, 02 Jan 2027 00:02:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844580; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=URMqi0WIh3gC49n12KjnjNQdVCZCd7tAzOuxaQABlOQ=;
	b=f8UxTT038nUELZ6j5uophnRfJJXn7dEH9IK+u6qezqq/6lunHtHkBwxwBI8Lqvou9kxun/
	BYKkCF0HiZbnQjBffsOmqndI8G7qUl5rKEhq/uH/MeeLcGTp4tZ9R45CrukrbCGXEMJlt8
	EnciAcSAoj9FQTYy5dGu+Pfs1x96u+rlIfy2KHAHnNylBAOpobmETHUO3ZgobuP4toGVNx
	ra67ko4FN86DVdJ+sHh4MoZf94moywe53/n2rpsuoFlSkgbywNc+J4IBUvKZNSk9W+v58p
	PiJjbpVLlSEpVAbVCyOm7a4k0J3Cpef9/SkPClGlV/KGvkQkFhCnPKA5ZrhoKw==
Date: Sat, 2 Jan 2027 00:02:57 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Aristo Chen <aristo.chen@canonical.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Liam Beguin <lvb@xiphos.com>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: Re: [PATCH v2] rtc: pcf2127: arm the alarm IRQ as a wake IRQ
Message-ID: <179884453877.3048436.12189088389217684974.b4-ty@b4>
References: <20261021064432.551943-1-aristo.chen@canonical.com>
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
In-Reply-To: <20261021064432.551943-1-aristo.chen@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 21 Oct 2026 06:44:02 +0000, Aristo Chen wrote:
> When an alarm IRQ is available, the driver calls device_init_wakeup(),
> so the RTC shows up as wakeup capable and enabled, but it never marks
> the IRQ itself as a wakeup interrupt. The PM core therefore disables
> the IRQ for the whole system suspend, and the alarm cannot wake the
> system: "rtcwake -m mem" on this RTC only resumes once another wakeup
> source fires.
> 
> [...]

Applied, thanks!

[1/1] rtc: pcf2127: arm the alarm IRQ as a wake IRQ
      https://git.kernel.org/abelloni/c/1bdca1015b8e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
