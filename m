Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844733;
	b=tuB2HLsAeFjka+KdD++TawKnXk2SjpFs/c8mhFwpRldZQ8ya3/tfjmco65Hl2R1iPcPx
	 5iJf8jZvVB9zXijat71cY0YfyjgEgO/LYrzN6HBaqUgqdcEjOkHKeiXNx+nuPFBV+RCGh
	 H2ZX4I2oyHOSnEUZsgAd8IOxCjH9tbdfe7AU0CpdDNZ3ycLxQz+AOqlfI5tx0kGWpGMo0
	 NR8xbPP3F3cJsLR7ZrdWz1mFJf4PyuWz4XoAPA0I3zl/mOZwsn4ixlLXBoFeOPhDLQoQp
	 FXpA8vxAIAoYY4ne8wdwfm8hIcLALiGgkrvcqlDxUl9lqwau3f9+km96GNZku5Gotug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844733;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=UpWzumX/gUcAG666bstUux4SkdQH9rUtfiXo/di53kY=;
	b=B3YAJrieKFH3xrBRMMpZpamJLtiwT7telZd9pfMx+cTHVkOP2Xdb4WGM0g/sekNItZFl
	 GN7ZKUKlUjBEwL8bMri3h3wF7izlaMovUK3shLtRC9RYvftjHHDFnyyfzu+FZ52aN5v1Q
	 9cWXcSxyApopnjv+R3aek1gR5TccOwYjfTkn1s7ZhE2tXH5onuAqSIS7kC4nl1WvXTSpT
	 c8F0zXwL9AKR8/VbmA4keVRfjZ0l2s0eu7T6TUAMMXJp8RbH3uIxGUBrIqrdD6vQq3i1Y
	 mDRFJw8mpnHYGSJaVAxSI+27HNONxtm31nt7DaLDnvQqWRwXtzD7HVyPObdh5qakcOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cRP4ddAJ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98343606A683
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 23:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98343606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=cRP4ddAJ
Received: from smtpout-01.galae.net (unknown [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A35A7C6344C;
	Fri,  1 Jan 2027 23:05:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9507D608D4;
	Fri,  1 Jan 2027 23:05:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4620F11550076;
	Sat, 02 Jan 2027 00:05:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798844718; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=UpWzumX/gUcAG666bstUux4SkdQH9rUtfiXo/di53kY=;
	b=cRP4ddAJxqzcimSfwS0lSteMEVKjjjq3Kiu8mB4Ycs/ETHKdXsRm0qw/05HIZqtWHVuMIw
	1e3bmip5AhVmaT8UPtbvzYs1UNapGvgatukkhgHuH821WMXyxv6qOwnHjLSCcWSarieabr
	u8EbI1+7cOZUdMQZ+THltiIiFR12K8W7rNCBoK2+qUJdzg262mKzalDnNmlhnTZ/8o/nRK
	kwN7nZqNf/bLkO4nL9arQ/mX4wvK1mpdi+Upprezmg47Q1QadU7Jv+oEoOoTRuEIs6f+Gq
	R+k+XrHxTYtU4BOAm3f36sgLAK8mtatRMrN4qODXdOj7j7HXY58qONtHN+RLmg==
Date: Sat, 2 Jan 2027 00:05:16 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Waqar Hameed <waqar.hameed@axis.com>
Cc: kernel@axis.com, linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Epson RX8111 RTC driver
Message-ID: <179884453896.3048436.10319199982298574315.b4-ty@b4>
References: <9e4b67c34feb7a57ba2999b0600b4b44714aaa64.1794583440.git.waqar.hameed@axis.com>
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
In-Reply-To: <9e4b67c34feb7a57ba2999b0600b4b44714aaa64.1794583440.git.waqar.hameed@axis.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri, 13 Nov 2026 18:05:01 +0100, Waqar Hameed wrote:
> Axis Communications has resources dedicated to maintain, test and review
> this driver. Thus, add myself and the company kernel mailing list to
> help out with this.

Applied, thanks!

[1/1] MAINTAINERS: Add Epson RX8111 RTC driver
      https://git.kernel.org/abelloni/c/ab20bece430e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
