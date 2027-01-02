Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904686;
	b=flC2xJvz/kkwh3p/9mYKOGvfa9/y8FcGtfONh+43UIxWZFf4+g8lnjnBBb91g2ftgDVl
	 Qm0OLoOILIyBbs33BTBAWbdoez+9q0bGPe7UiIWwmKEQP31kdH22NNhvtWw7iBhFrUUl9
	 tNnLM2fhdVghiP1vxzXXT2tX+xnN2e4EobEkozswUgngF2W7wucgaSbihjJpa0A/ne2dY
	 uF+FSKAoUu+f+fPzPYRqYTbxJflA0ew0mtSZ6IMd6qI6ayVCW73D0QoWXt2ptn8yYR5IA
	 1BDdpY7wsPAxD3IZyCwjep6l4yW0CcFjF1xJ0NcBhJ4uk6jLAkHp7E0j1oGEzd0Wnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GOV5YYuWfGZvTOPNANhVbXARq2Y386zQG3cWrrbZfmI=;
	b=l3DRrXyr+qhFLLTN9DdY6ISNpqC5a81k2rp77Zl9cMP5iRp/eIdivgBJpQ6H65/GlBtX
	 QfLtWmCv4EKW5yWhaMDKvelZj0V+AaijzVOadjEBAs/8DPkB0Ckmu0ZZNh/zVVMz65uct
	 v5+4uWKjCDtRkDVIcg3IM3xfL5QGu7DJGrnUKeRwO4e+zQR7GSH91amH/vvxjH59MlsAg
	 1MtP/K9H+q7IQjBGgVDArTRHPGUh2oQbvc+nNrnE3YOg+7/W4mavb39Pmqh/eNfhWUk3k
	 pTUHiM0frBSI2vIQrv/dsvAEPyGB1mdj5dPAUJymzJaIrwlKivDIAMh1RvbfoJZB9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJVL71NI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C48606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 15:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJVL71NI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365781F000CA;
	Sat,  2 Jan 2027 15:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798904686;
	bh=GOV5YYuWfGZvTOPNANhVbXARq2Y386zQG3cWrrbZfmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XJVL71NIo9uoUDdOPyW8G4kvasXUtPEnaBZHscJySAu7caql49REKrOSQY9+QAdDg
	 gn7GaB3CGmXC96Y2NOLt8EXGQdp2p2G0M3jXdZOTEaR2LupJi/dpVwDYXCK2dVhJib
	 m8nqFtL28w/15s+J90mG/VVOczZtBrWLiUK4T34zfJnznBZMrqY98CGJDh8tbuF0NY
	 yIOE+exf9SqtP1MfVEodbBZGTpJPNv3IsTY4sZrrgsb+JZbu97j/Q10i26t447cD3N
	 tEnMhtIKa0VTyz1JzGyg4vcMhSxcPkstJSHAetuMDv+uyqYC2/5Sv5Il1roLc6krV6
	 5DSFH4aqKD5CQ==
Message-ID: <sashiko-outbox-295593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] rtc: interface: Release the wakeup source when
 reading the time fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Nagy" <andy1210@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270102-rtc-wakeup-source-v2-1-48d79ad8f9c0@gmail.com>
References: <20270102-rtc-wakeup-source-v2-1-48d79ad8f9c0@gmail.com>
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
Date: Sat, 02 Jan 2027 15:44:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: wakeup source left active on unbind in
  rtc_timer_do_work()
- [Medium] rtc: duplicate patch conflicts with d14cfe449a71 in rtc-next
--

commit f68bc9b33cdc2c6c9f4fc8e74169eb80822930c9
Author: Daniel Nagy <info@danielnagy.dev>

rtc: interface: Release the wakeup source when reading the time fails

This commit calls pm_relax() on the RTC parent device in the
__rtc_read_time() error path of rtc_timer_do_work(), guarded by a check
that rtc->ops is still non-NULL.

> diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
> index 96626f8068f93..79987efa83b93 100644
> --- a/drivers/rtc/interface.c
> +++ b/drivers/rtc/interface.c
> @@ -980,6 +980,12 @@ void rtc_timer_do_work(struct work_struct *work)
>  again:
>  	err =3D __rtc_read_time(rtc, &tm);
>  	if (err) {
> +		/*
> +		 * The callers' pm_stay_awake() must not be left active. Without
> +		 * ops the RTC is unregistered and its parent may be gone.
> +		 */
> +		if (rtc->ops)
> +			pm_relax(rtc->dev.parent);
>  		mutex_unlock(&rtc->ops_lock);
>  		return;
>  	}

[Severity: Medium]
As reported by Alexandre Belloni on v1 [1], does this duplicate and
conflict with commit d14cfe449a71 ("rtc: interface: fix wakeup source
leak in rtc_timer_do_work()") already queued in rtc-next?

That commit updates the same error path after __rtc_read_time() to call
pm_relax(rtc->dev.parent).  Its parent commit f5669177a5a0 ("rtc:
interface: skip the RTC read in rtc_timer_do_work() on an empty queue")
also adds an empty-queue return calling pm_relax() without rtc->ops.

Any fix for the unregistration safety issue needs to be rebased onto
rtc-next and cover that empty-queue path too.

[Severity: Medium]
Does skipping pm_relax(rtc->dev.parent) when rtc->ops is NULL leave the
parent wakeup source permanently active on driver unbind?

CPU0                              kworker
rtc_set_time()
  pm_stay_awake(rtc->dev.parent)
  queue_work(&rtc->irqwork)
device_unbind_cleanup()
  devres_release_all()
    devm_rtc_unregister_device()
      rtc->ops =3D NULL
                                  rtc_timer_do_work()
                                    __rtc_read_time() -> -ENODEV
                                    if (rtc->ops)  <-- skips pm_relax()

When an RTC driver such as rtc-efi is unbound while the parent device
stays alive, device_unbind_cleanup() does not call
device_wakeup_disable(), which only runs in device_pm_remove().

Because devm_rtc_unregister_device() clears rtc->ops without flushing
rtc->irqwork or relaxing the parent, rtc_timer_do_work() skips
pm_relax() here.  If the last rtc->dev reference drops first,
rtc_device_release() cancels rtc->irqwork before it runs.

The parent wakeup source then stays active, blocking
/sys/power/wakeup_count and preventing suspend until reboot, parent
removal, or driver rebind.

Synchronizing rtc->irqwork and calling pm_relax(rtc->dev.parent) in
devm_rtc_unregister_device(), while the parent is still alive, would
avoid both the parent use-after-free and this unbind leak.

[1] https://lore.kernel.org/r/20270102151116b5fd3629@mail.local

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-rtc-wakeup=
-source-v2-1-48d79ad8f9c0@gmail.com?part=3D1
