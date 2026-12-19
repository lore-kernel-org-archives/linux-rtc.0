Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667853;
	b=VlM4iUg0srogYgB+m5ndeR6jqCjnT3FCs0srTQC4mxxZlxrlKLf6LFr6I4N4mTHnfvGG
	 sxGNpo36I5VoNO09cn7emM3WUV3uyHcz+WqxTsusIhGJr5aDJMFrfqCyEddQZ5M+nS9/F
	 C7J2vOMUNI2zmhbbl6UPqSmZOGU2YCHTuwdZ6j2IQ9I1LVS6mebLrjWHGADiNQ4A4nypV
	 N5lHPivVbH+JTR1J1LoxYOZs6KpQ3RNNZT8vGMrTkwVCxZltshnyRBNLfmCsCKJoSwhdK
	 zbzkF6KHekK8PATK7D2Zgn7x65pxl2J5UcyLMBATUz07yRgsy0DbbYsc3dJZTBGWRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667853;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PAQy2yaLgaXFtmRQ1qT/o3iH4ST36i99lp1LnbmGh/o=;
	b=JckHPae4d7UED4gAscTP9xiq4hzcnyz8rPQZ+prwCotvwjqMqb/o2hud0x34zbXIOG7Q
	 +1xe2hkku85qHxwUZQbRvgK/6jH9rgA8/tGevTw4cAvYoqGsN6wBo9JOJvpbkD1I+RmUT
	 e1On7RZONuZ/E/4b3FTE/w3DtjX6r1cmxBFVHdO0Dpj/SjVHr7D5+Ki5qKdfPjADG5ENv
	 ZxIAn3wZgy0NOHspFA++BLTGmz/IAb0Fy/Ep+feKIVjh5gu1oMbGXP1/ivCPAhOoh5AJ2
	 PFE6omXUMppeXocfzYb5PG85KIoFPUnfqolm60R8GQrxBBoDK75nkFWEtxyhnvqLsGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="XAZ/62R4";
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D19606A32F;
	Sat, 19 Dec 2026 08:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D19606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XAZ/62R4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797667842; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PAQy2yaLgaXFtmRQ1qT/o3iH4ST36i99lp1LnbmGh/o=;
	b=XAZ/62R4MdRIYw9kkCnbscLcrLI9SfYXxq0iSt+FTdi8vPGgqLmghScbYBhAy95ETro7j38x3n5Qt1sj5otKkfcjKyCNd54bEJac9j1YCrElIdN/0UjvNuj3+k8zPQrM+QjE8txdq7Y2z550uFtiIc/xKiPBzz8VU4xUW2hNnjs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07460329|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00621734-0.000825365-0.992957;FP=17242236458204277910|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kRZvYS1_1797667840;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRZvYS1_1797667840 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 16:10:41 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Biwen Li <biwen.li@nxp.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rtc: fsl-ftm-alarm: do not program an alarm that is already due
Date: Sat, 19 Dec 2026 16:10:40 +0800
Message-ID: <20261219081040.1241964-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

ftm_rtc_set_alarm() converts the alarm time into a counter value and uses
it minus one as the modulo of the FTM counter:

    cycle = (alm_time - ktime_get_real_seconds()) * rtc->alarm_freq;
    if (cycle > MAX_COUNT_VAL) {
            pr_err("Out of alarm range {0~262} seconds.\n");
            return -ERANGE;
    }
    ...
    rtc_writel(rtc, FTM_MOD, cycle - 1);

An alarm time that is not in the future is rejected before this function
is called, but the alarm time can still be equal to the current second
here: the check is done first, and the second can tick before the time is
read again.  In that case cycle is zero, which passes the range check, and
is written out as the modulo minus one, that is 0xffffffff: the counter
then runs to its maximum, and the interrupt arrives about 262 seconds
later instead of immediately.

Return -ETIME when cycle is zero, as the core does for an alarm that has
already expired, and keep it from being programmed.  Also say 1~262 in the
range message, since zero is no longer accepted.

Fixes: 7b0b551dbc1e ("rtc: fsl-ftm-alarm: add FTM alarm driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/rtc/rtc-fsl-ftm-alarm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-fsl-ftm-alarm.c b/drivers/rtc/rtc-fsl-ftm-alarm.c
index dcb7ef663a78..afa79038d982 100644
--- a/drivers/rtc/rtc-fsl-ftm-alarm.c
+++ b/drivers/rtc/rtc-fsl-ftm-alarm.c
@@ -211,8 +211,11 @@ static int ftm_rtc_set_alarm(struct device *dev, struct rtc_wkalrm *alm)
 
 	ftm_clean_alarm(rtc);
 	cycle = (alm_time - ktime_get_real_seconds()) * rtc->alarm_freq;
+	if (!cycle)
+		return -ETIME;
+
 	if (cycle > MAX_COUNT_VAL) {
-		pr_err("Out of alarm range {0~262} seconds.\n");
+		pr_err("Out of alarm range {1~262} seconds.\n");
 		return -ERANGE;
 	}
 
-- 
2.50.1

