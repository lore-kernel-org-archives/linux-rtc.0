Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211631;
	b=0DpOI8tTC894rFsM3xdzCzq5+zhLdBP8QwMe2CqCGPWcaivsmEoZc5Gm+Xq5BPllC8RE
	 vJoc71sV7I6GV7zil2o7hlhDZg23FYlHRw4+YmrF6TH7bSJTkEx1WtjSZFh3jDNwYESro
	 dYC/wOg6I4YHML1BF7BjlflTm/+IkZpG8him2D/f9MZMHhJ7ZwLKBSd9M7sN7pcL9w9/Q
	 tZ15HTJTCviz13Po9dSAqCQ4O7H/tsMdDF8bzVjTEnm/C7YSd0s7v484Nzx250/bDa8Av
	 eqbPMKr8jv7n2gdM6pEtY3WaLg0wR25tLLBxXkUOuPaeN689svNoIFLT9LVGTAzr1yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211631;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=;
	b=O/VQbKpAUVXkswqMJdvOiRPcnsJPqWsvNqgzMIIhWCbribyiL2+VAe9KJSnml0+MjJMN
	 o0W8sTcHAhSK4cb/0UYYCveD4G8RF+X5XQJ4tueVWsZhnihCH2x1NMEsd2EARUoIftpv9
	 SmRgO+lFLxIz7kRF0CFJsK8vkGHQqeIzdSS+hmZLaK2anfAbq65eWaokXJjYzSPP8zHaY
	 qscVX+Cjc9U7iY5ydF8WepzA/2ZiDghOhevLVksDbKu0EkMAlbcho2d4UrKTtwtuZN7xW
	 GYlFWht7tKGxvKF+3M4hVi4f6kigs8CrM/Ru0nNqEjlVOk+yy/qNGkWgFv1H54OCkEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=OmJJa+g9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B88D606A31D;
	Mon, 14 Dec 2026 01:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B88D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=OmJJa+g9
ARC-Seal: i=1; a=rsa-sha256; t=1797211613; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=EQYlnPM9Jdbck9/z6FnhUUbpGBYwMwLBsnZjCIJ8OZmgRZ+c1NbB3jLr/n658v81bBB4odd0WDk/X5rvMDOSnwkwMRknBnnIcPczapAtmKCfopjPC0i1u/AT7tx2hlnELvL3eKmcWVfZom6Bz2RRn1LDMPTqfxlCrgs66/4zABg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797211613; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=; 
	b=fBuGPu2h9SudshbhTGk07pis+Kk5hX6OyVv5lx0LBZFv940sc/qCfpy4ZWgrQbWxlYhqnoZle3CvsfVd03MGcmlKPG2Mo03JY084aOtNiWuraOsMPp2vIc/pzRzj8IW4NqVLZmmTenU1ydGma7nNUgeldNQzl/DQkta71q8YdqE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=OmJJa+g9KVU5dZR/HTXf6gArr5zMeJVLE6b7BPIVneIM8/kJyuAJRcHxYcVGUxxl55+St2b75PtrIcGl4lEyO2+8HUyPFQ/oAXjfdN9+XMZbXbzy6az7Rcu2lUbc0EucwC7jkV/UDrRyNoJ7+cWptyC4+VdZ6gWygYk2Dt13LQ0=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797211610919410.4557583572713;
	Mon, 14 Dec 2026 02:26:50 +0100 (CET)
Date: Mon, 14 Dec 2026 01:26:49 +0000
From: Igor Velkov <iav@iav.lv>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH] rtc: meson-vrtc: keep the alarm across the hibernation snapshot
Message-ID: <20261214-ping-meson-vrtc-thaw-v1@iav.lv>
In-Reply-To: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
References: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
X-Mailing-List: linux-rtc@vger.kernel.org
List-Id: <linux-rtc.vger.kernel.org>
List-Post: <mailto:linux-rtc@vger.kernel.org>
List-Help: <mailto:linux-rtc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rtc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rtc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rtc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentle ping. The patch still applies to the current master:
drivers/rtc/rtc-meson-vrtc.c has not changed since.

Retested on v7.4-rc6: with the patch, hybrid-sleep with deep wakes on
the RTC alarm 3 of 3 times (BL301 prints the remaining time); without
it, 0 of 3 (BL301 prints alarm=0S).
