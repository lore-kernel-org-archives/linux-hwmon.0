Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044880;
	b=Hdu2sQTYZRasEQ5VG/6SumSMh9OQvV5uSc2eIvLhKJup/4JcsHcD3GiNNXeNEJPg9ODW
	 cXO+VmJ6Js/5I3Sh7bwTNrrfrfjQ7ZpOP4mBrETmCIYtwVLmtkCbnpyGJVSOUxpVAtW/3
	 JCSg+FqhzJw9HjSoR4bM3EApLdeywZoZzBUcaFsi2gBhVTCvggBW1/Rb5cMjQD+UjxG9L
	 s1AAu/Yt/VtF5wim88Deaf8cG0OKei7bccbhjERzXphhF6++tGfCOPgDPn9ReHTB59GHs
	 hdL4ovXgCoLlEF40uoa6LYHQzJ3DE0yxeZb1sPkXrH53p7tUZzxkJKrAdu5wEvqDk3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044880;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=C0kwSGVXl+P9oANjiylweXveN5RxepQ88vm2d7oz/xM=;
	b=qASsJiBPxchPqy9YE5Mv7YVjOfeLRsOPWYgr4oE6DGkD4BLvgrCO4S0mJEc5YCcgMZ2p
	 GtIKurDcVCJ7Sov9gC9NYHJdKRa2r0h0wQ0qwN+AlxRQzDcsvSKUR/uelJkZ0WyLNfwAc
	 ozh2LkHZMskw/M+eyW+/gheE4i/MiKySc+hJqUpUPhF9cI05MnmHxpE1PzwkRhyTr2z4L
	 s4cGrlpWpjFIRlUKHtgyOiFdhDwfEGj1I3C+7WltJjSZ+kAMrECKBlV3OvSWyf5Ec/PmV
	 7+GoQqYPWvxsy/KM997oCnV3EBjMmIiYjEFMkRlbGDBFqz13WBVDaPPC2N70Njzs3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Iyck+Bso;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D7C606A31C;
	Mon, 30 Nov 2026 13:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D7C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Iyck+Bso
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=C0
	kwSGVXl+P9oANjiylweXveN5RxepQ88vm2d7oz/xM=; b=Iyck+Bsozl4ksnvlWy
	w/qN2WXlScKJTjr/Qumnk9D37iw+ixNTs4hrKJqowYL8PE5RhrF2MuZJCiWR5tah
	5zlaiMvEHikHY9dewXp/8pUSqmeTberKM4lEaUfKYeAO9t6NPVwaMCLH0b9Qa3/O
	RAV3fbhwimsOWyU3ZCZaR0QGk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wBnVjg3eA1rXgcmLg--.15288S2;
	Mon, 30 Nov 2026 21:20:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] hwmon: (lan966x) Select the MMIO regmap backend
Date: Mon, 30 Nov 2026 21:20:53 +0800
Message-ID: <20261130132053.82864-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wBnVjg3eA1rXgcmLg--.15288S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4fAw4DXrW8JrW8Ww1xZrb_yoW8JrWrpF
	Z7K3y5Crn2grW0qF4jvFWfuFy5Jws2qrW7AFs7A3yq9Fy5AFyI934jq3yagas8Ar4rJr13
	trykWa48CF1DZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUzBT8UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RhKE2sNeDgTDgAA3X

lan966x-hwmon.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/hwmon/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 18c682e..8308489 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1020,7 +1020,7 @@ config SENSORS_PROM21_XHCI
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

