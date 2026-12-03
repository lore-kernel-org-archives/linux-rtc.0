Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320485;
	b=OEgc8q7Kym7k7iooFn1NgvKpK/alGo4LJlII1IudZZazoJ6GNaYQPEVkSsOrPqIO8/aA
	 vqAb1H4QdFrKEThXV9OfVVcfldzPbhFhQNPylBwBiJMzBqInDVYSanJzk3ogncdJlk5IB
	 t11AJAvqOMpNlA/lyenRy1vVT08sSRyklFM1sRDVJvXCkWjDAiuyASqnUxuxQ4ZXRkigf
	 eSI0P4ZllH8RIGm1SdYjRx//DaZcKvelBChmzQ2jU/qoRHq0ezfNiAD+W1GLQgSRNTtzd
	 8wh85/2bJ3g8ER6ek8rjhoAymwIh+CyEbWtKS3L5YN+gn96YLbgN+6bTi10L5kQ2iFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
	b=XpRumojf4ZgZ0B3JgeOUUJOjo0NcRj0gcXKINXeqC4JZ8ACZi0fLcOX1XavMFbcox8ia
	 3ylyVQAdgwjBp5HExFx5IHD9pvzeUK6quIDW8X+mYTyzTMmqYXjPT90uyvF7tpTkYM7UQ
	 D5mlHU3KxzORjUJfdvc3yWdQP/RDVhUzTGG5iLkrDfTzCOnvLx5JE1fWsFpZUEBNqQslB
	 r6ckT9LiRLzldWvLXn0hT27wxxwdXQuGVA/F1Df57ieanJ/++JrdmsVnlrOgEDFbODCJx
	 eyFKg16sn7HH8el+tNxsnvi152e0rOzBW1aFs78C2J7CKpFUqEsdd9gbBJYBJhHL90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=husquinet.net;
	spf=fail smtp.mailfrom=husquinet.net;
	dkim=pass header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C17606A322
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=husquinet.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=husquinet.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso106918f8f.2
        for <linux-rtc@vger.kernel.org>; Thu, 03 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=husquinet-net.20260707.gappssmtp.com; s=20260707; t=1796320482; x=1796925282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=fhqCYIkA/AgsG+dC5kkbfEUYUrqX13NcwCGSpluQtBycIKpaVexUdz0+5lnQdR43YZ
         ffamoC9vdZz0cYxiBr+CJPUD5s5AzsURB6du9COoLUQt2n1dm6oa3zNylgNR4BZpPGhi
         F+t4XaJdx9y27fEn7YCTX9fZXr4cgn5WVv1eqctBQO5Uc2J/EC1lagZHK8Qs05h5+aSY
         YfeCVg21jeEJIZnNSYZN8de6y9xhUudsYp8fnltWpbOq4v3PNscF6KlruxOJc4vjipjY
         n0MTH9vnDQ4jHuF6mStoA/s33kd34ufZdgmJH2yhNkXpXP8Nh9BRGE6O6aJv3lo+L6fj
         Xwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320482; x=1796925282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=2cExTrwau9NYB3mSE1HTwfKUtGGKdkft6xTjSniwQtwYByip7WBJArEJvIV5aeNFbP
         u25iB7KRtv5i6jwuP8LIKZY1TT51dXDqSEGu2OId+p9TKtEyjgIe95CLqUGfhrkjwfFN
         RxHzx9yjjJ/J4ozmQzctO07rNKha33W7HNuUvFlZmH8LKd/lQ3XpxdBWI2bwuYPndRc3
         CmBJIMEoj/zPGM9GFiOlt7rLF0VuQ4Pki4SszJoncaacEZGUawsg6BW49FujTMCvB6sc
         BqQc9ayWcseyWzoWIY8y0jAgk+c/VCWklZt2s3N2Ol91C0hD/jCu2I4EAVnbvO6GXDoy
         YbNw==
X-Forwarded-Encrypted: i=1; AL+hErG9vf4Tux244EPjw87YN0t3YM6ZjuMEm4lo+few7fj+CqOcooW7YNeTZr8JY5Rjko6+C16vi+yUSX8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NSaiiDCAzCgSlqwWCR8IjtJTjmWZK8IxoN85NZeCyG3sYszzo
	zGsI9XI8S1TCvQYJ4qEmOXSdTrzm7SJmZUPLdY8ztUcnP2N94NW+xvzB7w09gIxmnqc=
X-Gm-Gg: AZFdTZfxyPQt7jkIfYC/UyzHkI7xcPasD7b+cF3qDJ7djyTv3Q4ZxufPnI5reAguFUG
	MYlU+KeTKA3OisqpY7IRUbN0wVcYPEK5/hHtbD+IWLoabHpJgFvG+L1gTgWYwlR2Z1ygMzPHJ5m
	1O1jXHd8YhMtdRWDTrxDUOE5/JtDCFMHNbOj1TcrPJSSdKAQ5mThLa9tAXRMWMn88509tRIFb/5
	7U8pBVDB5uuBr5P59MTFLtc1lydkDj/eFCpq/Ws8ibe0n8Rb2m7R4idRNU6LIIPWfsbZ9oUluvR
	Qnc3YSWt+Dp++mISnAdEcRugSpF2ywUNvLc9Qn+T58o0kPGUqyCC72BBcL84MLuqSn0dxwebsYJ
	/AgzogCiivgSYuXdn5WRLUOA8+rvpUzt5gIiRViG725K5cmWW9iHSF7Z+AyHk43HKHAeN7h+rwB
	XHSdsMpcqGXe+ei7kk8WPqNEtYH0SwOIKCYVQk+U+6yuMsEF6L6wFmyQLTjT0ECQDvouH+l8mdE
	vuHvGrqgH1ROLGYrgcltoZ6FVXQV1zuO4pNWt/cs/hvLEFZr6k/bnWgwap08gzcJCPBGv8wXrW5
	mbYkzguO4o1EH5XTF5JcOsSW+IwR0euKi+E9yKbAaOzbjtZcJ5fNM+m2wbNesc1hNqFWTx3ln6M
	i8lWwBEuwpfTQr8+wme7DhFF3tQXDG0h641kssP+bLH5Pu4Uc7gYLFHStHOZ/BQ==
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr86358028f8f.24.1796320482182;
        Thu, 03 Dec 2026 09:54:42 -0800 (PST)
Received: from host.dynamic.voo.be ([2a02:2788:15:fabc:e0a8:cd9:d9a3:55df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm450293f8f.48.2026.12.03.09.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:41 -0800 (PST)
From: Florimond Husquinet <florimond@husquinet.net>
To: sabri.alperen03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	jstultz@google.com,
	tglx@kernel.org,
	sboyd@kernel.org,
	mlichvar@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: class: Do not inject sleep time without a suspend snapshot
Date: Thu,  3 Dec 2026 18:54:28 +0100
Message-ID: <20261203175428.7248-1-florimond@husquinet.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261003163138.14221-1-sabri.alperen03@gmail.com>
References: <20261003163138.14221-1-sabri.alperen03@gmail.com>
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

Hi Alperen,

I independently tested your patch on an ASUS Vivobook K3402ZA
(Intel Core i5-12500H, BIOS K3402ZA.305) running Fedora 45,
with the RTC in local time (UTC+1).

I built patched and unpatched kernels from the same Fedora
7.3.6-300.fc45 sources, using identical reduced kernel
configurations except for CONFIG_LOCALVERSION.

Using your reproducer, I obtained the following results
(clock jumps per completed test cycle):

- Stock Fedora 7.3.6, rtc1: 7/26
- Custom unpatched, rtc0: 0/30
- Custom patched, rtc0: 0/30
- Custom unpatched, rtc1: 7/27
- Custom patched, rtc1: 0/27

On this machine, rtc0 is rtc_cmos and rtc1 is acpi-tad.

Forcing rtc1 was necessary to reproduce the bug with my custom
unpatched kernel in these runs.

All seven jumps on the custom unpatched kernel were accompanied
by calls to timekeeping_inject_sleeptime64() from rtc_resume(),
injecting approximately 3600 seconds.

No such calls or clock jumps were observed on the patched kernel,
despite several short timekeeping freezes.

There were occasional automatic wake failures with rtc1 on both
kernels. In each of these cases, I had to intervene manually to
wake the machine by pressing random keys on an external USB
keyboard. None of these cycles exhibited a clock jump.

Full results, methodology, logs and traces are available in the
Fedora bug report:

https://bugzilla.redhat.com/show_bug.cgi?id=2543517

Your patch successfully addresses the reported clock-jump issue
on my hardware.

Tested-by: Florimond Husquinet <florimond@husquinet.net>

An AI assistant helped with the investigation, build procedure,
analysis and preparation of this report. I performed the tests
myself.

Thank you for your work on this issue.
