Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919153;
	b=uAVy4pACi8BBGxJOqNF1Em/ImcKZFpsWOUYUaZPuB5YZzcsJH0W1aiBVjdFDyfcJMIoc
	 Fi1Ok2/TnWiOQ2qAuBVIYh9GHH36i8KCgK8yLNTSXRwKeiDiBHVdVZT5auVHwAJ9mVTV4
	 T7UgvzXEpQISo1tnZPWG4L1+8GzFqMFcw/6guOSS8roxhkK3YtsoSLjjq0sqalyO76qFF
	 xdjiaHay97Xdm5+Ie3Xzo+XN4qOGLGc2j9ND/6ug+hEAH8eHsKq7jstzIvTrhNoi+Kt41
	 71vY1PaJh7Ad6qmV74j+hLvO10y4qFiV+cbW079w6V1oLrOT5Qldh5G7bY5CKeAjaaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
	b=V6zcAFiVYYA199TDQ4Z1zu4SSS1BhlKrAXCtqTPGZ49NT+pqfkZ3FoYBRouVXQEYLUYJ
	 yBnYIuQ72wKEfNzy3QEvCccP5O2+eQRFgew3fLjjUi1w1VNE3btMAOO9duCkmYRT1MrpD
	 XgDmawcHmRFlc1ZFi75ZZK4GrHdNON5FejHzgZou3QMtJ1ZAj30n1uapSS0qVg7r/BBpB
	 KIrwG92bbxF2y+QHJggByvCxDLnqQdHb6fRSQCskfGB9BMKGYq9yeA1YYTkBkCOO7qIon
	 d4MvI2nCyMwHOqNW3OApr/EflCxmtF6Y+Z0IVKzviALzhRSwOaieERRbkolwE+miwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nv3Gt/o3";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F77606A31A
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 16:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv3Gt/o3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so652102f8f.3
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 08:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919152; x=1797523952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=nv3Gt/o3ahUbNR67BSrjwUIYmSiDcSCCuNTwikOmdgT9PoPd3jhb7D0HvV46/Qhzfk
         MkT2kA1btx9lsGLwPpPScZcDqe6wWtTMUyrncuYgOkrGyjyjt2Br2jOxorTlywB432de
         hX6do79TIIenaRDSNXWQLZnF9urzp1C4C37f3CTEB3hvMqCTJ1OGQubTPS3IIfp51OuX
         bop0cH0fysK1mn/r2yL7EnutDwhzxJwH6egY/R83JBm8zbbTOSSWHKzKw7F5I5YnyJVv
         AEn0PvX0NmsHCefSi0mboCo489IXn73/wY1WQNNUaDYqKVR9e5IJ+nVY8EkARbT7pd+3
         l6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919152; x=1797523952;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y2Kc/EaJHcbhXPxYMqgsytmBxy8hWoFhwwFxUu/mcOw=;
        b=2eFyvRpK9H3ayST6m1dJIMBS3fcvNcSB2nIwUtpIF14kl81fwU1MKjlWRwGn3PFg13
         9Yy/foViQFI+ISYBPbI8fSzRAjmXa+RwdDro2kcRerZYdnd1OqaAG30u256TxYfMXL2l
         wZireY3SGUNvuR3jWh+5gzz2loaCJOA+0D4EYpa8ewBTHtdvz1BOXq/nYzVAhxX1cFf5
         +CTAXRBsfafwkrvr2fWeoZnaGJv16YDYX44d/U+rLjoGmlLzqbQOcXVa6WspCaSd1vyU
         vB3oHP5InsR+pu/uZYjrsQJRwUD189iS8pBmhSPu6tpho053ETT0WXY0U6jnXTaDus3u
         fXfQ==
X-Forwarded-Encrypted: i=1; AL+hErHTbgXJ6HUslSdOxgtDpa0uoJ973+Omv1p68zi6ctrz9OZUCQPkmVLJc7jKQnX/aeaqIW002VMUa3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPrOMTDYFzpHvpuy8iWuEEmBMAvJGYK27fJ/L9RbLT9Q9sZcEF
	MBfILPtF4nvqNOs9DWnVLrKNc/uT0zu2TyF2QAiQp1sYZQQ6tR6x6mPt
X-Gm-Gg: AZFdTZfO1IUIaAAF0hPg4PyvDhpvucrTCnKnv6Ng/5v2KpWoXqj0xk5Dm3DqGomDGKL
	FelPpF7Z0iyjrR/XL6UZrUlgbp4uSuCvWPkFrd6lzP4iUHrp81NEfLZGxjqpVCdNlHlypG27bKN
	WrXz6c8AtzWJ86UqP76vur9GzAgCX2xYKlLqoI27i3cLmjQZP5nA9EAXlta4xAUKdKQ8l7Iwobq
	PoKeX3QW1uNwnlamKOsqR9tTv6HLpzcN33F3Nk4P7mjDNL4cPZx1pLG9Wctjm0nrykp7M5yG/KC
	pE9fvCc0ah+QLOWh+X3Zn/Tr5rDGaxnHXhU42T4LP3H9xbnb6+TRZgFNTmHC2AAZdBYYIjk7uJv
	f3XY5Q8YQLPybu6HhxHdZvWPx6/Au6z/O9j+a2DdsKGUFfXjE78Tm+I9AGZ4aVDhro/tTkqzTzG
	/DYeLUUVIZzCAj3r74rAaFkkhcc7ImfWn11lD2JCfU5aQE74a/sVToQ5lDaXIhMrLAkEcUo+eF2
	nffxRI01PQcqSnTUnSk9TjsNoD2AYAhw4w7lgxzN65jTslcOt0UlxzC+O1n8hunCmjqN4/6xaEr
	Pv7TNwLbBV/5Gh2iwc+9JKfUmoy+ONuxlrs=
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr9097973f8f.15.1796919151688;
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
Received: from hp-z640.fritz.box ([165.65.54.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm13019773f8f.20.2026.12.10.08.12.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:31 -0800 (PST)
From: OOHehir <oo.hehir@gmail.com>
To: Hal Feng <hal.feng@starfivetech.com>
Cc: Owen O'Hehir <oo.hehir@gmail.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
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
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>
Subject: Re: [PATCH v3 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Thu, 10 Dec 2026 16:12:28 +0000
Message-ID: <20261210161228.4067042-1-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
References: <20261109154501.63762-1-oo.hehir@gmail.com> <20261109154501.63762-4-oo.hehir@gmail.com> <NT0PR01MB11026EF2F797389FDE68F517E6542@NT0PR01MB1102.CHNPR01.prod.partner.outlook.cn>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Owen O'Hehir <oo.hehir@gmail.com>

On Thu, Dec 10, 2026 at 10:02:10AM +0000, Hal Feng wrote:
> Thank you for upstreaming the JH7110 RTC driver.
> Could you please also add me as a maintainer? Thanks for your great work.
>
> M:	Hal Feng <hal.feng@starfivetech.com>

Thanks, Hal. I'll add you in v4, with your Reviewed-by on 1/4 and 4/4.

Owen
