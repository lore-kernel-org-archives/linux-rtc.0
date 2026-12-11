Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984959;
	b=nUsoyIyJDsVrtSg73wuPWwk8Ph4vGnmxrhQBRQJa0fRM865aLnANXu9SZvUI856MH9gP
	 ZxRQl7FTd28lRworcpCSpLJpWWux9O3CGIBa7RLlVH7Cz83bO1VsxFl24uIZR/zwJbtWE
	 OCzh/97O8GE4GfNGFdcSnEzjznNMzabqkOduHBNEqn6ufC2vzJ6lVVoSz4glMxidjJqvf
	 07/+QrKidxV8YZg+CFrMHi21+BWWI2IcaPt+U6OJQvRasWGeGk/4UJQmTm8RNuAa+A/lp
	 5n2tdGsFzYESC1P4XPLdDwkvHqkkx6BXjkrCW0fUwjPK8+eG34JpXVuYXbjnPxR8IFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984959;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ftm0FqcQE5AGBHqFAUWSmLLIW6MzNRU2UDYxIsVqAVg=;
	b=W0WlqhMRAiCeWERzoetzMeWiHpplPlPsjZRqkw+HggLQ3WRyiDQUTedYjGq5JZOUzQlm
	 W5G/z7I2LSW8jVYT1pfOX88KHDmlabZIQJdhbJVFTcCa6bztEFcDXy6ZyD/SXtZU+ifDL
	 ZoXE4rXL2z9dOlSDesypURNj2qYxsMLnWxwh1IVH62V7c+90+hQmRpouN5T7C57x90Lok
	 bODEmbOom+w9gheYliT0fXXKvR1hFBWg86SCfd/Tp4SYbKVoT+Q9gpH4l0NmphgOjgPL2
	 qnVKRgh0NBb8PcJvu374wMJ54GJaQD5lHw+RAcFIdUH9QEG/cU74iMnSwZVet3XaJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GbnWlhBS;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95C1606A31D;
	Fri, 11 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E95C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GbnWlhBS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7098ee5c5;
	Fri, 11 Dec 2026 18:29:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: CL Wang <cl634@andestech.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] rtc: atcrtc100: fix probe ordering and alarm work teardown
Date: Fri, 11 Dec 2026 18:29:06 +0800
Message-ID: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-262945@kernel.org>
References: <sashiko-outbox-262945@kernel.org>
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
X-HM-Tid: 0aa264a659b803a1kunm6ca818cfd5945
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0keVhpMTE4fTB1DSxpOTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=GbnWlhBSb55TjLQm4uJlgUTTOSGE2PQX7/bBIAdRGL7hZ1CVmBonn7s6Ja9PauehhnMzmwqA451St075ayRiLBUQA8aOlxjAbaOD0T+RZojSO9OATLBNp4IaOEpmhJqYdOB8p88wJBt8zRu9FvUA01bDx3RdLFn/XV0BhgUJtRU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ftm0FqcQE5AGBHqFAUWSmLLIW6MzNRU2UDYxIsVqAVg=;
	h=date:mime-version:subject:message-id:from;

This series fixes two issues in the atcrtc100 RTC driver's probe and
teardown paths:

1/2 initializes the RTC device, the alarm work and rtc_dev->ops before
the alarm interrupt is requested, so a pending alarm interrupt cannot
schedule uninitialized work or race with the ops assignment.

2/2 registers the alarm work with devm_work_autocancel() so it is
cancelled on teardown instead of running after the device has been
freed.

V1 -> V2: assign rtc_dev->ops before devm_request_irq() as well, and add
2/2 for the teardown issue, as suggested by the sashiko review.

Link: https://lore.kernel.org/r/20261211085006.452223-1-yuanfuxie@stu.pku.edu.cn

Yuanfu Xie (2):
  rtc: atcrtc100: initialize the alarm work and ops before requesting
    the IRQ
  rtc: atcrtc100: cancel the alarm work on teardown

 drivers/rtc/rtc-atcrtc100.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

-- 
2.43.0

