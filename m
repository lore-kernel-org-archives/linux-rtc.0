Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832347;
	b=yjxAoubWrzWL1inb0KBIfVV2VVO+WMuTyz5JUGWFJidqtrX7HHLDL2Dycw6QzIX4Emyw
	 chqwpVUBR3LwjwfWVnKiKTZwnB4yf3rW+9vjBOZ11sglwnT5BpLQ225ts1oLu37yU7ZdM
	 OMr72w1/fZGxEBOkAPtsMA4DFXEX2fPBTFBsVmO0mgbHWcp/BtPOQCEoYoOXn13xn3FC3
	 Ryj3eJ5Nv0KrqE85ZjucsXq0KiMng6BvRXCmjM4TQBryZnTCJkuo1FZg//IinXl08UO8n
	 YMMgLAS4QPRsGh55lp4yLt401WDQ0F/+EOC2vQfZfBvjHH7hXmMu8hToxTp3CJdKClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832347;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=1NTgmrWrcSLwpahF2W1CDza7Aln9wxp9qL8r5mVY0o0=;
	b=rks5zpKQ5FfGaw7rOigxNpqeVLZ0OHZNXfVd5CaMfL6Ow/ZLPPStiPqWgOqrSX86nV0K
	 IixbqUg8gkUESF/01JbE2qU2bvwLhZ4LP4UwKJdz46m6Z31XywI8EHm4vtyjnO5WwSbY1
	 wVHJmCktdrL1678bX0OkmgKJ+p5w/gC8GFNZyhzmqi0MD+zgXledyy86jdXhF0fo9eTtV
	 0Ty4hKPyDn5HXufdK45QHth88tvMOowIQnOJzAVPPbCY1y8baiP6X/NR2JhixKw0X/nQL
	 LGH1Q08L4dLDGG4O/tEslcetUPpcOjIkpK0DrTYlULnG2Sr0WQWrUkKGOVWEiEFqPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="DZF54/e7";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EC6606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 19:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DZF54/e7
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4E039C63443
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 19:38:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2CA29608D0;
	Fri,  1 Jan 2027 19:38:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 47D0B11550051;
	Fri, 01 Jan 2027 20:38:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798832337; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=1NTgmrWrcSLwpahF2W1CDza7Aln9wxp9qL8r5mVY0o0=;
	b=DZF54/e7w6/soB00timx+tpmjHJZmT7xfdzjskyecr+UJAUbHyjsuKSSC6bIpB+NEctQAu
	RDf5v4SKD+YVNB5OvMgT4kVdD5SxwEBljuMKHK+TW8QRWt+yeSilsrUS+6sCCQ6F272Kgt
	2F8Mi6whkzLDZVcwzAeL7UOrXwhMIqL+2yRT/MO1gKWm7uVs87dwxohzk97PnSQfGdZ/xG
	zN//mP7kSV33GI8BKkfpMpwWKr/kuv62H3cz1wSzR95BPF9vvHXCY1ZakwMsSVAjKaoefB
	d6uyWn6+pT9QlOSNSq81sssXOW1AuvKmxjkC1r437ZhDrfa7cgz0+c/UVSXvCg==
Date: Fri, 1 Jan 2027 20:38:56 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: linux-rtc@vger.kernel.org
Subject: Re: [PATCH 0/5] rtc: recover running state after failed time writes
Message-ID: <2027010119385614850bd9@mail.local>
References: <20270101074555.7-1-liu1298662399@gmail.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101074555.7-1-liu1298662399@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On 01/01/2027 11:45:50+0400, Jiawen Liu wrote:
> These five drivers stop the RTC before writing the calendar. If the write
> fails, a clock that was running can remain stopped. Each patch attempts
> to restart it only if it was running before the call. A partial write
> can still leave mixed calendar values, and recovery itself can fail.
> 

If the write failed, the time may be incorrect and the counter should
stay stopped to indicate this so any read should fail, what makes you
think this should be otherwise?

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
