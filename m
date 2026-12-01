Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151917;
	b=YUJzW+s3Jtn0/Bx1ps6WwGOD9NPney9YbgNQ9IW227wOay9K6mejNN6PyFnhX1g/jIZs
	 dn3hErP320K47WBLYms3yZIoK9S2SsFg+1Nlk4tgVtC7TcgVnmsUBkZIvpBEYezEIVK3p
	 3tayLgeuOsHjGO0ezYJfWUXIhHIMruCITtUgmS1FkXwrFg5e0O0Vq5n/JP+CPrv7rK0up
	 UE0MjfQ28QZp4LYTEfRgV2RsHD6Q4Z+xkPqvfq2XFCs+8HMTe4yhK5hLtm3vtPo8S8dSJ
	 aLV5zurMHgyc6Bk0Doc3gyjHRNl2kFVEd5aj2hSyFwaUIzXZgikX4D9eqtNddS9PlWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151917;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yRiZR0r3KqXpO6kAWJZO4oktxEg5RMu2PLt/flGxkEc=;
	b=Fo4agh8TYDnF3wD7JPaG9sAzRfDmoXJgh8aXsnIRSeCvCGaIq170gnwHDhleQjX7q5f8
	 sYCNd5olguOdr++9FSKzfYJLFJOcKNPBLt7lzPZTAPEnOJnCpjdzUymJOX6vzspelgqW6
	 yHrP4plqv6SjQv0cmb+A7Pcx7u7Gau8FOC9UT+wFKSzDihEL1jOfM3egST9GKNqEWMHhT
	 imHmKLFkyp1rweNpK38+4jeuc7WZ7SRKfHZl6TIku23lYAXJU8tRPmtDADNuWGyFb0fpR
	 l0oVU7S4bTKbEFUsHFV89a7rTDkTkOJ51IXpRVDcAH4UBtL4rd2sc+IPN1blngyuoWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il9cWcpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6795606A32F;
	Tue,  1 Dec 2026 19:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Il9cWcpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB741F00898;
	Tue,  1 Dec 2026 19:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151917;
	bh=yRiZR0r3KqXpO6kAWJZO4oktxEg5RMu2PLt/flGxkEc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Il9cWcpWKl4mQXef1KQiJDuRM1IvYh6h5wKeWTueI21ldbcdWbmgUlojk65qRa4HA
	 XdkdRr3qZ7ZD+FxscbmwaCUKB45Lj39pyaKUwmuhxRKexoh30ULBuCVUovEHkXuEtv
	 3DX2EMeKKDHRpg46283AXE4DlNeQCVGbjiwWXXiTKn7pTILb2qDVlpkpah3M1lqZSH
	 oLhengDHvOTUk3h/XnC/Ux1ZgfZW1L+MQkPN66lh1KsjAQfubHWrcP4Uhpt+3FhXIc
	 RrpodasNz3KageESPUaPUVaX/eO+2mpbfEah2PWaOBho0Iwdma/dC/WYLvKfPcTgWA
	 DnqJWvGADEgPw==
Date: Tue, 1 Dec 2026 13:05:15 -0600
From: Rob Herring <robh@kernel.org>
To: pjh456 <147148383@qq.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH] dt-bindings: rtc: haoyu,hym8563: document vcc-supply
Message-ID: <20261201190515.GA2775619-robh@kernel.org>
References: <tencent_B11DE1495C3C54CE186ED508E2CE5CE41106@qq.com>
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
In-Reply-To: <tencent_B11DE1495C3C54CE186ED508E2CE5CE41106@qq.com>

On Wed, Nov 18, 2026 at 04:05:02PM +0800, pjh456 wrote:
> The HYM8563 has an optional VDD supply.  Document it so boards can
> describe the regulator and defer probe until it is available.
> 
> Assisted-by: DeepSeek:deepseek-v4.1-flash
> Assisted-by: Qwen:Qwen3.8-Flash-Next

Drop these.

> Signed-off-by: pjh456 <147148383@qq.com>

Need a name here.

And address the sashiko comment.

Rob
