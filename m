Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163524;
	b=bGwMjJiSP1CvtjWZj32/xOyXs5eyCA/NNAWpIF01b5Cuqny7Z1Y4dTuECzjo05fdfioO
	 um5J6o5FiiV+U4MBJ6QQ1xMx9lvL15HA0+9zbPSmbN+F1KCPpRiRNS6OiNhQjOv0ld3hF
	 obBAJSfruaF5+gFplUIKScHb73inNxb0KvoTsIOoBff5tZctaM7ItgvKwqBqyc9B4RrBe
	 7OdSBSv9EL9XzxJugnlTg3d7dk+VF7chiplq0J+vMhouj07flQyzD1YqN0K7gyeB/CAkk
	 pPxA4gaj9nP8f2IinZp90k4sUyqF0yHzJMX6bTmC9MbS/8AT8Kv+mqp905wZ5k1ORMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163524;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pE7YX1jm9OiJzm9MhbJs7reTTlzAhEtgQ60Batou284=;
	b=Q9YnFCjAvZ7xa+nFjiMtcVS7mENcr2b/hmw0qcx7zjNCtjlM3jBnMyG6afkfeJkJN8Pw
	 vTyZoryNY2FY93XO9ZLG4DhkDauR/ZBcNMLK27do1dOQ3TbKo2Ttx283WxD0i+ajPlQa4
	 NYCHN0x1Izq1SWxJJgs6h1vFSM+99RFIO1/VIEObR2ojxnd1s8gI6HY0qBff7w6LxfpS7
	 IGBReHuNgdDhd65HKk0SR9bNAWXbkBKwgtyoZTCcKiIPhSQT6VyyKNtFpqpMpIG3lqZGa
	 NeqWodbGHVbgh+N4T08mwsGwokAchLG9R1jKQI8L7iBFwzh2Mrtq4hEA1qOF8gP13Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8nUEebI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 074DF606A322;
	Tue,  1 Dec 2026 22:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8nUEebI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796163523;
	b=PJ5zngtPggNd/AzF11kPu4Wir+vv37lTeSQZjTVSkwLGJEDMTdKJ3oBvv3fIeBnqh7Nm
	 aZMZ6JDe9VPbsBB7OzsI0c9C3WJGpUgrqO3bF1wRqInhxtlsXydw/DehZ4EjICqud46eW
	 bVPPhCE8ui80uY++Ucy4MvSNnfCqHD/4tykwiEF7GJOqZa5/C+OrQ6sweO5XwjpFHhMmj
	 sQzJ5p3LdVSnyx8IalzvuQU4SsGAp/QwUm7IPewS8jEbqtc6Ub3XmE6TIfPe3prbXoQbB
	 8JWwWXPWJ8nt5lk7MohD/lNGuNe2pTG5t0LffgWdgyV/X25fYAgqGcNls2KapqZYcyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163523;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pE7YX1jm9OiJzm9MhbJs7reTTlzAhEtgQ60Batou284=;
	b=SLVx9JM+YE35Rwt9/FskSglv6wPrxgQhsjkmX7Pqejxcl2UKcTopUChzLbawlknfCNi5
	 GFMH6UmCZHzVWp5lUVUeDKDZFdB1Cw8q/qmvhPQJ1xB+8CbgvTS0ye6JotS1CnlYRYExM
	 HoDrFv4q+siK9/jgNPI+BT2U+AOg9TPvCZuZPjRp9MuqQsZuLVmjPdFWHwa4OR0Rzqcge
	 kViF5SAJfKLuWJZ95Ks5qxTx9rEKRXKbFqofb1mtBxNdVyW9jo9LG5Mo6MEf5ad8Pqx4Z
	 aEHFwt208xvpVis1eE9YRKc+wtrwtyxW5bt6jV4dDzbjp8WLdSke27lpoiOGH+Od47A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A6D31F000C1;
	Tue,  1 Dec 2026 22:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163523;
	bh=pE7YX1jm9OiJzm9MhbJs7reTTlzAhEtgQ60Batou284=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T8nUEebIUFFTZQYDbQ4c7SuXKS+DUpU3lGQlAEqMYFRVFJJAfXa2Z5tK3Q0a+EP/r
	 AY0uHNSpaSIr7oarbJV1vQjX80T4uA6lNv9ZPUWU/V1J6FND8xpX/1aUIiRgn2+Eqh
	 nAasZJYprAlP4r2113geVSKk1aP/4gez0LIMOftw49DyUnVhRChqp0NhBiRTa+YUVu
	 L6KYTp8MtHqHD+aMLS5d6SSFvXNxETNzi/ZBqkIVLUFkIXLEF4yW+Y33GfAV+v087/
	 FaPezKMvpiY+tOjTG0Q2MNzpBYRjszoCMsPLNIXFjJ57KP/6Msus2/edlYeLYocXq8
	 Ctif6PbxSLOPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FEF84F10E;
	Tue,  1 Dec 2026 22:18:42 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Subject: [PATCH 0/2] rtc: interface: keep alarmtimer from sleeping through
 a minute alarm
Date: Tue, 01 Dec 2026 22:18:39 +0000
Message-Id: <20261201-b4-rtc-timer-round-down-v1-0-4ac60b362a54@iav.lv>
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
X-B4-Tracking: v=1; b=H4sIAL9HD2sC/x3MPQ6DMAxA4asgz1jChqLSqyAGmrjUA0nl8FMJc
 Xcixm9474AkppLgVRxgsmnSGDKoLMB9xzAJqs8GrrglrgjfDdricNFZDC2uwaOPe0Cm5kFPlnp
 0HeT6Z/LR/33uh/O8AIN4SxZpAAAA
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
 linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1776; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=KDjeuqau/b7CBU//e5WJY+cWqSzuPbYJkmcKMocXdW8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNn87gcqZoXo/L14/kXxd1ujeVO5WJnu2W4xX8Z9a0pk+
 dRJsxlOd5SyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJZFxlZDi67dC0G/seRC/r
 sYra+u3pThMlj8D5Svlv3Qpi+69XXhFgZOh6fDyncP5Ss+WlyT9nJnw4b9Onzqc1aeu86noho/5
 iOWYA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv

On an RTC with minute alarm resolution, the alarm wakes the system up to
59 seconds before the timer is due. Suspending again for the rest of the
interval, as autosleep does, then loses the timer: alarmtimer_suspend()
programs the same minute, the alarm registers keep their value, and the
RTC raises no new alarm.

Patch 1 lets rtc_timer_start() return -ETIME for an expiry that has
already passed, so that alarmtimer_suspend() rejects the suspend as it
means to. Patch 2 rounds the expiry down to the minute, as rtc_set_alarm()
does, so that an expiry in the current minute counts as passed.

This follows Alexandre's reply to Arun's patch for the rtc_set_alarm()
path [1]: never round up, and let the caller handle the error.
alarmtimer_suspend() already handles it, but never got it.

Tested on an ODROID-HC4 with a PCF8563, s2idle, v7.4-rc5, with meson-vrtc
left out so that alarmtimer uses the PCF8563:
- minute alarm wakes early, system goes back to sleep at once: before,
  no wakeup and the timer 105 s late; after, the second suspend is
  rejected and the timer fires on time
- timer in the current minute: suspend rejected, timer on time
- timer in a later minute: wakes at the start of that minute, as before

[1] https://lore.kernel.org/r/20261110-rtc-minute-alarm-v1-1-be9d7c5227a1@gmail.com

---
Igor Velkov (2):
      rtc: interface: let rtc_timer_start() fail for an expired timer
      rtc: interface: round timer alarms down to the minute

 drivers/rtc/interface.c | 38 +++++++++++++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 5 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261201-b4-rtc-timer-round-down-2145182e3ac9

Best regards,
-- 
Igor Velkov <iav@iav.lv>


