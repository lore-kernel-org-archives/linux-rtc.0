Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541711;
	b=4uKlEVwLMZbAW1RJkOceXVTIZvyY/DHYuSkVLuXZbAMysvFlaShzjs9Is+ai2Fdacmo6
	 Kt1hexscXnr4//n/FUawikCbHllqc9BnDg64mZb6AfAkpqiYGK5QdhVDLj93/2N/2v2OD
	 6MTscz4HamFtc/kcswns5ZTDJ9CIY88SoV/mvTM08MhwMYyjlr5rqpMrZDB/N+JvTaQxU
	 BaywkJmpFHgwMUQ6DJQgiOU5OSarCpwShEixUKBP1dwk37PudYsn6hxqROgpn7bOb9gDO
	 nRLYX8vGy0gW8hhjYpqI/z30nR56R8qx16LE5IPzJ/zI0LC6ew+MDtkrcGhfkN3jABQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541711;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UXEqwHdwOKFGNUIkG8YUUpJDZFTgPHM65EVHOtDW8DU=;
	b=BSIi4L4EBkVB0AEzGdO25YQUQ5jcqB5/SEm7nYKdnEc4Nj0om7avt6ScyNWCfIiFl8fO
	 yqje502wLCVAtTaPiCPVq4TDd4P/8kS1ThCYBMH9nYjrFXM6hPQSv/DeGofDVs7dfr1pq
	 +zCC0Pb3iSPuCBzRt6lUrlgYL3pbXbZg74yb63uzH6QDQEX+Sr5u/CqKD6ti/i3UbdTjZ
	 IWnQK++eXDp3LuijGk0c41LH6MSGV9D/yX6nreBT5woEvy+cuO8cna/n9EWNOy4cRIhk5
	 rVHbzDtBbggJrclp6pILObh/Zi/aB6BEsMP/5+DlAdhcQvxC/PiJqVas2Qpns1o6fUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ad2aLZ6m;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE68606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 21:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE68606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=ad2aLZ6m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797541707; x=1797800907;
	bh=UXEqwHdwOKFGNUIkG8YUUpJDZFTgPHM65EVHOtDW8DU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ad2aLZ6m6iaZ/r+9XaiQn8nZSq6Ji5cHdmT00KLEDDEz7uCFGuyLKFqMVGje2yxFz
	 pbKbzvopHsYX/rzjKchGpH0g5tIEQnRBvRQp7Lrp95VbIj7C3j2ycnYnRsYwmbb4CT
	 YhyOzGjQNlfj18mPVpULux7Cm4CFMI5voUnUIfZARO5oKEAl1JNsI47i2Gq37cka/s
	 akL3bQz25dlvseobLXCXcgoTm0pAgspC+eWF0J+J+FfkXAgqQNhSn+ia02ldxx6MET
	 FCfTve5LJHjSt0WxMWaCwEDTv8jTi0pWIRPtbT6Y/4Xh7nruZ96itJqHg7GGd+m5Y3
	 iXNMyhBuLqYaA==
Date: Thu, 17 Dec 2026 21:08:21 +0000
To: Lee Jones <lee@kernel.org>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryan Brue <ryanbrue.dev@gmail.com>, "Tianping.Fang" <tianping.fang@mediatek.com>, Sebastian Reichel <sre@kernel.org>, Ran Bi <ran.bi@mediatek.com>, Yingjoe Chen <yingjoe.chen@mediatek.com>, Nicolas Boichat <drinkcat@chromium.org>, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device matching in probe
Message-ID: <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>
In-Reply-To: <20261217202727.3810229-3-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org> <20261217202727.3810229-3-lee@kernel.org>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 58c02ed83c9b8ce54490661444cbb751acea7cd8
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

On Thursday, December 17th, 2026 at 10:28 PM, Lee Jones <lee@kernel.org> wr=
ote:

> The parent MediaTek PMIC MFD driver instantiates RTC platform
> subdevices even when the optional RTC child Device Tree node is omitted,
> and devices can also be bound via sysfs driver_override.  In those
> cases, of_device_get_match_data() returns NULL, yet mtk_rtc_probe()
> succeeds with rtc->data left NULL and mtk_rtc_write_trigger()
> subsequently crashes when dereferencing rtc->data->wrtgr.
>=20
> Provide a platform_device_id table covering the MediaTek PMIC RTC cells
> and fall back to platform_get_device_id() when no OF match data is
> present, returning -ENODEV if neither match path provides driver data.
>=20
> Fixes: 29ee40091e27 ("rtc: mt6397: Add support for the MediaTek MT6358 RT=
C")
> Closes: https://sashiko.dev/#/bug/linux-35993d35-d776-4f86-9bd2-42c6ee078=
f88
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

I'm not really sure if this bug can be observed during normal usage,
since all mt6323, 6357, 6358, 6359 and 6397 have RTC nodes in their DTs,
but I have reproduced the issue by removing DT node and triggering RTC
alarm. The driver doesn't dereference NULL pointer anymore and alarm
works as expected.

Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6358

Best regards,
Roman
