Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585089;
	b=zFswc/BuLkCKUxzmRCoWMQjMVXuJjL3Qr6J6Z46ZO4LNgLtM0G/Ru+RLdgdDLLvekzpw
	 F8XXZV2STWyPKl0jJ6JI7lgp6IwcoOJxyvREta3O7UTVTLwfHkkRKkrI7L9ePufrMnJFS
	 w1bOggARDvlryYtiJ87X/03P+nS6qTxXkjyvr6bfHa/GjQoL98mGoXUsHMpvLebHrpUWQ
	 5Sv6qt6As6s8V7RiB5/535NaY3jXlT1lapwT8Hqds27hcti6RiC5EShwGSMIsviN+m0eY
	 rf/Dgwe9qcpxcedr4SmLgTL0ZVaQHBJ93MXFnW/4geg9vgyqvtElUx47ZnBzXKouJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gJ4+joQ8FLeVL2GpmfpCaUzlYKMFtJflMSWBSBdSRxw=;
	b=a/LGzuaDl69O+TGtbJvBN/esWv4Al5IN78J+Um1KrrcqIyoSxxTDFPof7OP2F4SQMjaQ
	 LhwMGK0Xx6LziQpGQC1aYCwt4mNNrHGo3dXYJHlhV60hN79nRjb1vbiJNaU6Gsh54OYZ6
	 gMu8f7Yi9YP1F31FqxcKCm9nDmoAf3sXL4GNVLq0DcGqq/HcCqvdoa+SDkTa8iMjsG4d6
	 tSBf8CmVMGPhb9AD92f7q9+UrPilP5m/Ahz4kiAbdSzf5j2zKScd1lORrH/yTP7RgAul0
	 qmRgwxMpWHaWSgvpxfSI1yesPqKyBCrq0JlNlERFfwCL3HkBfxGS/mLVHR8bMyJgDog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRWP5Zb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54724606A32D;
	Fri, 18 Dec 2026 09:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRRWP5Zb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A310A1F000DA;
	Fri, 18 Dec 2026 09:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585089;
	bh=gJ4+joQ8FLeVL2GpmfpCaUzlYKMFtJflMSWBSBdSRxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aRRWP5ZbR3rqXWDD73BrotIA3cK76ko0QPzBlPEf6uSSZf1BPsUNCKWM7L/WuerW6
	 HjxUgW3X/55uKpdwy29tmRKFKOmG/mtB8hBC8FuJzZwDVwJZC8n08YN+Nn3492a3xE
	 SYgdI99xoo2oCA1nzZOsLMX+r5STdaLKpzouQGZsLlid7f8RmsFriWZ6cwX+1wV2mu
	 dVZxXp78PNZXKGa4SjUUXhWzfL03mofqeQFd4jcfJMEtcJ4MZEtvxKH2hmw0hNL/Z4
	 L1zQPNbV1qmMkGT6pVW4sD5p73DsOWO2uUdGtkYLz65r/s/dQyS8Dbvrw/8ATcJS5m
	 aGFmHhpfhbfGQ==
Date: Fri, 18 Dec 2026 09:11:22 +0000
From: Lee Jones <lee@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Eddie Huang <eddie.huang@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>,
	"Tianping.Fang" <tianping.fang@mediatek.com>,
	Sebastian Reichel <sre@kernel.org>, Ran Bi <ran.bi@mediatek.com>,
	Yingjoe Chen <yingjoe.chen@mediatek.com>,
	Nicolas Boichat <drinkcat@chromium.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 02/10] rtc: mt6397: handle non-DT platform device
 matching in probe
Message-ID: <20261218091122.GA13269@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-3-lee@kernel.org>
 <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>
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
In-Reply-To: <qzanBnYO-_c8T26KGeBpw8F4o0hrtDnfbtbcP8oIMIMzJ8Gwp5Gl_4uCrCalUV8ERczP2ergCUVEqOyJx2q6X6B2eXSvCOgz9lazsJxuKh4=@protonmail.com>

On Thu, 17 Dec 2026, Roman Vivchar wrote:

> Hi,
> 
> On Thursday, December 17th, 2026 at 10:28 PM, Lee Jones <lee@kernel.org> wrote:
> 
> > The parent MediaTek PMIC MFD driver instantiates RTC platform
> > subdevices even when the optional RTC child Device Tree node is omitted,
> > and devices can also be bound via sysfs driver_override.  In those
> > cases, of_device_get_match_data() returns NULL, yet mtk_rtc_probe()
> > succeeds with rtc->data left NULL and mtk_rtc_write_trigger()
> > subsequently crashes when dereferencing rtc->data->wrtgr.
> > 
> > Provide a platform_device_id table covering the MediaTek PMIC RTC cells
> > and fall back to platform_get_device_id() when no OF match data is
> > present, returning -ENODEV if neither match path provides driver data.
> > 
> > Fixes: 29ee40091e27 ("rtc: mt6397: Add support for the MediaTek MT6358 RTC")
> > Closes: https://sashiko.dev/#/bug/linux-35993d35-d776-4f86-9bd2-42c6ee078f88
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> I'm not really sure if this bug can be observed during normal usage,
> since all mt6323, 6357, 6358, 6359 and 6397 have RTC nodes in their DTs,
> but I have reproduced the issue by removing DT node and triggering RTC
> alarm. The driver doesn't dereference NULL pointer anymore and alarm
> works as expected.
> 
> Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6358

Thanks for taking the time to test it.

-- 
Lee Jones
