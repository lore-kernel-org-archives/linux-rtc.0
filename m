Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694193;
	b=PD5VTi++SaDy4ns3Divh5xMWy5PfgnOsCD6sgL3ClrN7kHLq7YTnV0qynnTADhpBKF57
	 Mw4SjP2K8cotUzrVBvJJmOj2c/GRk4l6C76BssFldXiOGoqDLRJpgAlB+Kuj3lKA3ND4c
	 HBn/GgjTm6rWhXv5FvM4mLddciJoxyjtTFshP04ZU4fMLtJtuLOrLecGdjKxf7oM04puS
	 R5BoMfmRM7nGzN0SeFl5M2Pblw+S+1Vrwi+Ql8IVDiCU/8gsU1rl4iFXAGThkO0+3ob8D
	 j235swcBqEvO3i0LJnIUvHikl2YL+PKPPy3tbAOAozBAFK0YqEtDfCEFmWfE5Wgia5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694193;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QbqKDKGiH+HVMGU0F2wqGqFecpiblqtW3dERKulqlhI=;
	b=M07wvks8JCZj/oS1p6Xc3FohqyzBZBIl8/LYFjhtm3gEnsHvNl5/IP68bzr9i4Kw589W
	 vnOGTfiunDclNiZc6si79BFXpg0z2fR8rqudrojma5O+zPiLP/0AJAukInlVArBY2oh2f
	 t0Jsa0bJa+jbeLjuEC+Nk1jsRnHZODxZHPNXcZcQ4dEL788ydj7u1N8UoucgU5Ipg3+V+
	 su0OhiJSVMMBeOryCcK2fcj1VO9GWcwymxW32F5+iUy0cjawp/+SqFHgmSwQqMT3atl98
	 sZj9cJ9bQYzwrng4rhN0JiMB94iWxGPUARMndu3/TT8wxdVc2tw4BlfRzMifHVEit3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e9etVdnd;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCB8606A32D;
	Tue,  8 Dec 2026 01:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DCB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=e9etVdnd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Qb
	qKDKGiH+HVMGU0F2wqGqFecpiblqtW3dERKulqlhI=; b=e9etVdndb+6I1hfOFY
	sCOkDWfDZqaI2bHgBfYRrCJh7mPNtQio1ObPlhW7f7xx0B4eybUBoiMdmP+sufvX
	IgNzDcv28ACU+DjahipR8bgD9uta3A/bx2nyQVco1ldGRjRWVJVNZZSz48ILYEcn
	/7o5K4v8qzHtnHWEk/fBoQc4w=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnj0+FYBdr80uKMw--.10310S4;
	Tue, 08 Dec 2026 09:42:45 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH v2 2/3] rtc: rx8010: report minute alarm resolution
Date: Tue,  8 Dec 2026 09:42:26 +0800
Message-Id: <20261208014227.3891-3-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208014227.3891-1-n482525715@163.com>
References: <20261208014227.3891-1-n482525715@163.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnj0+FYBdr80uKMw--.10310S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7tr4UJr18uryDXw1ruF1UGFg_yoW8CFW8pa
	13Aryqkr4kKr1Sqan3KrW7WFW5A3Z7Aay7GF1rC3yFvF1rJ34kAr93KF4IkF47GrW8KF9I
	9F12qa9akFWDuFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhmiNUUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC-BXdQGsXYJW0MQAA34

The RX8010 alarm only compares minutes, hours and the day, and
rx8010_set_alarm() drops tm_sec. Without RTC_FEATURE_ALARM_RES_MINUTE
the RTC core keeps the exact sub-minute expiry time of the alarm timer.

Take an alarm requested for 10:00:30 at 10:00:20. The driver programs
10:00 on tm_mday, which has already started, so the hardware alarm
will not match until the same day next month. Even for a future minute
such as 10:01:30, the hardware alarm fires at 10:01:00 before the core
timer expires; the core then re-arms 10:01 after that minute has
started, so no further hardware alarm interrupt is generated. Today
this is masked while the system is running only because enabling the
alarm also mistakenly enables the 1 Hz update interrupt (UIE), which
is removed in the following patch.

Set RTC_FEATURE_ALARM_RES_MINUTE before removing UIE from the alarm
path so that rtc_set_alarm() rounds the expiry down to the minute and
the core detects an alarm minute that has already passed, as is done
for other RTCs with minute alarm resolution such as rtc-pcf8563 and
rtc-rx8025.

Signed-off-by: niu xiaolong <n482525715@163.com>
---
v2:
- Move before the UIE fix to preserve bisectability for sub-minute alarms.
- Fix monthly wrap description (same day next month, not next day) and
  clarify how UIE previously masked it.

 drivers/rtc/rtc-rx8010.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/rtc/rtc-rx8010.c b/drivers/rtc/rtc-rx8010.c
index 019c8d73a..5901fdbf3 100644
--- a/drivers/rtc/rtc-rx8010.c
+++ b/drivers/rtc/rtc-rx8010.c
@@ -410,6 +410,7 @@ static int rx8010_probe(struct i2c_client *client)
 	}
 
 	rx8010->rtc->ops = &rx8010_rtc_ops;
+	set_bit(RTC_FEATURE_ALARM_RES_MINUTE, rx8010->rtc->features);
 	rx8010->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
 	rx8010->rtc->range_max = RTC_TIMESTAMP_END_2099;
 
-- 
2.34.1

