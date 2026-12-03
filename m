Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276211;
	b=oOKGnD5fgOH6JA9+4Hru8IkJcsXYhJBJypNw/Kzv/SZPYMdIfagzRZ3s16tysJauWVlY
	 6JdMiY+9igVIG3hlQSMGgekHU51rMbAestsuHmlPdmJgMroaDP8BVunISmkIQi9nRtni/
	 xHUyXhekucqCEq1dABQA62QqvzTwbNM9+xyZS1Swcrs1vtL37g4WhxU4AvDBgNvmNhuwt
	 tvvMcSUGeDoAAH9DPIzzjkF2h+hKbJWADaD7EqFzClrgXvO2mKoRnlH5tgLqpiSrjbw1b
	 WvEe01vIoKhWha1wM8gWA+ztY5GYw4aqYhqbntS17fLH0tNRNdStmVNSRAdwCDmR5Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
	b=ZN//vuXtv3zjeIvzcPL3ynS4W8lHTDFr22RYQrH90RpKNYUONlfXlLJv89+vwVDOXxyg
	 ISASjKJ5cPHUkvhFn6VyTXSSXwAvrpH84tEghIjFzp5wUbN4V3D5HKcb0wYPDzLZMGWBn
	 S2N4ugciOBG4E/3PnatduFd7TjH83bM66jfBOFMgIsEva28mBevWDhwOOI64Ymmm1gpK0
	 C5IgD1UIzbab9dX1GTXDAAcgBC0zj0rFSJWMoMeGOqlgOw4eTDLLPwQSCPL+8oEivel9k
	 DRqVxFEP2m9eK89b8i/AW9CivvgHBTx3RTPcYtPAw6VFl5/+ihH4Hhot2s6UAv4bWbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E138606A32D
	for <linux-rtc@vger.kernel.org>; Thu,  3 Dec 2026 05:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E138606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q2hePNUn
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db3a48dc6so16947713d50.3
        for <linux-rtc@vger.kernel.org>; Wed, 02 Dec 2026 21:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796276210; cv=none;
        d=google.com; s=arc-20260327;
        b=Mx4usJFT0qYcXJJCWeLyiUP0Hf/HfyJrvhQvA5Fw5g1/lb7eYlhgIYJjnRJWimmmkU
         dfawwK9eN8Zp17mG2Nec2nVWKBRjxDHCGxiOopEOA5IqRsOauL4MjgsFRkKlW8EnyvFY
         cadFuG9Oi2kffKprwDpcbqsYmofmQeu0DvG5mnCjn5QEJXgZM+higHzMrb2GnNl5dGQ3
         EhC3BDYKufFpI6ZevZQ5J7ylNI7z0i/t115vy81XcT+ow3Cy8H7Al4tbVsVbt7/VSvXn
         qvbLS8jCWbYa+LrIgm8GgK0Ea3IP3dhJmISHcFVZ+tP66Nxp9b9mJ/+vGpOih46ijKAZ
         7nJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        fh=imJkwfSQ9EuxUrDso50dXGZWL6k7JO56HC3BKm/1SFs=;
        b=EauAHlcutIx3Al9dNfm4VgOgKjJeKC5OSVTY8mCfcR6OUrvXOhIy9ASA2awyw58Hvm
         pTmtk4Xk4V5B50BB3PLhLmd8KVfj5KvyvT9a6zGWyx/HFChalGuH6GhTQiEjcn6xdz2T
         12jaXJgm63E4QnpSb7BwXiTbrP7rT1Aw9B8HP2NflISVbykT8ovlnYPtwrGVhOjnLbVZ
         8eq5uW8q6L3+qdUuARf5n3ksZvHuj5aasVUpu5LfPCVggsdy5kItZeUwD2KcgmX92DZm
         rZTOD+m4XrfO9Ts/5P3Ruq4iVTThnR+2pnJNFbbHfu61Crff8jv9SBkI050ZoTikWWTA
         /eeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796276210; x=1796881010; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=Q2hePNUngD4zsP3KXs+RBRINYOEvt31N/R/q/00A7Wda8/JKQBiGqGK/Fdw03Rmauw
         OkXpHPTpU6qtKYB4HE4SEWBndPs5Mkm5bGOA06x54KQOWk+Dw40QGfzHxawslayL0yZ8
         vhXFab/SQrP/3sOKvdcH15XsmVUx/lzYIE+Jov1gkRZrsq9M/p2MIg8QUebNa9purJqX
         E4N7BwrZae0Ywx/FeKj0uBMRG+3CDz4gExSZGdQKS4aGljRd6Us03P9OvH1DN5QrQqSx
         n4/Aa0df5l0K0qgHh2f9SSuY79aqgLndlPxplnWCQvgfnBpuYuISFgFVDt2o+dC7MnqR
         3fMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276210; x=1796881010;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=InNj0I6gy+olBIy5N8Gpb2f74cVYCFC+DoWKAzOCT0Y=;
        b=Bfh0KbxfuFpBqVgP46rqZ7Xx/3RILSXo0b6C4eFZoL7wzrcx3UCOXP6F5SkVwjbQ2i
         oV/mds5NTS92xExcuN+9WE1m7zcYBRCuC74sL5F1iZ1BeVaxcpWlp/HicrbHCC4nLHX/
         6nKAWbEUAslkM1TV/ns2oq3P5zav1u49z06/P/4V7AMg2+coVWoNKtgR8fUmP/+bMoQR
         SHQgt56JufVzlfgiEx9N8QcxwYbi38PJ+fGEGUf1TGSVDtJFWIr5lvZmVX+9Sy3bJRKL
         NOYVpyMaO/7kt9GsTvWDXa26SFExzvFI5HpYB/t7160QiJEI0pAFcqH42Iv72qc6tfz2
         CenA==
X-Gm-Message-State: APuU4Z9W49NSUuEduSYZ8bX84+WGaj1+Wq+rRl3ACHeM2bfWuLA4GqV1
	bQqH5tyN50n/2v7sBuhACKVGSx6VzTuzz/nIV4oAkFZ+X3iMZNi3u6+GNanrz+NYxT2f1Hj5QWR
	NtEPynaWuy6OWpHXGGhxHdRrMt9i8moeZtV/WMNgN
X-Gm-Gg: AZFdTZfjrUmqogmXOo8XAVQunc+UNrFvAXsEi5nxcjs/fMo1yq349sE6sDKIt0Gr9Lp
	TRxjBnBeQ13o0ZsDntmQTZGwaF23v2T3aiLE0FqtqHpeTwQxRYlDevoOihpMTlA617X7j7MWgAF
	g8TTvIJkaJuYW6gA4Rw2V3UjCAI/V58DfDQbOQTmvc7jFmDlwvxfj0tQZBcUif8E49zZXgNi2N7
	RpDWBlaYE8sXinD7LQtU7SLn3FnDeHzUV0CfVc+xubvZOxJI0JhWVPnqpw8VUOGA+PdoYsFenXJ
	WIGfh2EoZsoK/BknqRAF/38KPlMuJGyonoSmmi1RXacYg6p48RnmRUSNb7QymTgoAWy3MbUdKva
	mV5OxCXSCpLH08H9/es3rx2IOQaLJOzM2dTc1pOsxUbY2n9A286YHTZTeKRvJVAXUyRuGyvW5fe
	Fq4bFBjp5r7pOE9u+wOnuDwEkJ7VMho4jcx8Z3OQEtJRy82bCj39b9nVRz3ewRhv/tH9C2
X-Received: by 2002:a05:690e:12c6:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-67df44b9cbemr17601758d50.138.1796276209824; Wed, 02 Dec 2026
 21:36:49 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 21:36:49 -0800
In-Reply-To: <20261110105158.975652-1-wakel@google.com>
References: <20261105030834.3318480-1-wakel@google.com> <20261110105158.975652-1-wakel@google.com>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Wake Liu <wakel@google.com>
Date: Wed, 2 Dec 2026 21:36:49 -0800
X-Gm-Features: Aa3M54pxEhfR8UKOVRU5r8g4X80sxNfktKngXJIyQlnZCCnxtA8GCI7X97rW50o
Message-ID: <CAOcRiAHYYtYXE=PD9NMfFdOiD6a8ay71jE1NdJbRV-nyUy6cxQ@mail.gmail.com>
Subject: Re: [PATCH v3] selftests: rtc: Support harness test filtering and arguments
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-rtc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alexandre, Shuah,

Gentle ping on this v3 patch. It carries Alexandre's Acked-by and passed
Sashiko review without issues.

Could this be queued for rtc-next, or taken via the kselftest tree if
preferred?

Thanks,
Wake
