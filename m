Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538173;
	b=IR+QZJSmdP/zP5S5M3KX2gLtTmIbEJGy4jWivmNU2QbBrJxujcjPsUXrVfJaq0W2n3n6
	 UB3BVl3IgeIEu2mTEHKohxQEPN7lWREQP7MM7B/j+cPvjaPufUecJkGMsgkdmRtxm5awD
	 sg11cRUlINoBi1ljBlcX0EB5nV+oFN74XR+StETs1UmmAwXKo3bL/i2aPf6wVxyjHYiMV
	 mLlHgzBdRC2605JWS6vetm7pHk5dx8Sgh12YWcV39Gr7zHHyHrPhLGIVNiXnMXnUMLyRs
	 3X+APy2x15RK2K4d8kDBmr+sUM21uRYUzhnAPeHqJovjRboKG04LW5XQfr5AxK0CXHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538173;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=do6/BhcvM2HvZe00nybVUI1i/yZTD6eGGzH17XxsX1g=;
	b=eD6v87seYeglDZLQ3TfBdvQTq9IN0fEjTIeFjCKsU3JWjGmFJG23NJX+cei/Gt2g0NuP
	 YV8TCbcWtySyYTjxFePB03WdmvYkWaSxY/MNLJRwEm9xRAVyoxxgNHaIojQ19FSFdD9Ow
	 jFkSSsdU05GW5CqwmgxvKaJgArj/1Vu/I9oFdTDvLcQC8YZzMLdLyXbjOppPpPuJ5juZD
	 UkBKUp31DUVDFH/8KG1E8Z8to1/OuCv9K7aGnFNKWMrqoQARs8nk5abplnxtsPQ7c7nw8
	 oyWWrfmnk2RZZoxJBkQmx8NSEJJSQ18i+m4eCT8b7Ivhoz0CaqoUdwRbMkJAL1no26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KzO5SmFC;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A020606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A020606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KzO5SmFC
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id eFwAxIVSMX1kweHnAx7Eu1; Thu, 17 Dec 2026 20:09:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHn9xe87rI1BWeHn9xwFOM; Thu, 17 Dec 2026 20:09:32 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b24417c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=BxgfbMJPAAAA:8 a=_jlGtV7tAAAA:8
 a=euYM3qdOEvnfOJRR79kA:9 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=do6/BhcvM2HvZe00nybVUI1i/yZTD6eGGzH17XxsX1g=; b=KzO5SmFC4uEV
	08rtNG4DGlzx82OnidvvR1Vbbpa/4h87iyr+NU91rrFjwV17Z8bsyxqSWujjenjdBXFoa7h+1yRc6
	Wf3hoGjOasMlMBcjZGQtWcTO+IluY0y41OO49ro30KMe8BH5jNdIVlmzYUqQaLb3UiawDUPjiZCD7
	22vAVbpFzxaVJuBNcDSa27npXeA/TYVLvUjutvJsO7cKuGm91eWjyI8IzilOkudZLJeGm9TA0SPlw
	hzqM6o0cNVcjMEI7R7pr5u/4evMWsunlJSCRWiKCnt2LcDKVKQLe/JTKh+wT/LyZoy5/fDzR7kvKa
	UUA7U1VkbDiJVySwg/piZg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57096 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHn9-00000004A4S-1nYA;
	Fri, 18 Dec 2026 01:39:31 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 2/6] hwmon: (emc1403) Fix negative temperature limit and hysteresis writes
Date: Thu, 17 Dec 2026 12:09:20 -0800
Message-ID: <20261217200924.989903-3-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261217200924.989903-1-linux@roeck-us.net>
References: <20261217200924.989903-1-linux@roeck-us.net>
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
X-Exim-ID: 1xeHn9-00000004A4S-1nYA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57096
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 21
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfILqlBHSJBNuS8o+vIes6sZL78n1i+YJN3wTz/qrkAy3fawq0zZznq0T1H+XdCS5ObzJ/DyvuS/nNsEsRzFqk+Fff4UvXsNbRd70DhqPLFYxhUZ8Xcbq
 GkkgV22pOQPtTinZyabQwVQ18L2Sc2us+V2NZTegS0w3U/vMvagIIQAoydqH8tfzVG6cCuugYhZseernM+xBGGg9AWIhTCN4383z2vRnhcIGMGEXerWmBf6y

Fix two bugs in signed temperature handling for EMC1428 and EMC1438:

- In emc1403_set_hyst(), the target hysteresis temperature was clamped to
  [-128000, 127000] millidegrees C. Because the critical limit itself can
  be as low as -128000 and the hysteresis offset can be up to 127 degrees
  C, this prevented configuring the full hysteresis range below negative
  critical limits. Lower the minimum clamp bound to -255000.

- In emc1403_set_temp(), negative 8-bit limit values stored in the
  unsigned int regval were passed unmasked to regmap_write(). Because
  values exceed 0xff, regmap_smbus_byte_reg_write() fails with -EINVAL on
  SMBus adapters and regmap caches the unmasked value. Mask regval with
  0xff before writing, matching the 11-bit limit path.

Fixes: c82337843dd7 ("hwmon: (emc1403) Add support for EMC1428 and EMC1438.")
Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/emc1403.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 48ac0d471488..36be28fce92a 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -434,7 +434,7 @@ static int emc1403_set_hyst(struct thermal_data *data, long val)
 	long limit;
 
 	if (data->chip == emc1428)
-		val = clamp_val(val, -128000, 127000);
+		val = clamp_val(val, -255000, 127000);
 	else
 		val = clamp_val(val, 0, 255000);
 
@@ -477,7 +477,7 @@ static int emc1403_set_temp(struct thermal_data *data, int channel,
 		else
 			val = clamp_val(val, 0, 255000);
 		regval = DIV_ROUND_CLOSEST(val, 1000);
-		ret = regmap_write(data->regmap, regh, regval);
+		ret = regmap_write(data->regmap, regh, regval & 0xff);
 	}
 	return ret;
 }
-- 
2.45.2

