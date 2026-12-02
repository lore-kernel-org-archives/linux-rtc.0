Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221319;
	b=2KANGg3iUzs/XLqStGLr90GnbPdLqhXCqZuKlU14LJccFmQ9RTMMrWzafVuAGUAWOHiV
	 7nC6hlTVorBJjJGBons9T+gBnaDtwPCEFoIVU+WWuL8N6lXrx53KUIvDR6y0XlGoME5qK
	 H9aMoUPl6NQLvBaDLBttsnGYgI7xls58jf8mrtR5ud19A2+ZnlQMHkG67QSi5jesdQork
	 XNd8NouIxnHGbZNxHEnglNWvGQfH/0fnl0v3iHzi1dJHfLBBd2xIUMhzDZvqZpKmG+i9J
	 F++oPmvwa6L5/i97Bkpm0LZwyNYDMui6WHJqDjVnS/ZTBhriX7AzxEsjB74e2bmDSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221319;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=14h0rZIVaca9a4mruHQxzmi+/t1jzl31tw2KuhN1K2s=;
	b=VZGROhR5VCg2kfmYNkiPdnKPWXLBpmrQFThuV4TKXisGbqhhaewsbu+VWzm6Hpn7zp40
	 zKq5xknXZjHIvJptXrWRaJl1mekA5KYYEvYMGC0K279ZPMXdRjJMScSSjenF6V3WU4oHc
	 qT8OwOka+xiDn0OkD3nI3Ag37YHhbfir3Bz2daKbkppLab0/whwthY3VrVugi8b7cDWcy
	 iCHbZjDN4iIapLLZjLc3zMWOwSCEn34gj0/t6fU3Rb47kuTiQdCHlrkJxg/8leyw5OuwR
	 fnEI0DT+UAD2mc6V8gkICrA3HPXSx8tVLOTB8LJtMds5SeTZOimkzvl50HuIif+NJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkITTB4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C21C606A32F;
	Wed,  2 Dec 2026 14:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkITTB4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79A01F000C1;
	Wed,  2 Dec 2026 14:21:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221319;
	bh=14h0rZIVaca9a4mruHQxzmi+/t1jzl31tw2KuhN1K2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jkITTB4wO8uAHk17nRVstxDm+qKqx9+0D721I7GSSufPqtU1UTL/kuJSqZYtPagMl
	 7e4t8GsI2mjhTAu9bxy5QRHfLcRiEhrXf84KJ76HXXjkKT47Qr3X5D8c6ceJ1ONJpY
	 Xa+DIcsX/gpLlSl5sZg0eTWYfCY1EKrl4r+IlC0jUpOzaHPDTX6qMMomu9PECVnhFY
	 h7iQMYeHvDBuomZiClrIL4tVlqw9MmloJ2RteHtXoWO0deT/gXdPpLFKM30cLxWYwQ
	 nTKVj30Qlzd0wYuGqbElUe7486/2OyU51Pi/hZov5ytCSi1W38kX28BBXzAbzUyCxa
	 EvgyLxOjPMa5w==
Date: Wed, 2 Dec 2026 15:21:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/3] dt-bindings: rtc: Add Cortina Systems CS7542 RTC
Message-ID: <20261202-tamarin-of-serious-engineering-64c42e@quoll>
References: <20261201-b4-cs7542-rtc-v6-0-6ada0a6f6e1b@gmail.com>
 <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261201-b4-cs7542-rtc-v6-1-6ada0a6f6e1b@gmail.com>

On Tue, Dec 01, 2026 at 10:12:21PM +0300, Fil Dunsky wrote:
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: Alarm interrupt
> +      - description: Periodic interrupt
> +
> +  interrupt-names:
> +    items:
> +      - const: alarm
> +      - const: periodic
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

This should be rather unevaluatedProperties: false.

With this fixed:

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

