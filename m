Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894945;
	b=uYJ6+rgK3ojMafWZQMExmcKm1yj+1wck0oPiGbS6hQ9eoqM6kFjuXQIPy5z9o7WyAPUR
	 LV8axMwRmIxcCML8E33SKx55NBfNidjQypHs33OnG9YPRWggOe8xGQD6V74sF1NorKKK6
	 p+31/LiucK5RY81eMJhGqOWohIrVcFw9mle7Y/rQn2dROUTovB8a2LRPr0SjPBG844Bhw
	 4ooiZVP16az4spvCvuX9N7Edwjfd31RXsdFJkJHSi6gaIf1G/tPmANA6uMEBX+vOUThi6
	 m3Z+J6HcozrIsZZ894Dn8WUWyDznE8q7bnkUXlCMj8okqLJ0GGn+1ngh+4YB3B8iiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894945;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=;
	b=TxjACT6Eg0Qbz4cqAbZY9pGKG2dFBdCK2MV38hqYbbx7+J0s1qp1ok0ZVYh4Nrep8ANg
	 60NxKNubkIsZ9w+8rHXKz43Jh8OuScKWsviP6Rqkuweo2qC9jS/pFUUroHnXVwN/y3yi7
	 HMgQSGXt6rJJZ+/m/WW+iJH1gDogVHT8JTtOY/MrXG2wR6kHiQfmjBMpNr3Y/piSSPu1i
	 c2SJ189dHY2O3bJI3Jdfv+YwKTI6sMSGzRkb3rQKVVT2tuAK3oeBq94DqN6hcr3FAwJ3/
	 75YMv+QebocyfViUK8yx7Lc/k23xPxvrnrd7Y+8gkld8VG97iX9jje0ROPK771pdN1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vs5F0Scg;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936B4606A683
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936B4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vs5F0Scg
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B1CA2C63454;
	Sat,  2 Jan 2027 13:02:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BEE2F608CC;
	Sat,  2 Jan 2027 13:02:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1A7F91155006C;
	Sat, 02 Jan 2027 14:02:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894942; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=h2cJYoF+2LppMRu+LlQu6oVJqpkyO2Kg3Vynfoc8FJo=;
	b=vs5F0ScgetwPjRv+7SdjVlZTQKWXU1suqvPFdL0WhKEo+dn5Q2Hd+5t65nm3Em1f0X1M3V
	JXMoCqylESOtJk+sCOyQqRRipm6VVpLREIai5AC3CMsbDS6fWmKxTBE/XKmSZVWM4jK3sE
	XA3pkI6kh9IOLz2+KKvE7yOsN0s88fPJGO0u6qyY+WWwNqY59NGuHsl4G2TpjX9vbFEOw1
	s5/z8DAJ89BWFwQABLb+hSmHzRUWSwgYPCKyreEAwIWi+EV+3VILeI2VwLZs5IwBA8q5wW
	vX3TL8qwsNWyyzXIIy/d17mWGYXarHE3ZwOWq3VhUDIuHlnw/YN0FRgCnbxyFQ==
Date: Sat, 2 Jan 2027 14:02:18 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Matthias Brugger <mbrugger@suse.com>,
	Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
	Ciprian Costea <ciprianmarian.costea@oss.nxp.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	Enric Balletbo <eballetb@redhat.com>
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Message-ID: <179889490501.3079238.8132154307426390403.b4-ty@b4>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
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
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 10 Dec 2026 11:30:06 +0100, Ciprian Costea wrote:
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.

Applied, thanks!

[1/1] rtc: s32g: switch to devm_device_init_wakeup
      https://git.kernel.org/abelloni/c/d1cd6ff0fa5c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
