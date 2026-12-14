Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222357;
	b=QsSBXsobyvofRGBWL3xE99oRtntqSfj1muQv6LE+TMsR4yOH0zJ6O7Jd1k97CD/WlTtI
	 mLyCYELU0n7TR5cFprRahHpRmvmvRTUwp/4y6H4zp7HMJ20tqPnq3vr+qO+SBYxwRHcgA
	 iEOof43LTVK4Z0+4w5keOMSdWVeYXCj+5py8pVgMwUVSsPbrV6RNXL63I/o09W9upgqf3
	 NQsf+PosiE7orO43+YX+aiZzZAmhjwd87UI6x0e6Z/muiDtWrphG9BFdtgZGwTuDBdtls
	 SjDI2qKb9OVP8CHSpVVds6e6lLC3NQRDOIHUTfWqnmqTwYFe3lf/wUcnEfUrC0vSQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OUrLgcktJ1uvVJZguzGSSJq/eLMQrvjd1cXe/PdGIGU=;
	b=nRvdxNg4Pxd0aT4VK8LnCm8RI+93gZXjvbRHyzBGeXGwN1EbZvWEsJqKzFAnyPl2pgEQ
	 +y8am+pYbx+6bTbwH7iy4ysXny52yRVS8BTgEB9G03IbijqBRdk3OXWOS+Pa4U+K5pa5s
	 QmECr3FIaUzEAW6A1ePiub9r6OamclsVFDi2p2BRxbIdy8GdDsnaZAuh+1132taDBQSWi
	 GDZOPn/6fN0ocMTU/wcqBzMZW9Hl2EUynW9dGaz+wYM/E1VgP1y7EouBGXVh3SPJ57tsz
	 719rdPcT0NEg9I7dOfQb425Kq0srBKg7e5ChJcdhsqR9cZJ+CTCltpV8GLkY07fPVag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSmXpU5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069A0606A31D
	for <linux-rtc@vger.kernel.org>; Mon, 14 Dec 2026 04:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSmXpU5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B807A1F00936;
	Mon, 14 Dec 2026 04:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222356;
	bh=OUrLgcktJ1uvVJZguzGSSJq/eLMQrvjd1cXe/PdGIGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nSmXpU5ss43p29aUzLWaI4Mj1K38yjw8xAjfvZhQVUEn2f59GyoezBcOczp1cw4zI
	 gJAoDqDPGHg4ZTXfjBwMEKSUS9Bl3riVuMD6LAwDtIuTfr1qLcdUKPCIitCzJyeExb
	 vbN6i8GMotfkCsX8BXyUo8u2udNChKHw9gPkAIJVzYCQjPuC8FGWMn4PRl5F8rKHm2
	 doTrWOQ5ihghv6OxqWcwvVYcnLpWbSHyiLt2cWV0fr6CM65Sg0Q71E7XAZTQXN6SMl
	 tmRwqKvf8NiYhE18bHIyG+8mXu9iLWEpgtRgaG09DpECVdlaqzJzsBZznO7LFisCID
	 /EjsIVH8cnewA==
Message-ID: <sashiko-outbox-267793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink
 instance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-2-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
 <20261213-gio-framework-rtc-driver-2026-10-12-v4-2-0de36b8ff895@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 04:25:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] soc: qcom: unscoped __free(kfree) in switch in
  pmic_glink_gio_callback()
- [Low] soc: qcom: timeout-completion race in pmic_glink_gio_wait_ack()
--

commit 149ffc5df73b06299e194bf1e8fd1507d4301013
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: pmic_glink: Add GIO pmic_glink instance

This commit adds the pmic_glink.gio auxiliary driver to expose SoCCP GIO
register reads, writes, and alerts over PMIC GLINK, and enables the GIO
auxiliary device on Glymur.

> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_gl=
ink_gio.c
> new file mode 100644
> index 0000000000000..ccc0b9a54ca2f
> --- /dev/null
> +++ b/drivers/soc/qcom/pmic_glink_gio.c
> @@ -0,0 +1,523 @@

[ ... ]

> +static int pmic_glink_gio_wait_ack(struct pmic_glink_gio *pgio)
> +{
> +	unsigned long left;
> +	int ret;
> +
> +	left =3D wait_for_completion_timeout(&pgio->ack, PMIC_GLINK_SEND_TIMEOU=
T);
> +
> +	scoped_guard(spinlock_irqsave, &pgio->lock) {
> +		ret =3D pgio->ack_error;
> +		pmic_glink_gio_reset_transaction(pgio);
> +	}

[ ... ]

> +	if (!left) {
> +		dev_err(pgio->dev,
> +			"GIO transaction timed out, response may still be in flight\n");
> +		return -ETIMEDOUT;
> +	}
> +
> +	return ret;
> +}

[Severity: Low]
Can pmic_glink_gio_wait_ack() return -ETIMEDOUT even after the transaction
has already completed?

CPU0                                CPU1
pmic_glink_gio_wait_ack()
  wait_for_completion_timeout() -> 0
                                    pmic_glink_gio_callback()
                                      spin_lock_irqsave(&pgio->lock)
                                      memcpy(pgio->buf, rx_resp->data, ...)
                                      pmic_glink_gio_complete_transaction()
                                        pgio->pending =3D false
                                      spin_unlock_irqrestore(&pgio->lock)
  spin_lock_irqsave(&pgio->lock)
  ret =3D pgio->ack_error
  pmic_glink_gio_reset_transaction()
  spin_unlock_irqrestore(&pgio->lock)
  if (!left)
    return -ETIMEDOUT  <-- discards completed result

When wait_for_completion_timeout() returns 0, pgio->pending stays true until
pgio->lock is acquired, so a racing callback can still copy the response
into pgio->buf and clear pgio->pending.  Checking only !left then logs a
timeout and returns -ETIMEDOUT instead of the completion result.

Recording timed_out =3D !left && pgio->pending under pgio->lock before
resetting the transaction and testing timed_out would report the actual
outcome.

[ ... ]

> +	switch (opcode) {

[ ... ]

> +	case GIO_OPCODE_ALERT_IND:

[ ... ]

> +		struct gio_alert_work *alert_work __free(kfree) =3D
> +				kmalloc_obj(*alert_work, GFP_ATOMIC);
> +		if (!alert_work)
> +			return;

[ ... ]

> +		break;
> +	default:
> +		break;
> +	}

[Severity: High]
Does declaring alert_work with __free(kfree) directly inside the switch
block break the default: branch?

Because case GIO_OPCODE_ALERT_IND: has no enclosing braces, default: falls
inside alert_work's scope and jumps past its initialization.  This fails to
compile under Clang, and under GCC calls kfree() on an uninitialized stack
pointer when an unrecognized opcode arrives.

Wrapping the GIO_OPCODE_ALERT_IND case body in braces (or moving alert
handling into a helper) confines alert_work to that case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-gio-framew=
ork-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com?part=3D2
