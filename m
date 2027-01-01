Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790054;
	b=fN42lZeclTaKSSYPlVhKTVCmiAfDaOuH5E/sHEOjkVJh1MpH5HX+Bp7jEA0s0102ZNyF
	 lOdClY0u5nl2f2L2XXa5OoRGIFasjidr5xg6pAntz5I2ij4qIQ32AJCkreQTed7BMCmeD
	 kWr3GQzSpp4WopooMukN5XHbnrLDVcttr4QO6s/CVfvmBf2qgcTfcgFut7Rcal/wXbWRM
	 LqlTECKJR5srIDdf6ThrmXu1CUEmfY0oBn0cMjRs5UF+m5UC4LLXuDsuPaY1IFDhmmSsV
	 Z/gd4ua+uerVUw2rhrVuylikrbZUMcWE8ns2OMtzIn0wgop3BwLsrB5G8HJMAYaegNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=69Vzi9qmIdvAiPnVRNaaXS8HWe1CjyBmUXEvWBtvtw8=;
	b=bgXbpAZKojFNrRPrwHXo8xOSoXcEPY3kr0rdrs/bBdSRX0z3IBTMYK5SsVERVdJpoU/m
	 PPmQ/JukR7+VuEbq/9CVgEZsYT3U7DzIxu+2FGW6GD8IANGlXuHJM+hKOTje99Fl6snV4
	 KGFrrxZbVA97CZy3b6I+GKGPpYBVqT1VPjZh4Q8El5hDs+cNyU5ebBmHcjjz8/Qa+dQnR
	 zYJXzwyCmDsOsn8qBziM/6n/55wbAJIVaHcArkgahFOUtIxUuXibKiiTIbXLN8nEtW23A
	 KrfFAzoPPLG6dBjG965xYSI4vDhgPGoMpb05FtuxWCbDDicaOHifrMO4FzwIHcQduIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNH6crb2;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2EF606A31F
	for <linux-rtc@vger.kernel.org>; Fri,  1 Jan 2027 07:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNH6crb2
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so72139541fa.0
        for <linux-rtc@vger.kernel.org>; Thu, 31 Dec 2026 23:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790052; x=1799394852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=69Vzi9qmIdvAiPnVRNaaXS8HWe1CjyBmUXEvWBtvtw8=;
        b=DNH6crb2dxOHV41hSASfrTYgfOS2VfVVjssCPFQOlmdVPQvPSAajHHl1Fz1COBFoSA
         ImaSLGBk84d4SIqNyh5hjkbwjzl/inVwc1EYOPG0mQB7j0fViqemr1U/fgKZFe+MPGYW
         rHFIAbDGjjM8846IZ7v0XSlCESE2IZxEZUtzguvNtUolciRt/pS/uhmvkUmjZCE+JJjz
         wgeBYs3kI3C7hvYq/JPwVoNkPumrqvKhJPLsRXt75Okvee+4esdvNIGXubAtglh5+udq
         T6Bbs+I65S9S22sG3/3iVaL1EdrW7BEp8tc2q5EiPA+RF4Hmb1rtfByaA7QQ+XVbb9UP
         md5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790052; x=1799394852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69Vzi9qmIdvAiPnVRNaaXS8HWe1CjyBmUXEvWBtvtw8=;
        b=WMO5mJozj4ACHbhZ8BpMt2xdzX+2Cl9aEzYhyGlhtoqqMnujH2rpDZ8gYDj9a8NFov
         ZCqaBS1btmgee8V0AET6cutiJzH2MytK8NFw0xrrb9iSB5lAOpIlwAiPQQr3TTedFTKq
         BJq+kCftvDdhZ9/Y3dsMHRFzz1ilQwkWXomuc6dZ2MgM+vsJZ8d8AsXMrzTEPB+/koMB
         vXcyehwephVVvwG/1LT0rY+hGLNoQEUsBUfNmQyUWBDOxOYvnvw8bWwZCgSQMvZVtNGa
         cApFn4wAz84XEEBXqd3IjGakj0i1lGuYlrJ2oqbmC7yIiNVtN8WtM5pHWe5E4gNwjSMw
         Xebw==
X-Gm-Message-State: AB4q+uG0VqZoyzU8IR8E7Y8NZy7ASRgTCZfEdC3LCU9KKRHMUV7ZBKAC
	0SQXWnCox6KiOS8wJ+oWYhtPSrzuMDKyTwGpVw9SwLU3jfIQ5+UEep92q/iyq7vpQvMxUA==
X-Gm-Gg: AZFdTZchYAfU2fumUmn3LfqryleIZwYus0UihsO36qi8Zd064tM2xEueePo8ETNUfrO
	LafAFcSdHnhcoC24yLOKYuPDJqXSNb4GD6wEwfr1NzHmUMawE2Fs2PbpmO72iNHhaSF2qankfs+
	DcnJQSWOkZdirrAtYpQZGhk1z9AmA97QFdv595diSQsNKXbEiy43glLWQIlS4RkyvHd4klejw1V
	a5SrrvU08+/LiItTw2r6BBcmz0fikhsI4n2OGM9CmTNsQIQJvdeHqto/RtlswKfYpey/U/L4Zip
	OStk/aUIMn80jIvLJ4lrN0npIgvcb4TbWMitwkYy6HvMjqHWEn+2dtIsTin4zbSVoq1vrMVf8uR
	/XHTLdbAUHHts0V22BgtlQqhPfEpt+EtNMmbRAmF9hu09iEymRGp0ujd8HXsJJYi5PWPtwD+OkI
	VzLc98kNVOWaWl9SAc0XmnnUrxd+9uXi7EEqlXhGpPoUzTdIM/URtwpYjMK9gg+AYJVFu2x1aTT
	lKD/P7fKz2sDnFtZfTq89iHkzPx1BWJTvUFlpnM2IyI/xNVSjsznN+tv7AfTmGMM3BswIpbTISc
	I0VLBaxWDwmPx7TYv7ep91X/v3i1m7UV4rc4WcW8TFTwu1TAFjA=
X-Received: by 2002:a05:651c:b23:b0:3ac:4b79:573b with SMTP id 38308e7fff4ca-3c2556c811fmr56426781fa.13.1798790051901;
        Thu, 31 Dec 2026 23:54:11 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:54:11 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org,
	Biwen Li <biwen.li@nxp.com>
Subject: [PATCH 0/2] rtc: pcf85363: bound calendar writes and recover STOP on errors
Date: Fri,  1 Jan 2027 11:45:53 +0400
Message-Id: <20270101074555.66-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

PCF85363/PCF85263 set_time() writes an uninitialized byte into Alarm 1
and can leave STOP set after a failed transfer. Patch 1 bounds the
calendar write; patch 2 attempts to restore the prior STOP state on error.

ARM64 RTC objects and an enabled board DTB compiled. QEMU/KUnit compared
the original code, patch 1 alone and both patches on a synthetic bus; no
physical RTC, alarm or TS input was tested.
AI helped review and draft the changes.
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


