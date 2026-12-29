Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504554;
	b=bKyGarSMR7+nN7NNt4F8q9wFNgxIb9YIRG87pW24BP+1q+4d8BeCROjN5KB9QJRLq4lS
	 LqwhBBoFDl9MbA5d9ej808XTkj9sPsozYoYdkOhIAgNRCc0r07vhPF2uSXCgEnm+0+kV1
	 EpWyKDn7zeUXJW8ab/tIksbRpmq8+lH5pmR7J/uwuvlCJBnFM2vjbyMH5uYrvkZPzV3t9
	 zW8gcjed/XMyEemKblveNVr1UWuf1sp1yHS81GY8oxCHuATZ369lTXYZ0jKSnl2Okaf7F
	 7SZJd6c6CCbiIqQBB1xfEUdFerK0xpQqFDfcBo6g6w1e/Aymb1P1e6u6RPL8GZVZXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504554;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=tHsGA0hkxihVvl5dVawGqqUmK6Qc/oC9tkjf6If3hx8=;
	b=xwJTETtXQ1DlIpS1VUEeyoveykG0bOivbBSFhppq0n8YCZHzhUPpqUyQHqT3dUpHRSFB
	 LA3Sw/QK7MFKAGMVAdt36OP54nLU/hssYJCtQRr7yeC/RIe3eTxeUi1Qqb1MU/CrGzXOL
	 lnP9JZSLkWbtmKs5k7E03QOvnSRCnA5pZO3sbJlGPwrt3yRar3IptwhHkkNQoDNboRBUn
	 YiUCubk9knpwBweIlXWDd8oo9T6cCF7xu70xgQHrt8LuOCS0DFC0M46l2wXvEPw5P4ZYt
	 zjymvu9/5q9GzZSpVnNji7km68dlbYOfuO5Ayr8jpv8q6TwE5gWkf4Q68ZIkU2pfvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nN7nEzmb;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130F9606A31F;
	Tue, 29 Dec 2026 00:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=nN7nEzmb
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1D67DC12D6B;
	Tue, 29 Dec 2026 00:35:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B1455608A6;
	Tue, 29 Dec 2026 00:35:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1FE7411550051;
	Tue, 29 Dec 2026 01:35:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504552; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=tHsGA0hkxihVvl5dVawGqqUmK6Qc/oC9tkjf6If3hx8=;
	b=nN7nEzmb/ItmssN1qB72OClreQoQwrmtY41aVEd8Nwm4D7gkLbSubKi2qpKEl0eCs+FLZZ
	u4vODjIXtbVYStFo0CqudLjIgO7H3k5FG9jgR6gvfw+p+G9qRROnfP40/vvbMKVzO8u9dc
	6wHDufkbNMvzVtS2gaa+L9JbISdQSD1sv/WzvciyMv7xzMoAKs8abwrtSusGw0I/48QVrt
	H1IjuVNJxzsjaei3gbwHRw2HWenNbpvnnqcGH6d6MRXhfVp2apX3yQExYg5VnU8nfs6Eas
	12aMj+jpjL8Ml0y4mmE+3P7HqL2PY9SA87XJKg5yJB3AVpf+KoTpe9f81IRxJw==
Date: Tue, 29 Dec 2026 01:35:51 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Michal Gagos <michal.gagos.dev@gmail.com>
Cc: linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ds1305: Use %4ph to dump alarm registers
Message-ID: <179850444202.2685085.7186672536154244741.b4-ty@b4>
References: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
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
In-Reply-To: <20261212182832.12732-1-michal.gagos.dev@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 12 Dec 2026 19:28:32 +0100, Michal Gagos wrote:
> The register offsets DS1305_SEC through DS1305_WDAY are contiguous
> (0x00..0x03). Replace the manual byte-by-byte hex format with %4ph
> format.

Applied, thanks!

[1/1] rtc: ds1305: Use %4ph to dump alarm registers
      https://git.kernel.org/abelloni/c/c317323f498d

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
