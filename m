Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415194;
	b=fk8LiFGy67mRAN2XxXzXm49MBDqT2HolTEPBZL9Gl/ICVdzWGni53ZKacME6wFJbKYkL
	 mru6BVqCmuUAdZR4K6RQhhqf+MEBJU56edoR4mVR2ftWqni/yIealCa3S2PNRX1K5V1eI
	 zfzY8re9KWp0cctMFrcvBQWnbYrNYIg5WVH/JzcKYDgPjd+LkZujHuZOLNGlAXZC247m1
	 sf/6aL3OuM8BeWwDTSlz8RmcYYoXwkEzYaICzxKAYIwmnIwcARVAhZsKuze0JauIEaxRv
	 GB8QgUh1EZ57RRYmyJQVOfVgHS+FXBCso4mE1PfkH7RYJR+YPerPAD1tArBh5tr0AFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=0wkeAWvK9togcrjTpy/XAn5GOntLW8eTZW+XwgBkNH1hEeEZeOEn7mkreQO0k2vcHo7O
	 a3Yz0o0ZIDC8EuS4fU3J/HAuI4SYK5gU5LOwO5VURv1dUw3ISuzYhjY0YL8ylQTRKIp4L
	 LrId9LPXDCblBTHtUwUyW92TKKuQ9QSXfwvdX1KcEo2/mpXfbvRNFpKKlLZ193JxItPag
	 9u72aUOZEJFsyDHAxI6nKBZzLFzaZkoM5oRXXLlYFy6COPbbzS6FNHoPWDIUbUpzI53Wx
	 jiEdd+0ZhmYI+5dH2X2Hji2b7cDSKGuW5JH1SSq9Zq7q748UXjBBNpsRK5FUO0f8FxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A785606A333
	for <linux-rtc@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A785606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso37665335e9.1
        for <linux-rtc@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=yQogh2ma0SFTqriJiap2Q/MBA+IZdN3XrPj3t8LCqbsMdWemuPCxhat7yYHTGXpbN0
         CKbYKkV7kaEOKy/eSTrJbaQBj18m0YruZwzAZMjhUWPjcHJy0RTy/+DtZVR9oTFdTV1i
         4dkyY1EBbfF3Kyv9Q6aYpKwRoeDS0XbkIcHgyPOp7ic9pfW5+gvrTsMiBvdpBdrnQnLs
         nHTLQtmJP+VAr0V9KFzCC6e5VOpm0y+Dv5DJRPoTtKWeuXDV/tSHf6R+FPMGphyRTs6n
         IaBo6QWypzjab1OdbFHUTra/Qn2OqqpucP6JjjQ5xt6hjNnhV8YKfm+7525fqe7yyEUQ
         cD9g==
X-Forwarded-Encrypted: i=1; AL+hErGufT2JgvwQ8g/ab+QPcUl/vIQBm1QB5MgI8jKIZczGg4eKJv+oUimjjbxnboZpIne6tTCV4xSgywo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIxXdrTRNcphjIbqXfUSRJVAJdyze+CARUa+iHMS15ki1o6uKt
	ffH4rs5Ywftx9slwrD1Ix+0x/NrHsUCWhUN5QNOt8L6MqlUL0BxmIP2+o7LtXw6Xx/g=
X-Gm-Gg: AZFdTZfKiCaZMoAhyJXMUas+OWP8JFsLGhDFNx3QNthZou93aoGyLGCsf+jLiWkku6J
	zJ6VBRE/ciFBrGLpTfMCgqkEGJKCxjLhBox0oPmGKw0eFDy4pfBb4n+HQM2pj+/We3V2EqEmKpe
	lKzpNE2JCBXNXMjhu9BADZr+/EShtP5++6sftsYUSBOa7m+F4rHANbJHU0LLe9Ytra1wnkbf6/Z
	SfS9ELp6loJgIyOHg2WLvFWkKkPKbQFGIvyvy4wr8IOJEC+TTd/L7aIKvfQvvgEzJST186o75wl
	hSaKDpi05sPMOzc7MMoF2GJ3eBLoUbetqclKTBVxfi7d+pfJ283EDpbKQZiAgqERPynnlg0BN9J
	Mm3bxXEooh0nLvtujf3+1fOGa/AWIX70wTX/DFwiN2JGq3Rh1TB6NbAOHYSaFsYZFK9MZzEUMdL
	gMxoyrYHsQV0W206YWWKoo58Uad/IDgnIl5JuI3yHP99Cdu0oKa7jEiDO5neQd/rAzDQOtimBbT
	w0i5PkuoYLno9bG5pHT33Ts01U19TJJWta+upnPOmsyfQN0XFFguZ/cfKaOl+2zJcj7mL0cCxVI
	C1LgK+NcpuzIapMe9KZg4R3a4nmOXtSMg6S7f5godxyP0VN6Y2kDNTwFO4E1cg==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
