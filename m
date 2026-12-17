Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540009;
	b=nGAE9qhahAkYGTLOHLNVfcRsBgTXUJfII482YWnZCoj8eCa7FSlrujYMJEyfp6HfXtS3
	 lIGJBq0Yk79Hh4V22eguT4QLh/fb0xfOcy7aWrXc7yolewBxGZsqM4BlTEMMe2WBFeMr5
	 hCh+vAIZlHMwCMtTUxHgI9KbwvZqIfxfGJnuYFSHXZ88ArQ9r6cgNxN+BLOKoiOxtY9b1
	 FbQR5RoV9ZzscxRdrv1ooF2kFdldjw4k5q87wqzRJBVbQixktIAMj90QK8qaZX68b9+97
	 J5GW0IeiGDrOHfsmlTGBtrR5DmqD1y4HTXQL0wg8l7bs57BbtOtn70D1CiyjK4RBU9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OfbNmR7q9SpNUBUwOuBuJGidh5k/1lvlkW9WjCp+J1c=;
	b=eHUbOyS3jtQa3gySuDEHVPJv4JcWIH9k+Lnt86xYs1kgdXE49iUrE4ktvaVuLyZMgxZk
	 rdHqHZ7lqsILSNUxJBKJe++ojRqDquFj4vprsXY56ADi4AO9EKwEoCuAszaE4co4QI/T1
	 SHGB6W/KIyUyjTAUAreWaw0Ti/+Bsf0adLYBJxBZ42RIbWehhtlBVVEylzdyXLWlbKXch
	 WV+8NhNyzKOdiVUzY0baYBmbdPKoxC406+cRMslYWD598Lk8i1lRXi5id+fNa+QjScaQ9
	 pzrw9NB1+7YaScfEDXQ2r3VVBuvL109AgFnOj479Y4pqO65MT+cQvFBRhNla9OgXqhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdYOPrXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEF5606A32E
	for <linux-rtc@vger.kernel.org>; Thu, 17 Dec 2026 20:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdYOPrXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8851F000DA;
	Thu, 17 Dec 2026 20:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540009;
	bh=OfbNmR7q9SpNUBUwOuBuJGidh5k/1lvlkW9WjCp+J1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fdYOPrXJkauLnd6DGrixi9ptbnNi8SS3DSYGmasnDfoHdYnjz00wkaS4lOOY4uGdC
	 X9OZALC/yEuZ0PsgpQYJIk6VS5iFAUPPatNiAJWGHjyG4z5CGuIu4AZnVRRV9bei7/
	 xAMJYXx5t02rUL/jz5JMrHgwJoQa1d/A+BFPyV2aH/Jy3mtaXLw+2+tMNILHRqzS1O
	 EHs12Hp1kIDo+Wd2ib+MPMHuw0NAO7nSQiWbf8D7+5b+kOgl0TkcdSzv/4dvgATHRa
	 emkyh/bd3FZ6NsVXsGHUUKmZ1Ox6dSXu93t1kCqj6TfwxFkv8QmlwqQNjeh4NYFVDM
	 S/OlG1Gb+VnlQ==
Message-ID: <sashiko-outbox-276191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 05/10] rtc: m41t80: use devm helpers for square-wave
 clock registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261217202727.3810229-6-lee@kernel.org>
References: <20261217202727.3810229-1-lee@kernel.org>
 <20261217202727.3810229-6-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 20:40:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtc: m41t80: deprecated devm_clk_register() in
  m41t80_sqw_register_clk()
--

commit 464d40929ce0f389ff1f89dcaabab9f94f3f6522
Author: Lee Jones <lee@kernel.org>

rtc: m41t80: use devm helpers for square-wave clock registration

This commit switches m41t80_sqw_register_clk() from clk_register() and
of_clk_add_provider() to devm_clk_register() and
devm_of_clk_add_hw_provider().

> diff --git a/drivers/rtc/rtc-m41t80.c b/drivers/rtc/rtc-m41t80.c
> index cfab27aaa5189..5f8d6dcdeb5bb 100644
> --- a/drivers/rtc/rtc-m41t80.c
> +++ b/drivers/rtc/rtc-m41t80.c
> @@ -604,9 +604,10 @@ static struct clk *m41t80_sqw_register_clk(struct m4=
1t80_data *m41t80)
>  	of_property_read_string(node, "clock-output-names", &init.name);
> =20
>  	/* register the clock */
> -	clk =3D clk_register(&client->dev, &m41t80->sqw);
> +	clk =3D devm_clk_register(&client->dev, &m41t80->sqw);
>  	if (!IS_ERR(clk))
> -		of_clk_add_provider(node, of_clk_src_simple_get, clk);
> +		devm_of_clk_add_hw_provider(&client->dev, of_clk_hw_simple_get,
> +					    &m41t80->sqw);
> =20
>  	return clk;
>  }

[Severity: Low]
Should this use devm_clk_hw_register() instead of devm_clk_register()?

devm_clk_register() is documented as deprecated in drivers/clk/clk.c in fav=
or
of devm_clk_hw_register().  Now that devm_of_clk_add_hw_provider() takes
&m41t80->sqw directly, m41t80_sqw_register_clk() no longer needs a struct c=
lk
pointer and its only caller, m41t80_probe(), ignores the return value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217202727.3810=
229-1-lee@kernel.org?part=3D5
