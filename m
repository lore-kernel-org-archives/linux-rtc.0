Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338884;
	b=0LC4rBE5J2vxZoYOM9pdKJPRJOgSj9CVWEi57InLzEPoXoenelHlxegVJ3u+/CXwMsGQ
	 D+R5O5vAJ1OOjjf2N9lveqkaV0JR6BeYZFo60WehehZ7hl/55jGe78rr0iLA6Kyb14vw9
	 sXs+ssEuBGZVlKGApEj9M7JApNXvkypfrZ9lvblpRMWIi6liUwpKjXFl1S9wTub4WQ0rc
	 spfTt3/A7lGI9Ab8okkdbm97H1JLwDrTQQstO9JhHbNRdgQFqhY49bHQtTsLN0Xj8EiCJ
	 x2Bp4eiLpzgJf+mN8wOYx5E/qbvwwd2wjZQC0QIKBj2SCrVm/mDBbR1rZlZfFLZv8DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338884;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=anUrXfUUuN5+c/N5ZkjsGzFs17ki/3rhd4+dugTGkfA=;
	b=jA15vgP9pc8Nh8kxaJutpVK3rN0xKsoJ78u4/GnIRHrls02YnWsi3vbEY6Ls1bOBqTCf
	 wPiUsD26+VQm6w4ni9mHAZi3ZVi5SyKmdpk7mfeJ6N/MbUQX4y6P/jzMS/iktWsAkqt2j
	 WYUhwOrYWGR1GseydbzoDTFTVgivPOqrC+4ZbWydqN+Ugzp8T9lfXmKeJp4ZBPzKJW/Fp
	 D49+U8+YblfL/UlRJCbuy5PsyJOh3zT1WbNNFtWHQxSoTPYT3VY/MBdYcPkQYgj6wIooC
	 13AD/R2w5zVmQhJlpPRD55S1KIzjth7QvDi+VgvvbnRyLx+8X4CwJt6RnwuDlnIoC8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9BYojIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65128606A31D;
	Tue, 15 Dec 2026 12:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9BYojIg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338884;
	b=E3rBTwiGiD+XBFHETWU4qPqxJWDHbz/4fhKIEW7GVVwnMhkY2WBiUcvTbIlUoz3kyoGY
	 fU1hfZ6rBmTSpoFNAh8HO6qV8xB3hgqyiqaMLOl87rzEm2J9WJPxocQs6O3Qd8X+j5EQg
	 u44t0tWtZHkMOaRuisnpmSUbz2qmzOkX3plY4ZcbipqM+p2hVv6lJ0Nd5a3l7RA7Lsc6r
	 SS7STLiKcLtWd0qo3Q/BmhGDcGvEByIiF5tUzPtAx8mpGhtb+QJXJDn1S+zaSgPtDUxhK
	 nWX1N3ePjW0aYmG6GydviYMzvRmKd+EmjTXQE2o55BAdqfVji5cQ/pTXLb2ngh58eJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=anUrXfUUuN5+c/N5ZkjsGzFs17ki/3rhd4+dugTGkfA=;
	b=vJqGwTm2yaSBzv0NYbpowTEpZ7arWOOflZgCfLj+86T5D8jm0jFystTpKZIpZ2s5F7L8
	 v7+7RNQTRbF/dCS6TKJFnHoTFBW5syErpjNizYURlw17WrkiNM+LustETxNUqBZcPvUTT
	 5xXuM9YvoyFZVr4S3i2JdfaXEhZeuriCyKCOlMCMAVuztR0s9QLvwplGcHTfCeA1b0xTW
	 Zg/Fj8T8s/dk/wW8Qjgi0QkPic6RpLjkMkMf0snxfx+QzEFMVCIMW4e0OnvTdlMioZWh6
	 R3/6hHZk9pSyKfGMl44a5cIorXP7pbukOOFjig7B/GBUeD22FJYKBe/qd4GTenPaHGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89E4F1F00936;
	Tue, 15 Dec 2026 12:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338883;
	bh=anUrXfUUuN5+c/N5ZkjsGzFs17ki/3rhd4+dugTGkfA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=i9BYojIgjSRgxNKsiBEr5AO52Xn850YVzGFOomPYmvdCP9c5ZQznfEqRaglOD/ukk
	 rw0cCiOqBl656J0nT2NwjpGqMN/hBdGqshnxsku513Mbgk3i07s0ZoIII4sPGIX8Dw
	 TbES7GzV5l6NxvPILEneMm++ertwvEAn9niW8tFaFafyAPH3EAs2/ThcDbjABOMWOy
	 sLInL/k+DJvJaPPjskOOK+e2zUDF3zBnJCQ4o82wbpyB4qqjHzDw5qAinfJlodG1RF
	 uskA9tY3EkOKHC4Bw9tRcBwhrKbfuX5DW1nddFw2emHPblGetJttRR1pbQSabSJaFf
	 N80heHU2yOvbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FC2354133;
	Tue, 15 Dec 2026 12:48:03 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:03 +0900
Subject: [PATCH] rtc: mt2712: Fix year read back from 2028 onwards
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
Message-Id: <20261215-rtc-mt2712-year-v1-1-358af570a67d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm1iK4OBqxgXMHS0JvykMxoI4
 e4OuvwW720QxVQiNMUGJh+NOo0ZdCrAP9vxIah9NvCZK2JyaMnjkPhKjKu0hqGsXH0JNTkWyNV
 sEnT5HW/3v+O7e4lPxwb2/Qu4ulk2cwAAAA==
X-Change-ID: 20261215-rtc-mt2712-year-f46593f9152e
To: Eddie Huang <eddie.huang@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338883; l=2098;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=T8YIw63+X8kE3bIiN0sy6tlaU7k4p/a2Qg9O4+h/z6o=;
 b=Ag2/b805JB+97pWhv5HAyFpGPSh7u8RKfCGVNjf2PB+TYdZiqAGAbKRCTziQpEPfwaVy+pKwx
 Ax7be1SIftzAoaJvVebVm/uTBsZyyGx3/bpV9m5oFg0/l0EayrBQJOE
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

The year registers hold the number of years since 2000 in 7 bits. Both
readers add 100 before applying the mask instead of after it, so the sum
wraps once the register value reaches 28.

For 2028 to 2097, tm_year ends up between 0 and 69. rtc_valid_tm()
rejects that, so the time cannot be read. For 2098 to 2127, tm_year ends
up between 70 and 99, and a wrong date from 1970 to 1999 is returned as
valid.

Mask the register value first and add the offset afterwards.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: 64823360a829 ("rtc: add support for the MediaTek MT2712 RTC")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/rtc/rtc-mt2712.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-mt2712.c b/drivers/rtc/rtc-mt2712.c
index 2dbd51a00..85021a843 100644
--- a/drivers/rtc/rtc-mt2712.c
+++ b/drivers/rtc/rtc-mt2712.c
@@ -148,8 +148,8 @@ static void __mt2712_rtc_read_time(struct mt2712_rtc *mt2712_rtc,
 			& MT2712_DOM_MASK;
 	tm->tm_mon  = (mt2712_readl(mt2712_rtc, MT2712_TC_MTH) - 1)
 			& MT2712_MTH_MASK;
-	tm->tm_year = (mt2712_readl(mt2712_rtc, MT2712_TC_YEA) + 100)
-			& MT2712_YEA_MASK;
+	tm->tm_year = (mt2712_readl(mt2712_rtc, MT2712_TC_YEA)
+			& MT2712_YEA_MASK) + 100;
 
 	*sec = mt2712_readl(mt2712_rtc, MT2712_TC_SEC) & MT2712_SEC_MASK;
 }
@@ -205,8 +205,8 @@ static int mt2712_rtc_read_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	tm->tm_mday = mt2712_readl(mt2712_rtc, MT2712_AL_DOM) & MT2712_DOM_MASK;
 	tm->tm_mon  = (mt2712_readl(mt2712_rtc, MT2712_AL_MTH) - 1)
 		      & MT2712_MTH_MASK;
-	tm->tm_year = (mt2712_readl(mt2712_rtc, MT2712_AL_YEA) + 100)
-		      & MT2712_YEA_MASK;
+	tm->tm_year = (mt2712_readl(mt2712_rtc, MT2712_AL_YEA)
+		      & MT2712_YEA_MASK) + 100;
 
 	return 0;
 }

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-rtc-mt2712-year-f46593f9152e

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


