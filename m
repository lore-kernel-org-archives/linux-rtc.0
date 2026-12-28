Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492678;
	b=I+CuQnPS6AXgiSlfaDFP16Cxuz37upbk8mNH5ScyX584xN/T/6UCu57MAWkXRzPO7fff
	 rDJQipyLHB8dSG87dkq3uKPSaheRB+yvFGg1VD5ZGl2MupeKl42aZ/lxoT9IzMtQfQqq/
	 W63iYkgu5l7OkAcBO58Wwnabyzp0kUVbnoxP9KOLFN00JSRSLzwstrD/j5rjOswXXvyij
	 uLDJTW+6iR3RPtwqtgRiOdN7IzbNsSO7zrO0VUgClUczTxuSn6/A84C66PQgfLS8nzcq+
	 3FZqgF1mGkIjkW1X1p09g2YQKqmEEzSaymGYNvIkiNOJxN9t7vuSgJQo4+t4Dah5cNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
	b=jGXbWFAwRq6+rn+sjZK4DAhEdJYAy2o6voFRusYeMs2u0irySHeUAMa75MBSstPohQNg
	 z10o/f5LFCitJCSWpPeMVDHOAzkt48ptQljDQgxf1x1JoR5nRBwxIhue3xY7Sbwn7H0Kv
	 LIwA6vMeQS6BoOSjbNKCRS7uBkOFUcwnrVAPA01vkzoGvmdOWwRxy/+NQFNYJ2d8RJ9/4
	 /vKbR93XIQXLcy96fD971Hs6JvYb06UozjHaqCkapJKIbOsOwEA1G1NquiZeQVSJ9HoZU
	 KiFChFWXd8mOVp4ySJPa1ASBPJr9LjD34oI9BthtlNfpue6eNPXijzBs791pcTzppTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xciSLAfQ;
	arc=none smtp.remote-ip=74.125.225.64
Received: from mail-wr2-f0.google.com (mail-wr2-f0.google.com [74.125.225.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B44DC606A69C
	for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 21:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B44DC606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xciSLAfQ
Received: by mail-wr2-f0.google.com with SMTP id ffacd0b85a97d-4f136c7ed55so2402707f8f.1
        for <linux-rtc@vger.kernel.org>; Mon, 28 Dec 2026 13:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492676; x=1799097476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
        b=xciSLAfQpkVProAqabVLM64ZXFJ3vDE4ooZlxza9x1rDkAFNIMEiMVAWQMlfk2jyPy
         zUpHVe7UCIZq+0JQaAGBxoVAq/S3Bi5BZKBvoPhOO4cg9uTdLvVuq0QNJibr+WZQb1s+
         TdzESLf1PGNOlfsaBcmDfy95dGehAVo9UWLSaiwLbt81Rm9DmCytcdiXlDzrkXL7VAxd
         6cOTW/0KIch6TedGbz8lkQuzC2iOsCqxsos81Q3wONuS7RgntOt8i/OQXcmfB76AysZn
         fJ+EwBs/gWbQJHUVXRLHy/S0D0V1jHZ0IRb4fDUBeZTktVrVcyqXctDWGb2neJFjToDr
         jXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492676; x=1799097476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mUe2Rf5LnPWsLLvdKe5Fz83HryY4vxaoE6lPhoKX0gA=;
        b=uZe+DpTcpJfhSYke+4R4OMQJ4S9F21CoqwlIpcz+AVpNtD2GQgZV7K13s8C/gvgi8L
         DYXL27x/UjQ8YlBgEfJehj26RpvFqWwC3zcZbo9UMOdseA5PXPHpQdN5fqtzZG/7Lu4T
         BQVJeOfJ/hn+pDNvK4ACCR4QYNlEcUzQTJ5HkQiKcHTZyvP/kv5y5uGtnSVcAoJPV8OD
         yzVbuSOtg6SBOoSWxVWVL3MG6Tlq8eXgqyaOqcby/Qfjhik6gTezU5NN9FC5a1MCWl2m
         prjN810wbE/NePlcr9O3qpkYSN2lR46howfGc2CndRGM4VnKT4tyv3B6uC663yEVVPg0
         tItw==
X-Gm-Message-State: AB4q+uExzvPZ1y9v5pae9B52kH6Hvm+7efgFRT2VOZSKZe+pxS2q9H6a
	ODcvSQbVFsVYTPDhsVNVCLiJnVjZRYvdgHCoyeru9B/HTeyk1W/EwUBvglCPkBiOPqg9Jg==
X-Gm-Gg: AZFdTZcJ5acRf1JGiOHrMygZ4XPTKAn/7LYb+Xy28jf3+IBGffLHKIq/FMSv5vXJCYC
	JTm5c8k5UxayWtbQRkbMBUcS1DS3vhTFLTRDdCHdJ62SmHNCesWnn4cYcUcHVzfIjYfkeGThko8
	CRnkEF2Aezui6N9sD3Dyd9gpWOSsCLHIvFSN53eB0XHwc+4an49/lW0ulcPjfSiB1BIiMXfMT2t
	UtoWGMYOOyo7cepUAzNFJ4c+vCrk24h0thnZF07VDfswOG8dP1NtrlNT/6my/0+6Ecekx5vxL/r
	nHGMVRgjSIaIwAgVcZy6iP4WU8weDzOSX7Ebc2qFdkBcXTB4mvBGy0WfDeNUuo0ID3ObRfTZk2E
	fHQUlyteheCzkhJoZIZuoKphUGeAPAt8k8NXMJi7rxDm7gyZlJVwMI1YAmcZiVCI7xAF1rg2LVS
	0UDhfL7HD2nrvmIT8Ab0dg5FArxDpgdWJoSVRmenxZQU5BwUl6oCGbDI4nhoXvgG3s3KkPZOanG
	2pIZXV1TzXzE7TStQZU9E6g/uW/s1XsCUmMP60VMIT/s6i6iJA4ymhwY5z1JhRyyvAM3P8Xigo8
	j7pahctQWI3n3Qv7AXGtrLye67IOTqpYTMxyxH9R6fKrdOl0rSOKc40NdXrVVHhrOJeKbgKrJcG
	adB50JOnDazUcf/A3L24zpvakxGIElEnT
X-Received: by 2002:a05:6000:240b:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4f005e12b04mr35370360f8f.17.1798492675853;
        Mon, 28 Dec 2026 13:17:55 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm48644131f8f.54.2026.12.28.13.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:54 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: liguangshuo@mail.sdu.edu.cn,
	alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: hym8563: Fix potential stale clock after device removal
Date: Mon, 28 Dec 2026 23:17:53 +0200
Message-ID: <20261228211753.467490-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
References: <20261110-9f141e6bc8-rtc-hym8563@mail.sdu.edu.cn>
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

Hi,

I ran into the same bug on an Orange Pi 4 Pro and was about to send a fix when
I found yours, so I tested it instead.

I built the driver from next-20261218 as a module, renamed it and gave the
clock its own name, so it wouldn't clash with the built-in driver, then loaded
and unloaded it twice. Without your patch the clock stays behind after unload
and the second load says:

  error -EEXIST: failed to register clk

With it the clock is gone after each unload and the second load is clean.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
