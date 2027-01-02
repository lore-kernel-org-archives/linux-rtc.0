Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798901738;
	b=AcBdudkspGmZe5TmbMKVMuyBqE+7wl6rN39crS/FJXX1V1KWT/W/Vlq4d4A10Uw7F0Sd
	 3GD3QCQv7Jbmp+2PPzgPwmwnMczG4mgKfY/mmfYFitiPtiA+b99m4VUC1aelnvAEmJMLa
	 xlhtFTT0CxG0QGzpk1C0wU7lpJGabtK9qpZd/Xo3fi6vQYU7MCb8EVLtcvIN6nfgAVX2u
	 KP7Ps6PssgmCYnGmy+bMcbUDhv+BUrppCTtIiqcdy3cS3jPws4JscCOY+t0eoF8HUqomI
	 u2scuy+XuB5DbWdqmlLqW/BiYBZhXgRx4Ds7SOoiqDD+XvLeRo5BPEw4yNw2AcucPJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901738;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=88/2hcP5vwzdzOreSTVz74m6eeBbzxFmLZJ/+FXkroo=;
	b=VaJicS1n+PJqgzNwWD/kzwnTdjVb4fdp8zcJagm1/AAzPo9hrDfS7RxoZYckth9aiD8o
	 x6+lfqyH4i9a1p41fxuAOmPmwPhY1c2Xv33eDv5BLpx2yHaJSjEup8eEK80VV6b6CYq4G
	 NbPxQaXM8hZxfEM0tatMQU3gfjFdOCwA99fHqiXLvM2JQ6TGG1BWul313iBxf5vWcoiMK
	 CCulN3xC/W6TY+f4kIjiT4n3Y5h5JVfzdlrLtIgeTOV8Ph4n6VqxRLxXXEHSR9DpcMKJt
	 RRGen6oDA/iUF0sbsz8U5kDG+Ki5/7l3h0nego4kESWjYjZ0fugiMNfig3KcFEoU7aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMczB4oR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636A6606A31F;
	Sat,  2 Jan 2027 14:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMczB4oR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798901738;
	b=m/DFDKNGbcF5dQYJF6qICEqVtnU8TPJtp6mOYOuZdSjKGtyZq5w+BB//IqsOBPoa6fOM
	 +v8Z9l/N7qh1AMsVuBTJBX0ofthdtaYX3RQLfu061yEqYFA4aeSBb5FUjmjilrATKjxw5
	 AkZPphrgfbIhFJhD8ZlAnLDB4eZeLUDqxZUXHV2W/I5p/V+VsL2ifq7Y2fV34zMCFcEUx
	 /Esnv3U8bYbo9hJsQHsW/dsA3ISFP1TCCb0Kp1rYVa51Cpo4atqmhHuKqYmDqpFGz74qT
	 WTmLp3NUoaCOfKkawkPrqHr7fPEfcpihb7Dm6F3m2rkiexuA6m8nFXH7aWlY4wen0Gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798901738;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=88/2hcP5vwzdzOreSTVz74m6eeBbzxFmLZJ/+FXkroo=;
	b=OMUKtz7kERK/XVxU8RvCIaIX40jr0YiIC90mi2LJulVr4YEXUpbAYKEMghUyJ+9vWrpK
	 mzcPR2o9FjEuL9p4Yvf6GDNe3A2Xz8Lzni/2mPmz115WeIKIptAhYgbR0cJOFivHLuuTT
	 BKewJLdBfQgoGUoXp97wks1bKNE4vRaM3aBo5OezhoK5VSogK2ROGQZ7LFiNBUCZP3Ovv
	 7QRdoqKnYLGDT3ElahqmbR0cT+0ExP9EveWvYzoHsjsOMKJPpPp6esKWRQy4T9rLAZFeN
	 wreif2kKDTG56UGWL9cjt4xzsnbWtMrqmN4kl/kMUoQSizzitIdLi44pVpjie4o8oxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 869521F000C4;
	Sat,  2 Jan 2027 14:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901737;
	bh=88/2hcP5vwzdzOreSTVz74m6eeBbzxFmLZJ/+FXkroo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SMczB4oRSHu8S4HeduUhdhTJwjCpnzvIQb0oDfcWEiO3+IrhIKWGWOoLcuUFQYY8B
	 kI6HSpECUI+G6PADIPNPxnWvTED0aNgPQ1eyhvGkIkDdp/qqpbI9PaqJ5wPImca87V
	 yyZLChs67J0pUmlEBtDOt0iq5BdVy3Du9X2o/K+VFEZMpRB/lTUM7R6etUB+yNEnVM
	 ikp1TcHSeODsYNwsVzlRH2K5hZs7Q6i7/TwnZ8KQSZnnIPJi1En1l4jw4tb9EaIZwy
	 ImqAO48xJyCfAuLUFQj0JPTikvlah9eEAa7eNH3EjlhZukEfUkgEnhR+BuJCgRniG2
	 tkX2OYruFQHEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 19E75595E0;
	Sat,  2 Jan 2027 14:55:37 +0000 (UTC)
From: Daniel Nagy via B4 Relay <devnull+andy1210.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:55:37 +0100
Subject: [PATCH] rtc: interface: Release the wakeup source when reading the
 time fails
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOgPOWsC/yXMQQ6CMBBG4auQWTtJ2ygGr2JcQPuDgwmQGaomh
 Ltbdfkt3tvIoAKjS7WR4ikm81TgDxXFezsNYEnFFFw4O+8C6xr51T6QF7Y5awT72p361B3RhES
 lWxS9vH/P6+1vy92IuH5HtO8f97uvxXUAAAA=
X-Change-ID: 20270102-rtc-wakeup-source-1605fdb4e92d
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, Daniel Nagy <info@danielnagy.dev>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798901736; l=1628;
 i=andy1210@gmail.com; s=openduo20270102; h=from:subject:message-id;
 bh=0RFiu0KoxfoqRe0jRWE5mihIzQg7TAAmpLOjLyMMXVg=;
 b=7VC/8hONfrhUv8r7/FkFLyxXd1ijdA9AgRdng/fmNkL07M9S8nwNDhGOuKp1HzFgNp48aOSph
 fTwiAX4izuZDY5xV9VT9rsXbSIWeaFs2efkYhfH2WMGnxASrKIQnolg
X-Developer-Key: i=andy1210@gmail.com; a=ed25519;
 pk=/BLXJ/3rm31bumQicp0btL7AGbOzYt8CW9yJEr7e+J4=
X-Endpoint-Received: by B4 Relay for andy1210@gmail.com/openduo20270102
 with auth_id=2098
X-Original-From: Daniel Nagy <andy1210@gmail.com>
Reply-To: andy1210@gmail.com

From: Daniel Nagy <info@danielnagy.dev>

rtc_set_time(), rtc_update_irq() and rtc_timer_enqueue() take the wakeup
source of the RTC with pm_stay_awake() and leave it to rtc_timer_do_work()
to release it at its end. When reading the time fails there, the function
returns early and the wakeup source stays active.

On a Microsoft Surface Duo 2 the firmware returns an error for the time of
the EFI RTC. The wakeup source of rtc-efi was then active from boot on,
which blocks every read of /sys/power/wakeup_count, so that a user space
suspend daemon could not use it.

Release the wakeup source on that path, too.

The bug was found and the fix was written with the help of Claude, an AI
coding assistant.

Fixes: e8ba8a2bc4f6 ("rtc: check if __rtc_read_time was successful in rtc_timer_do_work()")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Nagy <info@danielnagy.dev>
---
Tested on a Microsoft Surface Duo 2 with v7.3.4. On linux-next this is
build-tested only.
---
 drivers/rtc/interface.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
index 96626f806..59fbbafb0 100644
--- a/drivers/rtc/interface.c
+++ b/drivers/rtc/interface.c
@@ -980,6 +980,8 @@ void rtc_timer_do_work(struct work_struct *work)
 again:
 	err = __rtc_read_time(rtc, &tm);
 	if (err) {
+		/* the callers' pm_stay_awake() must not be left active */
+		pm_relax(rtc->dev.parent);
 		mutex_unlock(&rtc->ops_lock);
 		return;
 	}

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-rtc-wakeup-source-1605fdb4e92d

Best regards,
--  
Daniel Nagy <andy1210@gmail.com>


