Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052052;
	b=qDsQjdt5JPNe/jS7//HNOcWgazbJfPmat9Tf8ZCHkqic6NezdIrQ1LzjzPLs01/HyOnj
	 ZpMbj5jz+yxG0U1hwPVU68Q19v9ya8LPgqDWN3jIucTMTvogKvPaBfqfSeStPl/44u8VY
	 JOy7DA5SwnOxdDQuE5yI2keeDV+YL6ZkveuoG8FWvQq+LUWIwRWCxYlWCpkUXy3cez4M4
	 d3qmaM2VLvrfy+v0AeyJd/WRm3UytKGHOUbpDLs/7nnA1Y9JO16FN4tun1d8HaPZoVYlC
	 7UMlok1wrLIXyjmJMVuU89qiwen52wJAedrfUEMefTPtITH0VjgLKKIiIMhbxNr+brA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=WrYWFLJA/7Kna3DPZ4bxql/9l9HgJTLfuRVvAyRXluo=;
	b=EEmfQGep4AEP18BPFEyOCQmCm4uFdA9I2qM9A62C8kUKFbMSR66ll37EvW6rro02KYP1
	 w48aOeaLNrudcOjT9p9DqBfXd+9n+7d0Fwqfc6P4eGl5c9pp8IDKtTGs1XGPdUBdZoiPO
	 6wmU7HOxl44rse1H+2joN1PQfxGFm65cqsaDvTDiET1DmZ/ZBmwCc2mHcGGeJ98NNteFd
	 tU7KKtLrDMTTqTbmHe4jOwrY9mcgBjcU6HSKHHKPB9tpcKwcmMx4OWPwQfYwZzIXjQW3d
	 pj9Ro5P5SB8rexsD6mvCrUn+EGp76f4Q3z2JzvqGboNU2dEi2tCJq+GPBW1NWzXK7pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwJ2qkKb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67415606A31A
	for <linux-rtc@vger.kernel.org>; Sat, 12 Dec 2026 05:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67415606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwJ2qkKb
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1986913a12.2
        for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 21:07:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797052050; cv=none;
        d=google.com; s=arc-20260327;
        b=oiwYIy8JZsNOVF9RGrmUjGohGeH9ix1TuwTuzmMdMaAgf89pPjibEocNEqN7vf/yN9
         v9kLjVmYcl7UasBEVjuVLc0Gs1dEnluL+optTcOQ5G18fz+irJppOzLKFYA6WbtSBZIY
         fVmTT6Ctps5j8HUdp+oo1pInLOjgJqIPjdr0TWeCq9DaTmEdiS3H5M69un/ALI+Pk67l
         KrokoXtIygMaZbV5D94TsUzOZunCq0BoVKdcjhBXt+luHhcN5Ii97ZQ++zxqNJPFM+Hp
         gARAEPM8c8sgZOtnDA3N0IFNeDIxO5ayhU4MEyebw+LeJ8EinIbs78fJVHrQgtrkBGKY
         A8Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=WrYWFLJA/7Kna3DPZ4bxql/9l9HgJTLfuRVvAyRXluo=;
        fh=ozc3MlGMwTWaSG2rso4qF41Np4PYRK/wupXZhk576ik=;
        b=gcYiaVkKbK5je61uoav0VDQj3vUivYMyRpYgZJHW1jVTfU031jgJlAj1rwuRS7Pv/a
         ZqpQwuZYrOInK+eTTRPMGBN+rMeeR1LyzULDlOHqYdJTYDnMRz9rdUG5TrHa4JJyRFNG
         1rjhADztRKok72ZvtmmUfbWrQNtfT1ZJNkFqmjxvupuS9NAZHQ1aHX1z7aS6DBzIr+9D
         TXXgzb47Vwca695SgEPgBeP6+oKGiv1Lzh1IkQv1Ic3TwlbkBJw4O0K5fAdplpj0xB9u
         Xa/QN92PlIuxzS7bxwsPUZs3Txs4BUXEad+fclPfTZz4QJjPiABTGG/FL1pQHHbm6BdW
         k4Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052050; x=1797656850; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WrYWFLJA/7Kna3DPZ4bxql/9l9HgJTLfuRVvAyRXluo=;
        b=BwJ2qkKbfNOP9cpocKsQzTGnYXYURS7EIy0AiAB615ar67Fj54cbGQQPRNdkz9cLnb
         BVpucwn5f6UoWoHfe14D83ZiuVW1duoEj9mkcQ3F8l8czM/hMFF8ysuiuDEd7R3XJz9P
         g6wRddQiaIpuVpgKBLVs2vl8abNkhGYu3VaOnxZE0QNUkHKPc/0mDnH3M/jii4dJ/VdP
         9FQgz1h8oV7n3eqnCrYv4CnC431mXORGnaqmFX2txedhTLVC949ypgGuJGgIoJb2uB8U
         pM9SUy+c/y0+xa4lyqZcDETmt37AUmRjSjnroFLOtRA+rp8W/ReUxg73IQW9+X9tiIPu
         xsyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052050; x=1797656850;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WrYWFLJA/7Kna3DPZ4bxql/9l9HgJTLfuRVvAyRXluo=;
        b=Xq7w5QTJSEMN0kJjP5xFToXYPhfecYN6qXO8v2Tr4WDGWSXmFEGjjlfMo5NbS3bb8I
         ye1L0VWtacwyGRkLBYv7TJ0x8vNs+bwxLz4KIkrGEohCk3xiX+hIHqc6dKDzFGz6/5tt
         XvPTAJDvbdgbQq3hnfKqEJT/LfbCgOvXJmPcUh6lcLStsOxPtHRCeEFmiJb9vARndV+G
         mIXsq613i+/7b3zJBqStu174fqHlGSgVATIZ0ZSQgdg1mJXjiES9Cl4X4LprmSDxzrse
         rr9N9q+ZvJrrLTyDpfirqS0jggM2cR+lXP1juIpdFdbEaLBDV5npsLq3Xru154t7eptP
         95/w==
X-Gm-Message-State: AB4q+uFTAurZIB7TQj8oEU35byKEPiDDfu5v93F6ehSev+6jrT9tyey6
	9AR5lT8KfovMUdhAlV+jkcZJOWsc80xr8pJbzrXLD1noCUOkqiB749M642+ef8feV86S0fBJ4bf
	pUCQVWVXZANqkZFmCUiw0Ee6FMRSfyHolZccgrTbfUw==
X-Gm-Gg: AZFdTZcuBMnUZmcb+05yK3oc4UAKT7c+QtnBxhzsU7a0o8bINpFubF1U+GRLh4eQHcz
	pZGFOxsBtrcdkFfj2avifIO2VBaneoUeu8Den6doc+fZ517XJ48MW9stMGzPQl7Y3ZLySRt9sdn
	4ieGZ1GWAvOvnfz8jwy41k1DSsj9DdsYVFA1puXljjuhDyKXoh3QubO0UMS+CcdXvwF4HzvXvu1
	gvH7BKetGblwc9NAQrVYev4rpkEHdhlwKyu202hHMrey8SVSXiSNEk7+S+TjpJ9B7wKnh8YoTn7
	RqYxlRr1pSpMKS4qq6bygqaN1XEEW94ecKpdpd/n22c09i/WLOa/kki+XKryQpkIpG3yYeDylxL
	BCdMLskHMCmVp1XwWKAnZ69DULlOoyzb8fjlwWq7I0UNsbqmPNpSCH7slCiko55qWXihQYz/iRu
	pHOQG683BfGXvDudXAixe13i3gogvPhCxcoCbaWosgQVW3lE/P
X-Received: by 2002:a05:6402:210b:b0:6c2:8ab6:600d with SMTP id
 4fb4d7f45d1cf-6c28ab6617dmr1512729a12.24.1797052050426; Fri, 11 Dec 2026
 21:07:30 -0800 (PST)
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 12 Dec 2026 14:07:19 +0900
X-Gm-Features: Aa3M54r-dQ0djbG5dPMDJSWuunQbtKKd-RUG9eX3m858DoWvU7DzdxFXQ5B897A
Message-ID: <CAMrKeeGJiMY4FJ7md8_YTgt=NQN-3767tMYfJEiPBPWop2hwmQ@mail.gmail.com>
Subject: [PATCH] rtc: optee: Sign-extend the 32-bit calibration offset
To: clement.leger@linux.dev, alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

PTA_CMD_RTC_GET_OFFSET returns a signed 32-bit value. The RTC PTA
passes its bit pattern through a uint32_t and the TEE client
receives it in a u64. Assigning that directly to a 64-bit long
turns a negative offset into a large positive one. For example,
0xfffffe0c is reported as 4294966796 instead of -500 ppb.

Cast the returned value to s32 before widening it to long.

Coevon helped locate the offset callback. Codex assisted with
checking the PTA interface, the fix, test and commit message.

Fixes: 81c2f059ab90 ("rtc: optee: add RTC driver for OP-TEE RTC PTA")
---
An isolated Clang test used a 64-bit destination to model Linux
LP64. All 13 values passed, including zero-extended and sign-extended
encodings of negative offsets. No kernel or hardware test was run.

PTA implementation:
https://github.com/OP-TEE/optee_os/blob/master/core/pta/rtc.c#L116-L135

 drivers/rtc/rtc-optee.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-optee.c b/drivers/rtc/rtc-optee.c
index 256f60f1800a..45fbab4fe4a0 100644
--- a/drivers/rtc/rtc-optee.c
+++ b/drivers/rtc/rtc-optee.c
@@ -244,7 +244,7 @@ static int optee_rtc_readoffset(struct device
*dev, long *offset)
        if (ret < 0 || inv_arg.ret != 0)
                return ret ? ret : -EPROTO;

-       *offset = param[0].u.value.a;
+       *offset = (s32)param[0].u.value.a;

        return 0;
 }
