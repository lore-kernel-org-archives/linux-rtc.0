Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544627;
	b=2aap+uxNluPAq6Lq6ZfTw0HbufSlvDS5Sw7YONrDtz7McQROdWiXtKm1+LaSEwFilXYF
	 8a048mImpbu2oC4vhpuxlpQPVMU4jwZ31UWJ2yzGP9zavDWuzg6KRL3Om2lXqhy4h+CXS
	 cOVppAv/AR9zYSfXwJnueR3rUUGIOKK9YZXkYRe5oeyc6obc8p66+kOY03lfH5Lc4JfeW
	 hpe/OzB4UGfE6mR7Nk9AuyPIAqsb6PqxatBSTqRgn4ynvSUTor3NUbJlSJGxHmYtuB52e
	 U+fkwFjbh32sDEKTR56X6QLi+1ilNdka7zI6MYQgGhYY63k5GjhbZhcn363wnjjjRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
	b=zydsfrdFw8xQsgtDG3jNb9ooPe2TOqCvgCukCKuVLQ+5SLYH85WXSYfIwQ1eOdIsqhNx
	 m63pF1XoHcx/e6ve+gzaWkf0h4HH698M4pHQ0Jvve4cd6BgjPEH5vFYLoUCcvl0rR46GX
	 7N3Nv7Pr+NpMw4hK2TbTLIMjEfNalldR8iI5VqYSjPSMGFEbouwRNxzxMe1YwgC+KAvmy
	 SjAavzQ/BKPLAG/0g1zs967ExGogJr+mp6kWzllECI0i9uc8oCqexL3sns9Cv16XBDm9a
	 37iuQVXD/KruboQI8EQHNIKYhQN9hZgomi7Hgyss5fqeScY34PDBmgAoM3I40eL0zTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRZjszW;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFCA606A686
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 11:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFCA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boRZjszW
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6562216b3a.0
        for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 03:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544626; x=1799149426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
        b=boRZjszW6rOLqaUjbOCTt9atMyoXe7lpCnY/JSdhd1f768rlbzYflMILTu1AToIEu6
         ynYNGpgDHCp3HLDmS1BfsBEDXqvMEiZmwDiYiqQ3LMZMS0md1XIXUolOQe9TjDt4fBFW
         lmmvUEszpucCDa1cqixqzXP4GaykWh4181sUXgB47eDsqw1C5J/vWbS6iS/r+DP5h1fY
         jdDOCiafADuNHEsGs6ojaipofQ+yHc8I9tNAAyeCXE9Y3VMvLlwAGWImwUP/QHsWxlz2
         T19oQlWWRITmDox05JoRcLZQ6z9khzb2FA2t+kj5FUDmVWJhEPYATIeqMLoMg5y1P00g
         1/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544626; x=1799149426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2x1tM3OGYn1hGIv9IMoGA7J1z6WW0KaFo1KeYUY9tkE=;
        b=NW+ytsymTfQitXZ5NtMJEZbm7POC1J9/CujVnxug2HTi+GvZ1HXR5cMFWzLmE++kaX
         hFGubb5p3l/vYcLhQl6Lsk1+EgIXBfrHtCgUXPTnmrAJt/KCxThSCnkqrZk4BkAsM/ft
         eXrtRe2lcjWos+0GpCpwyTT2rKnRID7U+KHm0NY5MK2yz7kTfZ3q8/8NHWjo72m2HdCx
         uuva0b9kDR8X8Tz6r5d6FJ3b6DOLG8BRfUj1C3+xKSbFbEaSo9kubPWwDiijP6+DMPFF
         qKa4p8iJRDuYt+8+65w0r4L/FAU5mb3YJfPyqPBYjCfR7bvhHiaikJxSIKF0nON6Dpbr
         eZGw==
X-Forwarded-Encrypted: i=1; AL+hErGgxPkT5WbfN7oueJXVUNY2SAMaNja0kiN3ZrLrgotGvlh41sGfdAWRq/YLRUw79R7ntNsqZHa4o+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUsezykJj9ky3VElYe6+TG3P0OVz6kAyAFWBWiXAQ1N53LTV0V
	hsoaJ6zSGRL90asKkKMvjkaA10i7c3OMzGJmofOl0BIoEXg0zdMlf3oR
X-Gm-Gg: AZFdTZem1uzPUfl/gAzgPER7/HwiTEqFl53v9wkyxJPNdIhKav5DJWgWkPSrzl7qXSW
	spNEvN52OyqGArPwzXP4JsOmqT6MSiDuOgh1s3B0xIaUR+Md5pP1eV5wtCU11A1axVTBBPxxCr5
	mEN/2SzMThUS0TPp9pTnfaK9ETZTrbxV/aOf+oaJ2sBe7ECjpnllgVeZEDHFkcM5cyRCwpz2lvC
	f/GUxOsGx/Y3CNWBDJIoJ4zSVPVwbEQGzKMs6qI6CRleEUMyiH/GbfGUarTYz+4yziLiprpNJ4T
	exIscV+kgOnFYoO/6alpL3/xUTJxlp1qt1MYsvLYzGjUJrPDzM0uMsNwxZAlEw5zL/TOVk0tIWQ
	G+kGgawAiLiZomuHaCiqYOIPXtK+kfs790S+/Yia9v8phiocIIDb4vV4WlMleZUtTPm5o5WpJ5l
	SPTRTLMxaJgPfA94u2XHCgyQDgBMeTpDRSvcSTa6KAWn3cl+BkkuyImZhDrnehwro6ACSIUQtm1
	WLpyyQu1+8A1jI2UdfJ5YZYZgHs7YrzPd/qLDlDwqFS/yvxqldttKPWyj9miaCVAOdfBT7t8oHA
	lMDWM5Vu+0R5zphaQ3PG5iOuI1dhqNccpUiQea/ofDn9qj8C1j5d5mXjPdHp8lUOOy31yTHWq1I
	g0/HQ
X-Received: by 2002:a17:902:fc85:b0:2f5:59dc:2444 with SMTP id d9443c01a7336-2f7722fccfemr223585305ad.22.1798544625986;
        Tue, 29 Dec 2026 03:43:45 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.59.47.103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm207448185ad.19.2026.12.29.03.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:45 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Hugo Villeneuve <hugo@hugovil.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Bruno Thomsen <bruno.thomsen@gmail.com>,
	Elena Popa <elena.popa@nxp.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across probes
Date: Tue, 29 Dec 2026 11:43:47 +0000
Message-ID: <20261229114348.435-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261125151108.423-1-akshatrawat095@gmail.com>
References: <20261125151108.423-1-akshatrawat095@gmail.com>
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

Hi Alexandre,

Gentle ping on this fix, which now has Reviewed-by tags from Hugo and
Bruno. Please let me know if anything else is needed.

Thanks,
Akshat
