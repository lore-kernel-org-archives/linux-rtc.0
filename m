Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594569;
	b=Oa9ejezXtXpLbrITdEQFDwB658va5HB6C62dKc1BwrcH/jKtVZRCLmWcxsMhxTHJ9lrd
	 zzKA8B6BRP/XeKm6j4Mbn270kXUCyhTC6/bRNxzIZeiIViv0Cfd8LIayqpnwtcqDCuwTW
	 KvcEzgerMQTzTJwLXhio9K7Sfj/BUYWUU2YcLT/B3W5aRpUws3+VKNeNT4D3YTqBr/9i/
	 M3mOeZF7p/s1URucuAP+4KB/O81CzqA6nkOr23/agY/n58iqJr0AsyugS+5urlqzBq3ZJ
	 cvkl0Bs4DKOfMu6cBzbFhuAAtG7Bcff7zVxSt+RraKzy/F4Wc7TEI373LITUZNuQ0Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gdv66PksCFxmpMHQju7qX6JZTDZn11i6VQ+l7+FXtOY=;
	b=kEsCaH71Rsjy993bDhuHZbiBHdcR7ufX/S1v9b42H3Pg8n1y2DMC/rkptvvPHklRCHzo
	 QNzrNY/TddM/Bzqfqt5QSgRbNKICaHxy86tOtB8bvQGG7tfdLsNnZ1RM8tbyp27nUI99H
	 Rqir9UQTsZ1kESuPDo2uiSPSp5IVr+PkHaiic9WsxAtRMP5m4XZxxxnDy0YV1iYamJlZo
	 ELW6iHm6XwA19dgjIgKmjF5kMuC1x5vH/w22YCx0XlJClRypdx/BWqWTNfYFfqOYGHmWu
	 L+YhvOtzvkvSh/PGe0UsIWXpO3TnI15AxD1xxIEiBGnMFyS/krA3q3CDwZhbO5c0zzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5C9JCea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F2F606A32D
	for <linux-rtc@vger.kernel.org>; Fri, 18 Dec 2026 11:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5C9JCea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B331F000D9;
	Fri, 18 Dec 2026 11:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594569;
	bh=Gdv66PksCFxmpMHQju7qX6JZTDZn11i6VQ+l7+FXtOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k5C9JCeazJ1qnLIzS7OfoagGa4VTC0x55HrVn+pTNhE6wBu3fhDmaJPER8xm+aHC4
	 E0udvtAocqBd8RYbzMWiMRFYpFdJpNmAaaPbvrb35eJRFxsd72hAl4VyxFnYtUHn7K
	 b8MkEDfDtSfNv6QlTiPyqIZqZ1TH/W+a+8SpOinNxKThm7+b6ULU1cl3ujnwTZFcFF
	 dgpsWYZFQZXPPXlUuFsX3GEr5AvzfZgCvHyrKRs5c8oNYqM2a5EgEl65laMVkERrMI
	 Gat8igF/kZJOV5XaKAuztWW3mXkY04O2CwwVwUjoVCyAaA21VlCnUTPZ76auPrV0QW
	 scfuUZ83zehaQ==
Message-ID: <sashiko-outbox-277507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] soc: qcom: pmic_glink: Add GIO pmic_glink
 instance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261218-gio-framework-rtc-driver-2026-10-12-v6-2-b1cb790c2d66@oss.qualcomm.com>
References: <20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com>
 <20261218-gio-framework-rtc-driver-2026-10-12-v6-2-b1cb790c2d66@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 11:49:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] soc: qcom: pmic_glink_gio: unused variable ret in
  pmic_glink_gio_probe()
--

commit 4c06206d735010935ef27684e3bb4ad02c636b09
Author: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

soc: qcom: pmic_glink: Add GIO pmic_glink instance

This commit adds the pmic_glink_gio auxiliary driver to expose SoCCP GIO
register access and alerts over PMIC GLINK, and enables the GIO auxiliary
device for Glymur in pmic_glink.

> diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_gl=
ink_gio.c
> new file mode 100644
> index 0000000000000..7cbdc1f5c8c4f
> --- /dev/null
> +++ b/drivers/soc/qcom/pmic_glink_gio.c

[ ... ]

> +static int pmic_glink_gio_probe(struct auxiliary_device *adev,
> +				const struct auxiliary_device_id *id)
> +{
> +	struct pmic_glink_gio *pgio;
> +	struct device *dev =3D &adev->dev;
> +	int ret;

[Severity: Medium]
Is ret unused in pmic_glink_gio_probe()?  Every error path returns directly,
so declaring ret triggers a -Wunused-variable warning and breaks builds with
CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-gio-framew=
ork-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com?part=3D2
