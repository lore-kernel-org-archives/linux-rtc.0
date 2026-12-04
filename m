Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351087;
	b=piIt/1PyTxY5nHGHTU/S1kohzICbHihUzZeitFDeqqI/3Z1f8d7p3EfAfK1jinbj1+gk
	 F8AY1QcsBsIxQYsF6mlhtjgkZwZbayG3IAtytXFil7IOI2j00fJrE5aefG/Ddx5+TwyyP
	 zfU+UcSZX0kAPPDidhteDKX1iKCRPoyjyattNnMX0rdEO2txwI1bnEJgPZY3x048DtbfK
	 XsTM/T5xUedjRPhxdAGWDlKUFQl51dlXJcvMLomslR6mLmIX6EoOp9kKSu1mnaUXETVmq
	 7b4GeW0xjZwqsEKpj5ZPYDc+XAyPvg40trkzprfQS2rm4AAKQmGnj7PhJATN1UtwVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VVwHrMqCiGfIfSPYllydkCwzjPQFCPMUF6ySKoKNz+U=;
	b=Kw4ZRFyKjwWqGvJgJl3swk6GcV7Z7Uph6d0OKpIyMUW9tqgBbzCQ9ccsezGVJWLRlfsg
	 Exi16pIVzR8QjW2rDDlVUKAwLWAHBKNxu1nvQ8Z/6OGHXrP61b3sv7JV4Q2ZxeEzuDSSX
	 Dj+v87a4l1I4xTwYoV95b6gW5lajgFDT9nfbohgaE9NzpuHmCs2EsVfFYUP33ebFE8F1r
	 6vIhXA333G070EhV1OZ1rs3YJEtuwCImgrjuP2fgr+n0CfPtu3jG0fcQPy/r4HZhHEKJ7
	 leXYeyKXo8fpHYOavyflWnuhkm+643eNPr5Km/n5CSCWNjKSHhX7JyoFbbWYSNOzqxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orip4u20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4352606A322
	for <linux-rtc@vger.kernel.org>; Fri,  4 Dec 2026 02:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orip4u20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228611F000C2;
	Fri,  4 Dec 2026 02:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351087;
	bh=VVwHrMqCiGfIfSPYllydkCwzjPQFCPMUF6ySKoKNz+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orip4u20UvplnnmoA/NNtA6huIe7AeE9uZiGSqHmBI8yri0zQRNxEpU7tDtBX2W/H
	 ktRoNZ/TrcrcaOMsL02fg6zGS5Rb8Z2UkntuNqHxHPOFujd+bwrNPOj+m0IJnYqyLb
	 pLuzYCAD1K9qPpxF/I7WMDSmHHe348RSbebahoXRMOeDbFAIM3LdF+LgrQ3C1+AP21
	 4GyN1ToaNa2hswVLdpNXKmgKoqdjJIhNHvA0rJGiZRWgtN7y5Wio25EsR9o1HcZNNa
	 3ZF5ddwS7xrVmufoQjQHuL5a8pPqvIVWkS/PLZHJW2jv5AAXBPK3oBALV0n8KH8oxV
	 u7shFp6z4JFCA==
Message-ID: <sashiko-outbox-248970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: ds1307: use IS_REACHABLE(CONFIG_WATCHDOG_CORE) for
 DS1388 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <179635076106.74470.3473459520065643348@163.com>
References: <179635076106.74470.3473459520065643348@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:24:46 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

> The DS1388 watchdog operations and registration in the DS1307 driver are
> guarded by the built-in watchdog core symbol. They disappear when both
> the RTC driver and watchdog core are modules.
>=20
> Make both guards test reachability. Keep the existing DS1388 model
> check.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: fd90d48db037 ("rtc: ds1307: add support for watchdog timer on ds13=
88")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179635076106.74470.=
3473459520065643348@163.com?part=3D1
