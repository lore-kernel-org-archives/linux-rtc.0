Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894952;
	b=45fm2zRET2K7ZJj4/f94Dcet20pEMxNhIe1EwQVXLHTLUnN08ZgvsKy/6i/m0j4D8GPN
	 PcWTWPVPyvYsWPK2RgGG/xun65NCmfvxNPO4cw8h/GVt7u6YqMNyot4i+AgzhrcxH6JmO
	 OXG9RQSintbsVJPlCti2l6WA9Gla+wvyyOkQnwrbkqVYOD1qf0R2sSa4I2IZL/5buS8rf
	 yz2PznaN8GjhmjXOfpooS0hHfIIi+UAOOwlTUuxEb5+N21WIkbrasLBdeqVeE7ac86q32
	 FERYBTeZ0/mffhVYLmHCqsbvbXF80YMUnK6w5LOU3TrmBsMEpk4gbyayI3hTzyxYLrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894952;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=MyhhU0R2V97WmkP+nIexV0C0t7E2R5kRYahHXz0I6wA=;
	b=BEYKhf1oHHHlg93Sw8HNtPNU2Aj5qeweDSAxjfRHVa70TJ4iKpy5NnL+Obli5m1vm/e/
	 sVKaGteHyz8q8GxYlCb7tct4FLUjD/hg3EeRPkwM60alVrWMWuuWq+Mn/l/tJwNl0t+iL
	 Bj4PI3RxxVC1I0Lw2WHo2HQrDTX9sEY6OV2XE0dwmRrn4xZ0u/TgOwaFp63AG5FFVmEoh
	 QOhXHX9eh6WJSWfh6pAl8eXnT99uyUpfvcet4t5PZRhBHcTO1I2+91/6HneCHymHzHDD1
	 H6OhdEsoS/rCloeGh3Ch54Y1GQFYnGMU38KtBJrDjZ584AR0pvyoMllgCIDvZR/IguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bjGPSNQx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8455606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 13:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8455606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=bjGPSNQx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 42022C63455;
	Sat,  2 Jan 2027 13:02:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D925608CC;
	Sat,  2 Jan 2027 13:02:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F23A11550051;
	Sat, 02 Jan 2027 14:02:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798894949; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=MyhhU0R2V97WmkP+nIexV0C0t7E2R5kRYahHXz0I6wA=;
	b=bjGPSNQx+3nprYzml5IlQyM+vZMo4DUkUnjMurP4/Zl8ch5fegDf9IL4gZL4qiw3ZA0TQV
	n1R/TKDDrferj12bGoXpp3GKeO9fb7SeEfL+Q8qHdGUFHK5IVg96jLDlV74YbvuBmp0vqA
	ZwEjCijViZG54mLt+sZcwiR+tBUz8xklYOe3oE7dD1dlTocQrsliOa0rb2ZVMbroIcOkbm
	sdeq5gnCBl8BX5wbbP3fGuHkL34BiZtXtYAzLnfnP4uK6sICIyWw5/XHDcaTRJBfJeeNVZ
	tCAhgl5fUSlzqfnVl2/LAVbzTr9aYjfLQDe4w2xsgL4x6/Lz8k+kG/0UTWR7Xw==
Date: Sat, 2 Jan 2027 14:02:27 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	Rodrigo Rea <rodrigo.rea@marsrover.mx>
Cc: alexander.stein@ew.tq-group.com, linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	rodrigo.rea@nxp.com, daniel.aguirre@nxp.com
Subject: Re: [PATCH v2] dt-bindings: rtc: pcf85063: Add NXP PCA85074A
Message-ID: <179889490511.3079238.14749912599269926972.b4-ty@b4>
References: <20261109152352.6335-1-rodrigo.rea@marsrover.mx>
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
In-Reply-To: <20261109152352.6335-1-rodrigo.rea@marsrover.mx>
X-Last-TLS-Session-Version: TLSv1.3

On Mon, 09 Nov 2026 15:24:02 +0000, Rodrigo Rea wrote:
> Document the NXP PCA85074A real-time clock with nxp,pca85073a as a
> fallback compatible. Both devices have the same register layout for
> clock, calendar, alarm, offset, RAM and timer functions, allowing the
> existing PCA85073A driver support to be used without a new match entry.

Applied, thanks!

[1/1] dt-bindings: rtc: pcf85063: Add NXP PCA85074A
      https://git.kernel.org/abelloni/c/11817a342953

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
