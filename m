Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=DSyqb9y/CD0vLZ8NPWIJIjtSnlTCdjzwRl6/AUREbgJT4Zl0zi1LXa16mje/Bqgz/gdm
	 ka1fipYa5UXVnI0lbevMC84wGeC9RoMUfTGDMF15ckWSgDxWYDJZ/jCJLDdu0cHv9Qe6T
	 LcYXRyKkak2eeYmrfPCMA0DJXxQHYNpN+xRBi6v+K4L9VF5JVmIu3woQdpkzWZKMhAJnc
	 6TqkaSddEl63EbwTonws1zWIE0uB3fRH8PG5xbpVjHNzAzKMCYdsPswsoJ6aKwFA8yLyW
	 tx/Gc4+PvfVfahsc7F4C70LTMUxFymDcbUk7igFkx+UArmUxFsJWHOLoPGA5MC8a7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sq4WciydMjUs2PP1p6+nyGRlTsZ5W2f/LU74kygQusc=;
	b=jQkxoB0CuTNq2GHngSreBNLdY8jX9qVjPo6sGRjAO7NT5ts8Wfdd4i+iC66Zm3OBwzf2
	 OQDI8DqwqhmZ92ZsqhCmeWTeYzGUR14WiugGd5RujTQ4n4AZgUUx1JfbZtlLpku+0lZdx
	 lKIzjQ+EL7AVE2k0f7wU2Yi9t5in+d4ZgIU2f6bSGNi4lsVXpzEgzKNPNZQRhl/QJK4sp
	 h5z/TeMevs++LPnv0BfibxKquNmQsQNO3O3z2e/2sDWaDLOeNRGLQYPY6TgaiGFeqUNVh
	 hpTEMFXARbW0r3bR+eWtHTv4fJ7eNJE9wMLs/SA8yC55b35mjUgtH1NlJ0gkhgPEbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5kX7Emx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA22606A680
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5kX7Emx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C34251F0154C;
	Thu, 17 Dec 2026 16:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523346;
	bh=Sq4WciydMjUs2PP1p6+nyGRlTsZ5W2f/LU74kygQusc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F5kX7EmxE26x8p3hHjC1ZTtikj1U2CSLjoR39tOC16/iWJGD2PArUX2jN6D1s6jB6
	 OEejFW43L5HBBPiEwwe7TRpVODA1H2lBw5FDoqCvyiZ4yZxYxXeWDxYl8bmy0rl6cy
	 KeoKyhXBpATfjVpBC4u8bH6A6MLD9Uuwgh46jePEHHaiN1zC1W8SkhXiBvmxZkfAo3
	 lEFTFPin+bKCmlVwgqhskGPehF3QNR2KFaZs1vbh+l3Oftaw4tBGSD7lsBxaUdn+Rd
	 odkGplg+/AliCny3iT/Bmz0nQM1xmepx1WD30KkH2Plqq27nfUsYyfYe9kzEJYpUNx
	 XegBLo+zPz9sw==
Message-ID: <sashiko-outbox-275610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerome Brunet" <jbrunet@baylibre.com>
Cc: linux-rtc@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
References: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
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
Date: Thu, 17 Dec 2026 16:02:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rtc: meson-vrtc: stale AO_DEBUG_REG2 not cleared on probe or
  power-off
- [Low] rtc: meson-vrtc: unsynchronized alarm_time access in
  meson_vrtc_shutdown()
--

commit 26a37eee5cbd481225e5ade8fd2594f4d1d4dce1
Author: Jerome Brunet <jbrunet@baylibre.com>

rtc: meson-vrtc: arm the wake-up alarm at power-off

This commit factors the wake-up alarm programming out of
meson_vrtc_suspend() into meson_vrtc_arm_wakeup() and adds a shutdown
callback that invokes it on SYSTEM_POWER_OFF.

> diff --git a/drivers/rtc/rtc-meson-vrtc.c b/drivers/rtc/rtc-meson-vrtc.c
> index e5f9f05ffee04..bf85f13dd63cc 100644
> --- a/drivers/rtc/rtc-meson-vrtc.c
> +++ b/drivers/rtc/rtc-meson-vrtc.c

[ ... ]

> @@ -135,8 +141,16 @@ static const struct of_device_id meson_vrtc_dt_match=
[] =3D {
>  };
>  MODULE_DEVICE_TABLE(of, meson_vrtc_dt_match);
> =20
> +/* The firmware keeps the alarm through power-off and powers the system =
back on. */
> +static void meson_vrtc_shutdown(struct platform_device *pdev)
> +{
> +	if (system_state =3D=3D SYSTEM_POWER_OFF)
> +		meson_vrtc_arm_wakeup(&pdev->dev);
> +}
> +
>  static struct platform_driver meson_vrtc_driver =3D {
>  	.probe =3D meson_vrtc_probe,
> +	.shutdown =3D meson_vrtc_shutdown,
>  	.driver =3D {
>  		.name =3D "meson-vrtc",
>  		.of_match_table =3D meson_vrtc_dt_match,

[Severity: Medium]
Can this leave a stale wake-up delay in vrtc->io_alarm across boots?

On suspend, meson_vrtc_resume() explicitly clears vrtc->io_alarm to 0 on
wake-up.  After power-off, the system comes back through meson_vrtc_probe()
instead, which never clears vrtc->io_alarm, and meson_vrtc_arm_wakeup()
leaves it untouched when vrtc->alarm_time is 0 or already in the past.

If the system is powered off with an alarm armed and then booted via a
non-alarm source (or on firmware that does not clear the register), a later
normal power-off or suspend without an alarm can unexpectedly wake the
system back on.

Clearing vrtc->io_alarm in meson_vrtc_probe() (or writing 0 in
meson_vrtc_arm_wakeup() when no future alarm is pending) would prevent
stale values from surviving across boots.

[Severity: Low]
Is vrtc->alarm_time accessed without synchronization here?

kernel_power_off() calls device_shutdown() before stopping userspace tasks
or workqueues, holding only device_lock().  Meanwhile,
meson_vrtc_set_alarm() updates vrtc->alarm_time under rtc->ops_lock, which
meson_vrtc_shutdown() does not hold:

CPU0                              CPU1
kernel_power_off()
  device_shutdown()
    meson_vrtc_shutdown()
      meson_vrtc_arm_wakeup()
        if (vrtc->alarm_time)
                                  rtc_set_alarm()
                                    mutex_lock(&rtc->ops_lock)
                                    meson_vrtc_set_alarm()
                                      vrtc->alarm_time =3D 0
        vrtc->alarm_time - local_time  <-- data race / bogus delta

Because meson_vrtc_arm_wakeup() reads vrtc->alarm_time multiple times with
plain loads, a concurrent alarm update causes a data race and can compute a
bogus or dropped wake-up delay.

Using READ_ONCE()/WRITE_ONCE() (or locking) and reading vrtc->alarm_time
into a local variable once in meson_vrtc_arm_wakeup() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-amlogic-sh=
utdown-rtc-v1-1-da21eb89012b@baylibre.com?part=3D1
