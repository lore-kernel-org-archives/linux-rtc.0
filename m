Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798904113;
	b=fht7rkOqanY3SK7m4WberHpCTU6jqtIzzys1/BiMHa159AC9RMooiQMzmMV8pDt9l7x2
	 WzFozGH8gD6wQBhOlmJd5wCKx600y4b1YqbPQXFbqGxOIXTCWpvc/OZpX7fZALjC/xMw5
	 ybzNAa+caCCJUYq5sDEYK38guOvGZZ79mpSA5JHcg/8TDk3KdAeMnCCUH4wB0kGNOco+j
	 nzmC4ywwmiXpXojYI5Bf4FL36206xIKWJ294jwxTHmg0Kbrwk6+dQ3z1h4ey9fdl+A0AM
	 JlC4Q8altYxTFc8RFRD4t+SwF/R7+hPmVECIj54HFftM8JvAV7q91z5vdgUms5ZBmXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904113;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vmU/qrzbP7nyM+1CVCjbNMFHeOBgWDVJpYPM5QQPFCU=;
	b=H7PPqRdCZfvsQuTS6R/dwS1Xn2Oq8ZX2SD/tnoCTDXodxhPvS9InI+SvJvu6QLXITWIP
	 rKx8YGXTl6Asby7di0PAlOFQZePfBBV/OJpz7JzSQSYkZPw0maTH+Gxac7ki4z9If2Qmm
	 gBIiB2bf1Zxq82W7nOJdqT+Uba+Y/flAjemJoyJC5myUpb5jBrskwNcL2+0hqnf6Pb3uC
	 aVbm/GMfquKkLhz8PWjCY0Y36i/rRlyn23cfIZYTiThc41a4RmFOem6BYajXIpseybbWw
	 ltZo6lDFw83PwXlGj37tpgQQOUGY9FUWiNgABVToQkUBNT5FchTAglxRk91o/n3TRQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7Qizy0a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9838606A31F;
	Sat,  2 Jan 2027 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7Qizy0a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798904113;
	b=ll6L9Z6p1Mc9PGb0LIMzx4rqW2UBhXU4cPkzKK3Rj6Sga4j0+J5xITjbQFXMhwEolwDB
	 2sF6qFoqsXW/7pMqVe/3ooZle4mb1Lp5pVr5rXka8wENay+Yo/LAzX3PIDL+0g9o4jwY0
	 F4Yknl8ZYuB4NnChfT70qEJFLllCALS9WoBBpIbFSL6uFcsnySYsmJn1Vscj39v7/k2GF
	 svnqUarKfcR/qhHN/CjkwYvTxnVfk5VfGZrBPTcFytdDPNfaP4CcU9B6N78NiH7SzYKrH
	 G44cGcXiT35Zj96ISiupQUww6DNtu9j85xeXlQgcw21f9XSjmkk7mDaSP9A71rB7wXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798904113;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vmU/qrzbP7nyM+1CVCjbNMFHeOBgWDVJpYPM5QQPFCU=;
	b=KeXmybkOXfFrFoIF8A+GW2UUfnsA0OKDZ2aGEffEiKaMOQFJkn9QJzu8nr2HqxeFAeTT
	 Lhtr6Cwt2Hl1RbvoC6mtX/JIP6uedKViTDKskaVgGKMDjKDe3CXzWWjgnOPyfuCFSBs8O
	 YrHPUI4pfOgsd6Ze+o0ETRDWz0QrYxECTslbw1fGHbISFa5Pk5Lw1Yzsz24W0O0rqyLmI
	 mi7Iu6hbD+/u4t6VXTXTilNe7/mYKUMlUfVBRdMzh2Q5GIWWjwvaKAokNS0HLL0a70+my
	 GcXfTm9IAUrQldcGeLNAyvAx8Z4+mSOGk0fCkhN1CSksCFF/Tb9jfGEcPAkyNr8kbuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25CE71F000C4;
	Sat,  2 Jan 2027 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798904113;
	bh=vmU/qrzbP7nyM+1CVCjbNMFHeOBgWDVJpYPM5QQPFCU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=k7Qizy0aoKi65LfXfqun/HnnIqgYivpyKJd5jDvOHE+LzhY34Qe60MNSE04SEIbmb
	 Z9cfjCt4BY624YOIKYK7endH1cwe9Jkt3owp3x4+luI1Bgg+MjmpwFRjeeu/NOkmBZ
	 860eqJTxjf5oLc5ywWHUQlaGyHkIdSuI23Mo9MjsH0wAR55yC0fCvNXn7GDAVSzJXQ
	 WIxrGaFuyDj3djCBvvB4SCy7Mv+bYYBw5S2a9E1qAaS9iFvJ/Pbi/AD4/JUnGOTjTv
	 nyCJPqsEEuvYBKjywWuJuZDhnHDnEKg1YgFalwVrbLMwIn7rGUnGRUzOzHHSD0YxF2
	 XmzZXYY2eey+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78ADB595FC;
	Sat,  2 Jan 2027 15:35:12 +0000 (UTC)
From: Daniel Nagy via B4 Relay <devnull+andy1210.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 16:35:12 +0100
Subject: [PATCH v2] rtc: interface: Release the wakeup source when reading
 the time fails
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
Message-Id: <20270102-rtc-wakeup-source-v2-1-48d79ad8f9c0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAC8ZOWsC/yXMQQ6CQAxG4auQrm0yNKLRqxgXMPOj1QRIy6gJ4
 e6MuvwW7y3kMIXTuVrI8FLXcSiQXUXx3g43sKZikiDHUAdhmyO/2yfyxD5mi+D6EJo+dXucJFH
 pJkOvn9/zcv3bc/dAnL8jWtcN3JX9N3UAAAA=
X-Change-ID: 20270102-rtc-wakeup-source-1605fdb4e92d
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org, Daniel Nagy <info@danielnagy.dev>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798904111; l=2498;
 i=andy1210@gmail.com; s=openduo20270102; h=from:subject:message-id;
 bh=mfo+znbIHMprBPPW/KrGVLFIub2J6FGDXn03zyo9Q5Q=;
 b=mwThRdz+MVEcIvfI5tOGoGTcf5jzRR8hKzwEvEdMUG2d6rf3pcNOGkDKiAjBkck30s0BQiedX
 ZGRhcKIhB6FBOqhTrn0x7nQ1/412x0c4DFVCcwNLkJ2SAr1jWj3IpeZ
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

On a Microsoft Surface Duo 2 the EFI RTC holds no valid date after boot, so
reading it fails. With CONFIG_RTC_SYSTOHC the kernel tries to set it once
the system time is synchronized. From then on the wakeup source of rtc-efi
stayed active, which blocks every read of /sys/power/wakeup_count, so that
a user space suspend daemon could not use it.

Release the wakeup source on that path, too, but only while the RTC is
registered: afterwards its parent may be freed. rtc->ops is cleared under
ops_lock when the RTC is unregistered, and the lock is held here.

The bug was found and the fix was written with the help of Claude, an AI
coding assistant.

Fixes: e8ba8a2bc4f6 ("rtc: check if __rtc_read_time was successful in rtc_timer_do_work()")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Nagy <info@danielnagy.dev>
---
Changes in v2:
- Only call pm_relax() while the RTC is registered: its parent may be freed
  afterwards (found by the Sashiko AI review).
- Describe more exactly when the read fails on the Surface Duo 2.
- Link to v1: https://lore.kernel.org/r/20270102-rtc-wakeup-source-v1-1-5810fef407c1@gmail.com

Tested on a Microsoft Surface Duo 2 with v7.3.4: 50 RTC_SET_TIME calls on
the EFI RTC, whose time cannot be read, and the wakeup source was released
each time. The case of an unregistered RTC is from reading the code, it was
not reproduced. On linux-next this is build-tested only.
---
 drivers/rtc/interface.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/rtc/interface.c b/drivers/rtc/interface.c
index 96626f806..79987efa8 100644
--- a/drivers/rtc/interface.c
+++ b/drivers/rtc/interface.c
@@ -980,6 +980,12 @@ void rtc_timer_do_work(struct work_struct *work)
 again:
 	err = __rtc_read_time(rtc, &tm);
 	if (err) {
+		/*
+		 * The callers' pm_stay_awake() must not be left active. Without
+		 * ops the RTC is unregistered and its parent may be gone.
+		 */
+		if (rtc->ops)
+			pm_relax(rtc->dev.parent);
 		mutex_unlock(&rtc->ops_lock);
 		return;
 	}

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270102-rtc-wakeup-source-1605fdb4e92d

Best regards,
--  
Daniel Nagy <andy1210@gmail.com>


