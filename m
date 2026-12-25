Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191947;
	b=DPRXqIlIzr687vSk5lEUCrVKzUyv9IyEMqdgQ4iqQ+EGu19l51SSWfcC+TeZFI9h3cQG
	 OkkpuDgFUWgfBvJyjurr+O2QPoLK4ol485jYEwL5LZtnTkMrA9JY0m9qupli3yAuvhncQ
	 A3pYY0R2PmAoxIrABajkz/rWGT0kAgSQHnXQ+KhYBuDLWuVl7PlOtt6gV0M9do1wARCPs
	 xMx9BHheQWivR2PwGTdpbRKXIjGgLDk3fnN6AvWnl8v2dLQJ89R1QiqtFjmp8Yav1VZKn
	 yTuRLf19Tc1vpPAUnjXlvuQ1s5WfTVinQrJ301f5qkiwugoTLvPs1rtXn9ygc2yjNEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191947;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AacUGFub3txlocXf/gS0SfBtVV9xaBMuFuHqwrNsYCU=;
	b=hrTg5sYRzv5Uggx6eLgkbN1Fz/grXqO6N4WwP0ahpUiOPNgJLNeZV8KBGT69iycJkJng
	 IhZVHEP8UY21YiqPiQi2JvRaNbc1C2APK8g/9xvm7DUL5vnnJ8zPMvbO/qLKFuPLFqD2K
	 YmR6BLrSKrodP6xYegS3MtgXjM7HWoFnC8EEBIM4r6nCQr/gi4U5OcvUJx44Eh4eGvZNX
	 pkIAhSRTHYbeNm9LvZ/2M/CVaT0xI6TrnWOr6dpVkWZEChDvk8G6a3KskJlfP6TqIGDIQ
	 +GdgWhnqXJ1fTmuYJ463Ay+RS06EZHqsCiNJ5JuTF/K9+RcdHKZ1Dx1BWlKOFllqrPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywlggdk7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274C3606A321
	for <linux-rtc@vger.kernel.org>; Fri, 25 Dec 2026 09:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ywlggdk7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB581F000DA;
	Fri, 25 Dec 2026 09:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798191946;
	bh=AacUGFub3txlocXf/gS0SfBtVV9xaBMuFuHqwrNsYCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ywlggdk7t1V8oggjfX86VBxu00fPcFircFp2My6xHJjg5RUZIgKrPhc2ld1sHizW8
	 QS3zx0c2P9NYfptNlStKLQZ6cyJ31cNBvTOCnzD971MqKthi+uJyrmnPpU8sgRew9q
	 UOhCMd60j2mU0nU4CSVoOi+PtfiB8W3gBpvZxpI83/uHm4ihbwgOH5UxgH7TlHahv8
	 rk3P5IKuHfoa7nG2tuRKHg1fyn3KC7E8XXc9C1L/jHCtpFrCWxkWgbZX8k0sCfBtNT
	 BjLk10cQgiMopqrXWmVwkv2cxg0Sip9kSCjDMO7V0awNeVDOggjUdlzWh4GI3QsXW4
	 bAkWy3+ekc4Jg==
Message-ID: <sashiko-outbox-288125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and
 RTC driver using it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fenglin Wu" <fenglin.wu@oss.qualcomm.com>
Cc: linux-rtc@vger.kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
References: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 09:45:46 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-gio-framew=
ork-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com
