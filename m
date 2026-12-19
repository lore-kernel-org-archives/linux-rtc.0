Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668456;
	b=4uU38gHHiZ2RfCS/MpENR+YrYFWd1m6fxAp1Hx9bc38ArbVpAP+jxiL1u4P/HxGt9uVD
	 37M+Jz8/eShD0nGGRsX3b1I5t5gYBa0IL48hIGwlW6GzYFuOiJ5EelrV7gy+MQ5Mm22fN
	 /7/RQnNTHPjbOQ4+AyrN6HEfMeY6AkaplifGTbhh5BmA3+YA0s2rnOTqKQ2zmObnaq6xG
	 wqIw/FA9QCLSNKyeCjPgXRPGEAJik4xi77XIIJnAQuF8QuMNknWxaq0Twbrs4xYBLhQGo
	 qodDLCCcZA97g/ygGdVtv/x0ZuvJR7Lulpn7aoRPlExTlC7+TfYmgXLsnZ1E8ABq68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668456;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PxRgPRjbewvuAs3wgPPLtilNelmfFgNuB3dAV4Ica14=;
	b=UMbK8E8y2MHA8WKV/myR0iSyZAzEK/td+wWhFylryojN8eRW6Vl/D/S5zWQ3r/4tCBXU
	 sjKuLL/4JJbJFozWwpxpJhLVpyqGfZgDgLCkqUqfYjvdUZMl0jq/t22kSdQU+K3yBfdn9
	 NDgIJ3vHeggPwYGrkX8bOW4hchzAb5gZNr3IU8jv8IyTEbswU5zByqj0IsoADfTYH45KU
	 RGTYQw6/MFPNUYTwn3wXZWK7WWVAgX8VqG56q4HA5+9G5g7M6efuydWYOLxkStcGtqo6B
	 +DNKVdO6a3jMWgoD1vl7tHub20L+4b0P1045drdGjc05hsXAurRW79IWRUhY8tTQYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2vhk2F3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647DA606A684
	for <linux-rtc@vger.kernel.org>; Sat, 19 Dec 2026 08:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2vhk2F3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE8B1F000DB;
	Sat, 19 Dec 2026 08:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797668456;
	bh=PxRgPRjbewvuAs3wgPPLtilNelmfFgNuB3dAV4Ica14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J2vhk2F3Z+bVRgMcK5V4/4nwR/nd6zjGhb8iCyFT5GGCGoVqcnmj9o8B9TyWbwPlU
	 XKzB+1NzzTmGkmvBAvPnLYnmvLWhjGgip0We/ahLytj1OG2wZh7dMN/SMzJ8hK0Cyh
	 hDJTc1IOq4aCLCUmKTI6jTDpEM9N1S02zacxWe96t9rPINJV6yjH5IGrnW459I6Bb6
	 jIlqtlVvFt0o3D6WZn9pl+UzVnGAQMVDXyxa++pnLBva7t+MAK8aK3c3d1pjAKgB6d
	 t03eZJlUvfTwrTJm20l0/D8/E3nRDCwNiltXzCyRfz6lRY9QpeQkwFyZl+yBSuhcA6
	 hbnCLhiH7/Z8g==
Message-ID: <sashiko-outbox-279223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtc: fsl-ftm-alarm: do not program an alarm that is
 already due
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261219081040.1241964-1-liuc63@xiaopeng.com>
References: <20261219081040.1241964-1-liuc63@xiaopeng.com>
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
Date: Sat, 19 Dec 2026 08:20:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] rtc: fsl-ftm-alarm: ftm_rtc_set_alarm() misses past alarms
  via unsigned wrap
--

commit 16adc48b237ff637e21f219866bff2711158e70f
Author: Liu Chao <liuc63@xiaopeng.com>

rtc: fsl-ftm-alarm: do not program an alarm that is already due

This commit rejects a zero cycle count in ftm_rtc_set_alarm() with -ETIME
and updates the out-of-range error message to start at 1 second.

> diff --git a/drivers/rtc/rtc-fsl-ftm-alarm.c b/drivers/rtc/rtc-fsl-ftm-al=
arm.c
> index 5473f697d4eab..fcb050000bfec 100644
> --- a/drivers/rtc/rtc-fsl-ftm-alarm.c
> +++ b/drivers/rtc/rtc-fsl-ftm-alarm.c
> @@ -211,8 +211,11 @@ static int ftm_rtc_set_alarm(struct device *dev, str=
uct rtc_wkalrm *alm)
> =20
>  	ftm_clean_alarm(rtc);
>  	cycle =3D (alm_time - ktime_get_real_seconds()) * rtc->alarm_freq;
> +	if (!cycle)
> +		return -ETIME;
> +
>  	if (cycle > MAX_COUNT_VAL) {
> -		pr_err("Out of alarm range {0~262} seconds.\n");
> +		pr_err("Out of alarm range {1~262} seconds.\n");
>  		return -ERANGE;
>  	}

[Severity: Medium]
Does the !cycle check still miss alarms that have slipped strictly into the
past?

If preemption or a forward CLOCK_REALTIME step advances the clock past
alm_time between __rtc_set_alarm() and ftm_rtc_set_alarm(), the negative
delta wraps to a large unsigned long long in cycle.  That bypasses !cycle
and hits the MAX_COUNT_VAL check, returning -ERANGE instead of -ETIME.

Because rtc_timer_enqueue() only schedules rtc->irqwork on -ETIME, returning
-ERANGE dequeues and fails the due timer after ftm_clean_alarm() has already
stopped the hardware counter.

Checking alm_time <=3D ktime_get_real_seconds() before multiplying, and
validating the range before ftm_clean_alarm(), would handle all already-due
alarms consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219081040.1241=
964-1-liuc63@xiaopeng.com?part=3D1
