Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=qLiPfiP6N6t1YhOzdVa9FSjJdHbSAOVlpfVBQmb3VYM8O8RzVd33YfAKsl0ywbBK6pb0
	 +xsJolcAcDw2iJf6NcULiN5aVfEj8Pw9TdC/db+qyMZGl7Mk1Ut0ZfWSL/aWB7l5RgHWn
	 9/VWFGcwHVK4WzeTtFYZMa9p8M2OGvuGu5Ka79UXqJtouLPIWGMFvBhaekEXliC5u3Y6r
	 R1u9UPWjyaeH6uLfKJOFiqGxuBWzP33EGipLoxa4mgIKvCfHkY+PJgE3rLIJQRRL2J6pK
	 GAKk3026wNsyllW6Q0Tb8YDfWcQL1VAehNc9WUj2APwtnswqW9Ewy71cOqpT018WFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=QWbXH79zZZsdiqXM2hkJ2Gk5UmZk+OUSi4YpEq7/Xkh69dD8n5bWWFc2YKtGQAxXZlyL
	 nKAm8kKhJ8yrI9muTBZlTq5f/65Wuok6ClUyzc33M4E7gm9QisIstIh0TiLbbXRZVhuos
	 ZMLBIDV/ZRbObydMs1PNDeM0tLEOM7WbwgOY9VeG0Wixf/DMXnYisJPOAF3PhFtvuGmhF
	 QFoWpalX0bAbOXXiGVcl00HqkRkiczNTJslkxGJUu+DJ+EagOL0WGBrHv4PEHLX9jovQC
	 m//wGFwba9PKwodBrs5q3L1+huzwTE6jtFL7dysmOIMxzDu2QmEXO1sgcGM3MqHaPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0721A606A31F
	for <linux-rtc@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0721A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4421889f8f.1
        for <linux-rtc@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=oy+bF4EZuIQpYWyKCY4toJDhM9NYo1ECi8ujr8obQnjroPzuTAyAyR4Ijtmo3a32EF
         y0mY6+if8inhHdexhIpzVlE475aTe6CNeTUOvLmb1SCrnO52aoNLzrZD2N0mamkbFaXE
         WH7GrVmp3UhJjR9OJfap7+E/VtjyDJq+842QtRDvMc8GY1+JtAgwwnkO1HU/XL6Mkgu1
         iwIXU1zhVNWkN4X+K/g2wt1TbnFYrbxdnq1sqRgqsFhlc1f7TWVNgaaFZjn1s/zwxWwS
         ITixOhsJ098Ox7yHGxZYgpkWnu4isaB46NTaY+lwilfF99CfpjRhkx0hWP6FJgNXyAP6
         cMCg==
X-Forwarded-Encrypted: i=1; AL+hErHdImSTFfQ7Y0BpO8Gt9bO+67W9bUdZ8JB6qnYdweYtLUHkNn8N24BG30YxA4nI820C+UtK2q+5Sfs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3iptueFoTujrc1NN5mWgea4kl10TSklsMZti6AuboSrBpLp4b
	4SVHuLePYMCWIIZn2+HPfnUMAtIBvoY3YGn68SlVqd9n4ABQAZMWPj4BMhqS/IjNYys=
X-Gm-Gg: AZFdTZedSy2Sv0zikXnS4tSJllvln8Y/zZGrmdPBME9C4J6cz3s1FF6VXLWl+NqloXP
	SfmrkNiHWvteC6pKjdCUwpe5sqZ2nTam8BeXFrEWpSYmf4RCEv2C+fx9voBoDYkSLQUEQrOYY7B
	WKhMOxmJfggOwvHsvGbYjpt0eBFNr4IIfmcjoru8/1rX03DSuu07kUuOlXxXWFLhLU6YzclZ1Ob
	fnbJZNpYRnBA41Z9+HRaubLwYw9gs+77G99aBV22VEXAjhk3e64wRecp2Piz0LkPFmRbnUcWNpe
	jEnozqj4trYqi2QesgXyA+0ONbIObHONAUizo2tpScniw8r3Rr4XTLsbu7VEkO0PeWwwp8qwTos
	nCvVEYO5EN+L0mRFv0YgsfE0lYZAs6kcL9U/rBGwlayfPAGR1HvSpaTCK86gQfA/F+beIJBBq00
	jpLBmo45kPLOv0SOVPevSg1jsh4wxDoj2kkHJFYzbAig/xW7LRpaGWDuIV5MlUyNPquSxICnZ4I
	fIxeTac6cB0mq5jX6i5hruRakbm1IJ5o6mx+DAWB0uBLsdcKAQ2y6WEBvpX/5bFV604nx4ZmZHc
	FqhFUHkWJhSyY8+PphF3DsYgove8nK9lmJFpPepH1v4Z83J23PGfZ7J6tP4sgA==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
