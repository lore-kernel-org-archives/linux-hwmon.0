Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025087;
	b=E2LuNJ8T4y7EpZzwNvxGUFcGpKl6PzOCns4Sq/4M0FujuyUHUoYAORDNQ600lAD1x+Dv
	 EY1MED9eizAVkGC6FcorPldLWo4zKbe/pZCuL3BAyeyWAW5h/q47eJaAR8x+PIDe7ruSh
	 TF/1XCpVATF7aOB9gTby83adjJj32MGzE7zsEAfUBQhXIfBo8/SzdBSKzVgX8z6gUrE9a
	 DDxF7kx944lA6aPNaA3sTnrjBmoBZE5FLeI0mxjnABTzf5MHFN/C7UAF3AYOqHurulEwB
	 aQuqi1Bs58iwf8yuPkvvB8JdySgCW68/azq02wy+4VrHZqZJxbRhRnpE47xe5T2Hlmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
	b=gE3SKUnOpvy7mxyViUv2cvXlg/40CO0o7SmjxdwUnwP8aYNg5xlfB0Hq5D4KLwD1o2Gp
	 oDWnyp7uNBYs80l5jJqQGoSonzBbwm9zHyiEBICRbNTFuaCO44JUpHCnfkxw9EZKobIrI
	 YsGuck5W66AehxUB02toMJAw5wB8E+XsPKdfaYam+qXUCaFDhAtQOnKflwtm3kqut88rR
	 n0p5zud4k1Vj/ROx6lT5rWv5hOz7RRMT+5yQ+5+GdsHhcreh1tJwX2hnR1yJEzR4OICkv
	 xXwHT0WIlALrTodeO8UseW7zTgRwRCpNkrGfKrnK8M4Tb5faPDS4PMXwICfGIS1NVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC3E606A336
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC3E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c521de65d01so262507866b.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 03:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025086; x=1798629886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=uzzzv4ynAHRmmy1IYrcggdnvBozccHFQ9QXiHDbL8qOLiPAHnOVc1Xau70M2yRGyO6
         /Nn8WKEQDFNqoZiRKIr/J4oZeSIxEQECCOW0T4oOvdD+wQmo3/B3r3lxFAqMMRN2Je6o
         MhOqkIn4srWHDrKTv42jgaRvQmkXCvo1gjAFGHL1BaaZIbd0WQ/qTlL1YrdwmcDfDKMN
         ufF7ufx/3z512jI2f5p+7dRNCvr6m4Asj5+pxAs6PlLx1f997y3gGuSiI9OOeg9q74qn
         kEuw3Y1AiePgIbkilbNjL+thf6EdE1BeIyFLRjyaSoqhEPkI0fmBHr7L3G77dRNrIRAG
         z39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025086; x=1798629886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=nZNQBM8MPFewqNwpt0rfJOAL1bp8LLbv1Vm1lheXg23n9KsGZlupqAyhsd39SsQEL+
         mztFH8ou/Jsi6G1l97GQ8eWKXaselgRy2Qaa2/EYt4m+O4QIal4sB3gnTFHynPU4AsFc
         qZaRagv7+SIwa2mYBv6xynzqUMVzgfI1SUZd7xVNN0MVgHSx7uswVY+9LwYP3JZaQVux
         hi4agVeQJwlL/ZOCPftiPkzZodZLN3PSVpxt32JQLwgG5gSNboMMg3Kp8qjlh6VxZgD5
         EKbg0XpjXKxXFJ/WYUr3oH+vYVlVBn1bvzNhNBib/VAjBn2R0X4Z/VUpoJ+rlufhdx1C
         SksA==
X-Gm-Message-State: AB4q+uE/itfltSM/4vQGs1m+lG8P8ynwvxkDVTw1+GaYeqIdVLkKXRhr
	nc+YsII5TbIc8/FAYMWQouoKVEBQ8srLxB8g4ChFVYoOf9cpMqBgFkMW
X-Gm-Gg: AZFdTZftPH5r5UJUS6ztIv7t6bxUhceLHVgApoc7NHsblX53XWIxVVv4ghnFpEcabRm
	vijVhjfuv8zh5tUBwILp0CZMLn24KLu0E0BXGHudaJ9QfGHeTnawBFhHtEYufcl+LhorL0RuO7V
	J9ElCoBrBdCkd1K/UYlbbj6dHGZPVZhCAPkU7o67+uN2nJ1pSguVoQBPMhVq4TxGST2O8eYYzIc
	RYmiU80DTwPip7SRv+T0lUtkZVLjlpE5uquMLIoMjDoRbRcP0ftMxHOexve+1E+lc5OtK2IeFPU
	g8+zm4Qh+iEHI8UtrJF8uKca+B1zwofwFdGoiezoyHBWXeSLm+MzUSPteEK0tWcMFmUxby1OPUk
	r2MF1Ho1wfg6ixSRE9nQZ5A87YpwAbfPIuBb86k+pgynUjstr0qpyz4Gj/1e0YfHpqBFBo9NSrx
	v+i/mQCvn1pClffJAU+lbJ0UvCEgjg6RU6OKm2nTCcxmphqQ8QFMdM1ryFlIhv/gDuALTYsi+dw
	2ax+KvvDOaq05hn2iInIo6Xya80sN3MSUj0jsY4M820z+MqqmED7nh3t/SP7XscUdAfT0mntM57
	vMrv+LRAwZcFih8KnR3SSHEWPO1+BxqP2zEmuxbvm+qCf/mymzyGPVYdJWVmGfKr4et4SzOsiFZ
	+FsXlg1ZFmo4TbNdNlR7Euwo+/j2bBbwfOSsjYpsmC3I=
X-Received: by 2002:a17:907:3e23:b0:c59:91cc:a651 with SMTP id a640c23a62f3a-c59ea948a99mr349524466b.40.1798025085386;
        Wed, 23 Dec 2026 03:24:45 -0800 (PST)
Received: from MacBookPro ([193.69.138.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm323733666b.86.2026.12.23.03.24.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 03:24:44 -0800 (PST)
From: Vegard Hagen <veghag@gmail.com>
To: linux@roeck-us.net,
	jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yahoo@perenite.com,
	jerome.tollet@gmail.com,
	brian@bmak.me,
	Vegard Hagen <vegard@stonegarden.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] hwmon: (it87) Lock the device while checking the sensor type
Date: Wed, 23 Dec 2026 12:24:09 +0100
Message-ID: <20261223112410.48011-1-veghag@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Vegard Hagen <vegard@stonegarden.dev>

it87_temp_is_visible() calls get_temp_type(), which reads registers from
the chip since commit 6593eac89920 ("hwmon: (it87) Add support to detect
sensor type AMDTSI"). It does so without holding the lock and without
disabling SMBus accesses. Other attributes can already be read from user
space at that time, and the driver accesses registers through an index and
a data port. Concurrent accesses can therefore end up at the wrong
register.

Take the lock while reading the sensor type.

The fix was written and tested with the help of Claude Code, an AI coding
assistant.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
---

v2: New patch. Sashiko pointed out that it87_temp_is_visible() reads from
    the wrong bank without it.

"[PATCH v2 2/9] hwmon: (it87) Read temperature sensor types in probe" by
Brian Mak fixes the same problem in a different way. If that goes in first,
this patch can be dropped. This one is included so that the series works on
its own and can be backported.

My ODROID-H5 does not show any tempX_type attributes, with or without this
patch, because all sensor types are disabled there (register 0x51 is 0x00).
I could therefore only test that nothing else breaks.

 drivers/hwmon/it87.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e..822d59a 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2544,6 +2544,7 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 	struct it87_data *data = dev_get_drvdata(dev);
 	int i = index / 7;	/* temperature index */
 	int a = index % 7;	/* attribute index */
+	int type;
 
 	if (index >= 21) {
 		i = index - 21 + 3;
@@ -2554,9 +2555,12 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 		return 0;
 
 	if (a == 3) {
-		if (get_temp_type(data, i) == 0)
+		if (it87_lock(data))
 			return 0;
-		return attr->mode;
+		type = get_temp_type(data, i);
+		it87_unlock(data);
+
+		return type ? attr->mode : 0;
 	}
 
 	if (a == 5 && !has_temp_offset(data))
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.54.0 (Apple Git-157)

