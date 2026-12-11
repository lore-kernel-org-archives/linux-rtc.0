Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016826;
	b=UD8O927elcVhGErut+BzpzmZLK/vT6jjlUw4pTIsDXMMAbt+Ig8QBiBdbp1f8O/hVqvB
	 Ua6PAgGsXsXG9xCOLg9+NCgCkYxvUSUeCxXBS+YKPFyuyIahqXiWTNWTPl73BtwuTy8ek
	 MXcx9Gapeshi9DjeAEzNIPLy9SoUcx07OGpdjU5ldsFJNAGzu50LEDYzj43ZbVqN46Lu1
	 bsCZvpl7SiGoxeVeitdVSRtFUDWUwhneOs2t2kcUGM6KPOu/7NkNCmJGa5ZnIyL5rmY66
	 lQ3V7btQ6qIpc3GMCYcN1J5/Y181BI9ct/MwBKdUnLKa3TS5D3495bIf/jIKK33jBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Rvlab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
	b=XvB7QEuw1qHJA0fxM/G+ys6fp7NL+c/6VQeHdZqvQHVUMwoq77RVMgJcZuT/VvdvDVDP
	 U9u4/UJCaxRU2vH5afLeSfX+EEJ7raR6FTw8KeYNUtjFkuodWykim+NYoBNQcElzVuoWo
	 CykbFqQaYH2jBECi4IKwU4bMdxAJ2khF2HNmI5aj1S3Rxhepib7d313s6qwYvL2yOvOzn
	 Q/A9vgdHX3T/xBu0vdpnt/Y3dMYhJkSgD27HzAHAUuUywH24KprnIFzcXLVQUWnKwePob
	 pASx0D12boGHYXlekbwsXjbBe6iqo5UGiFQx/K12K7ek9sNeh/ObBKMhXXjIW2SIcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E05606A32E
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 19:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E05606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XXpNoSOL
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso608818b3a.1
        for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 11:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797016825; x=1797621625; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=XXpNoSOL7yXExosCD75elqI3kwF5FQU6mRakkcRGpwyH1sy6kgbXXVc44FWEcjeUsb
         DPLh+G2Xx6b7/yt2UeDPo+NeCryerc9/z8WhrOPTe84/C9d4Ub8nGluaWmzgKa0pC545
         aPErbdJFr32z81ucbblJeSXBfoFNvkh+WTAgJA/mob5C98Y5b+gyPnTJtjlv4LQJyF/2
         z1QsunnnBq9lEpCGzeJBjVxuNRyjZLl9cV4sJ1PY12e8JPtE82VcX2rk09TC62kd0lFT
         hcQ5iSH/INFgfDsdpCAHIvTqbE3YLFu4dkGc32hVplqCGaETYVhis1gt2S6x2FM0caC6
         fQjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016825; x=1797621625;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uKQQzqXqFSZnKCxECYzOlZecigBJ3Q20BVdk6EqGL3c=;
        b=ZQDaLus+1G7CXhGonF3/awthtIdtNZRz/+JoOzNYK9v1le3Ktw6e2/q75CKqS6yzfA
         OHrBcFiRB4GB+Jc/5BjxZhhv64S/1TnE7W7kpHmqxHiTzGNXAeKsYKSo12s0s49SNAg9
         nROPuCkXrmk0l2tueiTMwBYsJP+nkQyJNTbWJgxXT2N8tB1qs1243zm+O9ZTzsbHbwlJ
         yCdaHlAf12f425hulfAFp3Cs3/TPety16VYPNsOHvJDDwT9yLvyIu8pP0wrZSplo5yhT
         kubzijSo9ZuRWo81IUNIEQ6iigRquNKcQaM/fbb0y10EOFzZVhzcPIURtk5RbIMji64k
         uTsg==
X-Forwarded-Encrypted: i=1; AL+hErHhFiW18GfuO69+ccS4FXzJBpXUSodFpDG5PanwBNWTE9xLVSna6fbSytYiD/+4y1Eph7BdiObEjBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Y3hi/TYS6/W179ssMfrhqPdghIckJuNVhrrXkhLhcJ9Puhvt
	FgNphAXbhvHy3BGBY5uL2zKnal/RfjouDHgBdto8LNxX4HK/MVkhMUpas+JV5a3t88E=
X-Gm-Gg: AZFdTZd6JfgDn8k90JkdU7+R2Vr70DiELRI8Rhbc43U5YVzcirf+YWyF259W4DZt4v6
	yCys7yjqkzG1+JubDihuU3lCRbt9Mip9sfxPPe8R8AWjCfxOvfb/ONStF/J8xLmH/NghMlK+/iZ
	yb0QQNgVfTA1NxqfsrN7rRXxNFy6Oq0beJK2dbdNCkOR+89pn23DZJgKmnFDAGzJ+aHSGEmNxMd
	GkCUWxGIu1XH/nxsItSwgh3QshPWj03piM+EaB1hK6QAsdlZOnFA9jrziqtS3voWm5Yudygcqws
	WihkR6mpWEGm53AXEdpIkM2xwiKqkscGk9oI7tGJOaPDML9YpVrzGIbU4FY2DlYXth4IkmJSWWk
	h18kXt4iz0qQiY4MFbqmep3XNFML8XrG1Rv4MVRbnC+uiXeWvU0Kg7LVB/P1EUo0c/5k8ZxTMmp
	7ZXDNH1jAsnWijJ9ksxFQ9irDxmMNxSbRKRcA12epKM6QI/HVRy91me+nwmwfhqFq43uPSzFnWk
	CnbIktZKV5zw3VfVGHQEBrS7FVcBU97tVg8QFPBuw23VKabVHR569Sb4WvPQdq7YI+kY9MrFXZb
	eMkTpFAURkQ8wbh4EJNOgvUyIGcR87wzUEXv+yJuAeSJkd4=
X-Received: by 2002:a05:6a00:17a7:b0:8e0:bf84:7187 with SMTP id d2e1a72fcca58-8e93ccaea07mr203397b3a.9.1797016825044;
        Fri, 11 Dec 2026 11:20:25 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8e7f1f781bbsm2432774b3a.29.2026.12.11.11.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:20:24 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 0/4] rtc: Add StarFive JH7110 RTC support
In-Reply-To: <20261109154501.63762-1-oo.hehir@gmail.com>
References: <20261109154501.63762-1-oo.hehir@gmail.com>
X-Rvlab-Draft: True
Date: Fri, 11 Dec 2026 11:20:24 -0800
Message-ID: <7h4icjmxon.fsf@baylibre.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, 09 Nov 2026, Owen O'Hehir <oo.hehir@gmail.com> wrote:
> The JH7110 has an RTC in its always-on domain that mainline does not
> support. This series adds a binding, a driver, a MAINTAINERS entry and
> the SoC DT node.

[...]

> Known behaviour: the RTC loses about the length of a reboot across a
> warm reboot; the counter appears to stop during reset. After the
> StarFive vendor kernel the first boot found an invalid time.

FWIW, I see the invalid time too on a VisionFive 2 v1.2A after a cold
power-on (hwclock: RTC_RD_TIME: Invalid argument), so it doesn't seem
specific to the vendor kernel having run before.

Otherwise, on top of riscv for-next (v7.4-rc4-26) the RTC probes,
setting it from the system time reads back the same, it advances at
the expected rate over a few seconds, and a wakealarm can be set and
cleared.

Tested-by: Kevin Hilman <khilman@baylibre.com> # VisionFive 2 v1.2A

Kevin
