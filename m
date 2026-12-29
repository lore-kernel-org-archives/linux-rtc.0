Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504562;
	b=BeXFALUXi4X7rqMjfIfQtDMjAZ+ASiKBh+OwE9Y68MoofDZd1PlCtCmeMyuB0MKJLRI1
	 rgVfCjkbMfeCtIaTcis/6zd93V/WtJm8o6Su88e4r2ocEEslnkQiSeZYnBPMGLxH9Eb3Y
	 Pcno+4E/YPI/peIVvwAC/yaJrovaUZN42Z8P1ybVhFMdqUiTY8Ln8qikTvpOTDf99uXhH
	 vX64n77CN7ZovsKt726vw4eW6Pa4ZAE9t4tM0eqPPmbG/NCXzOwUw03TjG4ds14m5ndGa
	 B84iHsdtr5FNQiqOPIArzDFDJGlEn6/gHdoHfbOot5zL7202qeuBQ99ABKGhuV3Ya8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504562;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=BkDy3OE7goIxtC8JivXtlyc2+4dftP+3TiIyBXOvy0s=;
	b=kSNeCMRlwoKmkDlKHMPAulGzyaAcze8Ms9r2XnYL5mA3pK42ufZtUuqMYP0QaIK6tAD2
	 /AQIc0/klVgnhuey7nHkRNMF/XZ70QsSQ7Qk/2aQWaYqqz7LdOo9XWDXX27mijBMkM5Gt
	 rwMqVo2YcPsfHxRLgpWt5Wh3kXTqFMhHAQF6ve9asMfVur/ttUsoZZMSZbWWxjhs2jTuQ
	 ZEsl+0cAk/r+JSalI5R42jW06yuxZqN05ewxHuYWLUpdW9Hf2bIGF+ZxcbOIzWrpe+CnB
	 RQ+y0OE5Aw1mAh+jCE86TDme+w/ejOUpP8ANbE1AkedtAYjhvtRJN6IQ+YU//EmnSqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cU9sowk2;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5476D606A31F;
	Tue, 29 Dec 2026 00:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5476D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cU9sowk2
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E3E4F4E41B14;
	Tue, 29 Dec 2026 00:36:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B6488608A6;
	Tue, 29 Dec 2026 00:36:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A92861155006D;
	Tue, 29 Dec 2026 01:35:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504560; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=BkDy3OE7goIxtC8JivXtlyc2+4dftP+3TiIyBXOvy0s=;
	b=cU9sowk25/ycB7uofOCVez1ooaVAYol3BSFJVMvWYX+EIwzaTXqzqTOfeestNYY4A9vwUF
	wl4sfqdCmW9BHeDpsOS1nV/0Mgrd/avnsNWGybThpKNL3nGb1kB9FkPjz/79koc/MC0vBq
	3+HT7GU642lTxFHKWY2w0ExCR3xo9fE+e+cDDY5tv/QU0Nc5ibTU+sShixqXpL8wkEl0G8
	kcc6ynt4UHPZb/u3DkpH/NM7jyeiIOsYombshFWb/8sl5pcvrlfAfSYv2yT04m5UoZ3cTe
	zjrdXA6pMGkedfJ3ekNOlDyPSSj9z2OnkTnfeb5FPi9veOkwH5MQhKkuEV1DfQ==
Date: Tue, 29 Dec 2026 01:35:57 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Nick Huang <sef1548@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org,
	kusogame68@gmail.com, n1136402@ntub.edu.tw
Subject: Re: [PATCH] rtc: fix spelling typos in comments
Message-ID: <179850444181.2685085.9336623174929185586.b4-ty@b4>
References: <20260121154215.2360-1-sef1548@gmail.com>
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
In-Reply-To: <20260121154215.2360-1-sef1548@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Wed, 21 Jan 2026 15:42:15 +0000, Nick Huang wrote:
> Fix spelling typos in rtc-fm3130.c and rtc-rs5c372.c.
> - Change 'chek' to 'check' in rtc-fm3130.c.
> - Change 'whic' to 'which' in rtc-rs5c372.c.

Applied, thanks!

[1/1] rtc: fix spelling typos in comments
      https://git.kernel.org/abelloni/c/b77e3bb1b25c

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
