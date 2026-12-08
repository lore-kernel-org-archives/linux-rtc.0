Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=4MFQL1crH9iMqIT+iwl8Ye0ijqMGV3PcBy9dG8rMq8E7nDwrVWh0rAerSog54fOzAEt+
	 gET2eDCezY+Arckyw2AGPrj9IQLERzE14lc2mYwgi5HVfkRokuaewGx6ltRLsaeFs+OTH
	 rSkQKaFkDxofqWWPUYEjD/tLF0z7v/CCYCx5jQOCO5TTi43OB5ZpmC3Jp2IztRYeFhNJF
	 vRX3y/6/dIiph/7TcJTT35Eiy8GGigzkb7soZKI84fMgM0DGvS7FkHeihcZmvK3AtTVJ6
	 7v7KwcIrdmlUy7nmu0lFXTKuGWOvMBQPzfXeuNUN7KtnYT2mNADWZqSosXMhPqkgC6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=wSlncxFRhmUuhq+hi9bnhUZ8fFlrDvNEnv/l6FrpVn9MFg3hX64/gb8aL7nMQU0fRDFE
	 /mK1I1KhgS/EVCyTQarARoCAAHjz/cfOvs6SDULrnhZ0e4rXAYt7bpwnx1DY3HAhWLMX3
	 qL7UWl+R16LMPtydORxkgK5R6ZdfepQaVi0joP/wK08wGZY/uIgc2IwqkQgBO/3+W+L3q
	 Djqx0mcxSlFOg8A4sz0wu08MP81VeauMUa/oUaY3HuuPdOZy3h0rWZV4wF6EVb9SAsB/e
	 A68vY4Xj7byj83L4aLrfs01GEJtlppnTVtA1o/5ZMSAT1E8D4OWtZYLrhLD6yxFPFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E534606A333
	for <linux-rtc@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E534606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso7682456eec.0
        for <linux-rtc@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=OOXipZKKfAMibpmpnFfAd+vWfsMmT+FoZIPc/T7H+jjFTUM3DQ8PW/ls4tphnh0Hyd
         zHJ1NTpqgZzPVvX6UntXdPNHvQ4kxYB3Z310YhcvnB01gRq9uzkyABmXHAoN5GJeD/H5
         5YluuoPzHSzrXIwziAhopIQhXKR0eNmgh4Ey4iQxVmFhD4ekR+0xkEA5xoWsVOZqNi2A
         MOz8wBFzb/BJCnuuAGirO26Vp6N4J/z3hhJiS/8JgUwqa13dtI1kjTeHRGpomM+PyA0q
         6d56ccfL/PEerUqGC3ETII6rooA09GF82VC8BHuaL9EG2yTRacXtf2UU0OnGFBwd7lQU
         Vjvg==
X-Forwarded-Encrypted: i=1; AL+hErGZ8nobcFUTcZWxxFqdqmlErzRIm/NyC/JXE//5DsczD/dhTsQ+CCR+D++ZlaxzjYr342wG5p5ACSo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAev5WKRVy1XDrAjv7TaHslo0x6WOWKsRSeEd69tPNWMWuQKyC
	rlRDuA30lMLtfqqPa71ENo6alibkEwetkQ5yezl+CP0l4ElUGkfUqHo=
X-Gm-Gg: AZFdTZdFJ/+p9xABzH86dusrtegmmDRYljDC/Q+v7A9rS2hXYYtr6VguA2ITMVePjFj
	Jz3d6sQwRoOxAGgl8Jb046B5E+n9pSxlaCTX4l45ykiE8gMxkTUDQAFreqkdI38MVhPm6u4WqEJ
	YX6aiNjXwnM6Usw3WstjYPUmfgVA7eQP6RV2zIOAQfHa+mGGMC1VzpGzNMUVGMP92QBjmWSXMzz
	G926wzqKk7bxJnOd4oTRFvsUGQetUO48X6RDP/Wop6130LfJdZrJ5JDGA19slXT+if6YCfzpMcx
	Zg2iTdHfTv4dFeMz494HjPkm0gvZvXz6wqYczUh+w5B4QocExsHBJWrVkxPttOxT7sOuBbG3EoW
	oHuQVBelM1TTYaMENf8IZnHErxJoApMiJu3dVE0NMd+WkmNu0fbMUsOokKRCL5BqTZSdEqfbsCn
	oCRqmqNi0RNa1KHBZEfMH+MigrHU3TZgh43iVAX7UyxK8MP2Pp0ZFQi0NXBA43GnM3uSVw2nXgI
	Xj9wQKX/ZVTVejaJ2y8daxyyJHoNbYoohvmVUoMegbIbf2lnLNSOsHP48ygdsOQ9mqrZgqWm/8C
	pDpVosxrWeo8aePF0skcVaWrCYcrbTh0sRBfGTmXh1CEX4Zgebt0CLfFHSVXI2AE+A==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
