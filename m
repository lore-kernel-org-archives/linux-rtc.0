Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288382;
	b=sghdvQVeQ1hU45yM1XcPoqBV50E5X7bXOTxjTkM4pYxVbOFoBFs2MRMLS3uYvOS4ITYu
	 z6jOYERmsaN/CG2eQxgv8ze8C/wCs497wwILo8v0nKhPW6ckciIuZSKEQdTrXhzEjF25t
	 k7lX2w2q+NJfmFQdRiadJ4hwn/fyPbRUgVN/bNWHyyPBOaWGAzJfsm+szVRqQmmP4/6wT
	 +aBtU6q3RHTXZtK2pCtaLc4ykDPfDW6R+YzLgckKjeCG/Yj2llNY8Ni7aF1xYHuPmKD6e
	 H+U6yvm+m5PMt4uVj7hburOB1U7Yr+bsm9b0tGZIRD5GCJxC7gvWgsm6FhLMxM8V7yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288382;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6fyJky9afdjweNt12rbXZCjPBMeU6d9m1E9fSJUjYI=;
	b=SlQ5eAxHfLEgR9QUcwZteU0jWnPymLM3q2QtF8TXiQFneiaUK+KgfygIpUAs2aka/Rlr
	 w7aqApP/ZVzNryHv6oj2gLYsWEJw2S/o7LGr+Q2+l7N0+8bZce5e1u9bEcQ4KQnMFHHG8
	 aFeEzadLN2n6NNdFS9YKKisqw5kCLucMNqvqCMdH9wmVt16/92a/JydbbgknACC7zYA+G
	 jy7sJVipNr4ePqZOnrFSG2a/7VZKWVyB48bVy1s+nGq+MEIRxiH6GSlFo5VkgZ0a6MXJ9
	 ochyUOKdom8D+D1Hz+uP6y7z461JVCw2M0esaLa3FNB20XlN/5RinBpBMI5VJVblD5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWNlWmuR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802B6606A31D;
	Mon, 14 Dec 2026 22:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWNlWmuR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797288382;
	b=p8V1QweTwer5K+gtSHw2jh55y6868p+Jzwscg/aeZe2ETuCqov+Y+2EhP81cbCM127/b
	 NzzHyEfh+DtwzzhOUb7TQ5YfqfvAUDkzbzDyx/eUjwISUr1jcb2Qtjkszy2kEiWzcb7MF
	 XZPg3VflkW13AIHNB3P/SoL0gCcnCbeTUQ0ulfNUuikzXZydmL6FmPRUgqXtV6ivqnjD0
	 GdPp0PePYiKmNGpGvIxc9a033VTxJazCBCdXYbDAUzh4hOxkk6AcTVJmvsUv+3B9wmU4V
	 s0PW5h/B79tEQ9uxBgl6sbRS8P4vtxj8bJC0cYYAZRZdwUQqLIIKJs2HYHZ9hm2P0Iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797288382;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i6fyJky9afdjweNt12rbXZCjPBMeU6d9m1E9fSJUjYI=;
	b=jeXnbX9hk5alziv4Jfc0njR23ssXb7hLMKDm2npNlTaJDgUxtkQGXxWfWx2Gznk7gMHf
	 JgWqs5i4YAJA77QQvesZVADwn0FdBkC7bIFD0UaleW9Ojkn6VCV95JVBmGrEULWhfLKn/
	 D0p4vLT16S1j6WKl6QaaAaTJd1qpSjuF/8tCiBXXqXk6T6stAFPatfMpHCtzymbvfar+P
	 87T1Aqvp7ksVQ6O2oa9CojgelQmf19UTpvl4i1NcsoesIJ3U625dqTfaz7jAw9YjrCaik
	 jihmOcbd/MTZ9aPyMSmGjXr3VIyK7Wt6WTqHPGK9H+wHJAY6T5QwkOyWnS5Ypm7ewHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B40F1F00936;
	Mon, 14 Dec 2026 22:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288382;
	bh=i6fyJky9afdjweNt12rbXZCjPBMeU6d9m1E9fSJUjYI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oWNlWmuRvLNpw3U/r+/zc9xds7VhoytD/1cI9t+Wk8qqKlw4NUCXyk8FQB+0wfjoG
	 VV1/grlDL41IEYFhq/SNPrycV3JVUyUiW+33gXiWCvJpPw+FJ8cKb7NzOfrApyhs6g
	 XSsEYZ9olYodEOWhioz4om2zHfD6q41JOFA1nOoU1k8vWuWG+C98eZNKRyuzqrzk7j
	 biKgehNHUUVChQEhkakTf77ayqQXDE2WCzzB3FvDcZSVh4/Zhbm5xYv/rFdHOG2gxB
	 1WlJ0PKeaFuAm8LHIf8AChaCE5On+IFUmMOi1o6lOKRSupYQmDR+h6f4pRRSpPGssV
	 Dvf9xj+Ygfwwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C74153D92;
	Mon, 14 Dec 2026 22:46:21 +0000 (UTC)
From: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:46:20 +0300
Subject: [PATCH] rtc: mt6397: Add alarm_irq_enable()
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
Message-Id: <20261215-rtc-mt6397-alarm-off-v1-1-9e06fe9bb62a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTsJLbQGr2JclGGKYwTMtBoTw
 t2psnyL/1dIrMIJLtUKyh9JsswF5lQB3cM8MspQDLa23ljjUDPhlH3TnTE8g064xIiucX3o2Pm
 WCEr6Uo7y/W+vt8Pp3T+Y8u8F27YDJGvjvXgAAAA=
X-Change-ID: 20261215-rtc-mt6397-alarm-off-535ba9e564cc
To: Eddie Huang <eddie.huang@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-rtc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Karp Arabachyan <karpacho8@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797288380; l=2776;
 i=karpacho8@gmail.com; s=20261214; h=from:subject:message-id;
 bh=Ln0nRp769/FJS6tHA1bmtFzIW0sRvby85asT7bAM4s8=;
 b=L5TkBTtTemKvvvvzl0dLc5ZDYtPW4TPMGm5q3jhOq/9gnFt3pGaxOvWIM7M/w3KJ5nr9qxrlz
 BwPRXlT3GtKDKbCK4Dj3cjtBAcC/fRbnLkufA56YTP5q1j36QL5avKQ
X-Developer-Key: i=karpacho8@gmail.com; a=ed25519;
 pk=isAeDsLzAggQuxLMx36bYb1MGG32Hqe0nigmU/noZRY=
X-Endpoint-Received: by B4 Relay for karpacho8@gmail.com/20261214 with
 auth_id=1881
X-Original-From: Karp Arabachyan <karpacho8@gmail.com>
Reply-To: karpacho8@gmail.com
Content-Transfer-Encoding: 7bit

From: Karp Arabachyan <karpacho8@gmail.com>

The driver has no alarm_irq_enable() callback, so the RTC core cannot
disable the alarm: writing 0 to wakealarm, the RTC_AIE_OFF ioctl and
the removal of the last RTC timer all leave the alarm armed in the
PMIC, and a cancelled alarm still fires.

Add the callback. It sets or clears the one-shot alarm interrupt
enable bits and commits them with the write trigger, as
mtk_rtc_set_alarm() does.

Fixes: fc2979118f3f ("rtc: mediatek: Add MT6397 RTC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>
---
Found on a Samsung Galaxy A13 (SM-A137F, MediaTek MT6768 with the
MT6358 PMIC) while adding power-on alarm support for it, by reading the
driver and the RTC core: rtc_alarm_disable() does nothing without this
callback. With the patch, after a wakealarm is set and then cleared
with `echo 0 > /sys/class/rtc/rtc0/wakealarm`, /proc/driver/rtc shows
"alarm_IRQ: no".

Tested on v7.3 on the phone. Rebased onto next-20261214, where it
builds without new warnings with W=1 (arm64) and passes checkpatch
--strict.

How this patch was made: the fix comes from my port of Linux to this
phone, whose code Claude (an AI coding assistant by Anthropic) and I
write together. I decided what to fix and how, and tested the fix on
the phone. The version posted here is Claude's work: Claude brought it
to upstream standards, rebased it onto linux-next, checked the facts
against the driver and the RTC core and wrote this message. I have
read the code and I am responsible for it.
---
 drivers/rtc/rtc-mt6397.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index ab402f9f8..9061b5505 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -238,11 +238,28 @@ static int mtk_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 	return ret;
 }
 
+static int mtk_rtc_alarm_irq_enable(struct device *dev, unsigned int enabled)
+{
+	struct mt6397_rtc *rtc = dev_get_drvdata(dev);
+	int ret;
+
+	mutex_lock(&rtc->lock);
+	ret = regmap_update_bits(rtc->regmap, rtc->addr_base + RTC_IRQ_EN,
+				 RTC_IRQ_EN_ONESHOT_AL,
+				 enabled ? RTC_IRQ_EN_ONESHOT_AL : 0);
+	if (!ret)
+		ret = mtk_rtc_write_trigger(rtc);
+	mutex_unlock(&rtc->lock);
+
+	return ret;
+}
+
 static const struct rtc_class_ops mtk_rtc_ops = {
 	.read_time  = mtk_rtc_read_time,
 	.set_time   = mtk_rtc_set_time,
 	.read_alarm = mtk_rtc_read_alarm,
 	.set_alarm  = mtk_rtc_set_alarm,
+	.alarm_irq_enable = mtk_rtc_alarm_irq_enable,
 };
 
 /*

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-rtc-mt6397-alarm-off-535ba9e564cc

Best regards,
--  
Karp Arabachyan <karpacho8@gmail.com>


