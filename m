Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695309;
	b=yaxca5W31uegk5BKMekivjcSeNZ8APrKvysrN57t849SCFJz1JdrcL/ezb9JGyUh8ui9
	 40QmebFRfTMDl3wCvZlI2gsd/4JXkq5RaxFhIWZsWPDy0rZBVAeViKtuYTMcko2Eosros
	 AwFDZTwvxMwyTocCuCoi5xQxVtbaSlTO2riXFh28GqRNEuptjC6G1vmMwQ4eu7SdoMSo1
	 rzUfxz4m3WOD/kElD1j1DUwZXzW0Y0N60IeBYRy6fFOl+9e6e7sGYlMuyCL7QBgRLx/h7
	 OYerT5RIzHz48U/bK7LtcslCumAry92HCcFAwqQE1EQUOUG/9UmJ/B69LaxJr+Hk0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vAddQLFl8bXqTn+1GG2MUZlOpQVzT8VXwtkrtlVXipY=;
	b=Dv2Bsgiuq7dYCbZ3SWarCbkzAXlxbbM7EsXJYVfTdjQJiOOic/2O/0s02dhmSRl1bkLx
	 UvTXexFIxruUqJVKDQ6EHRcsw0hIM6HyrVfrBjcnLcELc/NSxqSoOMTdsvlAADepuTG9X
	 0CMSQr0acfXLwaLMP0WWgtbt7mUmZ2/u9z4GCMopDYCjVTLEee3Mal5tsKeRk81QzVW7w
	 7SP1N0KV4hiRHhmiPMH+X79cfzcZxF/hQkJtuh78pWC1w8Bx5E5ZMyN2C/vc8gaL27LLk
	 Qx/39rnf8oi3vnMxdiiUzi/X//SRD1NOk+sDfnTAVErUGi8dgo9Cxxe9BsBfQohoDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diH2Bvpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6D8606A686
	for <linux-rtc@vger.kernel.org>; Tue,  8 Dec 2026 02:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diH2Bvpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4A51F0092B;
	Tue,  8 Dec 2026 02:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695309;
	bh=vAddQLFl8bXqTn+1GG2MUZlOpQVzT8VXwtkrtlVXipY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=diH2BvpqWI7kICNs2IIa+WfDhIpf3JDVa1OGWPlAKAbig9CaskoQFzrE8qkCYQ/ud
	 7RfqSDloXwy1UbeBS5Nalh4V97SIPbVECEDL0mCuQwjzurKDoJMu+W5oqFbdVARDf4
	 F8f1j4u/3AbNfnBOi+aQFiKR6q3qBU9cs2oEWy9JLq51d/WnrLWhPuH/HEwsCosvvX
	 Zn/gcK9v3QBdTTfWYDTXBdVNcKV1SoVzWRmgWY7M/TiVpoS7xL3UaM/iZU25HWyMMs
	 PRJwIXIDHD0YItSga6LxUYHBDwijQx5k5Hg96VJfjwoPan64c6b5NBZ1wO05o44inP
	 vrUW0fhapXZWg==
Message-ID: <sashiko-outbox-255586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] rtc: rx8010: report minute alarm resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "niu xiaolong" <n482525715@163.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261208014227.3891-3-n482525715@163.com>
References: <20261208014227.3891-1-n482525715@163.com>
 <20261208014227.3891-3-n482525715@163.com>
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
Date: Tue, 08 Dec 2026 02:01:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: rx8010: missing Fixes trailer on minute-resolution alarm
  bug fix
--

commit 43d2abf821a90f99107a0511a4b9ddc180de0425
Author: niu xiaolong <n482525715@163.com>

> rtc: rx8010: report minute alarm resolution
>
> The RX8010 alarm only compares minutes, hours and the day, and
> rx8010_set_alarm() drops tm_sec. Without RTC_FEATURE_ALARM_RES_MINUTE
> the RTC core keeps the exact sub-minute expiry time of the alarm timer.
>
> Take an alarm requested for 10:00:30 at 10:00:20. The driver programs
> 10:00 on tm_mday, which has already started, so the hardware alarm
> will not match until the same day next month. Even for a future minute
> such as 10:01:30, the hardware alarm fires at 10:01:00 before the core
> timer expires; the core then re-arms 10:01 after that minute has
> started, so no further hardware alarm interrupt is generated. Today
> this is masked while the system is running only because enabling the
> alarm also mistakenly enables the 1 Hz update interrupt (UIE), which
> is removed in the following patch.
>
> Set RTC_FEATURE_ALARM_RES_MINUTE before removing UIE from the alarm
> path so that rtc_set_alarm() rounds the expiry down to the minute and
> the core detects an alarm minute that has already passed, as is done
> for other RTCs with minute alarm resolution such as rtc-pcf8563 and
> rtc-rx8025.
>
> Signed-off-by: niu xiaolong <n482525715@163.com>

[Severity: Low]
This fixes a pre-existing alarm bug and is a prerequisite for the
following UIE fix, so stable backport tooling needs to associate it with
the introducing commit.  Should this include:

  Fixes: ed13d89b08e3 ("rtc: Add Epson RX8010SJ RTC driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208014227.3891=
-1-n482525715@163.com?part=3D2
