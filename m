Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583506;
	b=5lskr6iBQMzTvoKew8zwsSaMSxNlHJIYkps3wpmeMZTRf+BggTiNH7tgP0Gj3KpB9qgd
	 zdFhQkWayG4PApcaVOUhjURHPDkEMt9/ejAYVI53jNCJLmIby3U8JwqXyymSTQzKXn4Cl
	 ww9UjWFE9BkNm+26LumK9wGyOX0nrnG0y8Pi1DTCCYR/vlGWUiEppLX5K1PQpYSaLaupi
	 +jtoPa3JXlV/j+RAhOf8Av3fDsYxEtpYz4cx67YiOycUFqHI0sticAGyBRLIukOI36EtN
	 CITZ03FdEKoi2bJ8vz30/yDMQFknDXgEZnZf1I0jVJQEwUgXRKnuarSoXYialfbp3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=ke1Eyjwe4S0Men3yrgew3C73fPZRI0DTjV6lP8dGLUU=;
	b=g7BvL2xMnwjkqjn0jX8nAq1OEr2zLY1lqHTRENazLzSrMBuhR5oxKxKcd2GMJJFEqQsD
	 TwKKAeVWyRvDHDpEC/9GUR41MYvbKA9XD5ZyydMbWurK0cgJIfq8uANI8E1Utm1L73gV1
	 pYZIJR+HhSH9BJTk3S8LGza+4WqIY56L+Njl6Zw1EjqySjoy9+1JZ6OkQEg6XG9zDiL74
	 PHYLmUfwY4CGewO9/AAJJxthpUxxtqLL2m72BkuGlZAey6U39y3gLIp3hcQHWd8459wml
	 97eQMGSR0d4mMjxSl+LLF/E81tRRM1QeVFfA+A2DtXK/Ukp5CPNhnxKsVsaVkLf35WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmNJ4O8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8881C606A31F;
	Sun,  6 Dec 2026 18:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmNJ4O8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80C311F0092B;
	Sun,  6 Dec 2026 18:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583506;
	bh=ke1Eyjwe4S0Men3yrgew3C73fPZRI0DTjV6lP8dGLUU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=VmNJ4O8t/22B60rGyd9KMxYRzt1Ar1OWjSD66pgfbqqwLWWwbOIRSm02lMFImYT/R
	 w9OTgmwg3dtksgwvrNfD4XcwyCOU2hd7yR3DXE7gdSLTEQhi/LAyAAWd/CT/0C2uv6
	 XDwrYgxYpCwF8j5Aehp4xsGqxubHqqc/wgftfJpJ3C1ZUId1CG1cprUjlBW5cSKERk
	 elwX21WhH86roIowf66ch6lkZslEPQGWZLUbCFQx8q0bivtnidQoxLYm+oBa3UIvoX
	 ZQt3nsID1lBrS6lO2JqvRxJ0FzUyudrYdOZv/fOHl8A+EdPPIBruzWh8wLMqBYu6sj
	 pEMwWWcRoW8yw==
From: Thomas Gleixner <tglx@kernel.org>
To: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, John Stultz
 <jstultz@google.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, Igor
 Velkov <iav@iav.lv>
Subject: Re: [PATCH v2 3/8] alarmtimer: Replace the freezer delta with per
 type expiry times
In-Reply-To: <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
References: <20261116-b4-alarmtimer-rtc-priority-v2-0-b2c69721e489@iav.lv>
 <20261116-b4-alarmtimer-rtc-priority-v2-3-b2c69721e489@iav.lv>
Date: Sun, 06 Dec 2026 19:58:22 +0100
Message-ID: <87ld62kzht.ffs@fw13>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Nov 16 2026 at 00:25, Igor Velkov via wrote:
> Unlike your sketch and what I wrote, this keeps the frozen expiry per
> type and compares it with the queue head in the suspend scan instead of
> queueing alarms: such an alarm would exist only to be read back, and if
> it fires in between, alarmtimer_fired() drops it and suspend proceeds
> without the wakeup. A version with alarms came out 44 lines longer.

Fair enough. But putting that array into rtc_wakeup makes no sense
then. freezer_expires can simply be put into the alarm_base and
protected with alarm_base::lock. That removes the extra lock and
simplifies suspend().

I've applied the first three patches and did the above modification so I
could adopt a unrelated patch series, which fiddles with the suspend()
function too.

I have a few comments on the rest.

Thanks,

        tglx
