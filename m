Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651583;
	b=ll9/mLAzqGLMwqIbMzLeqLkWmoRm9Uc76JsBHkXcZKhNUEetn/x4HddfUkF0rw6MNE7Z
	 r0Gdzh8DklnhR9WgFPnDf/5L8xITG0o4EgUO7mlt9Z9pSfHNm5nvmyHzEpEi0yH1NkEzG
	 V3rttXdd7Qzj3neBH7eTDHjUTNXKOvBa3TTmuQfoKCzL5B8fnPXDpaBmIVdz6//4HSEPJ
	 LZ4dFQ66H3EbRfmLUG2yZr1BCHgFwjPb4PWHxjrkJGo7cr1Tnq4dl2UCgA+/AeputjqmA
	 zr9JtCf+I1vL6OF1h2DJC+Ed50snrc5WOlU8B0eZVOuIFihnmVPZvoK9Y5RpWvPV7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651583;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=9YKd/NpjqIvdPT4T3mdw1G4QXZT/qm3SuTB887TS11Y=;
	b=wFNZtGhfdDkIzjkqDRcrswdsTTh1TDOeiclFOnEdA9zvE5HuiqUjoeicGQsuQI2wvDHb
	 W6R/gfJzbWNPXQhNbzYBi2jRf+rgmoiOrAWRVaHewPasCf8vpS/8L2hF5FojAC8KLigup
	 WTAj33b/sGkd2U57uKKX8wg67Du6XTbZdbYuAc/hW9Q7BUmCX9cWX9I/KNie3vi/mPikV
	 xEv1/KLyFPCyQfemD1zd/oiR8Cq1QTXxktmTFCuXDQripZRWC0K98DOy9rrzNssGsivUu
	 XjQ+dSOATmvXk16WdPu7rOjMdXrm96HH/GYffwbFEobge7s3xXk+tibVD364LivZdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ic4ZXBdO;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F341606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F341606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ic4ZXBdO
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ehJnxCtEU4vCDelILxl12E; Sat, 19 Dec 2026 03:39:41 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id elIKxUDLHZHbuelILxxCkW; Sat, 19 Dec 2026 03:39:41 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b25fc7d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=lkPfJnVsJmrz5ueRA7AA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=9YKd/NpjqIvdPT4T3mdw1G4QXZT/qm3SuTB887TS11Y=; b=ic4ZXBdO+ELw8Wc1lyVMGCnpSs
	vgBGe8b/+IUAdHujJWFkSIKFCq2ixRn6RyowJ0p3hr4aKIWa2z6wOl/i9JdAmiRX3+Pww2gNcQduE
	/SS8UbQnXGKXnYybQOTmgKDdMCgiRO7NsedVnC5TBXlMFJhiZyLna+t3iDtFtTAdxKJmzsiCAvUiZ
	Vlpx7RK7qF8FIVIcv5FPiLDOwweCFiIc/yajBKCTK/Qqo3SMIyRAFxZtZuHFL0JFL72Hk/OtyQ9uC
	UfBJ2UXFI/UVeXBUL+xrx1lfQC6mh8wr0wOxgOO4VvTlohU5qINxuVx70lzbb0LYTAVn0dh05poK3
	xgzRgAOA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60394 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xelIK-000000016jD-2qVD;
	Sat, 19 Dec 2026 09:09:40 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Nuno Sa <nuno.sa@analog.com>,
	Radu Sabau <radu.sabau@analog.com>
Subject: [PATCH 0/3] hwmon: Fix HWMON_C_PEC handling in core and max31827
Date: Fri, 18 Dec 2026 19:39:36 -0800
Message-ID: <20261219033939.4045643-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xelIK-000000016jD-2qVD
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60394
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 16
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGxOknus+XK4lMHa1AhUHDQTIUxRN04loRs5OmlAXmnQb7ZIxvkuCBbYoDd4JT356aT9ZPzrd6Y/QnKtf2RIqZlAfHmzvL9RQjCvqxFENdUUfl9o3Zr7
 u7rQ9FDl18Hf9KEvalB6tliEiRxwebdIBWOOuUa3z3i1TJDKzEZsq2lKucNupxtdL5VG1A8YMLWc6CyAjofuk9nOL3fD6wWOckz6jGNT5C/72aifE3XBWZQv

The hwmon core previously assumed chip-level configuration flags such as
HWMON_C_REGISTER_TZ and HWMON_C_PEC only appeared in chip->info[0]->config[0],
and gated HWMON_C_PEC registration behind hdev->of_node and chip->ops->read.
As a result, drivers that place hwmon_chip outside index 0 (such as max31827)
or instantiate without devicetree never registered the pec sysfs attribute.

Enabling HWMON_C_PEC across all hwmon_chip entries exposes two latent bugs in
max31827 that must be fixed first, as well as a failure path in the hwmon core
when CONFIG_I2C is not reachable from built-in hwmon (CONFIG_HWMON=y,
CONFIG_I2C=m).

Patch breakdown:
1. Fix max31827 to use custom SMBus word regmap callbacks
   (i2c_smbus_{read,write}_word_swapped()) via devm_regmap_init() instead of
   devm_regmap_init_i2c(), since raw I2C regmap transfers ignore
   I2C_CLIENT_PEC on adapters supporting both I2C_FUNC_I2C and
   I2C_FUNC_SMBUS_PEC. Also preserve PEC_EN in max31827_init_client() if
   I2C_CLIENT_PEC is already set, add a devm cleanup action to disable PEC_EN
   and clear I2C_CLIENT_PEC before vref is disabled on unbind so host and chip
   stay in sync across power-cycled rebinds, and switch Kconfig from
   REGMAP_I2C to REGMAP.
2. Serialize max31827's custom extra_groups temp1_resolution_{show,store}()
   callbacks with guard(hwmon_lock)(dev) and only update st->resolution after
   shutdown_write() succeeds, preventing races against hwmon core read/write
   and pec_store() (which could otherwise overwrite PEC_EN in hardware while
   I2C_CLIENT_PEC stays set).
3. Introduce hwmon_has_chip_config() in the hwmon core to scan all hwmon_chip
   entries for HWMON_C_REGISTER_TZ and HWMON_C_PEC, start thermal sensor
   scanning from index 0, drop the unnecessary hdev->of_node and
   chip->ops->read checks for HWMON_C_PEC, and return 0 from the dummy
   hwmon_pec_register() when CONFIG_I2C is not reachable so drivers setting
   HWMON_C_PEC do not fail registration.

Testing and tooling notes:
- Compile-tested with "make W=1" on x86_64 (CONFIG_HWMON=y/m, CONFIG_I2C=y/m,
  CONFIG_MAX31827=y/m with CONFIG_REGMAP_I2C=n, and CONFIG_MODULES=n) and on
  32-bit i386.
- Runtime-tested max31827 PEC handling in UML via a temporary KUnit test with
  CONFIG_DEBUG_SPINLOCK=y, CONFIG_PROVE_LOCKING=y, CONFIG_KASAN=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, and CONFIG_DEBUG_LIST=y on a mock
  I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL adapter with a switchable mock vref
  regulator, exercising PEC enable, reads/writes (including negative limits
  and temp1_resolution), corrupted-PEC error detection, PEC disable, and
  unbind/power-cycle/rebind.
- Verified with "scripts/checkpatch.pl --strict".
- Not tested on physical MAX31827 hardware; sparse was not run.
- The fixes, tests, and this cover letter were drafted with the assistance of
  an AI coding assistant (Gemini) and reviewed prior to submission.

Patch overview:

  hwmon: (max31827) Use SMBus word transfers for regmap to support PEC
  hwmon: (max31827) Serialize temp1_resolution sysfs callbacks with hwmon_lock
  hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read

 drivers/hwmon/Kconfig    |  2 +-
 drivers/hwmon/hwmon.c    | 30 +++++++++++++++++++-------
 drivers/hwmon/max31827.c | 55 +++++++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 75 insertions(+), 12 deletions(-)
