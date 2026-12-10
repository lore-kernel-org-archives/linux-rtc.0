Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931633;
	b=oEtGmwndQnPm+Xg3RaH6Tu/+++WXs8Fxcno//XeZIx25OytEFThCB9nCQEOeA0f2+xl/
	 Li09LehJQ3icCbOjPVLtMxa0tT55gc1KdQAGeyWTG4efCAIPRlCgtJeA1K6G6g3F0Mga6
	 WwRqeuqGv29CeX/wTyA92+iIJDR4JfkVHZWyqtepuzre/GI33zpJAoqdIPyG0Lfh1DrBU
	 XCwjAfBBTPigkBrJkNg0TyjAjAMMOowU8PLpkvWKZYmvnBcDGdw0C5Uuqm4nttTPkua36
	 mo8DKNuu1vBwFTaG6jzCR1bFlxDSPWQjl6sf12n+gcVogJmLhdEmBMNizt4l6NFq9jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
	b=twBsWUmO7H/USuFfyOSM/StVRUrN/lupaJ9VQryMABWibn99MsLhtI5C4QZtpNbtFmYv
	 zhuusYWv+6YfkmQxjOElt/McE88xZT7FmRlvt48Xojnme+HgfCiCwSZT8DdCqNyCf8yyO
	 oux59xzfezMDYJGn6e2xaLwbvnamIxr3fkSHAOFmrC+Y4sMmf7zXiymRELSqk62CyhLKl
	 ufMrE9gDcKZ/6F6kGl29mvgzJ5B+KcQfWDINriyJw2OG+S/HbUX1Y4d3asctunjXtLMMf
	 D7zXozR4KvUKLs8mZrQNVdSrOxVStzLPhFMY3K00Z3pp4ZKwFULXE7ydb7NyIYCtbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAE5606A325
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 19:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciYPxFhX
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso80208f8f.3
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 11:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796931631; x=1797536431; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ciYPxFhX1uUEBRBuAqQdEQNPIiU0e40Fsuz6yCKKG8z3tO9/wuo4QyD8nI+pu+vhoJ
         z3E+slZJBVwKJixamu3B+Xx3G+RMtvywnfBJblEB9SXlh9yCotSb39O/5XFugG5vRCzD
         fsi27cRe8pX7qEUajvW5CWufMAPWaDqA+DT4y+Jjauurpjqkj0wsAB2wJssTgdUhOr/1
         VFGbBxyg4oYvdoxSm4FPfikRMWlnXvq7Td+PPUom+cZCRi0lmo+RMEqDj8u+JxOMUVfL
         3sNdQSjJEMbkTHm021Ze+EHvhpvARmGzqmmrVAMJ3CbNL3ZVWNGWF0rhlZY9nTwqPm+f
         vvdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931631; x=1797536431;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cwnTEaTjD9GSl6TBD4gF+w0eq1tSd9sudlGmKkPOL28=;
        b=ZEMRhIAD6hqJdv1nxht12yxIswW9xkRDB05VfLk3wXe9FMImk+YcHCdHh9NAwb64Jf
         nkM0X5Y+tmVnVMcnpKm4wHxYyWWTzG5rA/NQV2Nv4cLphRefueLHnn2Smey6TudhZpaP
         oYLs6PuoaJuTw0TJYUhv/iOYsJaXQ/PtbjFhHGFfI/4HWYyYMgoaBbCW0aeabg3l4Wwm
         oHQcuGDtoShFsNybOJErdd1aSlMMVnZRkdebGnsVAGGM7k4GYrbo2Ey6OOg39jWJB7ma
         iACxUblf51n5msEiZZBrWSNKmijlTF19Yo54qhxI6n2aSl4NJhcT+yjQ/fZQiE8wNacl
         QH6Q==
X-Forwarded-Encrypted: i=1; AL+hErGR8KDp71nU9oCCmqJ93DSwU24qlfxU9nnLltFNTv8g7stUZWWQLcwhnJCd2tcp8lF0QfsJMvkjGfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKnp4iOSFUtExZW6VBpj3hZ2bMAvyiU+MOHuWOipjesvb2iJ7
	QpKT10YIqC9y5b/uRdKY8qyHihGP7rbjAk60WXEWUMOdXF9iyGxvMzS4
X-Gm-Gg: AZFdTZePwFlzPPiUN8oJc1ArXfwBZmtGPx2C7fMbv6MKrddZMnSNobDfeDvZ511yZd7
	Wcs+9OWzDJkznJgsz3//zKBtPZOmS77rkbS+hHT65EJ+o6neF9Cj9k7A36yNuNM7hHEfNRijhsY
	jdOZt/Gg/7vZC0/+6P2y27XnBXfi6pbgHvG8F6Ch1DT67Cnd//lGkkSCnTAWKN6Y0aUGNj8jdyO
	/GiZRULGUEpfwzZNjN920j33GLYdNoXCW4Lvqm3EzIqouHehxsHykUk7UCaPUSiNxJEPtorZ2dW
	mgPSZdMF6+gNl6yF8w8QQsdPj62Z9L21CcHTWPm5Y5/jqN1zLRaZxUH17Rrfv93gc6SG8ZE4StW
	vNfVMrrKTBB8dApKw37sMRSG/ioIBhxPXmALn+50HO5dhn9wyPYbCJvIuyWW8020cut8+HSy2Ha
	PuYMDFxshI4a1sGbw57WWDL5x1g7PFSs3FxaFiVavW3qPRZMemI+2KVpOgp1dU5vGXCCkYKZv5U
	uWDszO+QirTJ88YTXsv7CCOniSX79pKC8zYRPZn7ijDbAnepesbFUb2Tkfl25z4E8jTzKtDaI6r
	35kBB/Vi9kFSZ6KXVJhyRhkVQEV6ufDEZFVSLfvQBvTIE7MxgkOhV9YfQNOanNwSPxc9j8w15cA
	fP2ADCHBsbzSG4kQrPKheG7CZanGPTXnmzfRJ9+G4EYf3qVx2lWt4g+K4z3id2+qq9Q7Ahspixf
	GMySAtQ6cC1IJPOQBbt0aKgcy/1UBacxG09RwKS1ECfi+xtpBM4g7i6DdxK3gHPxEzubnBntEZC
	coqnoPQQ1O2c1F7/qMLMSUSuNiFPDMJdDkhT+4UoCBCGpNR6wWg/XlX
X-Received: by 2002:a5d:5d01:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e33afbd9d0mr582623f8f.6.1796931631066;
        Thu, 10 Dec 2026 11:40:31 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bac8sm376864f8f.48.2026.12.10.11.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:40:29 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 Samuel Holland <samuel.holland@sifive.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Inochi Amaoto <inochiama@outlook.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen-Yu Tsai <wens@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Han Gao <gaohan@iscas.ac.cn>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Maxime Ripard <mripard@kernel.org>, gaohan@iscas.ac.cn
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
 Paul Walmsley <paul.walmsley@sifive.com>, Palmer Dabbelt <palmer@sifive.com>,
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
 Han Gao <rabenda.cn@gmail.com>
Subject:
 Re: [PATCH v2 08/17] clk: sunxi-ng: mp: set the update bit when changing the
 rate
Date: Thu, 10 Dec 2026 20:40:28 +0100
Message-ID: <ciz2BJlESMKw51dH9QHMMw@gmail.com>
In-Reply-To: <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
References:
 <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-8-5f227d05c20a@iscas.ac.cn>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne ponedeljek, 7. december 2026 ob 17:09:47 Srednjeevropski standardni =C4=
=8Das je Han Gao via B4 Relay napisal(a):
> From: Han Gao <gaohan@iscas.ac.cn>
>=20
> Like the divider and mux clocks, an MP clock with CCU_FEATURE_UPDATE_BIT
> needs the update bit set for new divider values to take effect. Set it
> in ccu_mp_set_rate() as well.
>=20
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/clk/sunxi-ng/ccu_mp.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/clk/sunxi-ng/ccu_mp.c b/drivers/clk/sunxi-ng/ccu_mp.c
> index 7cdb0eedc69b..e1407e439889 100644
> --- a/drivers/clk/sunxi-ng/ccu_mp.c
> +++ b/drivers/clk/sunxi-ng/ccu_mp.c
> @@ -243,6 +243,8 @@ static int ccu_mp_set_rate(struct clk_hw *hw, unsigne=
d long rate,
>  		reg |=3D ilog2(p) << cmp->p.shift;
>  	else
>  		reg |=3D (p - cmp->p.offset) << cmp->p.shift;
> +	if (cmp->common.features & CCU_FEATURE_UPDATE_BIT)
> +		reg |=3D CCU_SUNXI_UPDATE_BIT;
> =20
>  	writel(reg, cmp->common.base + cmp->common.reg);
> =20
>=20
>=20




