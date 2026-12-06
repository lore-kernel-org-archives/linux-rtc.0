Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796590777;
	b=tim85Eh0xDubJM6XH+xGUhuPzQlPV7x5/7rtavkPJ8HjkKHog8A08xGdEl6Oa0PcyMUK
	 FefD3SnkipFP6iKfCM7M/PLsFDvubFA2KKwksjTktgSA5iZGoD4ha1tfqH5/Q5FBfpPRs
	 mf4xMXFClSNtlKAyTgiOnxOyg1fjVQgqN+gIlGBCzSzvLXVkijPwh/TjzP2oNbb6Vru7O
	 cLZrQVgRtFLA1zQAAlE7eDbKUkaqZW1kPnlaXTUCKf+3Sw6ZwYztjsl4taFa/ypAQN28r
	 qxONg0bhdeS5lV+rniSCNG8uhr8VEMdpa8xOSeJ8l3ls56isAWBLz73CKStNZd3KG/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
	b=VJ2IRQBH4f0nu/pR5dzORw4pisEBwlzfTyMQo6kIzM27J9bWSKMJkFvS9t0XjF05+dHc
	 5ZnSMCNwKh7YB5QcKGMRdCwajN5KYMM9dlr/LNMiIlkSDdvU2KeZ8KGcZjS6+YRctaBpW
	 t+EYhntH15U7DYarHJIfd1qtrCw9iXVmZKm0JF8Z5lWE3hjenCAO2vEFtjeP3J3bGfjwf
	 HFdMQv3DCBhfRtEuZkADUyLhaCAdJjYGDxN105CeAdYzGB1Mg371/BDGKmmY5Ns+lpZai
	 HatJpcY3S4V92n7iEzM2fQxjtJNBcG0wqDDQ89aNbTTMJokpv0oC8w04j54lyoukgnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132F9606A31F
	for <linux-rtc@vger.kernel.org>; Sun,  6 Dec 2026 20:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hafRUPJf
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3acef9307c7so22253241fa.2
        for <linux-rtc@vger.kernel.org>; Sun, 06 Dec 2026 12:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796590775; cv=none;
        d=google.com; s=arc-20260327;
        b=KSBzFQ60h/Yvm0Bml6t2QLc5j1FxPvTkuhecBZsoJLuX/SZ1pQ8tPo6Y+0oDzirxwK
         Si2o1N+qPkSEQFDxZ1yCkLI0Cam03i6Z3TgH3isYdt3viTOnfTuk3/23uv2t/S/OMWKh
         C000WbBV815kY7oXoUTXE2eOGmrth2xL9IHW7zrmHykTafjgqGT6N8+q61ARuFPuXJy3
         LYB83c5R/J3BVdS0pSOsp4gTBZ8DW7oK5+1gQzO3lnSJw4zEXwOT42RBsfJ7gdvSdy9Q
         euUGGCD28599m9gIIHfjxH8Kl4hNnloC9dVqDLJQzAylOHAOyGwa11unp94Xtb031Z7E
         +FIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        fh=A1v+72WZiKEzPCurlMqEj/auZSqf3ABmd+ziyQIG700=;
        b=S94ZBGw7TmQgntPhQs3Q2V+rH5kRKIgy0ndTT7R6u5ZDPgIeZsxSiy0RyOt4zkaCqS
         Vb0ZBOxvHkvePdw94+hUV4AxXtQQUtxmW8B1Vns24MXZaUvwSLzKC3vVpa/NQg/eI5Zl
         dXAYzoykRzTypBti0EEr4o3WHgCQ4pgfX7AXbP4VSJbUrW6tMIh6DnJaZWgy1KoPqNlz
         uHelz1UZ33DzWWtma7J6fQkU4l/fqaqq6OOZ3jkKMGdK/gXce5vJM10jGoL5wU7yulZH
         rhJtRTjR4s+zQdvJoYT91/cu+WbAZLbaEdm8fcE5ih1J6VqpEfDeldYFkeZ7eMblLlS0
         Qtgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590775; x=1797195575; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=hafRUPJfQHsPBCHKaBCQTbF7rs0QPZ66+LiJArt5soVB+qjneI4kGI/+0/zZ1bEaR9
         ghC+EvOQuJG4JyoeTTbkqmdyRsFkWAaZlj9kJvJLeqyw32fIZpdqKI4EcDg4kYyv4oER
         /jGegAAvENeSaNeXfCThpR1wuKeH/f4Dw9SVTySjkGqJqaUtJOM5Bzn2c8Ss5atSYI7p
         wtUAx3C/sOsX7rCzYM86eUsocWiRzjiIE2S31tyCuO0tNwatj1faQ5ZUKlJ+ViF6skbm
         tu0zjuTUkyfYOmySzN6idkAtErm+wLNLeWZlWwm7xYfXESgSOh8mNUmmZSo8uKGg8T4c
         2aCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590775; x=1797195575;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FGp6DM9BRBBGJQWBv/gkIUOCHgF6CDEfAF0pbk5ng4A=;
        b=ctpKR9cvX7AqKmjSDTEdRDOqZEZZSknUonbmbFsUVo3z2fcGXsEPdq2Szd4+IZvxOp
         h/QoOxbbjK9LJAvSI2cPYVpjMb512wuXdlnx3/gq5R5XlfPEdo8fin9KwlNpGUnMvtK2
         lUpnzdoidGj3RzdrHeH3TfCgx98DyvddInAJWieJfaEmtVOzQqxR/wGE5BOSE1tRISTW
         bA426Ez3gQAAOS+2kS9lfdFMjyMeDt3Fb2YW/zc3dO1hbiCIY6pmu37al+NsBmyMVXaQ
         VgK5aMiW84eyaN+pfvMPu66KINiVf0+PzVPk24VPv7Q3zLTpHInRPTFuyGJpdOnr0we5
         03YQ==
X-Forwarded-Encrypted: i=1; AL+hErGNcjq5Oai2cU5WNP4l+O5qGr08Dkx5VP/egisfPk9dKcG16xYz9BHUia5YfjME9+tGeyk+rR7/SHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQWWHyZcV7l3B3EVaJJX8gaeNiwDj7QZAXCIlQiuHQA477GjCr
	kulK0AeUsO/zF9C+R2haUUAEfmwHfBHrUlKWbQciG/Wn17aJuuu1rcx5tMSi40/iB7bf11QQZP5
	HRCTygZmi9wleGobtz/7LeX8pBjVKgR8=
X-Gm-Gg: AZFdTZdhGyiCeDEkBrCW7u4luL/+yx/Aj6fRYt3JOS03kE2h5dfxjK5wnM6mBF5ReoN
	BEpZ0no70CZsrHSDJ9Ri8Oa1BvmYOElmdQ0Bl3CUB6Rhj2xMY+KNePekaC790NoTIRYzmmx7jp5
	SbVJIETx7as2SCZJfLw4x/Fo/vR5VTfkba7ImCRkptr1fwCpjAKyDbIuSThEjzvj8eeluljYf12
	hgxG4T+cZnQ70tsL8hDWb/8jhqov7Si+0KUrPYurm2N7FK43TD1U0uXJBzrNqtQFZ1a+5YxFvhT
	HdNqPEaxcD4l5vmH0GaeSHZBbML8DQeTaVtXqyXZyk+pLt1qWNJ+DyrB36jE6JWI37jjf3WtgLl
	Iflw//B14V6wQ03gd9U7L/ifLKimRyvNWnrippq+wom7GjYkPwKv9kp5x4MijXzHYv7wcm9NN14
	YFE4O1K9YPbNQWfG/how==
X-Received: by 2002:a05:651c:41d4:b0:3ab:3b73:4560 with SMTP id
 38308e7fff4ca-3b0043fbb1emr19550141fa.11.1796590775036; Sun, 06 Dec 2026
 12:59:35 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 21:59:24 +0100
X-Gm-Features: Aa3M54qMxi16QAtO1BAn7tZz_c9Y2TaoMc-GPziMFmGfyB68000NUTUAlbllXyY
Message-ID: <CAPcTEm9F+Cu2SQdpeYxK-_XrUt1G3xSEgeDn3RQT-tk-Bu+dkQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] arm64: dts: qcom: sc8180x: Add Microsoft Surface Pro X
To: val@packett.cool
Cc: jimmie.lin@gmail.com, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	luzmaximilian@gmail.com, hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	alexandre.belloni@bootlin.com, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Val,

This answers your request for hwids from the cellular variants in the
Surface Pro X thread:

https://lore.kernel.org/r/4a7e0f27-60b6-46ec-956b-8897812622a2@packett.cool

That message never reached my inbox, so I can't send this as a threaded
reply, sorry about that.

Here is the cellular SQ2 (carina). fwupd isn't installed on this
machine, so I computed the IDs from the DMI fields with a small script
that reproduces all 15 of Haipeng's GUIDs from his values. The kernel
does not expose bios_release here, so BiosMajorRelease and
BiosMinorRelease are both 0xff, as on Haipeng's unit.

Surface Pro X SQ2 LTE:

BiosVendor: Microsoft Corporation
BiosVersion: 8.256.140
BiosMajorRelease: ff
BiosMinorRelease: ff
Manufacturer: Microsoft Corporation
Family: Surface
ProductName: Surface Pro X
ProductSku: Surface_Pro_X_H_1876
EnclosureKind: 9
BaseboardManufacturer: Microsoft Corporation
BaseboardProduct: Surface Pro X

Hardware IDs, same order and field sets as in Haipeng's list:

HardwareID-0: {b18eebbd-173b-57bb-8cc3-fa35af6c1763}
HardwareID-1: {fb1ca58b-d355-5eec-9fa3-405c884d5f55}
HardwareID-2: {858a14e2-a541-5074-a7ed-c0e3ca250540}
HardwareID-3: {a69f75c4-e2b4-5c7d-88a7-8f710f8deb42}
HardwareID-4: {543c4fc6-a4b0-58fa-a7bc-010641eb42a4}
HardwareID-5: {cc2bc434-a08a-59c0-85ac-2576ed611de6}
HardwareID-6: {4854a9b4-2482-54b7-9888-a9ee49902103}
HardwareID-7: {4ef0b61a-cdaa-5b5e-affa-b513f000a2e9}
HardwareID-8: {b07028e2-19c1-577d-a3c9-2eabef35c2a1}
HardwareID-9: {5d018db8-6de6-55f8-8d8b-4b773caf8450}
HardwareID-10: {db7e6e61-56bf-531d-b594-e4b1660d04aa}
HardwareID-11: {ca2e5189-1d32-509f-88a0-d4ebcc721899}
HardwareID-12: {aca387a9-183e-5da9-8f9d-f460c3f50f54}
HardwareID-13: {f199ec04-d0d9-542b-b035-209532a4d1f6}
HardwareID-14: {cc0aea32-ad2c-5013-8bed-cede6be8c9f4}

As far as I know, 1876 is also the model number of the original SQ1 LTE
(cambria), so the SKU-based IDs may not tell cambria and carina apart.
Output from a cambria unit would show whether only the BiosVersion-based
IDs differ.

A few more data points from this unit. I compared your v1 carina.dtb
(built with the smb2351 labels Haipeng mentioned) against the
devicetree this machine runs every day, which is based on linux-surface.
I have not booted v1 itself, so this is not a Tested-by:

- uart13 (Bluetooth) and uart15 (SAM) need qupv3_id_2 enabled, as
  Haipeng found; their parent is disabled in v1.
- The lid Hall sensor is missing. Here it is TLMM GPIO 121, active low,
  EV_SW/SW_LID, marked as a wakeup source, and it is in daily use.
- The gold cluster's cpufreq LUT on this SQ2 goes up to 3148800 kHz,
  with 3072000 kHz as the step below, which supports Haipeng's
  suggestion to move those two OPPs into the shared dtsi.

I'm happy to boot-test v2 on this carina.

Thanks,
Robert
