Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562599;
	b=BwT80z5RFboEe+Et+hQGY3jQN7OPPWXSUVX+QJ9GepOuLZNS5cVmyOHkdQVNNjVxy54a
	 6wqpnD/B5Ge/C39cecLXNuu9O8AZUxKSTGZ+eSPBjiMlhHY6rloDYlP4UdUblCWfilj0f
	 RpBIl5Y4Up2MgCDr38idZWUoVRhm9uoz86HZ2VvKK0YulPlUsyKXUoxJIrtB2JHyaJH2S
	 Q2ucKfdA35avoDXGEd7FToT7p7FVbviWFP3RN3oTPgkLJQkt9ya4ZcOugBnxqPFGmdIJM
	 E/I0K0jBwD0zrnLmQznej+ZRKb1N7WsMIn6XU7wg+Qpa2C8fSkU88CxUqE4KCxzLm1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2ousyi92JblK4C3iCeOGd5+P7zMuIp8dS8N81bekbqE=;
	b=kKv/JsP5VnqaJXSHuiBsHMSdmLIGXjPONdC1sj3/nhE68i1Mlmid+uJoswtu96TfchHr
	 TdamIkSKL/ocqhqqQOo4EwkHkcNHJLp/A20FgTvDHTGlpCx56zfTYZc6TFX7hczAbaCqz
	 2Hh5wTxjWloePejD+yzOjtzZh3HRqkixTUZDfwvgc0AhxfUiOdfh6Nf5eW0Qj7rRq3tmI
	 7XrdmbGcnkkilZpIc4ARTV9dOg33SnvJ2CHvh2Wz6zGPZamFEsFgNQshYkrDe87Jm+dRB
	 4V+6em66LHzMvr1J+zSU4EGhCUWqi+tBTrJnhawoKM85pugDu3Bi0I3lIDD8RXERZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdZiI9wQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6126606A693;
	Tue, 29 Dec 2026 16:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdZiI9wQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189571F000DA;
	Tue, 29 Dec 2026 16:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562599;
	bh=2ousyi92JblK4C3iCeOGd5+P7zMuIp8dS8N81bekbqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bdZiI9wQFIS3b3O+cDACu9JmjDvnxlzUEatNyPZSyhsPq4eeP2NyXfqBgUJ6w0d36
	 Mpd+Qmv9Ef9OfolHY9f8vTQ6juS+TOU8aUCemgsA21SmzW+NmoDFy9t0vijbFg7Xsj
	 lkLZTTj6pZwc5HXYO3n1qqFSq1jaMRXQ7JhK36rrFz3JBFEremgL21MrmBb+pNc8Jm
	 hStlu0vBlXVf2Wt0JfKo2iqiNawHoZpL0jeoGfJEegWhX7RFUk4JMuxZX7NyyVQ9Ko
	 +qq11Vc5SJFw9xRgm05V9a2sqUXDWgtOuuMfgFISlIoaTsGBYYmACduwfVW7XYZta5
	 euq9gxgJR+a7g==
Message-ID: <sashiko-outbox-291842@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 00/55] mfd: qcom-spmi-pmic: Describe SPMI PMICs
 with a single DT node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-leds@vger.kernel.org, mfd@lists.linux.dev, linux-rtc@vger.kernel.org, linux-usb@vger.kernel.org, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:43:18 +0000

Sashiko has finished reviewing this 55-patch series:

- Patches 1, 3, 4, 7, 8, 13, 15, 17-20, 22-29, 31-37, 39-41, and 43-55:
  no issues found.
- Patch 2 ("pinctrl: qcom: spmi-mpp: Use the USID of the PMIC fo..."): 1
  potential issue (1 Medium)
- Patch 5 ("pinctrl: qcom: spmi-mpp: Make direction changes excl..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("pinctrl: qcom: spmi-mpp: Report the direction of MPPs"): 4
  potential issues (2 Medium, 2 Low)
- Patch 9 ("dt-bindings: mfd: qcom,spmi-pmic: Describe PMICs as..."): 3
  potential issues (3 Low)
- Patch 10 ("driver core: platform: Prefer IRQ resources if the O..."):
  2 potential issues (2 Medium)
- Patch 11 ("driver core: platform: Do not report an OF modalias..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 12 ("mfd: core: Allow cells to share the OF node of the p..."):
  3 potential issues (3 Medium)
- Patch 14 ("nvmem: core: Add a way to get the device and the off..."):
  2 potential issues (2 Medium)
- Patch 16 ("nvmem: qcom-spmi-sdam: Add a function to control the..."):
  1 potential issue (1 Low)
- Patch 21 ("thermal: qcom: adc-tm5: Support devices created by t..."):
  1 potential issue (1 Low)
- Patch 30 ("watchdog: pm8916_wdt: Support devices created by the..."):
  1 potential issue (1 Low)
- Patch 38 ("mfd: qcom-spmi-pmic: Support PMICs described by a si..."):
  1 potential issue (1 Low)
- Patch 42 ("mfd: qcom-spmi-pmic: Describe PM8916 functions"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 5, 6,
9-12, 14, 16, 21, 30, 38, and 42.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-b4-spmi-pm=
ic-flat-v2-0-93df25316059@oss.qualcomm.com
