Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544731;
	b=KJxLTnX1avFthGuXDkLTbOElrgp0nfX30GgTQeWy6Zg5BfaT5GnwCjRrZOcPfgYrbpV8
	 WkAUrr/wQHIln7hAdZFpxSIlaA35sulLyXgs+QXktZlhQe93o1UW3c2TakOwYhz9Eu9Lo
	 Rz16N4Lh7HMtz39RGru4Y6tvtPyuN4OdTekEjYas217112+8pGaPTCnxWNDtRUJSfig/0
	 W7h7TR+NxSrZ08MaMfrOBfmVI2d747LL/hlA3WiugmG2aVj4+pCsbOWD7YV1GAyWQ5GLz
	 eY6ySGr6dZiv6Daz40l+g7HWiLUbYA+ku/Des7Nzzxv4K7nLhxxafFoStKRgHCdS7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZJoZ6Mh1xCC85/bGCc+8y9x4kMhpwuWWfGqVbpKnhb0=;
	b=Y6Lz6JEG1IBsZ7azAbreOF1rJD9Vj2D2zs9Qk02pUfZRyhV7lS/uNavgD9KhB/t52Ngw
	 FrQK/1z4g2cNL7nWDe6R//MR6Z46uqzkjsTTh3CqF9jsXS9N06DvQFA0amlhXRDXme7D+
	 Coz9c1sBLgof4nPQGHLH5WuxHPOCgGlcHbhysNN3f/aFd0o86/NN4eMQTdbuztuG7Nely
	 oROiJD4huZLwgYE8xLybmFa2OBHF3NKBLxa4tdUBVergtKQAmJnON64LpoAIEjb96yyFn
	 hEfQbTHWE62O/o2JYhu0HP2rBJ63hri02Svyb3y/Su1BHa9xhUdeW0QglYVxICNNXkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhtU5lw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3A5606A31F
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 11:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZJhtU5lw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD8E1F000D9;
	Tue, 29 Dec 2026 11:45:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544731;
	bh=ZJoZ6Mh1xCC85/bGCc+8y9x4kMhpwuWWfGqVbpKnhb0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZJhtU5lwB5wiXynqGM7De0Heiy1yLYMGcbENaAVT1oGYvJ/hqlDi0JAMGkuTYtKxB
	 Wk5f0g9bpMMPS4j8pfggMVJkn4kHM6wNpdliHTWx+vitYMKFNHnLwutgzaZb/nDf9U
	 UJl78xqs87Xhg3frIO9bayp02Wrx4YF8opwz1v9RAmVmYVivr7i8gjUgtkLkrv3KW4
	 hDwNlARCggGzC9ZhfC73RNycvjHsbKeKc/+ZJyfHzsr/UwkXR50ldKPa+DFMJYCwaf
	 QqzTs2aHlWhJYTFI9J0Yf9QZ+nQjpyusjrx3rKcOVTvN0lU+4lrt/YrrwL88y8XfZm
	 aMq2mWMvEr+Rw==
Message-ID: <sashiko-outbox-291442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: check ops after acquiring ops_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229113122.3637381-3-shawnq1@163.com>
References: <20261229113122.3637381-3-shawnq1@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 11:45:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rtc: Fixes trailer cites wrong commit a6d8c6e1a5c6
- [Low] rtc: early -ENODEV in rtc_dev_ioctl() blocks RTC_PIE_OFF after
  unregister
--

commit 03d8de6f3a89eef0df46eba6f69fb4fb0e4aeb6b
Author: Shawn Shao <shawnq1@163.com>

> rtc: check ops after acquiring ops_lock
>
> rtc_dev_ioctl() snapshots rtc->ops before taking ops_lock.  Device
> unregistration clears rtc->ops while holding that lock.  The RTC_PARAM_GET
> and RTC_PARAM_SET default cases then dereference rtc->ops directly, so an
> ioctl on an open file after unregister can dereference NULL.
>
> Read the ops pointer under ops_lock, reject an unregistered RTC with
> -ENODEV, and use the protected pointer for the parameter callbacks.
>
> Fixes: a6d8c6e1a5c6 ("rtc: add correction parameter")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

Commit a6d8c6e1a5c6 ("rtc: add correction parameter") only added
RTC_PARAM_CORRECTION and left both default cases returning -EINVAL.

The rtc->ops->param_get and rtc->ops->param_set dereferences were introduced
by 0d20e9fb1262 ("rtc: add BSM parameter"), and the unlocked rtc->ops
snapshot came from 5ad31a575157 ("rtc: remove BKL for ioctl()").

> diff --git a/drivers/rtc/dev.c b/drivers/rtc/dev.c
> index be173c9511fac..c7643fe68bc07 100644
> --- a/drivers/rtc/dev.c
> +++ b/drivers/rtc/dev.c

[ ... ]

> @@ -223,6 +223,11 @@ static long rtc_dev_ioctl(struct file *file,
>  	err =3D mutex_lock_interruptible(&rtc->ops_lock);
>  	if (err)
>  		return err;
> +	ops =3D rtc->ops;
> +	if (!ops) {
> +		err =3D -ENODEV;
> +		goto done;
> +	}

[Severity: Low]
Can returning -ENODEV before switch (cmd) prevent userspace from stopping
rtc->pie_timer via RTC_PIE_OFF after device unregistration?

devm_rtc_unregister_device() clears rtc->ops without canceling
rtc->pie_timer, and rtc_pie_update_irq() never checks rtc->ops and always
returns HRTIMER_RESTART.

Previously RTC_PIE_OFF still called rtc_irq_set_state(rtc, 0) cleanly when
rtc->ops was NULL, whereas now the hrtimer keeps firing and waking waiters
until the file descriptor is closed.  Similarly, RTC_UIE_OFF can no longer
dequeue uie_rtctimer until close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113122.3637=
381-3-shawnq1@163.com?part=3D1
