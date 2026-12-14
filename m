Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=A7EK76m4ZCstRs0qQy0h9OGFsBbl3yuRNcch6uEbVofEhKMcrmlzQBvUom5s71VqKdVM
	 t4O/D1yqcVfoSzrtrqUEnc+AoS0XsUsrjIBKBQTS/Qs8OuLjbKCtoxYgoeTHqgengZns0
	 r2pTYb9uRUEWSgGq/EOSJllsR3rB3dxN5WvmgsyHegE/s/aBupZG0n+FwIxCP41DeVz64
	 nxeTH35J1o32zSPsWxIpa4WDDt5Tvoj6063FFoFcbjDUciyAygMK+vw+teB6qw3yjlnVM
	 MOO5gMBsLot2SUvynCt9oojLzdwhflzsDafUl5Kl9jawKPv2mQjgK9kPI38G54zOmYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JWHHyVc0NOaHB0zBpMhDUGNIx0mEeReUvDTZdaJzkcs=;
	b=2Y8E3kxFK0QJ/zGo92Zkgd/D5ywY1bxNId215344/VkCZMVLW0cT7iotWFSbjEZ94qLR
	 y0WRLS5ECRvq0J/V3Dhmg+83id/XVy7dgCik2KLwcWUubgU1OEMs3K9/r7FU6PrYDTePn
	 XBbHwJSu1paUt6wLOphyLN+P2M01kO9Se5C6gHW6/iwqW8+ObJjx6aUbwxP8RLaFP4K/E
	 NINhmi/3LGOcC6TobesK9w0GMvPex8BnhaV0IhmPw13oYRHJ1oApM0cU8HY/pRiQs3Z+P
	 fIza5jlwPYgaruG9eL40D0veoQmz5QINQ1kelCAVlHuE6wMaN5DXfhfk6vIzCvndtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzCbKO7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7F8606F0E6;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzCbKO7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 453041F01D63;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=JWHHyVc0NOaHB0zBpMhDUGNIx0mEeReUvDTZdaJzkcs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dzCbKO7u6vwtDUCU8kq9x79pJ07yaID1Xl9FbmhxQ1eS2FlLLkDli2fBoFDdMcM7/
	 ePtZETNx7G5P0Nn54jLBNUB1Mfu9+HaGLX8wnTlqADegK261CZ0LLdIPPaX2F3E6mg
	 4tvuvRI8m/+yH8DoosukrF9DFDakvpRXUtXcd4AC+Eh4u2RTwxfSv43vFaYyWQ4KM4
	 QYJPqQ2QNfWzvHMifmetYSbcPfSWD9sbIOBg2D/ejxAFrFRM5nI/UqunJbS6Xn9Z2c
	 oLskRd6XJuFtsiStwCd/NVlvUHL1IZgx9sj4JBjxOXqZje/spJnzpDuPV7ya8/UoD6
	 8kxQUX43zXU8A==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-rtc@vger.kernel.org, alexandre.belloni@bootlin.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: m48t59: request shared IRQ after drvdata and lock
 init
Message-ID: <20261214-magic-asp-of-assurance-cef9ad@quoll>
References: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212044306.2938291-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:43:02 +0800, Yuanfu Xie wrote:
> m48t59_rtc_probe() registers the shared interrupt handler
> m48t59_rtc_interrupt() with devm_request_irq() before spin_lock_init()
> and platform_set_drvdata() have run. The handler unconditionally calls
> dev_get_drvdata() and spin_lock(&m48t59->lock), so any interrupt on the
> shared line between devm_request_irq() returning and
> platform_set_drvdata() completing runs the handler with
> m48t59 == NULL in hard interrupt context. pdata->offset, which the
> handler's M48T59_READ() uses, is likewise only set after that point.
> 
> Observed on a v7.3 kernel with KASAN and lockdep, with an unmodified
> rtc_m48t59 module bound to a platform device that provides MMIO and a
> shared IRQ (shared with the serial console, whose traffic triggered
> it); a test module widened the probe window for 1.5 s:
> 
>  BUG: KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
>  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000006: 0000 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 82 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <IRQ>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock+0x31/0x40
>   m48t59_rtc_interrupt+0x3a/0xb0 [rtc_m48t59]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_edge_irq+0x1a1/0x360
>   common_interrupt+0x79/0x90
>   </IRQ>
> 
> 0x30 is the offset of the lockdep dep_map of struct m48t59_private.lock
> seen from a NULL m48t59 pointer; on a kernel without KASAN and lockdep
> the first access is the qspinlock write at &NULL->lock (0x18).  The
> kernel panics with "Fatal exception in interrupt".  Note that no
> in-tree user of this driver passes an IRQ resource, so the request_irq
> branch is only reachable on platforms that provide one.
> 
> Move devm_rtc_allocate_device(), the pdata->offset switch,
> spin_lock_init() and platform_set_drvdata() ahead of devm_request_irq()
> so that all handler state is in place before the interrupt is
> published.  Failure paths are unchanged: every resource taken before
> the moved request is devm-managed and released by devres_release_all()
> on probe failure.
> 
> Fixes: 2e774c7caf84 ("rtc: add support for the ST M48T59 RTC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/rtc/rtc-m48t59.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> rtc_m48t59 module built from an unmodified v7.3 source and bound to a
> synthetic platform device that provides MMIO and a shared IRQ (IRQ 4,
> shared with the guest's serial console); a test module widened the probe
> window for 1.5 s with a kretprobe on devm_request_threaded_irq() and the
> guest wrote to /dev/ttyS0 to generate real interrupt traffic on the
> shared line, producing the report above in 3/3 runs.  With this patch
> applied the same test gave no report in 1/1 run; the probe completed and
> the RTC registered normally.  An earlier version of the patch which did
> not move the pdata->offset switch gave the same result in 1/1 run.
> checkpatch --strict is clean.  The probe order is the same on master
> b83b037f934e, where the patch applies.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




