Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912018;
	b=Xhg5LVWgS3D1KlgzbAIaZ89opYTNzJuLYQ284IgvB8NmN9woJ6f9GryG35VSsyVFkHUL
	 7JI57y7KH6cTMKw3Pne/Tc/qRxT5swPYQXWkS914l2Eiv8KG/LmiI1AqrzCq2mSwW9o6Q
	 Ti3c0T5aolrbtYEiPmRi7yIA/x5/pwwCPW0u2OUQg1Qb7DnMUe6TdFyJWrt33p/spyUIi
	 5NLlqQV7ekZDpTWQUhhYz3GU/+DLXmZQhCGOP08xlXJv0cuMInukVBP7Gdn5fKrZDCKtD
	 l9uWxxpiwvNky3FMjFFlPJtcXDZCAD/hgf6vqyPX/gcULnZtvBzz8Lk6shbvyFQsZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
	b=0/3k+n5eZhBbQjycb9LZoKV3XkJ+F1dPQYXTGz5Hj8zzkg9XytqVyScR2yJr3RVvb6yf
	 BZB7CWZta1f803zr+beaWdnHi62ro149o9jV8igb1SqWQkvhcsqX6we0gtY9pojTCeiJJ
	 iCJbfnfUfVWLosN2Ep3Eb+JS4ErbeQNxl9CqGMMxkrRws3AqsA2il1PWgUcVXxYV46bsh
	 rXXlHCbAjYdijpbjpBZH9o5b5GnCwve1YvRtLVwG8kyRnVStq0ikIpPALm4DZEDZb4TQS
	 SBxXW349TAkvChS+DBFt0ucOCYmmjnPvAbOl5555oxh/5MiJ4tzgsmxycIe4j92im6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iea1g+RY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C412606A31D
	for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 14:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Iea1g+RY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a9be758734so1796531f8f.1
        for <linux-rtc@vger.kernel.org>; Thu, 10 Dec 2026 06:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796912016; x=1797516816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=Iea1g+RYlaE/tzJEyz6BfCFV0mLzOeOBrg9n1MfL+miVV5sve+V3TfuOB2swb5nDft
         /t8yYRz5GomtE5gctRYMe82oE0XytlO32B/OoZziRfKuNB105WPVKprksLPxQEontbgy
         yKhrcVgyxTzApdieoaUpKrC9xBprF3oAzFUYFCeHTFR52a70jsD1uCesr5hFdQV8jr8f
         wwIdDj4UkfacKKrgjgRwJpAt3FE3vyBxuza3k9O9mKFEZKGNsZooqGIrmQ++G88xhPVA
         +nxqiNyeO5Wv6buQFJmXMNzAkfuq/phAFYOPU4nl/0N/TwLBR16vzeF6LhWpZzWGtq+k
         MIVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912016; x=1797516816;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :references:cc:to:content-language:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zAn8tZzH5g1fmpxcnUGYu3FvnYG8b0IZLImrR/0ljtY=;
        b=ejMMYmxmLuz3AYzl63CuZAeyJ4UTQ0N1I44RSztFq0hVqCcVUcnCul9UABksfF5aOy
         YbzbZdxzsLT2kFGa4Dm1Kc1jaBTJWuaRtWfltr5zGGofUsbui0GhAuVSnthORadmClT5
         2l4OH9/rrKEfURKAWorZuS7b0yREEI3WdTWY7Mi7ZXbDoiGUdqyYCAtXnriSGlnKOVQ9
         4Ea8pC9BWKBhnBXgSoOqL0p+sy5L5OmYKotncl2wmf1B4MOtt3+fn1iINgTh9DzlQRVX
         ymZK1KzcTBMpXfgPmpkI0Mzat2deerBF1xxl7/Cz11CsJSjxlIJalR8+EdfNWkAESVEY
         68UQ==
X-Forwarded-Encrypted: i=1; AL+hErGv2k4F0fHb66j33qZC5eOTQOi8PBxWfbDgahNvQyKiK4l6NaHEXS0UHvM90vAcsaHDLtflXGZS0bc=@vger.kernel.org
X-Gm-Message-State: APuU4Z86SZ6+yUJbmaZdrDE7LzMHu54z7wSkbmgGQadgIbpTGgjoFVLK
	qHGx6+ewy1nqJ+MfKYyyEY5eONtPffKOPnuOtVCwaOe0ge/P5nc+6yIcxXg9RD8kGus=
X-Gm-Gg: AZFdTZf/Og9LPFW2R+kz93JR72e0q+6KqVNF4/SQoWw0aN0FktBsRD/ZfuoZRGhW7GQ
	QIDHNltDtmS9Lu9yURXSthoyu2En+4tSR0aDtJUmO5C2jL3znd72dHFKOKZ2Ouz+TBNiEHcSj/5
	tHpy0lRldLoUdpHSzHT7B9bNA16cI55EESVmuWL4d8QOm8de+x8XELcAu/1ARCf5ZgriL3gqL+E
	lsgVHBfAFiNKJyich/2Z+p+SBzEBo8Ids2AZGGi1sALIdUcY9UYzPDOpF9B2ooYMrWBTSD+NG9p
	UPiWPXA8wMngSA74npGEmwI/hXoO68hP2U2AYUZ4j7RMVWZe3xnPXmoRmgYGi99RX2hy4Y9wI8g
	k98rmGUXcPC8vM3UBbdWEYO7ITKCbm7NdRiIjitpvzKBzO4kjYKa24T0p0o72v2oo1Ns/oPLEzr
	4CDTllV8vhS55nYyp9dFAUd6PBlwxq7Yan6j6HlheqDUqxCWcvHwFvkahavi51ynzuvoOuOLEL+
	tvtMwHoy0rn9I53R0mCicX7Gy1Lp3M+AjAiZyusIu4Gu+3NKVbRiNFLT6ZyHW7ifFXibrX0wVRV
	2teL83HYbN0CedQ/KCfWvJBK8Os2d3kXWjXYSjk3qmAhJ+zUIvBjMd7UleH5eGCVpDaqau/zWYe
	baDcss3yxwNm7MyniPzFI2H0=
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr112024155e9.14.1796912016362;
        Thu, 10 Dec 2026 06:13:36 -0800 (PST)
Received: from [192.168.1.147] (48.85-85-171.dynamic.clientes.euskaltel.es. [85.85.171.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4c3b95sm64974435e9.10.2026.12.10.06.13.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:13:35 -0800 (PST)
Message-ID: <196c9496-2af3-4f08-a53a-536136b3a843@suse.com>
Date: Thu, 10 Dec 2026 15:13:33 +0100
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
Subject: Re: [PATCH] rtc: s32g: switch to devm_device_init_wakeup
Content-Language: en-US
To: Ciprian Costea <ciprianmarian.costea@oss.nxp.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: NXP S32 Linux Team <s32@nxp.com>, linux-arm-kernel@lists.infradead.org,
 linux-rtc@vger.kernel.org, imx@lists.linux.dev,
 Enric Balletbo <eballetb@redhat.com>
References: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
From: "Matthias Brugger (SUSE)" <mbrugger@suse.com>
Autocrypt: addr=mbrugger@suse.com; keydata=
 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
 PVrr2NoUqi/bxI8fFQJD1jVj8K0=
In-Reply-To: <20261210103006.2030397-1-ciprianmarian.costea@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 11:30 AM, Ciprian Costea wrote:
> From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
> 
> Switch to devres managed version devm_device_init_wakeup() to avoid a
> possible memory leak as wakeup is never disabled.
> 
> Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

Reviewed-by: Matthias Brugger <mbrugger@suse.com>

> ---
>   drivers/rtc/rtc-s32g.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/rtc/rtc-s32g.c b/drivers/rtc/rtc-s32g.c
> index a8a67d496eae..6c6cc04dc019 100644
> --- a/drivers/rtc/rtc-s32g.c
> +++ b/drivers/rtc/rtc-s32g.c
> @@ -284,7 +284,9 @@ static int s32g_rtc_probe(struct platform_device *pdev)
>   	if (IS_ERR(priv->rtc_base))
>   		return PTR_ERR(priv->rtc_base);
>   
> -	device_init_wakeup(dev, true);
> +	ret = devm_device_init_wakeup(dev);
> +	if (ret)
> +		return ret;
>   
>   	ret = rtc_clk_dts_setup(priv, dev);
>   	if (ret)

