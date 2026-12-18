Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594586;
	b=gBZPaHWxmhN/+50rA9DVQ8E28kjTNubQQuBE4CUiZV1zFvaBiKDDvAiyRXJAFetLPFQ3
	 O+h3JNlqGxe+ZMwNkNo13S85UjlJd7xbjv4cXbIDroHyVoBLY9VdUb98T+hOlyPaRHx3G
	 qvGmkmEnJKb1eYB+ZlyMYcYCDp9fx1VoCNMOEJzgYzUkr70N6GlgPC9QRjTumQO9uc+2w
	 +NFsREK/UcHhugivCsYVGZB+RkyCQuoMDUgNWEwnU1PM+U4GkcqSLj57JWMVGFQUahu5U
	 xgn8cMlviWGW3qj+elBAb1M+7nW4lgXhTW2w/jBMhE+rVBP6JRYf3RXgc0Z8seHlnmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rPz+CmOep6XaMHFzQFO0wvkh04y8yNMSN3ojDcqPSGU=;
	b=L+sMEAmE/qkf62YkZKKiAStBMnzmUFOXKry0RrfLvUdaZX9OYStrpPk2bBhBgqWxAAPb
	 TmPRMAPR/TCH3XiTTm6VBJi+C1WIHGukd2YTn03Au6WMlAwNU0GOrjgIeGGXdHxOfBYmQ
	 zlb2Kh7Ae14Lh9aCsE59DLR22afTkYXGgFAcV7Z7Ws9b5VKGoEKCaxH0uI6KH50CyTSxw
	 DArg4OiM7mMPO1P5VfZGYydrdHQbTarB2tALVbAOBnF/K+bSluiTIn5dakFHwsxZ9Xu9K
	 Y2oiMcZdlDCQquZd3fI3jQLZRi6124o7jyD3eqKfdvsZXkSUlzpWGOShstRZMvlfzPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epkapwS1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441D5606A69B
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=epkapwS1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46971F000DA;
	Fri, 18 Dec 2026 11:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594585;
	bh=rPz+CmOep6XaMHFzQFO0wvkh04y8yNMSN3ojDcqPSGU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=epkapwS1d6Nct/TQ1RQVO1andCUW6RZuu7pNZ3hF5XraMeBcPmT4hhx8OdrerR+I0
	 J24IB39ue8rS6bP7tbwGQqj/stLOhfB3/e/LOk79flRld3WubisViPoDphOTP9hqG9
	 sAsyr0c3FF3GhrxpFP86r9Ul+x0CEZk8VwAIWBQvOnV9JhAUAh8lZHF0Vs/H0548Ze
	 GPMhuqnd7QCIaqyN8ySCuusooS/GostteYfTe0K4GhQsMBz/kGk+ruxPnPEa0Wb9EN
	 9fjkOaXhm6ZPriRE7++csYJOZNXtDUfexgAbr5MG1qcwCipI4q9/lutOqBqfyHRrnv
	 jriaQxr1qTzCA==
Message-ID: <sashiko-outbox-277508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] soc: qcom: Add pmic-gio GIO framework driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-1-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
 <20261218-gio-framework-rtc-driver-2026-10-12-v6-1-b1cb790c2d66@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:49:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soc: qcom: pmic_gio: mixed ERR_PTR/NULL returns and missing API
  docs
--

commit d2165878863bf5e42198b1b66734e0228002004a
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: Add pmic-gio GIO framework driver

This commit adds the Qualcomm PMIC GIO framework driver, providing a
regmap abstraction over transport-supplied read and write operations,
transport state notifications, a virtual irqchip for alert dispatch,
and devm-managed helpers for transports and auxiliary consumers.

> diff --git a/include/linux/soc/qcom/pmic_gio.h b/include/linux/soc/qcom/p=
mic_gio.h
> new file mode 100644
> index 0000000000000..4e6c74a3ba013
> --- /dev/null
> +++ b/include/linux/soc/qcom/pmic_gio.h

[ ... ]

> +#if IS_REACHABLE(CONFIG_QCOM_PMIC_GIO)
> +struct pmic_gio_device *devm_pmic_gio_register(struct device *dev,
> +					       const struct pmic_gio_device_ops *ops,
> +					       void *drvdata);
> +struct auxiliary_device *
> +devm_pmic_gio_add_consumer(struct pmic_gio_device *gio, const char *name=
);
> +void pmic_gio_set_state(struct pmic_gio_device *gio, enum pmic_gio_state=
 state);
> +bool pmic_gio_is_online(struct device *dev);
> +int devm_pmic_gio_register_notifier(struct device *dev, struct notifier_=
block *nb);
> +int pmic_gio_irq_find(struct device *dev, u8 peripheral_id, u8 alert_id);
> +void pmic_gio_handle_alert(struct pmic_gio_device *gio, u8 peripheral_id=
, u8 alert_id,
> +			   const void *payload);
> +int pmic_gio_irq_get_payload(unsigned int irq, void *payload,
> +			     size_t payload_size);
> +#else
> +static inline struct pmic_gio_device *devm_pmic_gio_register(struct devi=
ce *dev,
> +							     const struct pmic_gio_device_ops *ops,
> +							     void *drvdata)
> +{
> +	return ERR_PTR(-EOPNOTSUPP);
> +}
> +
> +static inline struct auxiliary_device *
> +devm_pmic_gio_add_consumer(struct pmic_gio_device *gio, const char *name)
> +{
> +	return NULL;
> +}

[Severity: Low]
Should devm_pmic_gio_register() and devm_pmic_gio_add_consumer() use a
consistent error-return convention, or at least document their contracts?
devm_pmic_gio_register() returns ERR_PTR() on failure (both in pmic_gio.c
and in its stub), while devm_pmic_gio_add_consumer() returns NULL.

Neither function has kernel-doc covering its return value, devm-managed
lifetime, or the fact that devm_pmic_gio_register() retains the ops pointer
without copying it.

Similarly, pmic_gio_irq_get_payload() lacks kernel-doc even though it locks
a sleeping mutex (data->alerts[hwirq].data_lock) and must be called from
sleepable context, and returns -EMSGSIZE when payload_size is smaller than
PMIC_GIO_ALERT_PAYLOAD_SIZE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gio-framew=
ork-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com?part=3D1
