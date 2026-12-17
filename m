Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514659;
	b=Tz/6qY1eduKQQGQNt6ivCFiRIo+OFsRU7+RynV5DJ+kF7mRrUFHxiqLkS1wXaZJcoFtW
	 seqx/pxAFJVr4FrTp/27O52ncXhWTtm5j5ZSNYof+/j59jSXZIsgeGxgKw5j4kfidJUgz
	 dP0j8SB2zOKIJalEkNCt0PKK9N9easGc1HvzIwGD5fg3yHZSHCaESKdGakmn8tyMH6U8C
	 3Kh0mJVAaoKMuSoQCu+yMzjhBnCGkSoSlRRf8rPMU7IKmaAxQzN4jntnMJMvRuaGO/PR5
	 P5A7PQ2EFnze+xYkOtHDXHqjtsiE1lxBKaqmn3iwaPK5Ry5VnSxlr2mXXCd6kKPUXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
	b=hCWWBXKPdUUIlgfcTEBQ7vwRRT1/ukFNTIxPq7nlj6K7I6JuNilBMvloAFZRFTsyHVf4
	 rX3bFa4j83C8U3wgjjBA5HNiKeXd5XLJafkf8Q56sKoivyd96SHC5H13CNd3/dqYlcU/B
	 Ord+Jb2hjqy35SVJYpjgPmhz9QPZ0E9bMGIsGZVjzaIYwnKYWm5yYkhTPG70csPuRkVxf
	 5MZZMSlAY1psOSN2LNt1gIoQExbW0t6duxOCV6RJ/ZIImpB9rrKPcb+DsHb4RZ/SjdW5t
	 wuwPSwzwZ4NKzvA2pXWj7kPGjfbAUW4OSGuB+yd+nCADMP0zv+srRgHZdUu8AGT0iQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hkvDilk4;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED668606A323
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 13:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED668606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hkvDilk4
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 1604D3F2B3
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 13:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797514656;
	bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=hkvDilk4teczyLU8+nDpMbM68k5CvZIsjtPPTfgH9TzF1Q6SJbedfaeYFQvRmSuDh
	 PcztmwrH50zAGOW4EGGIlLwj5KTgQc4NU5ZYe33mhj7YLTSpjXSqVXpf4x2uopsevI
	 H8a95Pm9n69c/WUMYghJM3T56Nea5wibu38hwQPTMmz+wlLKmCJicRMLIq/R7z7FZU
	 +JD+5vFq4/fPCFeycaPgNgbTEaob03R9YMsd5jSoaVAqNsQK6W7rt+gtMreMKEz+u/
	 ImGszvtzwO9YQuEIYRE8EDKYDf6u3UGQraef+Fbwa/0A4aNlfPLJbZZPDu7f8q9NQv
	 msri7M+WKHEp61hro24rIGZT2dKkxp/wthIgIakJQaZTaHnaG/UmhJw8jqf+cgtc9v
	 eFvQmS2xkxqkiBerJAYqlWjRr5Lkyr6gJjMf/esYtuyPwGSh3DGD5fLpIovj0etGjV
	 +a9PUE1w3dN9dU/hQ8z1Ts5QxtPnN5QjPCj71sxrMVwgUev8Inp4qYSH20LParjB8V
	 hIjU9i3qROHAgLYhrFIDTT7tfF7tslIvFxvnFuS7EEqTEIkIl5OXb16fGefXy6PSl6
	 haxEUYYLO3T9q4FClu//OGat3QKPunhXlfCVWSUn56pTxkJLVVh6UHGWzmvjN2aN7P
	 TnVwx+ShwU8BvD9z2o12Mjig=
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5274178075so76804166b.2
        for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 05:37:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514655; x=1798119455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7mX7gC97m3F2ciWnabb86TJGFvCtH3fmTL6he5qn9M=;
        b=qscPdHxnLdv8iPiGSmsOkybEK6hwY7mYyVqFuNz6n2e0kZmfYrZAo69wZgEsduHY/+
         3lDMG7cOnQekfU64hQaY0IzrIrCK4+gUXGD1MgYNHfJPCjVch/JvmMI/Ms8lF1+ny6me
         zsUg1UQJjj0PSO7xepKHy/oGWU5K8Uqqs6UQMqcegUxcwB+z/hNg//kE/KarACZirShD
         NfveMaO+dbpSVl9ZS5nN0CU1sBZuOlPdWjPpKX/d8DeXVfwYwvUYYwcL+0SZ9zIdb2nY
         hxAmQQGEwbvAHC43IgoTqnbIpqp4MZVWFiw3JtAWSexrUpKmlpH1ghZcbWHEw/5uerUK
         CE5g==
X-Forwarded-Encrypted: i=1; AL+hErGrQ85ZK2O7XvZYHqW/3iMoEDmJoaxBcKynljNFi4Mc5yxPocGQeLH5y8Yaj+OJWtzHEHdFykzgl/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIvCrihY4+6cVj09jynKbYRMuvDgjcNS18ws3Q5pmKKUyjxCj5
	ZVltbnbTaDeLSbnyaYuk1ock6OXxxFizR+HVAR5eI+GlT6G2rYHqyBfS+Cm5SUsYwgi5xkuD+xB
	ZbwwyNvrruX5M6g3LXhAZMA68Tq5P9IefxTzz6JwaKekpDRbbUEkknFC96jo7to9uMC4Cf0+5xk
	Es04ssT0rNM3Zl
X-Gm-Gg: AZFdTZfq7oaf1nnt1eK3yPx+lizRgTLaFYGFvnp3LTVP+/5zw1J2S0/QlweTDM9EAA2
	P0FeelvQcSkZgpm9ehDXj9FxZFoPxje1AHYWUw1M8w4OnOrs/d9uoAMOTg2/ju0PfVW+O5T4Ibn
	KdyKH/nx2OOmdd2qCgjelLcgIeVPZWTfYKaQGaunwzOzVR86Mv4g5pz+JiVUfbARTx4LIpeHRmG
	/uP3Rb0guuIo1vKGXXhF6fZ5YmEyNYe2ZqTmb5v9+8J2TJbjYpnNPXnCHF+vVoD/q/WhMSGzU43
	TT9UTniVOOZN4ewT5xbmNun9JXuciy9vgyW9Nv9/QFfN5j8WFQ6342kB4sjccaAk3dRZRN5pwBv
	0hiIoo7MkvGc673kAPYL5aMdFM6paoA7Hj9F4wlfP3VPWHZig4R9W2Cs6kBBLGyErJWVwOAj317
	jMfsMg/VQ+3lYxs9xsTG2WZ1XENPDpomXlnsI03UV5vPEWDcr58YW9k/9B3l/SRm/SoBd3voe7R
	TSFLitsAvNR
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134222766b.45.1797514655681;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
X-Received: by 2002:a17:907:1ca1:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c56a378b7efmr134221666b.45.1797514655285;
        Thu, 17 Dec 2026 05:37:35 -0800 (PST)
Received: from localhost ([2001:67c:1560:8007::aac:c3b3])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3a90sm173064766b.67.2026.12.17.05.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:37:34 -0800 (PST)
From: Krystian Kaniewski <krystian.kaniewski@canonical.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michal Simek <michal.simek@amd.com>,
	Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at probe
Date: Thu, 17 Dec 2026 14:37:30 +0100
Message-ID: <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121713091867da8df0@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com> <2026121713091867da8df0@mail.local>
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

On Thu, Dec 17, 2026 at 02:09:18PM +0100, Alexandre Belloni wrote:
> And so the question becomes: why aren't you setting the proper
> calibration from userspace instead of encoding policy in the kernel?
> You are going to have to set the time anyway.

The driver already does this at probe: if the register reads 0, it
writes the value from the rtc clock or the calibration property. Before
07dcc6f9c762 it always wrote it. My patch doesn't add anything new, it
just fixes the check, because on this board the register isn't 0 after
a power loss.

Setting the time doesn't fix the calibration. set_time doesn't write
it, and nothing in userspace I know of (timesyncd, chrony, hwclock)
touches the offset. So the RTC keeps running at half speed even after
the time is set, and loses about 30 s per minute until the next sync.

To fix it from userspace, every distro would need a board-specific
script that checks the offset and writes 0 if it looks wrong. That's
the same check, just in a worse place.

I picked 1% because a real calibration only changes the value by a few
ticks, while the garbage we see is about twice the normal value. But
I'm open to a different limit if you have one in mind.

Thanks,
Krystian
