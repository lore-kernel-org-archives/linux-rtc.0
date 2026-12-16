Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426609;
	b=h1MGsz16fKIJRes/aj6vs4oDCPbRbp6+Mv6xwynVZjs2jSFXrGXobIAoa93qiHHJP1Fg
	 egecMMLv7e+RZ9olG/16pmk2s2PZhv8lWm3wwOrzUrIx5C3T9zJzeC32RQECWOTyDud8j
	 2+nxIma2tgdr59DfOshDkZa6CVF8IKHS3gURxJ13KrIrw66KZRVmy4Baov/Si9liyxxRi
	 DJXLJryiX4mqAeK2BGljsNRIUcWu5ky0ibF7ArJ/pwOyqADZAcDuiJTPdOsYX7Op6nscq
	 oAuF09uRZCL4Ky8/BV4YVVfXvC+MfM/mO6ZZvlqw8Trtbj6/Ydk+Uf2TgTWnWCJwGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
	b=LwxVveWylZBaglz2j8ChO5KTWIDyyhuEDTng4HPRTJdXN16pLlh/MGjSjgqWKhq1EH89
	 Zgefv2ZyD1rCq3bNfPwip2J+l/Q1H+o+1MVAAY/7D9VhZIYRhyDqdfqQGcnmzWoF5Ceyc
	 V8mf9BK8ZugvCiwWUwQguvQcXpaqYPvDeO4ErwzRhzziVjBNpuFFdyrpmWyHlth/n2G8y
	 AG3aQq3BhHB6hcqkZF2SHiw3PqP0xCGX0neEuCcg6NRWLD6AznrL52ocvoCMi3xE8/HDX
	 elk4fxTRH3m/0UGFxRAOQqQkxKgoG+n/C0npUI9Thk/ZI8B1phrPLZnCM4McfpWrX/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mvista.com;
	spf=pass smtp.mailfrom=mvista.com;
	dkim=pass header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=McSvAER+;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5BA606A321
	for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 13:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mvista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mvista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=McSvAER+
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866259bd6eeso176674a34.0
        for <linux-rtc@vger.kernel.org>; Wed, 16 Dec 2026 05:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797426607; x=1798031407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
        b=McSvAER+thEI4CdrZXTyare69asl1eCCFvpAySBRqPhhTqy8owFMEfp1B5urWCiLcR
         ZvVhYmfdLYqK25ZXaN4Dxy246ZLcR/jy5AVs/+4A1bprZdqEdUItAz6TFkLPU8U/xXQL
         YuSTqwB1fFGal51qUd0N2TahAknDhfY1gfmwA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426607; x=1798031407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TA8W5+90+mOHuNIXRRpwn8U9ux88+LqhC7il7YH5iIQ=;
        b=tHTr7GgT66A0CIZRU21W4pNgiPbCCGTlHA9P7DkYou0I1p36meQTNsxPjOw03sbEYT
         gJ6rPaZmw8Dhw0BWqpL+lxEoaqoHqKACOX39/6vSogEFWRH0ZBKNi38ZjDfAMM2ZtIl2
         DMdMzeHmcfH7yRKgdCATJxNNG3VxaHyAThlEoWkkZMHFf4ZdKQXro57EIAv+UgA5hKBQ
         M5tEAnlfto1qxedTiGZJbi20FtnSz4RuEOIX902mvXVqUcMc8snZJj7K96pVXwwRsuWJ
         6jxRF/oCU7hfs7MPxyRKOGr2k1cj/Kv+roLEiDYm7sn5Zmhc8rR4xBsaD61F4vT/IHg5
         DatQ==
X-Forwarded-Encrypted: i=1; AL+hErHINnLmrTQ2Pdo9VoXvJj4NF3aI9ciUCP9SJtxz9BsbN8iXWwXGH36b0F0Z5y4GE5N+0dMYZLpS9PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4yaRxpxl20akqKm5TCTRviZlEXLK2PVsM3T0pOGHUDLJ5+zJM
	/6uKvb41rbjX/KUgKoVRF9xrT9PRHIYDz8j5ZtrVOVDqveqU0I3HvBx/VVekhYuDliY=
X-Gm-Gg: AZFdTZdSAfqq1uvXx0X0Sf7tk3BfRjTv+KQKnd8lPMYU/3cyGnlvWW/QdabU/1lGY2L
	pAGl+7h6EXwUb2PQ74v2CcTeJtS7mZi5VQVHQB5D9iqzGCGNGKtZcvMNHlJEdgJUu6oCdIIb2/3
	Ucu+YdkTRV0zDfO61RVJkFPRZKRZebuRZFQYQCNLxA5hdQF8CoEJe++EyzAa57Nn9X3JpkmL6UW
	Vp+wtf6ZhrRj4/o/DORQIdZvHrKYLYy4Tzu/3D31Nl7qnU1GXipLPfsotpZQenINVVhXytuTiPM
	jM/WeOiju0/18WSNSS/tgyWqX7uQo1ilq7cdz+rjy4JZL2SlAXLY7vPFvMw6YbM8A/G1T/ocsHo
	gAzT8XhMWrgqqERldlavuKcs658FTGn/qUCSBoeZNo0HoOMj2c3crAH2A3UiOfwIxKFWexp/ChB
	BVi2XhC2yoiLXObrfcapUKQSmT/ci+c3xTQe/UwGMbMNeo9rrVeLXXrfHlkRnt0jd1PL3iNvdIn
	oaU8S06YKRPzClz+RQf4xk+H2FdAuLlhRkPaWneUQW/WU3FGZDynPYMCEPoUplWxQ2ixm9ZNO90
	W4J8DtTVPkkifvg1YIsLJYcCJo1EHvLUZMd4z63F+VcyKNI+ZVyAv/zjpQZoZq8jQKLce6OfUwJ
	5RyZNXso11WhG
X-Received: by 2002:a4a:e148:0:b0:71b:7fa1:c960 with SMTP id 006d021491bc7-71f57c20245mr1883829eaf.3.1797426606882;
        Wed, 16 Dec 2026 05:10:06 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa27184csm4800034eaf.5.2026.12.16.05.10.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:10:04 -0800 (PST)
Date: Wed, 16 Dec 2026 07:09:59 -0600
From: Corey Minyard <cminyard@mvista.com>
To: Changwei Zou <changwei.zou@canonical.com>
Cc: alexandre.belloni@bootlin.com, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org, nmydeen@mvista.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] rtc: m41t80: Write the time after kickstarting the
 oscillator
Message-ID: <ayKNp9Kv0A3ew8Of@mail.minyard.net>
Reply-To: cminyard@mvista.com
References: <20261216064220.1777049-1-changwei.zou@canonical.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha-256; boundary="++5Gz0jcczuzt11Q"
Content-Disposition: inline
In-Reply-To: <20261216064220.1777049-1-changwei.zou@canonical.com>


--++5Gz0jcczuzt11Q
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 05:42:20PM +1100, Changwei Zou wrote:
> When the OF (oscillator failure) flag is set, setting the time on an
> M41T8x gives a wrong result on some chips. To reproduce, on an M41T83
> with no backup battery (here rtc1), remove power long enough for the
> oscillator to stop, then boot. At boot, the driver reports
> "Oscillator failure", which means OF is set. Then set the time, check
> that the driver took the OF path, and read the time back:
>=20
>   $ hwclock --set --date '2026-12-14 12:00:30' -f /dev/rtc1
>   $ dmesg | grep -o 'OF bit.*'
>   OF bit is still set, kickstarting clock.
>   $ hwclock -r -f /dev/rtc1
>   2026-12-14 12:00:18.237742+00:00
>=20
> Why 12:00:18:
>=20
> On the M41T8x, the seconds register (0x01) holds two things:
>=20
>   - bit 7:    ST (Stop). 1 stops the oscillator, 0 lets it run.
>   - bits 0-6: the seconds, in BCD: each hex digit is one decimal
>               digit, e.g. 0x30 =3D 30 seconds, 0x14 =3D 14 seconds.
>=20
> Because they share one register, every write that changes ST also
> writes the seconds.
>=20
> When OF is set, m41t80_rtc_set_time() does:
>=20
>   time +=3D 4;                   /* add 4 s to the given time     */
>   write time registers;        /* RTC =3D given time + 4 s        */
>   write(SEC, 0x80);            /* ST=3D1, oscillator stopped      */
>   write(SEC, flags & ~0x80);   /* ST=3D0, seconds =3D flags         */
>   msleep(4000);                /* let the oscillator settle     */
>   write(FLAGS, flags & ~OF);   /* clear OF                      */
>=20
> The write that clears ST uses flags, the value of the Flags register
> (0x0f), not the seconds. With no backup battery, the Flags register
> holds OF (0x04) and BL (battery low, 0x10). Reading it after boot,
> before the time is set, confirms this:
>=20
>   $ i2cget -f -y 2 0x68 0x0f
>   0x14
>=20
> So the seconds register gets 0x14, which in BCD is 14 seconds, and
> the seconds that were just written are lost. By the time the RTC is
> read back, 12:00:14 has become 12:00:18.
>=20
> However, there is no guarantee that the oscillator is running until
> OF has been cleared, and how it behaves before then can differ between
> chips and situations.
>=20
> Fix this by writing the time registers only after the oscillator has
> been restarted and OF has been cleared. The ST writes then no longer
> affect the seconds, because the time registers are written after
> them, and the 4 s added to the time accounts for the 4 s sleep before
> the time is written.
>=20
> Fixes: 1a7ed2fffbe3 ("rtc: m41t80: kickstart ocillator upon failure")
> Cc: stable@vger.kernel.org
> Suggested-by: Corey Minyard <cminyard@mvista.com>
> Signed-off-by: Changwei Zou <changwei.zou@canonical.com>

This looks correct.

Reviewed-by: Corey Minyard <cminyard@mvista.com>

> ---
> Changes in v2:
> - Write the time after the oscillator has been restarted and OF has
>   been cleared, instead of before (suggested by Corey Minyard). The
>   rest of the code is unchanged, apart from dropping a redundant
>   return.
> - Reword the subject and description.
>=20
> Link to v1:
> https://lore.kernel.org/all/20261215123342.120479-1-changwei.zou@canonica=
l.com/
>=20
>  drivers/rtc/rtc-m41t80.c | 11 +++++------
>  1 file changed, 5 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa518..ba023fdfb0d6 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -259,12 +259,6 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		buf[M41T80_REG_WDAY] |=3D (val & 0xf0);
>  	}
> =20
> -	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> -					     sizeof(buf), buf);
> -	if (err < 0) {
> -		dev_dbg(&client->dev, "Unable to write to date registers\n");
> -		return err;
> -	}
>  	if (flags & M41T80_FLAGS_OF) {
>  		/* OF cannot be immediately reset: oscillator has to be restarted. */
>  		dev_warn(&client->dev, "OF bit is still set, kickstarting clock.\n");
> @@ -295,6 +289,11 @@ static int m41t80_rtc_set_time(struct device *dev, s=
truct rtc_time *in_tm)
>  		}
>  	}
> =20
> +	err =3D i2c_smbus_write_i2c_block_data(client, M41T80_REG_SSEC,
> +					     sizeof(buf), buf);
> +	if (err < 0)
> +		dev_dbg(&client->dev, "Unable to write to date registers\n");
> +
>  	return err;
>  }
> =20
> --=20
> 2.53.0
>=20

--++5Gz0jcczuzt11Q
Content-Type: application/x-pkcs7-signature
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIINIQYJKoZIhvcNAQcCoIINEjCCDQ4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0B
BwGgggpVMIIFXzCCBEegAwIBAgIQD/rh8xorQzw9muFtZDtYizANBgkqhkiG9w0BAQsFADBl
MQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGln
aWNlcnQuY29tMSQwIgYDVQQDExtEaWdpQ2VydCBBc3N1cmVkIElEIFJvb3QgRzIwHhcNMTkw
OTIzMTIyNTMyWhcNMzQwOTIzMTIyNTMyWjBqMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGln
aUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMSkwJwYDVQQDEyBEaWdpQ2Vy
dCBBc3N1cmVkIElEIENsaWVudCBDQSBHMjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBAOqxRa06rLwKBvrDb/qQ8RtXfeKA9o0A42oZbLF4GYr4Xdt9JE8r3PJRIOUZD1U3mEln
4S/aZoS54Q+5Ecs3q2GGT/Z82VeAPLeGvJoT0LS5t/zXeUcbMuDFWgyj33kiesnuusnOWvpI
SoxN+oBH4oo0+oUiHI65mMjMAlb93x6sabh9kKvHQvHC4x2u7wYv5+NXjnbOhJS/1NjGq+ug
LMXeldFMz0O5qFIDpn3aQGU0htyJQ2SZyxEqlUrgunsrYj9wgfW7XuhAi2j0y5d9oMT0SuVe
KFFnQhTEk5B3fq+OBOW0AU2JdW1r929UtRbAr8RpLt05WI2G2RNVVlHYaU0CAwEAAaOCAgQw
ggIAMB0GA1UdDgQWBBSlYiBQ3LtbV5etI4814lRsqX75TjAfBgNVHSMEGDAWgBTOw0q5mVXy
uNtgv6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwTAYDVR0lBEUwQwYIKwYBBQUHAwIGCCsG
AQUFBwMEBgorBgEEAYI3CgMEBgorBgEEAYI3FAICBgorBgEEAYI3CgMMBgkqhkiG9y8BAQUw
EgYDVR0TAQH/BAgwBgEB/wIBADA0BggrBgEFBQcBAQQoMCYwJAYIKwYBBQUHMAGGGGh0dHA6
Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBFBgNVHR8EPjA8MDqgOKA2hjRodHRwOi8vY3JsMy5kaWdp
Y2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURSb290RzIuY3JsMIHOBgNVHSAEgcYwgcMwgcAG
BFUdIAAwgbcwKAYIKwYBBQUHAgEWHGh0dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9DUFMwgYoG
CCsGAQUFBwICMH4MfEFueSB1c2Ugb2YgdGhpcyBDZXJ0aWZpY2F0ZSBjb25zdGl0dXRlcyBh
Y2NlcHRhbmNlIG9mIHRoZSBSZWx5aW5nIFBhcnR5IEFncmVlbWVudCBsb2NhdGVkIGF0IGh0
dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9ycGEtdWEwDQYJKoZIhvcNAQELBQADggEBAHZrbCQC
o3MAIqR0kekGYrC70EAGRDRq11COufNEXhcpv3YH6BMhUoVinPPNgfo5HPrZAFrLK/KPXYdJ
dgkASGsINabAfY2ljUaJwKlpIewwjS6KuGEn59MgidaAUPh6lbetIoRsLhCqCzAnX1aL99fj
CMf4NMWLUC8TqotnnrKNuw4JSjx4fcQs+U5T1bbgnyDx+8ybONuIEDvinHdKDu2VjoECzez2
y/1IVTPlh57zBfjHJQFqLWzHdou8M+ucdJtr2swXII6s3nkq4pfEn7KnbzMS9quFSuyOGILc
g/3qVwaHNLM5R+8nB5gPI5+u5Uh56w1i+9Ds1pjYAiTHdeUwggTuMIID1qADAgECAhAImztE
U4o9odkEsuVgiJc8MA0GCSqGSIb3DQEBCwUAMGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxE
aWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lD
ZXJ0IEFzc3VyZWQgSUQgQ2xpZW50IENBIEcyMB4XDTI0MDUwMzAwMDAwMFoXDTI2MDUwNjIz
NTk1OVowQjEcMBoGA1UEAwwTY21pbnlhcmRAbXZpc3RhLmNvbTEiMCAGCSqGSIb3DQEJARYT
Y21pbnlhcmRAbXZpc3RhLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAJm1
ZE9brEiQnF7EKiV+aYzHyqPFJ+z1wwdJ4wvNiwUCgXJejBxFj04Z7A62Yx6Sp59vfjbo05eA
IOyaLOFp3vbMBQAe8Qe4XrFv7wPcKZxwS+sgCuBvNs4NVGKYGjiKZW8WPq9ZcEl5BM8BLMrl
rchAUHJJcMdcEJUsed6rIB//EtnGOe74/vR1Tz3sN1WzC1Wa9COvcbLgVvWC/o4WysUfC9+f
9/5JzAiib7U7S/iRigkmEahibZgYKB7y6F1v9hxUwHxfa7GtJ8cv6LtRcPLhAO86GgXMfpgq
k3fxzQu8uwACpINbmQNLcRzg6mHFDYRK3mFp4puUnHO5EUJ8RgUCAwEAAaOCAbYwggGyMB8G
A1UdIwQYMBaAFKViIFDcu1tXl60jjzXiVGypfvlOMB0GA1UdDgQWBBQiHrUOKuj1vJe3OXAz
gOP5Qbl2FTAeBgNVHREEFzAVgRNjbWlueWFyZEBtdmlzdGEuY29tMBQGA1UdIAQNMAswCQYH
Z4EMAQUBATAOBgNVHQ8BAf8EBAMCBaAwHQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwME
MIGLBgNVHR8EgYMwgYAwPqA8oDqGOGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2Vy
dEFzc3VyZWRJRENsaWVudENBRzIuY3JsMD6gPKA6hjhodHRwOi8vY3JsNC5kaWdpY2VydC5j
b20vRGlnaUNlcnRBc3N1cmVkSURDbGllbnRDQUcyLmNybDB9BggrBgEFBQcBAQRxMG8wJAYI
KwYBBQUHMAGGGGh0dHA6Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBHBggrBgEFBQcwAoY7aHR0cDov
L2NhY2VydHMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZElEQ2xpZW50Q0FHMi5jcnQw
DQYJKoZIhvcNAQELBQADggEBADkBdRyx41eUGmsYXBXt3WCsYeDr26rJL7lbx2PvqaZyRCJm
J9CN2TljF0YHsXSPU+un1RfUlYz+PtcNFIqNuSf3N5fGU0bEpSzXozd/nZ32yWFLkd5CzYyN
F1xrpbyP2a87jKM0uqEHXZFl7NPiAfEchjFCddciHTOXjN66L+kJ/ZsOoNJLG8yFN401EGew
Nk8z/hJjWqR7DG0/YWn9h7jQ5SmqkqyhLwTO9s6KoByacWuKpKWSc/DaOuWmROlROrOA1hD8
0sKqC6jGeLxNpiYzSwBy8qKF0weZdhcHUeO1HOm1csrvWl1UghnlR7SLir3bb5LiesTVvSuR
Q3aDywAxggKQMIICjAIBATB+MGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJ
bmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lDZXJ0IEFzc3Vy
ZWQgSUQgQ2xpZW50IENBIEcyAhAImztEU4o9odkEsuVgiJc8MA0GCWCGSAFlAwQCAQUAoIHk
MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2MTIxNjEzMDk1
OVowLwYJKoZIhvcNAQkEMSIEICxC51o6qe1YN8lvmKgxfd6RSB51xTkst6yZTuKIMoQMMHkG
CSqGSIb3DQEJDzFsMGowCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIw
CgYIKoZIhvcNAwcwDgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0G
CCqGSIb3DQMCAgEoMA0GCSqGSIb3DQEBAQUABIIBAIcVM5DiWhQb8mMpnaTXUOl8Za7552z8
eLXypOlWhswcsakplSwQFQUgM4Efv98nxOfdhCJb3AcwQ1+nl0SDeTMZE6yCZHhAWTetpiQd
BeoxgMPBwY+Wr0fSGUuZkhlayI5HfH6WlXn5CeBAq2hTrSAL/UwVFqr+2w4wxhgVPkcVDFnI
iP2X5JuWcCxttZN/SGTmM3IDiX2KdD96Uu2BWrP4fG0Jqlf5/HeWw3ETROQxc/dT8v2p0K23
hbeqsn0TnUvB2huW2+wi5rbXINzBoSOoT07qjXt1m6/++tcxKlE/VcgKGsx4iV+nS8tkuqle
DAD4D/bPkbbZ6Mo8vz3PbyQ=

--++5Gz0jcczuzt11Q--
