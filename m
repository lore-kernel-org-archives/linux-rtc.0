Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568086;
	b=OTs49zGntIw9SaBkkYYBuH0WkHBbQKObeL+Mkzb1CT03fqzLE08UdgFg8vHIVgCQ8xHX
	 vmQkHQ8GlFy+oEdfZ2YFyehjK/u4uMErBNDLKG/CpCQmxwlbyeg6ePJzYa+cDXIL4q1Vp
	 ecKvEZ7ggrp1Xnbw6yV4PXHT6n5Ot4sJdrLSFcBZ9C3vVqLk8UJMYczBWwT3vS3/aRs50
	 cs9pVZHhzGZEJvWR/Gb7k2Gk2syUZYZ7MRqusSim9/T05d8EUuuTOKzHRgCDKZhk6wFp3
	 xI3uCvVn+EfkOYIjx8oM1qPIuQDr/flDgtPhs5W09wKxDWxAVNaUrsqITzbYC7i4new==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BYxOZQsuzEznrd7A9KCyPbHRsCt8CDB/TSk4Cbs9OxU=;
	b=NtYX2YGOGIBrq2JROryRhfBDSl5C/3TfkYp1B9JqgJR3qxhrGv57lJNiliQm1M8cCyXP
	 zCo/aVpRLmRvSRo8eCS1dBShlrpuapK9dFxwdCFHU6LvyjqEg4fOzhMl6OiAzMGouCcxZ
	 9tlinUiSQDC/2Xw/bx7yuLDf4NCum5a2xbVm0Y2sIcPhNNTb+gh0/YbK4ZmTz//3jakPS
	 7xmuS//NZ2vdI5FthTa/iv1j5zXQFCICYdPGskjbAEiJvozNMS+dSx51/NEUFkshG1HTl
	 Q48BavDEFnyRX9QPvG2U7y1VI+TCvi/wXZUpBu5uzRAG4+znJ7hzcz4FigCInM+6Dlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHz7sWP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBC9606A32C
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 04:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHz7sWP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8621F000DB;
	Fri, 18 Dec 2026 04:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568085;
	bh=BYxOZQsuzEznrd7A9KCyPbHRsCt8CDB/TSk4Cbs9OxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHz7sWP6d0SxhrHr5JqklGNHCkcQWhnlejdQBr9aVa0aNi6dJxauxWys9+ymIILUg
	 orgiItymE8Qg+KFhKo2sELQzWVaqsnbaKAQkzk6TBBDw+PIX5cWaNQUe5Y8XgTty5f
	 CSlsQFxXXwLylLyt1h8xQCprfcp0jNkF8345SUCxMjtMuc23sQ8/vEJP2eHwc828XE
	 wT7ebZSgwE0Tf3EHDeBg00KlQPKCF5t1iMNUr+nY+6QCnspWcMDRktRi8h8tmA73q0
	 GMcWdFw6hzjAGol78ZJQaU4CNkr9jdsww3zoIEZJnKu0qPbotnxRF8H5wiJYAABcGh
	 W4giQp48F/kYA==
Message-ID: <sashiko-outbox-276695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink
 instance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-2-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
 <20261217-gio-framework-rtc-driver-2026-10-12-v5-2-28d08690b655@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 04:28:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] soc: qcom: pmic_glink_gio: prepare-then-send race sends
  aborted request
- [Low] soc: qcom: pmic_glink_gio: open-coded
  devm_alloc_ordered_workqueue()
--

commit 7001e20b62d184e790efcfcbc66098c1dd8092c4
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: pmic_glink: Add GIO pmic_glink instance

This commit adds the pmic_glink_gio auxiliary driver to expose Qualcomm
SoCCP GIO register access and alert notifications over PMIC GLINK, and
enables the GIO client on Glymur.

> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_gl=
ink_gio.c
> new file mode 100644
> index 0000000000000..50aaf87c0087d
> --- /dev/null
> +++ b/drivers/soc/qcom/pmic_glink_gio.c
> @@ -0,0 +1,530 @@

[ ... ]

> +static int pmic_glink_gio_read(struct pmic_gio_device *gio, unsigned int=
 reg,
> +			       void *val, size_t val_size)
> +{

[ ... ]

> +	ret =3D pmic_glink_gio_prepare_transaction(pgio, GIO_OPCODE_BLOCK_READ,=
 val, val_size);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D pmic_glink_send(pgio->client, &req, sizeof(req));
> +	if (ret) {
> +		dev_err(pgio->dev, "Failed to send GIO read request to 0x%05x: %d\n", =
reg, ret);
> +
> +		scoped_guard(spinlock_irqsave, &pgio->lock) {
> +			pmic_glink_gio_reset_transaction(pgio);
> +		}
> +
> +		return ret;
> +	}
> +
> +	ret =3D pmic_glink_gio_wait_ack(pgio);

[Severity: Medium]
Can pmic_glink_gio_read() and pmic_glink_gio_write() transmit a request
over GLINK after the transaction has already been aborted?

pmic_glink_gio_prepare_transaction() marks pgio->pending true and drops
pgio->lock before pmic_glink_send() runs.  If pmic_glink_gio_remove()
runs in that window, it completes pgio->ack with -ENODEV while pg->ept
is still active, and pmic_glink_send() only checks pg->ept:

CPU0                                  CPU1
pmic_glink_gio_read()
  pmic_glink_gio_prepare_transaction()
    pgio->pending =3D true
    unlock(&pgio->lock)
                                      pmic_glink_gio_remove()
                                        pgio->removing =3D true
                                        pgio->ack_error =3D -ENODEV
                                        complete(&pgio->ack)
  pmic_glink_send()  <-- sends aborted request while pg->ept is active
  pmic_glink_gio_wait_ack()  <-- returns -ENODEV immediately

The same window exists with pmic_glink_gio_pdr_notify() aborting with
-ENETRESET while pg->ept remains active or is re-probed before
pmic_glink_send() runs.  Firmware then executes an aborted write whose
caller saw an error and leaves an orphaned response in flight; because
gio_read_resp and gio_write_resp carry no sequence or register
identifier, that reply can later be matched by the next pending
transaction of the same opcode.

[ ... ]

> +static void pmic_glink_gio_destroy_wq(void *data)
> +{
> +	struct workqueue_struct *wq =3D data;
> +
> +	destroy_workqueue(wq);
> +}

[ ... ]

> +	pgio->wq =3D alloc_ordered_workqueue("pmic_glink_gio", 0);
> +	if (!pgio->wq)
> +		return -ENOMEM;
> +
> +	ret =3D devm_add_action_or_reset(dev, pmic_glink_gio_destroy_wq, pgio->=
wq);
> +	if (ret)
> +		return ret;

[Severity: Low]
Can this use devm_alloc_ordered_workqueue() instead of open-coding
alloc_ordered_workqueue() with pmic_glink_gio_destroy_wq() and
devm_add_action_or_reset()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-gio-framew=
ork-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com?part=3D2
