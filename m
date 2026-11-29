Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968558;
	b=xs5hNqGvJuKtEzM2lXKBltg2jj9xDK/0xY2ltZLeAqRvwnoVhb/BjWGPYAqIU/zgRwlQ
	 hQadb0zYOV0HXdSegjuHut013EOibBl4eGVACJGHaQR5Xv34hnDHFEOx4t8wvjYtTlYK3
	 6f4Wdmb+lut1gpvNFWCjAmI6CFnnFdfhDJ4RAtmaswmNaNQp+cVWLAAW3R0Tk6c3oLvVV
	 z15kaYxjhQvMKa7zNwjATpQ2zdFxelUGbCYRwqspxC0o5EmuKrKVDrtuRivwwvHpYE07h
	 ef+ULDDMYLVG+dIhCbjl1ZTk6kNWy4ZskIz0BG35AfoUopQsZy+QSoQB/7yccPTmfTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968558;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4CjchIWblhQvCkTZyhzZEeNttBIh9gI5unI819s98CA=;
	b=dGjqcAQbywyhp1za0l6GmHFKFEWw6XEtQx91jlnE7KRB+oMB5BqnT/xSsMxPzZV2PP51
	 /ZQwR1p/kYeRglu4ytmYmCl4cZZJjanB8dLf8ragVKLcOtDSMJgC+xRrIAuMLFgD6ZKJU
	 emzgc7Le5vAh7wSg8xsLNzXGsctLVcvgxeHq6UI4WcWuqKqykwXSOEnls+iE2+CzOhQrX
	 NEp08MMu+keAPrVsurScV56wVNFcJOgZoa0lds9p5Fu+D+Q3aE2svAmdpYIHeFiJzlS6s
	 wGZkRdP2xroG8Ld0MetbbUnctXOOceLrxwGrhtwod81xKgSaPZMKB06TgGPIa2vf0+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhXkRXiq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B113E606A31C
	for <linux-rtc@vger.kernel.org>; Sun, 29 Nov 2026 16:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhXkRXiq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9CA41F00898;
	Sun, 29 Nov 2026 16:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795968558;
	bh=4CjchIWblhQvCkTZyhzZEeNttBIh9gI5unI819s98CA=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=dhXkRXiqLk8DWd5YQsQD36C31uL2YroVtonnV7JiTmlMh37t5sD8QC6jtNDzTnj3g
	 Xz5PR/ze2lFq8bn+wXF0J8GmLfj2Pv0/tGrHFc+pctBsMg3J/a6OpPIi/5alMPapdb
	 33YjttdeAofDII0KzFZoiXeP+tZryswBiOBwY0AnQAilZ1Znea7kWeXY7ZE/luX1pJ
	 vb7ndtjQjCtz+FI/+BdINDeiwo8x6BKbqEadzDi6Hwq3+rkK6I8tTw+WzhkrTET2yr
	 +NezXrtfz5sQnaClqI0MTkL3hkkUqAolLsJT8+XMhsZhl2VfH7NRcXQrm5McXII7tL
	 ft0lg6UGx1IkQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id F06F4198003A;
	Sun, 29 Nov 2026 11:09:15 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Sun, 29 Nov 2026 11:09:15 -0500
X-ME-Sender: <xms:Kk4Ma2fAsMDdlzQ-UCztbjRbARcOAW11jDS8D6sr3gP06ojSmBZZaw>
    <xme:Kk4Ma7BJoWSOaB3DzD7NGjAcyyHbO949n6EGwjJ0zckNWq9jIzZ5JB9E9dD9kwaDv
    c8953gmiezVzV2y386OP6cPz6qSWwj8h9m0TBEsvrepKWMGHWpvWLA>
X-ME-Proxy-Cause: dmFkZTE5CyDgRW6Dz5SH0z/05tnfLLsmFJhoyBJ04rf3hIQL2FbNMizbcTqzrd1Jmaf3yd
    yRGCP6DhJ934ORsBVCz8o+Fds9JatTm9toUZR6QIZ061l8dgT2Jr+WtuHhFc8SE3/FL0mZ
    rDje+SIfhaOMwOoIifD1QTfBzc6rXhtg4ZVnJi3gVp0Di9M2mGrN5Sc75Xm6VlqUNom7+n
    xbMGSEVOeSSIByfI+8N9HPp5AR+3613yukG/uASUpdgEi7WKjUoXtt6YjSJc24WGLR1eco
    H73C0a8EmnijG9VaAKZdFi/4sClHuvKcO91uOQ469PNlqgCJNHgqWA97k77SaCDwIrC3Bl
    JA/QbYAXwK5LpnsrBxBmn037ttDUjQ3blDSao81fDMaqdBbeJVKVW4icqhYyisvWzAqznp
    E38ljBIFIFbPT7DFBF1i6F29Z0BRsbW770jpbiMJG1UJFT6Edto4IxzNhuNvPX2zNzMGxb
    6WrxvM1CsRs/hRnfb2TWBPfcYv88CUJd7kOPh6n6FgoybkRZq4XLoXPKMuChuSmeeP+IFy
    WX6JKNT7KC5rQruTex1HWKjyziEFR21W007wl65DD9JizFY72QyOUHcxfgH0Jz6qJTF8uR
    sn6bEFvIDKAcgveaKUwL5txazMjHTFpJVmirpiH/uB3q+AYlmOxgXrTsRQzw
X-ME-Proxy: <xmx:K04MazOOmCOPzTETMymEAzLism4fjW6brmuIh0_qoVtKcUsQkU1CJA>
    <xmx:K04Mawg-bru2gmxJ5Sj2mlfsKCyhlUvMFekne4wzJtewegcBpeBhnA>
    <xmx:K04Ma15uKYAbEKbEIREMlmuNo2jw9TqtupyU-EgRFlUMkGqOhjIZow>
    <xmx:K04Ma30nARsZ_1KzR2xuQB_9eDcFQ4GFuMp4GEyVUfevuLyR9rZBsA>
    <xmx:K04MawtOtNeXQhkPSckXVECzESSpAHhYKS5MWqEC2KN-zpRhbKzcsgX8>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 63C332F8005A; Sun, 29 Nov 2026 11:09:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARiHGUpj-soV
Date: Sun, 29 Nov 2026 17:08:44 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Lee Jones" <lee@kernel.org>, "Joshua Kinard" <linux@kumba.dev>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Matthias Fuchs" <matthias.fuchs@esd-electronics.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, linux-rtc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Message-Id: <fe5e766a-105d-40e9-b612-4a804f6e03ff@app.fastmail.com>
In-Reply-To: <20261123200012.502284-9-lee@kernel.org>
References: <20261123200012.502284-1-lee@kernel.org>
 <20261123200012.502284-9-lee@kernel.org>
Subject: Re: [PATCH 08/10] rtc: ds1685: check driver data for NULL in
 ds1685_rtc_poweroff()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Lee,

On Mon, Nov 23, 2026, at 20:59, Lee Jones wrote:
> ip32_poweroff() invokes ds1685_rtc_poweroff() with the static
> ip32_rtc_device platform device.  If ds1685_rtc_probe() previously
> failed or the device was unbound, platform_get_drvdata() returns NULL
> even though pdev is non-NULL, causing a NULL pointer dereference at
> rtc->irq_num instead of entering the intended fallback spin loop.
>
> Verify that platform_get_drvdata() is non-NULL alongside pdev before
> dereferencing rtc.
>
> Fixes: aaaf5fbf56f1 ("rtc: add driver for DS1685 family of real time clocks")
> Closes: https://sashiko.dev/#/bug/linux-0a1838c9-65d2-4d1c-bc21-35a6a2582144
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Tested on an SGI O2 (RM5200). With rtc-ds1685 unbound, poweroff -f
without this patch faults in ds1685_rtc_poweroff() on address 0x1c;
with it, the "spinning forever" message is printed instead. With the
driver bound, power-off works as before.

Tested-by: Imre Kaloz <kaloz@kernel.org>


Thanks,
Imre
