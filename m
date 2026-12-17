Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530750;
	b=Vkp5FrMy+NqJYjvVmis3v1K7WPBkHdFpf3TONHvgQjFPSa/E8sQYJE0ErG0cJNspeyFM
	 NwRxHVzi8oTfTTtS7uq4kBJEKSx7rlMNp8vydJJpWgxg2OGkK55ujKKik2qHbCItAds6N
	 5LFL3l4hGNyzMly+VUtdglrDFx0UKnyE7UcKBeChGwU9gNTY6hOv6fVfbVfzHpRPL2276
	 J5LFnd6OSWBskR7XboCf+tPJ6k3kerCkdrb0kLf2ILd2zbdfOvXl0gbehJRWoHcINNerm
	 1bkNFxJbKNQ/OUVAyMqplrOqALMO2p4+IVZ6dHxl9euRd6FVSMjoPK+nSIL+R9ADtUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530750;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M+bxKH7e1vs2bMb2CYpKnTXVeCCzWfiVgobmPmhtJ2k=;
	b=39RrgybWseh+aDPBB/wUwNtCVhpsk0wvgRZsDSDe2aoGTILWUzY3g6tIxWJNTU3tDI2G
	 r/igrpyhMgy2w2RTRyYFMdcVmtXNZaWiEiHZtnSAaxE1mNHtbApSy7U9bKc1Hik0Ebscv
	 usnSsGuT4EKfcbdwsF7nPE+LuctfhCqYLql6UP3MLNAmtqrrCNQhZIWO08DUp8kAniOtc
	 utkfMsVXPT3B1Na4hx9RwA8gi5V3mu7S4zO0wnTL+Ze3ZdX9UsMiMmRFBjhiT49zo2oyL
	 pQ0o794YtJxi3C6p+vdxCcngCA3UkjrYoaNTOVjLpSq1R6XUqKkv0xAusxm2SLJV3aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmwiwCNf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01568606A329;
	Thu, 17 Dec 2026 18:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmwiwCNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5566B1F000DA;
	Thu, 17 Dec 2026 18:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530749;
	bh=M+bxKH7e1vs2bMb2CYpKnTXVeCCzWfiVgobmPmhtJ2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FmwiwCNfEfwnSVKbwTZVPZfLd9XwJxX7C+eCcok3GgnjN0PDiL2lCL7L1s4rILSwH
	 BxUfmgX2snAfmVW9VqQSmtJBq5/Ev43aB4b44l5F7fjeyAjZe972yqY9j7h5aXiSKu
	 VKigoPG4Z2KNc3ApqaYp9I8ts36HjGxCFhJeO5vi04KqRWgvqFJRvW0n767wr0M2oY
	 kHRf4N5Z+riPuIFPstewXDpa7/2d+NqUUwoP5lcMFgQpITVw10cUURtNIvS0TMAfLB
	 S//5vvwk89UifHeJ4lwJJWmGkIgzjXZigLLKEQIBROSww94697cp3EXGN+3f4Ae76V
	 KMm3R4KJqtOeg==
Date: Thu, 17 Dec 2026 13:05:47 -0500
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm
 interrupt
Message-ID: <ayQkezPInu-025wL@laps>
References: <20261217130431.2742015-1-sashal@kernel.org>
 <20261217133209.3GRZ7Rdr@linutronix.de>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217133209.3GRZ7Rdr@linutronix.de>

On Thu, Dec 17, 2026 at 02:32:09PM +0100, Sebastian Andrzej Siewior wrote:
>On 2026-12-17 08:04:31 [-0500], Sasha Levin wrote:
>>
>> Found with slockdep.
>
>Just to be clear: this is not a new tool, this is just a typo, right?
>(coming from the typo king).

It is a new tool! :)

slockdep is a static checker version of lockdep that hooks into the kernel
build (make C=2 CHECK=slx-check), uses Clang's AST and control flow graph to do
something similar to what lockdep does.

I'll push the source out probably after new year's when I had a chance to clean
it up a bit, right now I'm just sending out fixes for the initial issues that
it caught and I verified myself.

-- 
Thanks,
Sasha
