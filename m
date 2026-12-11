Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987033;
	b=11gCQ9GYCxfu8ViA+R8nGdDallwaIdmOI5m8bPhjrDyO9DEswT2slzdn1LsZc8fo5aE4
	 gkcJz+oko1P27VBe5vkNNsO3Si1bFVz308AlTeLRyNozMQ1Gey8sKlSoP4t5jirMlkGei
	 Bvgjv8J5+cdlLeubl0RHrNXx0zFn3/V1TeUEG9nIDHWsTqMNgoyPEDjxeWsaz9PtYtVVj
	 nxgAk10lGC82RpomLi/wuFpIlkxhcW2qa/QnC/18FOFE3EMc82yNIE52hB2a3WiHgMprD
	 A0rwqFvV6ZqNQ9yZOPCbqKcHCSYCRoJ8Gj72PCDQ+TphhoQFdS0BdDZX0CkuI/T/81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RX5gBr4qDVHNf63B8zKLrIdeFBQ/6Ma5uqBZQ2g1apw=;
	b=eY2By5Iot6u1TL9WraQUVv4kGQV32fsOzghyJuVC1b/t1GKQbarl/+4zpJpU2ZANJdyP
	 BNWgDx3GXPXkSMXeGE0RfJisoepUNqr4IikP+6FBRYMAU7RoIa6Xk5GHWzhE5Fx1ptvo8
	 11mlICzyZ90Kxau+4BxWqsJyYfRdFnAzXhoM8EzBPAg2iZblO2flzii1kCOF/QmF5iUV0
	 mDGM0/5k1ed0CVy6ghpLFCThroieFsVKpqT8x+2/KNdNdbxZvUe7aRAjIyMlCQeKuq2ls
	 CyhyB2llH6xhia/J7r5O+HwSeb4VJ7px+um0D+msuADGNkD9NuHBUasbq3bdHRMk3Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUESK9BX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B81606A329
	for <linux-rtc@vger.kernel.org>; Fri, 11 Dec 2026 11:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUESK9BX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A551F00A13;
	Fri, 11 Dec 2026 11:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987033;
	bh=RX5gBr4qDVHNf63B8zKLrIdeFBQ/6Ma5uqBZQ2g1apw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUESK9BXbelYje3tcBhFHAj3bqj+A6ASV8Z2PYL5TGFfRV2sfWjEahelDGTTtwM1B
	 jad4Nwg32evc0dk2FkdfrA46zod430QXsa0RY+smbHvN4CAdeIAuo3QeguPCYlvzS7
	 xLFoY8V1YF/TZibq1AVEYCkxbrQZqRku6j6ox9kCa2N4UE4X++rQEA4YphMdlCT4K9
	 B2LuD/Ti0BGs8KrMey8fU9HG8fXBLMVAix4Ok6kX7tPCwMZhIN13uIMLdpaz62mJJO
	 PFkX4lgYfJqQo6ICGqRTCW8zzh5abZPXud/h3eXy8zoWWPDGqGPXv6Dzrwldxykgn1
	 qx/2CelhI8nuA==
Message-ID: <sashiko-outbox-263209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] rtc: atcrtc100: fix probe ordering and alarm
 work teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-rtc@vger.kernel.org
Cc: "Alexandre Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
References: <sashiko-outbox-262945@kernel.org>
 <20261211102909.714942-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 11:03:52 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102909.7149=
42-1-yuanfuxie@stu.pku.edu.cn
