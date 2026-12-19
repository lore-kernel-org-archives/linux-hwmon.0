Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651586;
	b=4wlBUqj48jq1E1r0JBYzeKmNTRtgJDVNErt86jieWABp1KC9ArG4pi6hdmD5S46sfMDS
	 8vaW07kjyvJaspEuv85H2X5Huokw6YvgQgOklo2OExv21H1stGWvA4y9/CEt92KwMn+BA
	 Ah94GxHjDOEUoX1shWzuAL5DheYWKMRlafT+6PnK6njdpzqCjXGnBhM86xy69UZCjrx4n
	 E8TajkTiB0a26EEsoTIV8eWFpdwbj5SPq1nMgm9flMi/H7KRGa2jWeetQPjMUkwvvwhFo
	 dscSoSmr4L+qtl+l5H1iiSeqTev9cRKhNks4/5Fkbonvnd2u/veOCdAU8+D3OcYoQVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651586;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=A7WAd8mbg/V39KFm2fGnCHiHfwoaZnB+OqVLLxM3XYI=;
	b=2zdc0NHN9eGyIGqWypXU7Khk0GsaSaEwPUug5n67uFiVtkJpfG9CAkV7e15c5eY5hBzG
	 kRbqPdpjev3BwVp3e4kbjVfmNNj7iC3zU0WPfcIur660osEB9Mc9ymrO4acfL9q88oFo7
	 Ro4Ctahjnx02oc7nvRyx0sbdzJXRLKhA04RhyUdanRvwUHFITVEWWBCUSConmipX7ejeY
	 YTxpraNflmAvjY5HkLKOeQZyr55TcE+/EgAAWWwwbFxjSHBKvA2ZTInG5kBdNxu9NgAqU
	 tmzwctvIR5v8RJUQ06mOSj/tG63swlJGATdICJ2ZgNrul4qID+TM+tCskud2cr1SMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=O2tDmFe+;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E678606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E678606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=O2tDmFe+
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id edBSxNfrUAR1ielIQx8kBC; Sat, 19 Dec 2026 03:39:46 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id elIPxCtnMl0cZelIPxeLXw; Sat, 19 Dec 2026 03:39:45 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b25fc81
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=uO_3fM1HJxPAke1YeUwA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=A7WAd8mbg/V39KFm2fGnCHiHfwoaZnB+OqVLLxM3XYI=; b=O2tDmFe+yxGF
	BnJ91a6rjVEuPYAO3Ao5rQR86LdLD5VF/HohhLAJfOQqWSCXyEzKONNcjFH7cuIM6QAYNxnG+OvTW
	0a6k9KQ9Q3C512M8rEu56rhGYHkDA/WxlgbMdltC96zaKhDssdE/CPKYzQ6lkMYpkmugyeHlF7hTh
	f7ZTYnDQ00AxA4KSIz4GgyeGa4WMws2vfkeWBPAPGEIZW8oenhtY7vQBeXMT0kFSxRLMCRwU39VoL
	OTzekv09Z/3AcY/kEuu6vBQgFkUn2JwDJeSr8l9oB//mhhnyyRwA1WMj7y7H/Y8U3JaMbnzq8715y
	dz3oDWSLcgI1qf21OidadQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60408 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xelIP-000000016nD-0tbv;
	Sat, 19 Dec 2026 09:09:45 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Nuno Sa <nuno.sa@analog.com>,
	Radu Sabau <radu.sabau@analog.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 2/3] hwmon: (max31827) Serialize temp1_resolution sysfs callbacks with hwmon_lock
Date: Fri, 18 Dec 2026 19:39:38 -0800
Message-ID: <20261219033939.4045643-3-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261219033939.4045643-1-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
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
X-Exim-ID: 1xelIP-000000016nD-0tbv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60408
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 22
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfP4PIxQNHJdvTyONpZEg2nKfMKeg+ugh8krT1vLLw0eLeMtxCKKN1uOOGA9r+fRXAnKWhD8H0GJOPujbaxb8ulbYWOw+wF+QpOdbPRz1mI/5XcdBDTDi
 uZL3GvyOt/cDAwypUMqGQ677FmgZC9uaEHmjlJQfrI1tKQasl0TGoH36u+SZQZZXVyQqj5DkCtOzOHjIlR2OPSZ5FdiBDvcfd+0200GXMJsQdbnJyAfuPiaa

Commit e1c4d5db9a87 ("hwmon: (max31827) Rely on subsystem locking")
removed the driver's private mutex in favor of hwmon core locking.
However, hwmon core only acquires hwdev->lock around with-info read/write
and pec_store() callbacks, leaving the extra_groups sysfs callbacks
temp1_resolution_show() and temp1_resolution_store() unlocked.

temp1_resolution_store() calls shutdown_write(), which performs a
read-modify-write on MAX31827_CONFIGURATION_REG, and updates
st->resolution. Without hwdev->lock, it races with max31827_read(),
max31827_write(), and pec_store(). In particular, once HWMON_C_PEC is
enabled for max31827, a concurrent temp1_resolution_store() can write back
a stale configuration register value that clears PEC_EN in hardware while
I2C_CLIENT_PEC stays set on the client, breaking all subsequent SMBus
transfers until rebind, and both callbacks can issue transfers while
pec_store() is transitioning PEC_EN and client->flags.

Acquire guard(hwmon_lock)(dev) in temp1_resolution_show() and
temp1_resolution_store(), and only update st->resolution after
shutdown_write() succeeds.

Fixes: e1c4d5db9a87 ("hwmon: (max31827) Rely on subsystem locking")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/max31827.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/max31827.c b/drivers/hwmon/max31827.c
index 05de44963637..4050df125d9c 100644
--- a/drivers/hwmon/max31827.c
+++ b/drivers/hwmon/max31827.c
@@ -7,6 +7,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/hwmon.h>
 #include <linux/i2c.h>
@@ -431,6 +432,8 @@ static ssize_t temp1_resolution_show(struct device *dev,
 	unsigned int val;
 	int ret;
 
+	guard(hwmon_lock)(dev);
+
 	ret = regmap_read(st->regmap, MAX31827_CONFIGURATION_REG, &val);
 	if (ret)
 		return ret;
@@ -466,14 +469,18 @@ static ssize_t temp1_resolution_store(struct device *dev,
 	if (idx == ARRAY_SIZE(max31827_resolutions))
 		idx = ARRAY_SIZE(max31827_resolutions) - 1;
 
-	st->resolution = idx;
+	guard(hwmon_lock)(dev);
 
 	ret = shutdown_write(st, MAX31827_CONFIGURATION_REG,
 			     MAX31827_CONFIGURATION_RESOLUTION_MASK,
 			     FIELD_PREP(MAX31827_CONFIGURATION_RESOLUTION_MASK,
 					idx));
+	if (ret)
+		return ret;
 
-	return ret ? ret : count;
+	st->resolution = idx;
+
+	return count;
 }
 
 static DEVICE_ATTR_RW(temp1_resolution);
-- 
2.45.2

