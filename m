Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222373;
	b=iY00KQHeewI0THH/nNOIxP5ytqWYeYfaOIdSqMQi97omIfXxz0jXu9dcfUDoHX3u2gsf
	 7uDe6oID2UbtM/ladONO2LuHgLLAEdU2PL1Ex65FbvDdpPPUcMxmC6+QQbonLeLKjt28h
	 cYt4WpcZuOO/1K5R14Aw6w5Qo6l4I/SQ9dAhwtZNm4GnxIiC0LP8otIbQiClBLwRbz+o2
	 I7VHMY99HDsu0tOwEhggXad7yBjH3RT9+rDgiuduDvAJV1HXnlH2OiAFM7g9rhGjIx34d
	 6ogvH+Mfg3e07s3cu+/VgTU0ufI8vlRI7JyNsJJqrmraQRLsqU5AM64eGhL9epHrAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7fXqMyvw0jgsyzC5VQXGslLB2dfONxqKyceTgSDHd2w=;
	b=5tW6lVuY0XtgfbGdP0diC2qJcS16j62NCbJmuvF1Dlh8kYU1uvJQdCZrved2Pb9AKYBw
	 1RgBAe19SzKxw+UKnjOUgEDMFx0MuBsYvmconuIDMvu2DyoMcO5VC8x0DM72loxy2sT9t
	 xbcvifmM0dRPLAeLdj0MoEA0t+DrUMVVlQVVuE3TcHlTfj5uBUK56pewJfx7czbENApVX
	 eUiU0oq4MNg4ueTzEpQ9CuQCuAmllF1SK33ExdkcxrmgrDNj5yibyuiz5KUNR6lNzz+Ql
	 Sk/I8tNfP4Xm/z2LqV/gFn9H4P73hUzJCaMVlz9ubitOC1x1Fei1T1b7pIrHttJp6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9WNc1oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B0D606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 04:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9WNc1oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6662E1F00936;
	Mon, 14 Dec 2026 04:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222372;
	bh=7fXqMyvw0jgsyzC5VQXGslLB2dfONxqKyceTgSDHd2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9WNc1oZTjMKhIAvHekKfdx8HQJwXKq8SK9RPqxv5NvBsLbRcpmc9hx03YjLkN1c8
	 nB0tAIq0iggRLb0u8xD9tLuxIcHRodPYP8fx9XxVSxJr7VTrns48P02zLsNQMljvFD
	 vZvBCJjuDs2XE1LPn3eguqZY3NIMGXF94fY6VrBHPsDB06+wdQdm7QNiVUnmkx5nPj
	 jn3d8JUP7h1yj1GzJw7asqtxBc2AhySAlgkNXZeCLBkhDGie1RPEpEPqOLJGjsaK9h
	 UQbRzXfxE6XLbfkMl8YTZJoAqO0fVE4idsan3JmT9YgWqWB+hxGyAoKVD2wDTLbwgS
	 XsHu7KZphQ+tA==
Message-ID: <sashiko-outbox-267794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer
 once the service is up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-4-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-4-0de36b8ff895@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 04:26:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: split locking in pmic_glink_gio_init_work() races
  PDR and remove
- [Medium] soc: qcom: consumer_lock vs ack inversion stalls
  pmic_glink_gio_remove()
--

commit ca29f709e83dccfa9a71934e9e461a7f9f01d635
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up

This commit creates the "rtc" auxiliary consumer device from
pmic_glink_gio_init_work() once the PDR service is up, and adds
pgio->consumer_lock to serialize consumer creation against
pmic_glink_gio_remove().

> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_gl=
ink_gio.c
> index ccc0b9a54ca2f..d6433af6e909f 100644
> --- a/drivers/soc/qcom/pmic_glink_gio.c
> +++ b/drivers/soc/qcom/pmic_glink_gio.c

[ ... ]

> @@ -310,12 +314,28 @@ static void pmic_glink_gio_init_work(struct work_st=
ruct *work)
>  {
>  	struct pmic_glink_gio *pgio =3D container_of(work, struct pmic_glink_gi=
o, init_work);
> =20
> -	guard(spinlock_irqsave)(&pgio->lock);
> +	scoped_guard(spinlock_irqsave, &pgio->lock) {
> +		if (pgio->removing || !pgio->service_up)
> +			return;
> +
> +		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
> +	}
> +
> +	/*
> +	 * Create GIO consumers after PDR to ensure the transport
> +	 * is up before consumers use the GIO regmap device. Hold
> +	 * consumer_lock and re-check @removing, which remove() sets
> +	 * under the same lock, so no consumer is created once the
> +	 * transport has been torn down.
> +	 */
> +	guard(mutex)(&pgio->consumer_lock);
> =20
> -	if (pgio->removing || !pgio->service_up)
> +	if (pgio->removing || pgio->rtc_aux)
>  		return;
> =20
> -	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
> +	pgio->rtc_aux =3D devm_pmic_gio_add_consumer(pgio->gio, "rtc");
> +	if (!pgio->rtc_aux)
> +		dev_err(pgio->dev, "failed to add RTC consumer\n");
>  }

[Severity: Medium]
Can releasing pgio->lock before acquiring pgio->consumer_lock allow the RTC
consumer to be created after a PDR down notification?

After acquiring pgio->consumer_lock, pmic_glink_gio_init_work() re-checks
pgio->removing and pgio->rtc_aux, but not pgio->service_up.  Because
pmic_glink_gio_pdr_notify() only takes pgio->lock, it can bring the GIO
state down in the gap:

kworker (init_work)               PDR notify
pmic_glink_gio_init_work()
  lock(&pgio->lock)
  pmic_gio_set_state(..., UP)
  unlock(&pgio->lock)
                                  pmic_glink_gio_pdr_notify(DOWN)
                                    lock(&pgio->lock)
                                    pgio->service_up =3D false
                                    pmic_gio_set_state(..., DOWN)
                                    unlock(&pgio->lock)
  lock(&pgio->consumer_lock)
  if (removing || rtc_aux)
  devm_pmic_gio_add_consumer()    <-- probes RTC while gio->online is false

During probe, __devm_rtc_register_device() runs the one-shot rtc_hctosys(),
which fails in pmic_gio_regmap_bus_read() with -ENOTCONN because gio->online
is false.  Because __devm_rtc_register_device() ignores that failure,
pgio->rtc_aux is latched non-NULL and later PDR up events never retry it.

Separately, because pmic_glink_gio_remove() acquires consumer_lock before
pgio->lock, init_work can still run its pgio->lock block while remove()
already holds consumer_lock and emit a spurious PMIC_GIO_STATE_UP transition
right before remove() brings the state down.

[ ... ]

> @@ -490,14 +511,16 @@ static void pmic_glink_gio_remove(struct auxiliary_=
device *adev)
>  {
>  	struct pmic_glink_gio *pgio =3D dev_get_drvdata(&adev->dev);
> =20
> -	scoped_guard(spinlock_irqsave, &pgio->lock) {
> -		pgio->removing =3D true;
> -		pgio->service_up =3D false;
> -		if (pgio->pending) {
> -			pgio->ack_error =3D -ENODEV;
> -			pmic_glink_gio_complete_transaction(pgio);
> +	scoped_guard(mutex, &pgio->consumer_lock) {
> +		scoped_guard(spinlock_irqsave, &pgio->lock) {
> +			pgio->removing =3D true;
> +			pgio->service_up =3D false;
> +			if (pgio->pending) {
> +				pgio->ack_error =3D -ENODEV;
> +				pmic_glink_gio_complete_transaction(pgio);
> +			}
> +			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
>  		}
> -		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
>  	}
> =20
>  	cancel_work_sync(&pgio->init_work);

[Severity: Medium]
Will taking pgio->consumer_lock here prevent pmic_glink_gio_remove() from
aborting an in-flight GLINK transaction started during RTC probe?

pmic_glink_gio_init_work() holds consumer_lock across
devm_pmic_gio_add_consumer(), which synchronously probes rtc_qcom_gio_probe=
()
and runs rtc_hctosys() -> rtc_qcom_gio_read_time() -> pmic_glink_gio_read().
That waits on pgio->ack in pmic_glink_gio_wait_ack():

kworker (init_work)               remove()
pmic_glink_gio_init_work()
  lock(&pgio->consumer_lock)
  devm_pmic_gio_add_consumer()
    ... -> rtc_hctosys()
      pmic_glink_gio_read()
        wait_for_completion_timeout(&pgio->ack, ...)
                                  pmic_glink_gio_remove()
                                    lock(&pgio->consumer_lock) <-- blocks
                                    /* cannot complete(&pgio->ack) */

When pmic_glink_remove() deletes gio_aux without a PDR down notification,
pmic_glink_gio_remove() is the only path that completes pgio->ack with
-ENODEV.  Blocking on consumer_lock first stalls teardown under device_lock=
()
for the 5-second timeout (up to 10 seconds with pmic_glink_send() retries).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-gio-framew=
ork-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com?part=3D4
