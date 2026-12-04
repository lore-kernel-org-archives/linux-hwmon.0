Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349304;
	b=mEZSrEAg2PRUAFLsEsZl7A18JhsmkZZiZxlC6o+PAhH9bia4HdxY7bhb7XqCEakVvU3C
	 gXeRBD0KR5Lunj7yqinIIq/ab5W/wWPpKWuzsYaYDa/zzIKGSAwW2BTbBuYj+eWuiYN54
	 NjrOe8CqcDnQEzyCUZn/1I32IBHqwjL8+2rEv+x96Smp9MMKlNWKO2CESHGRY3PrQrn4M
	 LA4ksYOv0jJPPnSfgaZiZlGNsBAZT0niA1UnzQAUXZKUb/u/qmzQaHVRfM29l8US90GhM
	 OCACTKlxjuRjQ8hRc5LhwDgxRpvXAV9jxWV3wwzlmiFNJ+kzMeIPE3zg2nm665O3FRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349304;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uKuh8QIioOgMjHNo+U7ZzMZAeDeWeuTPr2ZtnMNm2g8=;
	b=ZI8+YlITQMCAgvX5tHTH0va61LJOj7tfS+um0rV8YeiC4FGpVRYtvxKieYBY9GOfZl1X
	 lxW2KlhpBQJnkH07DvRo0VvEyZN0HFefbgl1P2ZyoTjCmOW1PmVoFw0eyWD539MaA/1Lj
	 tMq95e5srZoT2UcJwT+By61XrOZ/sYUgzMgujFAmn8ljK+eKdBBAc2sg7DGfQfIAFCc6f
	 l1S2XsGhArigZaAM2AwzwPyWKK2nyuXnXBSzW6XC7gqAZVZwaFDtbY3W/SvSO7e+7ypiu
	 wofrkPIO9pS+aBf7Cfw1pqOOcTElEPz3hsXRGbGoSoJVX0sO0CagoLSkhc4reHEha+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bmy3C71b;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AD1606A32C;
	Fri,  4 Dec 2026 01:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AD1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bmy3C71b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uK
	uh8QIioOgMjHNo+U7ZzMZAeDeWeuTPr2ZtnMNm2g8=; b=Bmy3C71bFXC/0mduaw
	gOB5K9R5v/wX/9ajNH0Me5Nu1FKRE45kEuEiMhRaTM+z9suX9BVpLKkdsinaU/5T
	Igfn68o6bOL+0zza6uM6yKz9HHM0zID3YysnC2s4xq0ySi5Wu2v/3l/dUSCnQBK7
	ewXXbJ2EqLGq2ZzEEN+Zne+xE=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H9ZjHRJrRyeuNA--.16331S2;
	Fri, 04 Dec 2026 09:54:44 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Fri,  4 Dec 2026 09:54:41 +0800
Message-ID: <179634928168.74470.5781132422211450535@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3H9ZjHRJrRyeuNA--.16331S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF1xXrWDuw45Jw4DXw43Wrg_yoW8Wr15pa
	93tayjkr4UGF4vka17XF4fuFyrGws3Xaya9Fs5u3s5ZF98ZFy8ursxtw1Yqw1DAFs3Jr9I
	vF95W340ka4DX3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JU5cT9UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QS-iGsSHWRdyAAA3L

The XWAY temperature driver is selected by a boolean option under HWMON.
With HWMON=m the selected built-in object is not included by that
directory descent.

Require HWMON=y for this platform driver. This avoids advertising an
unbuilt sensor; it does not implement a loadable XWAY sensor.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the MIPS XWAY defconfig, the sensor resolved to y with
HWMON=m before the change and to n afterwards. With HWMON=y it remained
selectable. The CGU accessors use ltq_cgu_membase, which is not exported
to modules. This was a Kconfig test using the kernel dummy cross tools;
no target binary was built.

 drivers/hwmon/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e1a4756a35e1433493271ba65b65f7fbe8..9c4dacfc4125e406763c2f9d40e29c9f4f097e33 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1238,7 +1238,7 @@ config SENSORS_LTC4283
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

