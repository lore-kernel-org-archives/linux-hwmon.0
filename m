Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848557;
	b=zVmXYJ467QfIsdJOmOs/21m2WIG1sgLCyPxFvGDY/PpjVGsSEuzbRHTbF8vzKvevuHtx
	 zxNeGXOdVsVwscgHkrNMuEewhaKqigSBMOlJegGWbJjUFj2iBzsc1MZafamCPSbOUhX2z
	 HWI9jbAPmlOAb4rx/AomkWkS8d2ivOC6bbI4L7gtG4zFZg8fGjrrXWdyD0gwqV82Io1s1
	 ZnuktsSuRRs6IQFdZ3psf7BX9o3ylcNskzZACN16oB5tdGwRQZlw8u/bY/RxD6JUPQ0kV
	 x25D2JT0GhiBuJJq3mRWhCmiwC8SotiUV88Cup5Fzsb955MXfRuZPS4z2IGls3cvkFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qkbdkp9Swvw/2JnccLzwPm/+rY5aAJ09khmCc2s7Fh4=;
	b=0g7JYh+kA7mVwvGobdq5C0/ZqYkepPUqot7bflxZUVAD7Y+m62F1uJAeaBuzLirrOfYX
	 eLFqow+eT2dtNGDu4HvLDPtvtd4kMKCfEsgHx7VH/gNKUZrqRnHxYarPdsfMPkWg8rB9A
	 vuKAjzJ7Fel12c3lZURHYrDavQifL46KK/o/TMr57x/e3oG9m2DQvJqXItvBwV/zrqdYp
	 gWht3AXgTHtwu4QoLEjduMrhaFT7Y6xOhrKoYORxOWHFqTmt5Umaka5OSn2szDIvdbWFM
	 VgrvI0WYk4zZcA9QXnSXb0zyBSPsT6aSb2PS6hIxB6FJJxTwoWmp+zY6buocNdVnrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eirxq9C9;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A02606A338
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A02606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eirxq9C9
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so22955965e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 02:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848556; x=1798453356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qkbdkp9Swvw/2JnccLzwPm/+rY5aAJ09khmCc2s7Fh4=;
        b=Eirxq9C9NF/21PD+9HwzF9kQOv2BQDcIVvl7l4+LK8qQiV5Jm4tOuS3MhhCTdK0GtK
         +P1ONVuKCQ1fecbXUQecSpDRxx9NjRNjUdF2vRMfysJ9fil0ROjN8Q82rlc/hcDlaPyE
         SmKdobWA6e24Rx+5Hkr/l0G5jp+VHOUCnA7CHKpffQUyP/cfXlJZOSyjqPirRp8IEfcj
         iM3oAEuz6iBT7wLNo2XHWFbkQQAHni0rty3u3Tj7AiOdpaSnsD9HTKjB8W4b4wyUV0fV
         NO3liH0JJuljOzVJLpeHnEweLGo0zXkb/KOFpk3l8Qn3azvut6afPZXuBp024ZIcuC6R
         Uf6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848556; x=1798453356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qkbdkp9Swvw/2JnccLzwPm/+rY5aAJ09khmCc2s7Fh4=;
        b=hHT8qWyiu5RwEejfWcNdQQetzrUXV4G48J9anCIexkN1vdbI3dn19YGp750o5Gwktd
         XPn9ltDbcMAkvXSlP1m0VsCTNF6nPHIfM1Jk626NyvEUDKgLkr2O5bQGT0+1WSi7SAZx
         xFxKSt6B3d9zOD6S3k5ie4dZlJcWlXtxqWWdykjXw2UmuxQeZSJbneDdFqQGLk7xgECE
         s9UZ5BBE/rurAHAt5Z4Gl0KJo3Lx7E8QydkwdqqohPqwru47MDIUUh18piOrJh4QYakl
         +5m1PuhZSBW+QXBs3TB6jIx//yHHw/z18FaHrsZUuRx1wu3+BYpR9O4iUClNaBQVuZEu
         qJCg==
X-Gm-Message-State: AB4q+uG/AfaKKyLTVExCXd7GpyDWEaAyB5lqzsLN56rgWEt0CREg+0UT
	LgAz+nma6M0/9Id7Jxc+mtOxgNqNdoaQ5J55VSwwCn807wMvzY5QKAznNLQMlN1d
X-Gm-Gg: AZFdTZcpPCynvUUwS7jdnN6C/yXOkfZP1HAs9S3hK5BF8kPIdoEsTxNOeJ4tYqPoOe1
	IXYdZDKssI12ytOXC81EBN5rukd0aG2VQJ9GTSXbkZVFq6PztPtK9KQo6XcnMUoAdw98RxhVvFw
	oN75NbpNEyDMpURoUpeuY8L67y2nwMvuYvzjnZiECF+u8uxaohBGKXMFb0xzDWrQ1lEe+lYU/36
	e6+TtAIyu+Lq3l8eHQS2kx+258l3r1Pre+Po7mTTcHcq5U3xLYQjtdplYMkbDoLfHeJrtn9TR6p
	7ClA4rzDbHufvUeapVpRTJ1tCp3kr7tAQqK9/R4LiuksvTmYu9hFAuKez0RAf9NFO/I28oN7eXJ
	utHGAtmWSAd2hDS3mZSJ0TuA2Isn0YDT1wzErk7dlPg1GRuNYwspDQlAlcDvUIQzV5kt1mcbyv2
	Rxoj6luFgzTckRQlR2lcDF7IH1Ov4h+TgN11Rm5y2FARBKsj0pZgcXuor6x2bUL/7VI/oTjoUua
	JtJRIBk27PdIqsgsuRF9oAK43aFz0k6JxeEbLEq/r/4PEFAVTg3IdFya8l+1/VIakIHtC82kYSI
	X0EDzmvf3bATsFBnKXHrbJ2EnJDfQfA6ETGka5Mh7dmaKz9KaFfaBsKnK5CujR/Dn3yYldOwqi+
	HNmlBBrtE+gXuf0MVUdYN1QH5xcSSYbgJsijU/0zkmP0y3fJ3VkV0tg==
X-Received: by 2002:a05:600c:3e10:b0:4bd:848b:553c with SMTP id 5b1f17b1804b1-4bdb2890e09mr103175005e9.8.1797848555562;
        Mon, 21 Dec 2026 02:22:35 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm97838085e9.10.2026.12.21.02.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:22:35 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: [PATCH 13/14] hwmon: (hih6130) Register temperature sensor with the thermal subsystem
Date: Mon, 21 Dec 2026 10:22:24 +0000
Message-ID: <20261221102225.3299763-14-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221102225.3299763-1-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Set HWMON_C_REGISTER_TZ, so that on device tree systems the hwmon core
registers temp1_input with the thermal subsystem, and a HIH-6130 can be
used as the sensor of a thermal zone.

If no thermal zone refers to the sensor, the core logs that temp1_input
is not attached to any thermal zone and carries on. Without a device
tree node, or without CONFIG_THERMAL_OF, nothing changes.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    Only tested in QEMU on x86 without a device tree, where nothing
    changes. I haven't been able to test the thermal zone registration
    itself.

 drivers/hwmon/hih6130.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
index 937bae4de3..bb17e62a99 100644
--- a/drivers/hwmon/hih6130.c
+++ b/drivers/hwmon/hih6130.c
@@ -178,6 +178,7 @@ static umode_t hih6130_is_visible(const void *data,
 }
 
 static const struct hwmon_channel_info * const hih6130_info[] = {
+	HWMON_CHANNEL_INFO(chip, HWMON_C_REGISTER_TZ),
 	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
 	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
 	NULL
-- 
2.53.0

