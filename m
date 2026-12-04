Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796350252;
	b=nTEwD5MAHRGRQ1VmvQe5cRESTPINS1IxnqAXeCXu4XdvxjIR/RDob9trfBtUMbIpQvVM
	 5dbCSa8WlglbxQbmXQKcpN/o9IGcdc6YfLTXkyX2Q6YNErs1iXZf6oJgTsAB4qkZ2ijIy
	 C/el5Mv8wBRvLHbq7m4HhyLTxw4hJ4W9euJjtEKA4deiq+m0e9RbOVZRtxDs6ARr3EPMw
	 QqDl9l8I2gZXm52iluFpAGmPvR21qC1uyMGd2dgipdcrrQHeam4fx0HYKC9ynh2FsGFgo
	 D3bi2TFeKieAO91jcqDyt4nZf55rcGJrCFS5D5FEmcgbpZ8gMRe/RKXM5PB3WREjG0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
	b=fHDC7REmfqiVFyyqOATzZ57o9YOSy0jkAgypzhAZCSbeh7rJC2IKmYmi18NHUngk/SvY
	 T1OC4LvtNOBvapqLW6NUKIH97Lh1goALo3ZQDscWg7gkEif+MiPhv2BQq6XunhBHrp7Q7
	 5O19cH4wAJMjSNHfIo16oYeb/usTB34dBijGiUv1U3Ij4dWWzwwrkEQMiy3YaxB+6tsih
	 ZW6UkQwQBnkbtVDoI87TouftB//eScskAFSNzdMMVD7+gM26h4YfMwm9lTKC3L9rTMPm+
	 zzx7Q92kAGXGIjghxfMez4HwoIzXcyMNy40QlCA9/xt7Hk60aEf7ZQo98nHtk+IScJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC93606A322
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 02:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC93606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABiQTpG
Received: by mail-oo2-f5.google.com with SMTP id 006d021491bc7-7033e26cb19so123667eaf.0
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 18:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796350250; cv=none;
        d=google.com; s=arc-20260327;
        b=iyFRz/080R9RMxUdmG1LZMtwoASg0a99INmpx3EJgy44uQqzKxf+jNqKvhDT7sGOpw
         W8Znk/aaD7pQGjavwlipELKGq/nblR2y0LUycft8uPrXKnBWPm2mQp8wg0JvYQ7uytRl
         5GsTNfMoNO3s3DBAxG5Pf97qeaXkYE4qEVLyMGAkGvfVQnXE+VqQynpysuocUWuypBo4
         YkzlTI9Ya/Ml1M9B4vwlQxt8/5brp6ZOkkAjXuV2ODom8BsW/Dhq0M7GjypNIl03KvnJ
         KrLtJXTRxAd7OR9ig9jnA/z73iofdYQ5kcRNSNng70+tplrtJ89vqyR8/7wMIHarRcU6
         R8Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        fh=3V5PGuWaXhtzUjs45DNRE0Z1EXSgO2GDLplMEvBn8Rk=;
        b=Z0Q7LRPJwfc0t4oGdpXB0+Wg84c2XcL5do2O67VyseAg/1xWxnSREEDR3QnzIs6U3B
         rBOJxeSn54749tGs4AqNctid1F7v5KXA/ybb2vkYCK3+J/Eouz5Ym+qCyLJvNtHW9J3W
         cJBWwp21HwoerX2QWgkJlsANjBiIEc1RuoF0Z6+il/xPnmeFth4Lxchk9vl15Dn05j+v
         thWkJf7iCfM4mDvc8gvvQsH0wlKmPm7dLl2CXB6BwupIZJ1BoEnQoXTT2fXH9rr4BA2E
         O7ytEvgp8Sw7OEzlc4MWKpnp3Nzb6B7t4nqS8PJC8UdzPbIzRsroOv6OsKyXlURvcHIX
         NHRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350250; x=1796955050; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=GABiQTpGlxbZBwlr6wrUTnX566UHrlyzAr5HR58/Q0ivIpDofp6pk0Aoi+DrVqgHSZ
         APZNcQ+G7vhcpM/+Af0FjD/NbEmJcmWaSFMdxg1bcmLrMjSmIz76hDHk4M7CEVH+Y1If
         vows/0mdPZgKoJO90bcBlHJ77pxIT7cS6Jkxq3qfWdcOcT0UjMX5JDO12u7hgrzKEece
         r7e4stSixq3BfAqKL8OMAkVNslPsufEgDXaznXPQ0s7zv8kubBCiJOodgcwQVrL+G57R
         wKNAPbyA5ZqVJyBdpAGOqbGdURj5Nps/yWsi4eQKwMPl1SmIwnWg66WBs+8dzvYrJoNa
         6OIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350250; x=1796955050;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DCmWmWK38Dxek6Qm5UhUgLWfOk/8dbusoLicCHK7fBs=;
        b=25toL/kB/8x87wqNWDdKjh5TdU3rDR+JBRF/Gyt6rufaYmrdNQbu4KvNScB4KIrRP7
         zH3f+y2ok6tZn4yUHhW0HeWUfuBPVpb+OWOP8niaygWWCOXI0Pq07+mmT1DaIgFBOKQn
         WsR2czFXR+5dfca/SC6H/tlBhRRrKUS+i3bnIXy4DqCHwi1jfsQ4gtVN85YLt5DISD4p
         Y2R/MIcdpxYFyynm5ShEAjxnBva7yICCVmBhnoL6G+HiHRLkxIQ4zJ0TdEU+pkqDiUdC
         RK8pTn10Tn6+iaJDR7Ui/pwSARF2NipL3+KNweNwuRqIgJotBpfRDugK+YHdtMPxlcW1
         TFIw==
X-Gm-Message-State: APuU4Z+XIV6H3zXfBTJMjKJ8gstx/NTXV/p94PT7s0H9NRGFy1oEGJFn
	BevU4Lg29QySs8rYVaP51zPExR5GGBHxncidKxdorVmC3d/w3iK9lWZ4RWU+KRw/Ukfr19ZyXhp
	fHlg3R6uA4fXJmHdPfhbZOKjwG1/VUVA=
X-Gm-Gg: AZFdTZcwJC1oYLfOEnEugf1bVmBCK0wy0BV7NSh/UQPQs77BDZC89PaKsPnjpPJitT9
	cFX2VW1fCNLdptp/qXJE9zBQZrVQnUb2RM6zrgLUeBVnvnysfz9I0R5y/iFICObX3+l4f3wbTi8
	hkubmqNOhwxrXkkLQaIX9BQU0ejC7y/oD+JeR6y2fRW1N0dwKpeq/LM8rzXJIQMj+huieujnufh
	qBmFctCRz9qQwoub7dmw6uC0MjTw4WZP8vVL37JJjg2oc7nyPSdzOkLTkJCxpwrZrxwL0AkTq7g
	/Y8NETFbtPTBePKVZBhqhOR+pZf1+KlSQGZAaCxUo9iwqWV5bQrQYRFDkWFVmUPStVVE3LA8DY4
	+rN7yB0aiZNpsLNe0ob3VoJN/Y9gn9p9EQih0sU8/5uRygqgkBSZ/GNaS42Y2vlI44iboAzlnrJ
	DqFhuYJdTVI/l5FIU30QXLyOLJ2D3imBI5sz7L/8BJg+0UutRSV0Bn
X-Received: by 2002:a05:6820:616:b0:71a:f498:3054 with SMTP id
 006d021491bc7-71bf206fabfmr510440eaf.21.1796350250756; Thu, 03 Dec 2026
 18:10:50 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113231327.22109-1-dennylin0707@gmail.com>
In-Reply-To: <20261113231327.22109-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 18:10:39 -0800
X-Gm-Features: Aa3M54rsv6T4_KVek_Yev5yp9L51pqZ_WiVGUridpc5wdm5AZRnIBFmqF8ELJNM
Message-ID: <CAGEkeHdX81tsXEa3_N3Sy3A9tn2Xz4KzFBQy3az-1WpLcVgoTg@mail.gmail.com>
Subject: Re: [PATCH] rtc: nvidia-vrs10: Disable IRQ wake when resume fails
To: Shubhi Garg <shgarg@nvidia.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Gentle ping on this patch. Please let me know if anything needs to change.

Thanks,
Hungyu
