Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513211;
	b=Ms0pR3C2TBtJk5J+H9uLFFNTJZxXXdFX1+ppgq2aUhYu6i10oKhzWZwhcZyR9DNZxBcU
	 BLLOmA/yYTTpk1ARnjqMBrhs/WZLVVNCiOMeFc2LmzoD3D+nHt5al6vtEYX/+CjFaBdXQ
	 dKoktrwqBiEHJNsflHSHeTuFoEXFu8TSdVEgfOoCbP+VTv73ydL8uFX4PKzsj1auLU3vm
	 KI0xC32HehCCeMb9pbw1CGKCglDK9qPe9wGo1G9PA6GpuXQ+glaaTIIqNp/SRwE+/0quQ
	 JL6TM0Eh5hueqWrBHJeX38ggYZEhbS0ONagrlBDjtWjiOGzP3fkEdHeeZ4aJIJgxM+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UPTvDYfocV1jGs/fMRhAUlKMuXJeOcK2ncVhGju1/vA=;
	b=vAq50nrRQQe/W6Z+/ovkWfn5r8GzuVHPBodEF+ZXVvaWS1kR91exXYpwyRN4iOz9Nc2A
	 TiznEOd2Yt3enjBUWIp2ww5Q7gp2RM9pcXZ4dW3XN9Kkl52WPtolHrPesNX3OFi+cxjvk
	 fDyIz9Wksofqz2qlohTEM6YBcQHlqBm4opQX9d4Pje4wximy6o6OBHags/NFRezmSTnN1
	 I21eq6kY6zKz86TVkvunRx8ecb6X0EhapCijKjS+TAx5kGN+ha5R6iGl62ddajG01NgIi
	 i2EJG1c5AncUxvGzznVPfJMgIPLjDR4fFZ8VLG1X15QzawsSyemygqkgH6m+DEWJaGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6KG0rHK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1CB606A329
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 13:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6KG0rHK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392E11F00936;
	Thu, 17 Dec 2026 13:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513211;
	bh=UPTvDYfocV1jGs/fMRhAUlKMuXJeOcK2ncVhGju1/vA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6KG0rHKiuwoaLxRYhrKsM3fl3vc2mSskGVV1hMnq7WyPS6X8Ijt4jzJNzEUWDg5F
	 t6UTPJeCA66pyY7g/LXvb8fO+P0/kehXc8P82LgYrWYc8Vq4F5GlIThnm5tdBI4NVp
	 s9zFPBFWbz/VtVo7SBQMqiJbVGsG5ZGPBqRqYT/1JRBlk3mUayOGLcxc+MejnKMfUM
	 1GAr+2BERHXFf5U1SJzNUtgN1A7FC5wxP/UUwSBOI4c5UlK7O71C6SrR1dGk/8xeQd
	 grOJhfhnTFLqvKkPggd8JNgYXfwXpM1zyfMorLzFhDzrrwuWxqjSOnYJv55aNcJdyJ
	 D5/VUF1x6dVxQ==
Message-ID: <sashiko-outbox-275308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the
 alarm interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217130431.2742015-1-sashal@kernel.org>
References: <20261217130431.2742015-1-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:13:30 +0000

> The interrupt handler takes rtc->irq_lock and, when the alarm has fired,
> calls mxc_rtc_irq_enable() to turn the alarm interrupt off.
> mxc_rtc_irq_enable() takes rtc->irq_lock again. This happens on every
> alarm interrupt, which also covers the update interrupts the RTC core
> emulates with the alarm, so setting a wake alarm or running hwclock is
> enough to get there.
>=20
> On PREEMPT_RT the handler runs in a thread and irq_lock is a sleeping
> lock, so the irq thread blocks forever on a lock it holds itself. The
> RTC interrupt is never handled again and every later user of irq_lock,
> such as a read of /dev/rtc0 or arming an alarm, hangs. On other kernels
> the SoCs that use this driver (i.MX27, i.MX31) are uniprocessor, so it
> does not hang, but lockdep reports recursive locking, or DEBUG_SPINLOCK
> reports spinlock recursion when lockdep is off.
>=20
> Clear the alarm interrupt enable bit directly in the handler, under the
> lock it already holds.
>=20
> Found with slockdep.
>=20
> Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130431.2742=
015-1-sashal@kernel.org?part=3D1
