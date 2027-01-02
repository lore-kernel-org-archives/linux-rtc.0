Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894959;
	b=ywOrLwm5mZBpaQVTR6C3o2e92GQM9PBi/L7/ZTPtWwxEDMHg5Bm0s14IEwH4FHQ5RwJD
	 2pp4wYiIFfNNoW1PnlQw0sjvfhEghH8jYt92Rr60H2kGpltG6dszaIaZgjsQudwCYZB54
	 vKZ5x1Ji05Op/k/fHvHiZ4f3l4BW9jUAWH25YFKTD5UoGxZvY6G0RN5ax8EuMBhRA5XFs
	 VdT0Vajgs9b2+Cs+oJ73EzUc8xseYWp1xjvmfT0HBVZGESbEPZTtpdyjYmRBcgEMoKOiN
	 QnrgNRcH7gPQezqyYxbevS9b3TB6Tm4SRKx4oG/hIoKB8AOD9P0X+jJTkAYZCIHQhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894959;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=QlaT1ERDl0pomjgJg3f51QJAuN0J4eKpZzIuDwat66o=;
	b=oR6e3gUUJ5Dy+e3o6r5gMmNr6ZC2Mr3WXww0ArnPRy2q7ue2zkY5ClmR1khfJJTwQ9S1
	 WAGzo49jPLJN9ZN8YN0EyPHfYr03YAItB1jRjYHSrGais/C1kDGlefT8sM/QyZXtTjgST
	 mZw0s+whTqqxifKrThgRLa1fJd4Wcy6ywt4853Zcz7TtMphIzvjg5+aaWvAXvP5E4aBaX
	 xP0hUe0II08xPZxCNlbragHoLvG3YMK4G2RVEY7FpfMpFgo/8md4JD5Kaul7Ar5Sn+JKR
	 BWHAM81SUOlb7B+TmgG/ZFj2AeG2BAh3vZVteLX6MaKnLWwPAxFDtE3qVxW0Yf+UTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wfmi9NPQ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423C7606A685
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423C7606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wfmi9NPQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E01441A0334;
	Sat,  2 Jan 2027 13:02:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AC3CC608CC;
	Sat,  2 Jan 2027 13:02:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0329211550051;
	Sat, 02 Jan 2027 14:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894957; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=QlaT1ERDl0pomjgJg3f51QJAuN0J4eKpZzIuDwat66o=;
	b=wfmi9NPQYMsbGvA84UFUNibjgW/K+jVbGP9gK84APQdQAlsDtKLPa8njur9kFicO73ZKM6
	n8KzO0d/IDQUalP/Z6KscN7f+LO6gITc7uIN5BQnoI26tYVXK5tcMMND5h8g2jX74IxkOQ
	FZvuKH59iz9MR7O7lMYzB6SI+41IyuuN7E8eg567zn6LJFra7mlB9/Gcm5JER60b9jeyth
	Y1pIfVuGCd1CK9Zo6om7UDMW+gU7YxlOlu4EaeDKGg4g9nuswMFuIT/24X5XJDdGhp1zN5
	zhfpb2qf6Df8Td1j+nd35Zo3nXBMxbTTLH3rp9XneD/iz0HuE4UOWZpbNyMQPw==
Date: Sat, 2 Jan 2027 14:02:34 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: linux-rtc@vger.kernel.org, Rosen Penev <rosenp@gmail.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] rtc: stmp3xxx: use devm_platform_ioremap_resource()
Message-ID: <179889490505.3079238.9669085341843951541.b4-ty@b4>
References: <20261004221327.416323-1-rosenp@gmail.com>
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
In-Reply-To: <20261004221327.416323-1-rosenp@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 04 Oct 2026 15:13:27 -0700, Rosen Penev wrote:
> Replace the open-coded platform_get_resource() plus devm_ioremap()
> sequence with a single devm_platform_ioremap_resource() call, which folds
> the resource lookup and mapping into one step and returns an ERR_PTR on
> failure, checked with IS_ERR() and propagated via PTR_ERR().
> 
> Move the mapping ahead of the devm_kzalloc() so that an error or deferred
> probe is handled before the rtc_data allocation, avoiding needless work.
> 
> [...]

Applied, thanks!

[1/1] rtc: stmp3xxx: use devm_platform_ioremap_resource()
      https://git.kernel.org/abelloni/c/447d732cf83e

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
