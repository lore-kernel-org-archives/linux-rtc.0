Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301410;
	b=ULsmslH36uezpd+SMPxiWGxk7dHCc/4ARJ70VPCBmkl4Gs3uK480m0OiCrVYk5EifM4d
	 hiUlR07tCXrSqN1cNnzaD80EhbmodicG0nJPl4RoOfpdIXv8lsgFPtNWkgZFmbg8wA8vp
	 UeopCQzdlw03jGFwr4fCxuyzuZKG4UYJxEjn086qFyugMooKO9NiECFW8VRVxF8D+tvkB
	 sDQuhUhhSzoXPJwxCDlwVHwugVTR/qLtzqcxYXYZcKAmCvoy4MFLWYocjhqecghtmRHcj
	 0baFGQQC3IUCUErmX4qYprZTbd6N/i+uwK/j37/aDZuynbyJgjgNyt3shQjRCNslQWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
	b=5AIyOHzetY9Qz4qf646GS8VPNVfNPfGlbvgLngXAwa0mtHxe3th7EamEpmyjDVujGmkh
	 EDG8V5ds4CxL2Qsv697RIu3mynHHtpxdSWEkwXvjWYuwpt5+NcOAbLE5Xrh6+mODjp10D
	 MhDKBmai9o9ISGutUNJD/btMSw0FxVNxKRisoUkzKCrw+ghxeZjXfIX+FTILIefR/yWLb
	 hu6R2GD7J9QIEABZ0gdtrgyPnaWNT/g3l2iDydrVz7yTXVgp7P3k3D3MctHF0PPKPm/TC
	 S+yTMoARQpJO5hPmfwoGwZnqnlto+5yBLh/Y7Ry6h9VCdlHwh6nd2ULJWFvdCpxvWUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B25606A32F
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 12:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+vDXahc
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949657a20d7so1267409885a.1
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 04:36:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301409; cv=none;
        d=google.com; s=arc-20260327;
        b=cUOKV+/dYFlLZqUHs70Z08qqmBY/GS3IHGKaNQmqV607+I420Ip6bT8gMW+hPCXouu
         eN+PwH414WYhczjo8d0JF0aS5ZcPeJayH3Igzf6D0jJ07jDOh5DQ6tXCRF/2OJBKqdLn
         avbhV5VwBRzq02KV71PCuZ8DS1czWFvXV/Rpc3mv7h9tgoYVF6CtOnovXsKuFd0HY2fH
         8g2Xfoh8aq3tEq57SfhQtGn8oKu6xiwWHNa1AHDD7XW8uRfSfhhUOWOFMrNxMy/hjASY
         R5wj6XvfnJdoLvFVvmdYHQi6AfR15vyc/Rggw8igWnlt0Hpm6A1McFM2Zg9b/9RHu587
         dnfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        fh=gYRdDErnQMfCfYpV+DkuoMXZX3yoCBPKtxqZUdrsF4o=;
        b=V68A1DqmZZnXPh4s/bTKpqBGAcJFuVeJlp0dm7+ULgCJa4Rs4IuqWkR3t65OL16edZ
         XoHKMtoK9I9407xPxBtKzDKiEz3MZy4XQKZakaoodIqpl8cYEC4QKXLpFfOlYCFpUWLW
         KT5LgLJZEeuMHOLJIqZbgAujYjvBcuNfkRuxtBbWD0dtftcWJ/aXB0lEVbC15RrdipKN
         vpHLNUG63ZMQGXOOKE/66djToy7vAYR8G1f0E7c9JCXj7BWs7h0B2ytUdJawhYkK+7yP
         JHUQoqXPdJUMnqSY+2cAS4nP+kYAZwjWQx0VtWe8QvUNKNvPkzLAF18FFflfa/gZ9G2j
         WwLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301409; x=1796906209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=q+vDXahc0At9fVxwqeTstf+12r5atl53ruJkMEM8353Vb0Im58JV+gXX8bqGzwP4p5
         q9SgReLOa9akydnwptoM7jbhGYxBMQxW7gXXruW+0l6MbDXxNFMsWR0gFulJLlDoxXx4
         /uW8frDWX8rfiPZ+o4qz2uhq/yPCeJ0C7jxTkOoLjiFAVufyPfnTpIINCpl6e0cjvIo1
         s9fRk2MS615EbOTGN/qDfBJlPkfO1Y3KTCOLYsLYCUasThjs/OCM9chR0eaiM/kkd1Ed
         E5L8G/vgkS8L03cld6wRvczAA3/lUjOtM/MKhmHJlyEVMzRQoz0hPeTHzXfx7t8WcL8p
         FI7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301409; x=1796906209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGhAItXnAuEXgkA3WA9ZMToDMDVovvmdof3HJiNddXs=;
        b=bK2k+WWBCT49ExX5VOB51zxy06dr1QCvtO6gUZgPUCaauNO09t3U7G6/cW9CT+SCsO
         UHNkGRXeRWfyyk6r1YLQP8RF/kfoZBSm1uZX8EfX6jSqS3vbIc64h3vRWNVcP0rgR1Q1
         Q98PBYPVqIKeIt7qPO7yU99kj6yaToFtUojlfsZXlEvee74loinYe82TYQ7tkL7eGD1I
         AB9qk/fwBvY7uXRciaMPR4VU7Xl0hynzZUzB1b9oNaCT41xj4vpCmpeXJ+lg9Fj9ONK5
         0pr8emDLPOslGSKcca2VfogUsy6Ao/q4crUi9GGP731YYq1O/lrHK1E+js1ddbw8/9+U
         hInQ==
X-Forwarded-Encrypted: i=1; AL+hErE94ZxB2We1NR2m9poRRNmoTYu7Y6wHknotyhUJHWcpVOnbQAAQ3fmVfZl8EGSINngyEE7mGt1F8tc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7tlFHygJNkKcpuoJqKfGYXBuAXcGCrGlDyeYrRWPC+BEXhIyE
	2y3SMj+v0T1nYtiBibv37MqlCXoVJZI506+bTNUvNLI1Ny9BERrzxGygnwufoDeigml9KZrT2GG
	1WqrR1sRj7KbJ//ZA23mH9oWqfCO/K6s=
X-Gm-Gg: AZFdTZeaj9xOba/xdAjiPC/+BT/tq10k425REk439hMQh5Jn1npiRhWgmVKRgb2au6b
	r4r13L+GM+kidGDqNSRBJMURnfrH7w1ezVIlg3xTywNa+MzquEVZvQiAO4TUwrOa4mufw1wkzKo
	g91VZ1Jmtu8HkJKNHQc+J/B8ixFcuRZPaPJ7PaG2ms9tZDMVQh5K4HDuWIM6dhOX26nEZA4WQVu
	KZE8BE1uTYpoor2QuKg2MG2Zf1ZOCG8prXbiUhSake458899JB6tzu31RArR3WpYf7n8ZU5LgTO
	PSirrZMEMAFk0Gn4rY15bw78Kfu9M287wUfCWw2dQ2+4wU9YpyqHLzdBvoujFEohYgj8PrQyvMd
	KGrQItvl9BppOykr9gQfg6miP3wCLMH23rMqn4A==
X-Received: by 2002:a05:6214:430a:b0:921:74a1:7e1e with SMTP id
 6a1803df08f44-92174a17f2cmr608009076d6.31.1796301409244; Thu, 03 Dec 2026
 04:36:49 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261024110437.2851275-1-lakshay.piplani@nxp.com> <20261024110437.2851275-2-lakshay.piplani@nxp.com>
In-Reply-To: <20261024110437.2851275-2-lakshay.piplani@nxp.com>
From: Potin Lai <potin.lai.pt@gmail.com>
Date: Thu, 3 Dec 2026 20:30:09 +0800
X-Gm-Features: Aa3M54qNLCHoBUbKPSOcvXZ-L3J9n8lRf3x73GFl12LCK8umHUAEj_JwqlgjsWU
Message-ID: <CAGfYmwU85o1JWUKujGzCNDonv55w+5a6O9Y_QLarAzVWaz5WRg@mail.gmail.com>
Subject: Re: [PATCH v11 2/2] rtc: Add NXP PCF85053 driver support
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, pankit.garg@nxp.com, 
	vikash.bansal@nxp.com, priyanka.jain@nxp.com, 
	Daniel Aguirre <daniel.aguirre@nxp.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Oct 24, 2026 at 7:04=E2=80=AFPM Lakshay Piplani <lakshay.piplani@nx=
p.com> wrote:
> +       if (pcf85053->is_primary) {
> +               bool claim_write_access;
> +               unsigned int ctrl;
> +
> +               claim_write_access =3D no_fwnode ||
> +                                    device_property_read_bool(dev, "nxp,=
write-access");
> +
> +               err =3D regmap_read(pcf85053->regmap, PCF85053_REG_CTRL, =
&ctrl);
> +               if (err)
> +                       return err;
> +
> +               if (claim_write_access) {
> +                       if (!(ctrl & PCF85053_BIT_TWO)) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, PCF85053_BIT_TWO);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Ownership set: TWO=3D1 (primary wri=
tes)\n");
> +               } else {
> +                       /* Relinquish ownership (TWO=3D0) so the secondar=
y may write. */
> +                       if (ctrl & PCF85053_BIT_TWO) {
> +                               err =3D regmap_update_bits(pcf85053->regm=
ap, PCF85053_REG_CTRL,
> +                                                        PCF85053_BIT_TWO=
, 0);
> +                               if (err)
> +                                       return err;
> +                       }
> +                       dev_dbg(dev, "Default ownership set: TWO=3D0 (sec=
ondary writes)\n");
> +               }
> +       }
> +

Hi Lakshay,

Thanks for the v11 patch.
With the current implementation, write ownership (TWO) is set
statically at probe time (and defaults to TWO =3D 1 when there is no DT
node), which prevents the secondary bus from updating the RTC time.
In our use case, both the primary bus (e.g. BMC) and the secondary bus
(e.g. host) may need to update the RTC time. Would you consider
following the approach used in drivers/rtc/rtc-nct3018y.c?

Specifically:
- Leave write ownership to the secondary bus (TWO =3D 0) by default.
- When the primary bus needs to update the time in set_time(),
temporarily claim ownership (TWO =3D 1), write the time registers, and
restore it back to TWO =3D 0 once the update is finished.

This way, the secondary bus can update the RTC time by default, and
the primary bus can still update it whenever needed without
permanently blocking the secondary bus.
Thanks for your consideration.

Best regards,
Potin Lai
