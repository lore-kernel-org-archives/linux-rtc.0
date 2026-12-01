Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104129;
	b=zYRSgzgodLEn0tNSEvVTdPHOR5IBvrTtoLebYOd1V1AAJJHLdby039KBTky8OAl5RIeu
	 5idwUGDyHqf8ziN7vtGjZ/0F97XEBHMm5JgtgleNkrhlSyJS7bs6yC780r2RW+Y7M6pMK
	 Q4JsErwo5T17YINsCsj25seq1nQfAwprDjoQLRvpFDcBl5JwRfbddT3h2nIKM3GV//I63
	 pO69zrB8ILisXiGBhnJs481z56ihWaPTtJpsHoxgXfUCJIvfqg6/p0OihAfJAtmMXaym3
	 5cl7mE2xWq1/ay+5lRtw5aV+pXzQf3mkmpK9KU4xkm4RqAme3EPYQf775uJO+7neynA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xOu7/QWyYbuILz7xHfilZRrfc9SLmWdrks+8kCnxe/M=;
	b=zsplDq3jZSt2yreEgqP4S+iloOJnbJMK/41vq86viW30mkJeRd6oeVhO/+DQvixpFUMV
	 pMmISHbStUv7/TquT7SsmDZto5qzLve/0F+kOri9FrC7kfNDvJ0FUnBvBaXfPQZ/Qb8Ew
	 TuGDzyfpxA1/xIwnNJI6rm3LALegVCdbT01IcXhv8V11bugBrCuCR7gXnfKSMstI/lttb
	 +HbT26KFnB351W8h49LuobUog5CgKSTdUtqbh2dZ+8is6ZnhlIyGXdsJaiWa6q3KJ716x
	 40IZFELriOKQerctdm8qbSzbG0ygn3NLIETkDRHXUkHBHgioQQ955topwVSngoCHBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brJKpJeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCAD606A31A
	for <linux-rtc@vger.kernel.org>; Tue,  1 Dec 2026 05:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brJKpJeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F291F00897;
	Tue,  1 Dec 2026 05:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104129;
	bh=xOu7/QWyYbuILz7xHfilZRrfc9SLmWdrks+8kCnxe/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brJKpJeHFf2N+YDASERFQelW96lzPdWVsi5PnPqCLAFOB5QIovgZz12oJyc4w2e00
	 IOpeTAbZRMWwbVPYIyC5vazDNZfrxekgnIpxaPlCMNmP10YvOdN3S4HAZ9fkx1PvEW
	 j88b1hztXyNX08uD7Mc5sOJEP2w819nvHqc2Iw1layzIFNpCPBnmzmY0IjLe5afOOq
	 bqTltz48wtohPnHdG8/lwSI/PPgTRCYb+o4Ivo2qqDDfdgzqpSJH2yZ+P5ZKDYuV2y
	 WFs0JarWS682DJD9dOy8JjjJT5UoUIpPuKhCheP+5YOWwqabMU2afYHttkj41dl9Ao
	 ZCmsSIQld7HkQ==
Message-ID: <sashiko-outbox-242635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] rtc: Add Cortina Systems CS7542 calendar clock
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
References: <20261201-b4-cs7542-rtc-v5-0-4a86460e1fb5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:48:47 +0000
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 1: no issues found.
- Patch 2 ("rtc: Add Cortina Systems CS7542 RTC driver"): 2 potential
  issues (2 Medium)
- Patch 3: skipped (not reviewed).

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-b4-cs7542-=
rtc-v5-0-4a86460e1fb5@gmail.com
