Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792737;
	b=w/0n9aXlM5wEKrO7gVHstj/XTR4oFpPGu6YSnrkrcY/qqwN7dbxQlMb4Ofm9zQTj0xFp
	 M+pAAWUHJkNxrEuIkqyUGurYBwoevfrjQPBEDsSNZOinq6gL3IHA+i9WVelyR2FdNCrKr
	 iGIB1QmhERUuyuXFR+sdTb5nfJvvz7Nf3AbnR5bTrzg8IpTIv5fkaCluCtBM6+rZq6jWr
	 CKv/qL0OEFthj101AIVvNtklDVAhxceZOYyLTo7WrVQnl59j8Q1n/q35lq6c/RDQcx9Yr
	 xtpeYuJr7yMovkPh7zwePzT+OmFrNzDdC44X1UUMzth2cKlXsttB++ObGgRu36FyPmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a0cdKMlvzgNnTkm9KVkdt366JI5/6N+hXxKIeS/jfII=;
	b=Z0g4rSQ0Wwi+hnwLUqIMQv7Duo3LfzBkI/23XYiQ+8z12AsvxZq8rtajYjG15l4t5xMY
	 vzifZYtymPWT3Yv3Y83Akk7i9Ddu1mWHCsf1vS/epnwmgI2sNAlQpLpWvZrJHMTlhIH+2
	 YW0PKCVHHCwKYfkY8wuYdzxbwVeGmtGS+zQxAFy81OUHXk+UVUMgx0QaInc2PC7GIWaxE
	 k3c7rmwKXkB0RmIPsRKnusyksgyrxxOx9IJmGeVhCC07jUckwcEBSDTPa2XN0WE1MCfoC
	 cRTwPLJ7UIwSO8Z2J5iwqttCh4A3IHXQUId3bJamWai67r0hbAPSXijfGJnLin0t0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPRkVGMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CF5606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 08:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPRkVGMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55A3B1F000C4;
	Fri,  1 Jan 2027 08:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798792737;
	bh=a0cdKMlvzgNnTkm9KVkdt366JI5/6N+hXxKIeS/jfII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KPRkVGMVM++M9US5zPz0bb1/F71xk+U/WzZnl+uM+RSb/dEx+e3AZH2QgXsHwx5wF
	 iy44+121rwxZmweyowc31gLKFtMVM0hpmsiTzYsOKIon9aSyR030CdGHMOnsJqTZ9s
	 4V3cNLtwuoGwTR5QtLkvCxB30vK4JIrGl5gg8+60tiqE3tnpTx1w8Eys4crMiAXhQ6
	 HOF7gsbCL7ezFrgJphqR4B5kVJQOcVxxL3S1hSirvMKDiM8Wf1gIoD9LQo4jG/S/Jm
	 FTbz6Mb97jGlfdqdbHhGbLRg4BO7Qt6E2CtgVs0mbETO1NiBE1x9+uwbxjbnm+nY33
	 oUoz7Kc3lOd/Q==
Message-ID: <sashiko-outbox-294591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] rtc: recover running state after failed time writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20270101074555.7-1-liu1298662399@gmail.com>
References: <20270101074555.7-1-liu1298662399@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 08:38:57 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 3: no issues found.
- Patch 1 ("rtc: pcf2123: restore prior running state after fail..."): 1
  potential issue (1 Medium)
- Patch 2 ("rtc: rk808: restore prior running state after failed..."): 1
  potential issue (1 Medium)
- Patch 4 ("rtc: tps65910: restore prior running state after fai..."): 1
  potential issue (1 Medium)
- Patch 5 ("rtc: twl: restore prior running state after failed t..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074555.7-1-=
liu1298662399@gmail.com
