Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902277;
	b=WYqS3A0dPaIR8lIJPNG6aOBLk0/wyHMnMehlM8QNfD4/8WlnPFDQ+BiOyQRp9SO214HB
	 9j1L4nyXoOSNyJCnBdApGfU0FVWifJALn9dW7vuUBYoJCsMdZAdKYJqgt7JRtfs4U603l
	 x0dJC9SIguvbDgcAEmb2Mu/cigPHgMvnVsnt8UyiJD9rFBspJL+1VhllBJAxBYxr+Li1R
	 upD5Xm612iAlVLnaFpueCZ7+PRCqey8Irkfu3X6nxYrcKTu0Vj98uisE/8JUSIaKHZkjf
	 HbGC3SjfKfYOTfvAqbCaUnex4NfguoyJYtV91OXdLt2X4WNH5e5q4waAR7baD0d+KPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W0WnGg1k2YBJyMOGczoKEHK/cFlg3xG+gwvY5KAlOtY=;
	b=R+Ocw3EoASwAaO4wagrQJcNS1YEN/XT5HgVU6kWNO9n8SyEZdHG/oKeEYVrgKFxjjZv9
	 a1krdpvqv2hDgZXaJmyxO923PZnZ+w6f9rSsMRKAxx3G9qisc64vbV7kN7nvxmxW2sLgA
	 shyBYfQ5y7AwVFxBqPgThu03MN8kocPMA84NUERwjE38NPUNB3y7LLoTe7ecKWb3QsPvM
	 QenV5L4E8TxInrcrBb5HPpf4SugktYJjSnrFvjTvaDIzCNb1XnHXn9KQt9KTaUTqOqfP1
	 hmWmjn6u4FzghFVSwYDW31hEjP9fofxJ5OvXbxKHJN1614OcjnzGckIaadaEjDGKWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6feWGgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C22606A31F
	for <linux-rtc@vger.kernel.org>; Sat,  2 Jan 2027 15:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j6feWGgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A5E1F000D2;
	Sat,  2 Jan 2027 15:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798902276;
	bh=W0WnGg1k2YBJyMOGczoKEHK/cFlg3xG+gwvY5KAlOtY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j6feWGgmvtwtVLVqnaz5GWcfxgNGqVDV+8fvtGhi9j3c4wbLrBZg7SisOgGqMyA8K
	 2wa7p5O7l4YAfvt+ECAYi+McBfIM1V+eaefRIA6T2ZTuILPcBZtt+19VkVvJan3WJm
	 N6xZhX0Z6lMPXAdL9K5dnK9Z4WsvFCxHUedYG5FPlPeAOXT2hc93hLbETSHc+0o4gd
	 upLG+32ubbKE46+H8L1tKJOfUvVBq3iGbDBXy7Rlsx83Gx2BNheznQlr2fkPiIwWoq
	 v1Bi3KEQaee3r5REOnBIHxuE/mDo5SlH1S+Mpu52WUQAcsbEECQrRqtG8qYAzS3lnm
	 xEs6ukE/IABcQ==
Message-ID: <sashiko-outbox-295553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: interface: Release the wakeup source when reading
 the time fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Nagy" <andy1210@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com>
References: <20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com>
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
Date: Sat, 02 Jan 2027 15:04:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: UAF on rtc->dev.parent in rtc_timer_do_work() pm_relax()
  error path
--

commit 8806ab5733ffc5b7f3ae64032da388e2ae6f491e
Author: Daniel Nagy <info@danielnagy.dev>

rtc: interface: Release the wakeup source when reading the time fails

This commit adds a pm_relax(rtc->dev.parent) call to the __rtc_read_time()
error path in rtc_timer_do_work() so the RTC wakeup source does not stay
active when reading the time fails.

> diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
> index 96626f8068f93..59fbbafb076c4 100644
> --- a/drivers/rtc/interface.c
> +++ b/drivers/rtc/interface.c
> @@ -980,6 +980,8 @@ void rtc_timer_do_work(struct work_struct *work)
>  again:
>  	err =3D __rtc_read_time(rtc, &tm);
>  	if (err) {
> +		/* the callers' pm_stay_awake() must not be left active */
> +		pm_relax(rtc->dev.parent);
>  		mutex_unlock(&rtc->ops_lock);
>  		return;
>  	}

[Severity: Medium]
Can pm_relax(rtc->dev.parent) cause a use-after-free when __rtc_read_time()
fails with -ENODEV after the parent device is unregistered?

devm_rtc_unregister_device() calls cdev_device_del() and sets rtc->ops to
NULL, leaving cancel_work_sync(&rtc->irqwork) to rtc_device_release().  If
rtc->dev stays pinned by an open /dev/rtcN fd, device_del() drops the
parent reference without clearing rtc->dev.parent and the parent is freed.

CPU0                                kworker
device_unregister(parent)
  devm_rtc_unregister_device()
    cdev_device_del(...)
      device_del(&rtc->dev)
        put_device(parent)
    rtc->ops =3D NULL
  put_device(parent)
    /* parent freed; rtc->dev
       still pinned */
                                    rtc_timer_do_work()
                                      __rtc_read_time() -> -ENODEV
                                      pm_relax(rtc->dev.parent)
                                        <-- use-after-free

Previously, the error path returned without touching rtc->dev.parent.  Now
pm_relax() dereferences the freed parent to take dev->power.lock and read
dev->power.wakeup, which can corrupt slab memory, hang on the spinlock, or
panic the kernel.

Skipping pm_relax() when !rtc->ops, or canceling rtc->irqwork and relaxing
the wakeup source in devm_rtc_unregister_device() before cdev_device_del(),
would avoid dereferencing the freed parent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-rtc-wakeup=
-source-v1-1-5810fef407c1@gmail.com?part=3D1
