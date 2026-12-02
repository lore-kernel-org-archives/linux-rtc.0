Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242991;
	b=DW35rijbdUh0mTuT378cgMS0xtKJbkiSVX0wzKJH3b2pg32JZXiWrIx8AKvwtpQXj/2k
	 N0kDxtLtMGl/LMeZBb9Ll0oGCAM82lF5SAUdka371WPlhMJfH9XK05cVomMmePeS5H26t
	 GQQKa0FNV3NS+HDh8txEETeYlRMUJSzns/wJ2yOVWRzCx/s+cIUFcoBzxDRJ9llGh3p/r
	 wnvx/pJx64hjpvciSHIYqeCh6xfiKD098aPP8xmDv0Kt/nK216paS91MTFquClSD2XFd1
	 SVBYAA+NbS2vzuAGCvWPpyR0Pz4mCxlUZ/pFKx6gLyzzaNqP2SvjlDJqI+oDftAwoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dPBdnYyvCxOj8rk90yOiM71QaCFnwzBRdeWR9Pg6UyA=;
	b=dd/5MfAea6TRW3E6820XN1Dvtv9Ws5ro/BxDoglz4JwkK4sDkY+FYPxpCYEH0FC9R5r6
	 AiN7esKg83xjuzXBnlidUeGBoFX1FvbUfEtiCkVYXO1f/R8KrlUj9xItDtpvUUD/pZfXP
	 2X/3StrOxn9AfO5boiONvKgvvvPxjKFBh5bLvKFjbYKM9mts1B+bT4/1DyBZGuS117qXU
	 iUHnAkFElnXofx1jqVBWgT+/GcvClJ4+Xvvc8FhctXBGjhCarjp5zRDo8ZvdiXnF/6nYv
	 0DHG1U+38FAnzZOozgpriuTitBYxj0ayntqqpDcGwNIjVWGKtS9cqDg10UW/POmSvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNR0sKGT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67C1606A339;
	Wed,  2 Dec 2026 20:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNR0sKGT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D612A1F00A27;
	Wed,  2 Dec 2026 20:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242991;
	bh=dPBdnYyvCxOj8rk90yOiM71QaCFnwzBRdeWR9Pg6UyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SNR0sKGTZ7Ee4KwbEhcKyt6zmdfTHTNn2QkaQZ2OeQY+f0vIMA1/zMgVBM7JEuIZz
	 6PNaqOvTYyjoS+YBkTwjOJL3B/3AfrbIlHnN+1ybQw/GBrE6DEYNBDOyoGD6Jj2P2n
	 hFtn2bOHj10u0ZrqTwSxilZbe+dAw4e9K7yNnfqeHJWcUMwiT2uC7u7TiwR7Qt3HkL
	 IHeBMRszzlWcXvndzAvijy7OKn+1yJlw+t63RoZicRXrqiw8gyHjzLpqk/hijd41yj
	 VmYbTJdLIDl4oWNNAgASyt/bvL7o3CUoDsMZKTElPhWH7CL7jP56If19UZsQzGQKkJ
	 4Xc1zEbWK+gJA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	"George G. Davis" <gdavis@mvista.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Dave Gerlach <d-gerlach@ti.com>,
	Johan Hovold <johan@kernel.org>,
	Keerthy <j-keerthy@ti.com>,
	linux-rtc@vger.kernel.org,
	Tony Lindgren <tony@atomide.com>
Subject: [PATCH v2 09/10] rtc: omap: prevent NULL and dangling pointer dereferences in power-off path
Date: Wed,  2 Dec 2026 20:22:38 +0000
Message-ID: <f042677983a6d70047dc75552356ff68b1d964ca.1796242916.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242916.git.lee@kernel.org>
References: <cover.1796242916.git.lee@kernel.org>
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

omap_rtc_power_off_program() is exported and called directly from
am33xx_rtc_only_idle() during suspend without checking whether
omap_rtc_power_off_rtc is NULL, causing a NULL pointer dereference if
omap_rtc_power_off_rtc was never assigned or was cleared on unbind.
Furthermore, omap_rtc_remove() only clears omap_rtc_power_off_rtc if
pm_power_off still equals omap_rtc_power_off; if another driver
overwrote pm_power_off after probe, unbinding the RTC leaves
omap_rtc_power_off_rtc pointing to freed memory for subsequent calls to
omap_rtc_power_off_program().

Return -ENODEV from omap_rtc_power_off_program() when
omap_rtc_power_off_rtc is NULL, and always clear omap_rtc_power_off_rtc
when removing the matching RTC instance.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in self-refresh support")
Closes: https://sashiko.dev/#/bug/linux-97b795c5-f68f-4228-948f-547a106c6775
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Update Fixes: tag to 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add
   rtc_only with ddr in self-refresh support") and reword the commit
   message accordingly (Johan)
 - Drop the unrelated refactoring in omap_rtc_power_off() (Johan)

Cc: "George G. Davis" <gdavis@mvista.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Dave Gerlach <d-gerlach@ti.com>
Cc: Johan Hovold <johan@kernel.org>
Cc: Keerthy <j-keerthy@ti.com>
Cc: linux-rtc@vger.kernel.org
Cc: Tony Lindgren <tony@atomide.com>

 drivers/rtc/rtc-omap.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/rtc/rtc-omap.c b/drivers/rtc/rtc-omap.c
index 18492165a19f..f75a00dd8386 100644
--- a/drivers/rtc/rtc-omap.c
+++ b/drivers/rtc/rtc-omap.c
@@ -416,6 +416,9 @@ int omap_rtc_power_off_program(void)
 	int seconds;
 	u32 val;
 
+	if (!rtc)
+		return -ENODEV;
+
 	rtc->type->unlock(rtc);
 	/* enable pmic_power_en control */
 	val = rtc_readl(rtc, OMAP_RTC_PMIC_REG);
@@ -913,9 +916,9 @@ static void omap_rtc_remove(struct platform_device *pdev)
 	struct omap_rtc *rtc = platform_get_drvdata(pdev);
 	u8 reg;
 
-	if (pm_power_off == omap_rtc_power_off &&
-			omap_rtc_power_off_rtc == rtc) {
-		pm_power_off = NULL;
+	if (omap_rtc_power_off_rtc == rtc) {
+		if (pm_power_off == omap_rtc_power_off)
+			pm_power_off = NULL;
 		omap_rtc_power_off_rtc = NULL;
 	}
 
-- 
2.56.1.911.g883d8bcb20-goog

