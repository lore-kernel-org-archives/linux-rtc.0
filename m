Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543916;
	b=Z+3bc5wrx5ihJYCQm1oJh5p5SIE6eyA5lQyKlZQvUVT48Wl6JR8uZXjtSdgrLiuHuGMA
	 46lriadxZd+OBlGxuH8Pxqpnwj+WZQQUR3dtHZAJ+AYf94v2oVW7oVhHc7kVZxE+6gy6D
	 JpSa4AeksN8lBhnev+lYkEdM6mg7Z0VDiEo+K83CG1vMBmp5lLuBFKOFjBXMnO9R4CNnw
	 1gNA/1/nWMILFh87Ab+CPFdjk1CCR4GPUyV1qh0Ukjfxumpl5JyaHpggn30meL81ymjTN
	 kp27PxUZYZ3p0xgOYPE3cXGNrjW/VtmeR9n3Yl/u+EtnkY5ySHNKVmEMQRMg9G38tuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543916;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=99u3i1FAGMJP6O1X95HXOhfMYBX837w1L/M2FiiUlMU=;
	b=TYqJBZovp+Ah5p0Rp05KhkMFYD4siHbFS+uHxnrCASS11bXfOBpwiV+wp1LAapk/EeTE
	 6cGTiY44qavd9fbPmJxUFVx+VICh2znPrR2QpyTOyKqCj668y6wqsK0PjacYuL96rIvBh
	 yC+dJOHG7RcJnm8JSyxgOZBBVzYL5cqU6QNaGVMK05qTAONMhanDqyLAUv0pNVD2VJz42
	 YKaAREdX/h3INbDlcM0M631AV2Grj7QgFccgW577eXZpVWD5G1Bb8OfKwpfCWXU3wCD/Q
	 mT7HwNdATPY2vMkcWJ6QbUjczQkxNC75jN1TnfeWKQJCMlw70glbm8IxAbXQxJUDmBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LC05N+gm;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E84606A330
	for <linux-rtc@vger.kernel.org>; Tue, 29 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3E84606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LC05N+gm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=99
	u3i1FAGMJP6O1X95HXOhfMYBX837w1L/M2FiiUlMU=; b=LC05N+gmH8yg7gDqdw
	lTU/v9HaKOvQmDtuaCgS/T1DJ+cg7X/xcwFF3Vub3LTIkKBckT5uGNl3SELgioh9
	/URMJB60DqhHwMsMTWOo/hmARLiYbNSLF8YNRZio/rWx/+IZ7b9NmS8x6wc5wh/J
	JagmSbCZ6PvM2XmTcE9MrZBzg=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXlh0LmjNrSgsdNw--.40747S4;
	Tue, 29 Dec 2026 19:31:25 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-rtc@vger.kernel.org
Subject: [PATCH] rtc: check ops after acquiring ops_lock
Date: Tue, 29 Dec 2026 11:31:22 +0000
Message-Id: <20261229113122.3637381-3-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgDXlh0LmjNrSgsdNw--.40747S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7WrWfZw45CryDJw15GFyxuFg_yoW8KFy7pa
	y3ua45trW8tF1I93ZrKa1kZF45Cw1rtFW09Fy8K34S9F1FvFy8KFn3Kry8Ar15Can3A3y3
	Xr4Yvay3Ww1jyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UIoGPUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0A1RX2szmg3aWQAA3f

rtc_dev_ioctl() snapshots rtc->ops before taking ops_lock.  Device
unregistration clears rtc->ops while holding that lock.  The RTC_PARAM_GET
and RTC_PARAM_SET default cases then dereference rtc->ops directly, so an
ioctl on an open file after unregister can dereference NULL.

Read the ops pointer under ops_lock, reject an unregistered RTC with
-ENODEV, and use the protected pointer for the parameter callbacks.

Fixes: a6d8c6e1a5c6 ("rtc: add correction parameter")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: full x86-64 bzImage builds; QEMU/KASAN baseline and patched runs with
        the in-tree rtc-test driver; git apply --check;
        scripts/checkpatch.pl --no-tree --strict.
        Baseline hit a NULL dereference at 0x48; the patched ioctl returned
        ENODEV on the unbound device's old file descriptor.
Reproducer and logs: https://gist.github.com/shaos26/42e2446b18abb86fedbc3ae067528619

 drivers/rtc/dev.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/rtc/dev.c b/drivers/rtc/dev.c
index be173c9511fac..c7643fe68bc07 100644
--- a/drivers/rtc/dev.c
+++ b/drivers/rtc/dev.c
@@ -214,7 +214,7 @@ static long rtc_dev_ioctl(struct file *file,
 {
 	int err = 0;
 	struct rtc_device *rtc = file->private_data;
-	const struct rtc_class_ops *ops = rtc->ops;
+	const struct rtc_class_ops *ops;
 	struct rtc_time tm;
 	struct rtc_wkalrm alarm = { 0 };
 	struct rtc_param param;
@@ -223,6 +223,11 @@ static long rtc_dev_ioctl(struct file *file,
 	err = mutex_lock_interruptible(&rtc->ops_lock);
 	if (err)
 		return err;
+	ops = rtc->ops;
+	if (!ops) {
+		err = -ENODEV;
+		goto done;
+	}
 
 	/* check that the calling task has appropriate permissions
 	 * for certain ioctls. doing this check here is useful
@@ -418,8 +423,8 @@ static long rtc_dev_ioctl(struct file *file,
 			break;
 		}
 		default:
-			if (rtc->ops->param_get)
-				err = rtc->ops->param_get(rtc->dev.parent, &param);
+			if (ops->param_get)
+				err = ops->param_get(rtc->dev.parent, &param);
 			else
 				err = -EINVAL;
 		}
@@ -448,8 +453,8 @@ static long rtc_dev_ioctl(struct file *file,
 			return rtc_set_offset(rtc, param.svalue);
 
 		default:
-			if (rtc->ops->param_set)
-				err = rtc->ops->param_set(rtc->dev.parent, &param);
+			if (ops->param_set)
+				err = ops->param_set(rtc->dev.parent, &param);
 			else
 				err = -EINVAL;
 		}

