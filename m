Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345447;
	b=vMG17zc3zuOq2OUNaZyglWduMR8RgzrJEhiYbMM3QfSQ8FWq/X3P79QyQiegiz8Tm2tR
	 ykjOS1t+6UR7Zk1GgnZ3Rf5uxB1zCNBVQ379VR3EmPPjMkl0A4s7vPagl0kcjvsUAvbbx
	 9IvHUAhQIIq5uOWs+QsBzzSyaNL3h+f7FB1GBqwizaaet5vibhVhyBZn50H4nfBYbTlNT
	 2KkDkDyTCraJPOvt8EAYxyLXkNyPeoz1ebjltsbtD5eCxj+BWbTTC4DmYtFMkPl6iAZiX
	 oHjeUqnRl/eixN9zUFjNMXQGa/Ib91yrSVB5uLHAb3Ce7vuCj+w+mudeKFyhQPTbaww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345447;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cn/A6SqdhQe4JhKzOFRDuN3cEovq4CdqBZ6MJAZDbCs=;
	b=aqGNDUFgFuIGE4xCm8qZtDSB+YxFgJUs3xqKDq1dJaUYHj8E+1rBHm8xMj+5pigE9ZWC
	 jp5NwXWon4SDsSR0/h/Uor2D3wQuqe/Aaiqda+Bovwjs9YwfkyOC8+O9qWUrU7Plej2lY
	 rrG+HjD8nJEgBvaFWgTP/CYIUhlH/0vJfrXZNW6e79Lal/KbDSorZfkwWJEEFGTaBe5B2
	 8xFXmuEhz3/H4kStnup+vBHB6oSPScrLxIzkaMYeoVsTI/5n8OVhzMhm7aoW/yBohzhDN
	 GZ4PD0eVMAM/LLWWMkDT3+wTbwOVkyr9g66B2//DWKhihSUPf8LXFyNeThhhilWbnYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0rjnc8m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA29606A33A;
	Sun, 27 Dec 2026 04:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0rjnc8m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA301F000DA;
	Sun, 27 Dec 2026 04:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345447;
	bh=cn/A6SqdhQe4JhKzOFRDuN3cEovq4CdqBZ6MJAZDbCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0rjnc8m5p/uwzh3ttnRSu33NtSziz64LYBsANFofoENAgBdz9TF1jZFocQV/i7rx
	 n2PARVJ2l1EU1tEWCyGDg1SlOhne1O/Kxoe5/SL3Gd3tsk8MzwlIPIaaBXRA7prE5a
	 LexynXTRAPOHW98/Id0dfv9Men/2RYpO9qZ6np/48HxJ8AR05DwmRYnk39f8j2A6Am
	 INvRoOxV+Ec74VscGxF9oxhL609ZxO0RUzY7+XdmvIzNHXU2IbTIKzUckj2hd/KiLc
	 zANOYnaGzygHAH5ZE68ymLn4Ze1s4FEQVMudiR2HFsmJXs0rHb+MXOQrV+CEJIrk8D
	 bj0XnfW6zClsg==
Message-ID: <sashiko-outbox-289397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 00/48] mfd: qcom-spmi-pmic: Describe SPMI PMICs with
 a single DT node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, linux-rtc@vger.kernel.org, linux-usb@vger.kernel.org, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:24:06 +0000

Sashiko has finished reviewing this 48-patch series:

- Patches 1, 8, 10, 12, 13, 15, 17-25, 27-29, 33, 34, and 38-47: no
  issues found.
- Patch 2 ("dt-bindings: leds: leds-qcom-lpg: Allow using NVMEM..."): 2
  potential issues (2 Low)
- Patch 3 ("dt-bindings: mfd: qcom,spmi-pmic: Describe PMICs as..."): 5
  potential issues (5 Low)
- Patch 4 ("driver core: platform: Prefer IRQ resources if the O..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("driver core: platform: Add platform_get_match_data()"): 1
  potential issue (1 Medium)
- Patch 6 ("of: device: Do not report a modalias for nodes witho..."): 4
  potential issues (2 High, 1 Medium, 1 Low)
- Patch 7 ("mfd: core: Allow cells to share the OF node of the p..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 9 ("nvmem: core: Add a way to get the device and the off..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 11 ("nvmem: qcom-spmi-sdam: Add a function to control the..."):
  1 potential issue (1 Low)
- Patch 14 ("thermal: qcom: temp-alarm: Support devices created b..."):
  1 potential issue (1 Low)
- Patch 16 ("pinctrl: qcom: spmi-gpio: Support devices created by..."):
  1 potential issue (1 Medium)
- Patch 26 ("leds: rgb: leds-qcom-lpg: Support SDAM described by..."): 1
  potential issue (1 Medium)
- Patch 30 ("mfd: qcom-pm8008: Fix temperature alarm"): 1 potential
  issue (1 Low)
- Patch 31 ("mfd: qcom-spmi-pmic: Support PMICs described by a si..."):
  7 potential issues (4 Medium, 3 Low)
- Patch 32 ("mfd: qcom-spmi-pmic: Describe PM8150B functions"): 1
  potential issue (1 Medium)
- Patch 35 ("mfd: qcom-spmi-pmic: Describe PM8916 functions"): 1
  potential issue (1 Medium)
- Patch 36 ("mfd: qcom-spmi-pmic: Describe PM7250B functions"): 1
  potential issue (1 Medium)
- Patch 37 ("mfd: qcom-spmi-pmic: Describe PM7325 functions"): 1
  potential issue (1 High)
- Patch 48 ("arm64: dts: qcom: apq8016-sbc: Switch to the new PM8..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2-7, 9,
11, 14, 16, 26, 30-32, 35-37, and 48.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com
