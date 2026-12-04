Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420780;
	b=CoTe24ft8Bp2DkNA29uGYH6TN2hjNY638rXUy289mtzkm9Nx1t7v//Lf4bcRBkGMjQdn
	 BrUaVkcRzUZlORM+V9IIBbaFF+Sj5npW1yff6HL5pV9G2S2cgFMSBs7JATTtcESAQJ8tL
	 JkK+p78joiWMk3OkMYXnG/FEGMNPpy+7bafjtop8xd3M7KpOmi1FrDXer+XuPIMeyVqzD
	 ddmJqvzDk8qmiJLxPy/r2J8ZmKPfSL31sQigVE6DF+n0nyZObKW4vdmBT/9RKlPs0h0Zy
	 t24iZV8LVGEkFNmzCvIE7ZvOanIh9kSZWTRqzqoaHeP76Bfr09H4uTlDo67nHVeOLMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
	b=E9yX7l1VRCPG9sbiUbRyfU3YfM4wEwYGlTI6sZdgfjK/+Kv9gxDr9R8GVMVU2YoEfKdb
	 wPvk/pWb0WWrKD5/R+9Vz33UpQoFfSGjVOb1ocwzbfdjvpK9MrLURrOLiY3gamXAtRtcE
	 m6pOIcNmylagfjoHtdbfrSo0BY1isFdYk+cNLfg75qoA7n9BbocmRy28T73Cgqh6PW78e
	 IyWlUY62brKRXk1g4awOixLPQ1aqhKhPE86mLEst+J7Dn1AOH7arK/vDJVGghd/N8HQ0f
	 STOHMxUBWFw/IKd29uABuJ55qf90xn7Z7RvN4TjxHcGB2WXBNn0IOR8UV6Vs5M3R6YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fAz/GfHG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9793606A32C
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 21:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9793606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAz/GfHG
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-571888655f1so572517b6e.0
        for <linux-rtc@vger.kernel.org>; Fri, 04 Dec 2026 13:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420779; cv=none;
        d=google.com; s=arc-20260327;
        b=QPewq/KwiGiHlp068eOnBpzS0GV1LYJIk83pB/lw+78nSByA6YAKMYoeKAV5hZNCM5
         hfQDkDypFBythrMG0PULucZ5kw7BbnkC6y5kE6eIG2xnWnAYWRR1ct32HO4STAJuybQS
         aTgih2qvIC6QQh2Plw2v37b7Tn+7qO8X+nPrEBmtS8nvHNmrG4eyxgiaNiOlxXbck/QZ
         a3/1RpwCiXoTsZZcCLnVIPPD8jkRKJciwuzpOEbtPeC+xE8efMvugeh862ra20lhfZWD
         PvjFwBQ7PSNKS1D3/lQxZFWfdM1MQNoIm5BDFnyx9d1IKOX+R6xzHyUi/u0Pomh8oM99
         B3Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        fh=eenWRg3lxh6E+N8bp2/fWqJcueTkLyE1Kv3dceztcPA=;
        b=G1PRy1y6/7sCEE59aZZ6r3GPZ6dzppDVUKFeq2YtD3zPJP22j7mtFeYwn2oqqELNR7
         wzHzxMgkBFqqhk6zqOxGeeDwcNqQCXDeWklnX2sBtRA1jCuPC0mSqW/H47nk0Dl7Zof1
         Rrp/zbyRq9OtkD7xP3z4Q12714ak7Vb26WWooj6tW9DUjAqIONAvkLseYtiJn3QmfArs
         gZCaYQxOS7Xn5FQRr7Y0R8yCfhQUuMRnA80kvxAKDM5wKo5N8XpICiP4sJkmajqNXAUf
         fK1YDYk0rQGtStlN41uQyy14XtT8X1BksRChj5Yaf9EYuT64C5Qlw3qqa1nWCp95p+m2
         OFiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420779; x=1797025579; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=fAz/GfHG/ejDxAXKFwE47TXSuntPBNr+VfftyNlVmMIHv2+89QZR0uNzKW7sVbMxC+
         h/JbsKRlWKl/uGJYrTNPmlLRTN88z2VIUDnHNlTMw34xrBbw85apbebQLIpDmnpWKHyL
         4KufWmDCfTVcCzkkUhZALckjyhgmMtTwfdVboCm5X2arwGyqsoCkW2EAXudJo1HPdAx0
         TxUb0AyUiR5Tc8t53j5qT7f4Zq98JPj9L+CJ6OcdHfXoHKYI7RU6g/QfSF+KEbXVknz7
         TjFmtnxuQ/xr5cfh+e9BgBd6cly8zr+G9+W/+P+1aJatIJbffBcJHohAemllHlgNCnCv
         69Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420779; x=1797025579;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=n508pEWoz3JvRPiRbnlufBdrInEvDfjGKEslSwOPofpW7XOAGNn8X8I8w3Mjy8mfZc
         bANYO2MkR8DAkuoXd3Jr+jTi2Q8EebMFGZiZVxxV2/IaG7OXNORpjRHIJcQI2ieKDSYl
         lKOYlTOr85rM8ONEjHEltKhscOkDQP5dpryqLwxriF0+IMf6ATgH10JTXGOteqiJ31pl
         MCLO52AI4YEeFWOHG5wFhS/dM0N+zUjwLTfptM0mpXaj03XrUvX9UFRMjlJFnbboT/iJ
         9dwEc1KMZJMw5fvG0P19YV/ioqHuNsinRPLTY/uy9Err2SWxSC+3GHg2nvnrO/hZtJ/c
         dXiQ==
X-Forwarded-Encrypted: i=1; AL+hErFziYAlEr07LkeyA/eFKyH7yHwp3fu3mMjX+uqs2GANKVpD83drUdTuzS9V6H7jgamHCo5Ez3spgdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AIdTyomS0w1OlHtS8Ez62pSGZr+315NRV8n55erWfoPa9kaCA
	CJjaMLYI880QzhG68pxGbZ71s9hw/OEp81szOP5CqtbGl3px51zWSHP8KkTo9xxSvu1Mg/YYVAj
	k6kJUeB4jH8a9l1/lw6mqPUCTIb7lgyI=
X-Gm-Gg: AZFdTZeZycH07mH4BzIR/7nwRxh3zqCbJCyLvKQQCbyCY0nLO/D3DTIRZTbGlCq9AnJ
	B+3Cv1T8rhdGiILkNiUwYyF38IFfhMQnvEQSKGnZehSOTyBDAc9+f2vQ3RqD+IYxXmoUflTBHQS
	mz2kKM42CnTJTw0IfGz7NPN73lbcC4CrtM7Gs65fdFsU+H2PUBe1VwfGBHXcR2LDg5NM7lo7W1T
	KyKe3SS8j3EWzNfzjiwEUfXFO8/j/OIv5JnQDV1a3WURK+d8FMW2mry+XvWiu6jDoWHEWWEA/Rb
	rqTvSPGsdZTm9DypCgkFXIAv309R3WJIVNMRlRWbqAlVFbvEXVGgZJwajXlP1/xn/hzkK0n7JBB
	SSEn27RvTeAOToAhBlAeQhs4QA2EZSVDc3PLy
X-Received: by 2002:a05:6808:6508:b0:567:dc3a:c63e with SMTP id
 5614622812f47-57f20751812mr3198545b6e.10.1796420778955; Fri, 04 Dec 2026
 13:46:18 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125151108.423-1-akshatrawat095@gmail.com> <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
In-Reply-To: <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
From: Bruno Thomsen <bruno.thomsen@gmail.com>
Date: Fri, 4 Dec 2026 22:46:03 +0100
X-Gm-Features: Aa3M54pq0Si2dUtW3xt_z6vRkzhweq4E-J20D_0aPfEfJy7VF9nrPl-UStU6Vyw
Message-ID: <CAH+2xPDWN7S1i3HzxONvYMUSKk7F8NXE3hRot1s=4P-p+LMJww@mail.gmail.com>
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across probes
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Akshat Rawat <akshatrawat095@gmail.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Elena Popa <elena.popa@nxp.com>, 
	linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Den ons. 2. dec. 2026 kl. 16.09 skrev Hugo Villeneuve <hugo@hugovil.com>:
>
> On Wed, 25 Nov 2026 15:11:08 +0000
> Akshat Rawat <akshatrawat095@gmail.com> wrote:
>
> > Both pcf2127_i2c_probe() and pcf2127_spi_probe() declare config as a
> > static struct regmap_config and update it in place based on the chip
> > variant.
> >
> > In pcf2127_spi_probe(), if a PCF2131 probes first, read_flag_mask and
> > write_flag_mask are overwritten to 0 and never restored. Any PCF2127 or
> > PCF2129 probed later reuses those zeroed masks instead of 0xa0/0x20,
> > breaking SPI register access. Modifying static max_register and flag
> > masks also races if multiple instances probe concurrently.
> >
> > Remove the static qualifier from config in both probe functions so each
> > device gets its own initialized copy on the stack.
> >
> > Fixes: fd28ceb4603f ("rtc: pcf2127: add variant-specific configuration structure")
> > Fixes: fa78e9b606a4 ("rtc: pcf2127: fix SPI command byte for PCF2131")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
>
> Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
>

Reviewed-by: Bruno Thomsen <bruno.thomsen@gmail.com>

>
> > ---
> > Changes in v2:
> > - Reword commit title to state the bug fixed rather than the implementation
> > - Simplify to dropping static from config in pcf2127_i2c_probe() and
> >   pcf2127_spi_probe(), as suggested by Hugo Villeneuve (note: checkpatch.pl
> >   warns that struct regmap_config should normally be const)
>
> Not a problem since regmap copies the struct.
>
>
> >
> > Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
> > I2C+SPI, I2C-only, and SPI-only configs; not tested on hardware.
> >
> >  drivers/rtc/rtc-pcf2127.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/rtc/rtc-pcf2127.c b/drivers/rtc/rtc-pcf2127.c
> > index 27c5fb9b2aaa..d9ac2dbb4023 100644
> > --- a/drivers/rtc/rtc-pcf2127.c
> > +++ b/drivers/rtc/rtc-pcf2127.c
> > @@ -1455,7 +1455,7 @@ MODULE_DEVICE_TABLE(i2c, pcf2127_i2c_id);
> >  static int pcf2127_i2c_probe(struct i2c_client *client)
> >  {
> >       struct regmap *regmap;
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >       };
> > @@ -1520,7 +1520,7 @@ static const struct spi_device_id pcf2127_spi_id[];
> >
> >  static int pcf2127_spi_probe(struct spi_device *spi)
> >  {
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >               .read_flag_mask = 0xa0,
> > --
> > 2.56.1.windows.1
> >
> >
>
>
> --
> Hugo Villeneuve
>
