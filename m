Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538174;
	b=veQTBMcT+/Dt5odgjAnwNe/Hlm60tfEZHxJjRgKBS4+2ir6ZYFF8N+4rVlV89bCfzw4i
	 NSbDSqZqX/lSgER6TYWIp6faata6ckrp7zvTa+KHKa7ZmX76aYLIrxwP+Ym54XksB2yZ1
	 zrlOA8Zt5PiLUib5xytbaMUnDeh3eT5dbLxmAe7WQnkGQzXismNd3OAjWMBjWUJiFdJJK
	 sX3bCrh8by3eRazD6mfB4KgMo0xGrO34nfVqC5qCho0e8l37wQGJLfEMT3rXnMBSpsd/q
	 QitnyeQKLNch+foqh8Lhc5CW36BVkp1aZgI3qOqo2cZMBf7X8gExX+xYqDEIGylvsZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538174;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Ouv3CV920edhIkB1OuJ9Oks6vbqk9ayaB0O3LB/Pkic=;
	b=saafgORs3feScRSXg6hbFQFyX07ReBql90sSlJ6GvZ0D4NMssNYy6oXEAtP+bMFpRBAJ
	 5ORWlQmQCtVScFIjy9ArEC5ZW3xPHspsAMWRdDScFKVHZj6UrPtZlShvmVD8xmM0pV7hp
	 6iwQwQXeqv37UZ8KIgGTEn40b9rFPktSohEcfBN7gFsj5knyKQGOhjrzkET547qhdWErR
	 gWO7PgmluIRKfsoXIOD1bU489T21gZrwgVUEDxcWDh+ZxwJLUsBGNcgxI4d5b+ChS53i0
	 qltKHDkDFEUPnH32gCWtJ1RoQGTfA95VrUx9KgpGH3Tlxw11hajnpQW6slqLuVuoPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=xi7r25cF;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABDF606A333
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABDF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=xi7r25cF
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id eGLnxIeGnX1kweHnCx7Evt; Thu, 17 Dec 2026 20:09:34 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHnBxEsWXxnYNeHnBxsM60; Thu, 17 Dec 2026 20:09:33 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b24417d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gEfo2CItAAAA:8 a=BxgfbMJPAAAA:8
 a=_jlGtV7tAAAA:8 a=pGLkceISAAAA:8 a=fYSEuVNq33Sapz3hUfUA:9
 a=sptkURWiP4Gy88Gu7hUp:22 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Ouv3CV920edhIkB1OuJ9Oks6vbqk9ayaB0O3LB/Pkic=; b=xi7r25cFuXmz
	nbDBFbi2YGqwmK0dr9dCaW2v8L5+fXkoMYY0PdPEwkKRBDpeEond3Rl05T7HW6YYQpGhiIsZio+qT
	Y1nM7KdEIsdaSo1Nw7aTQFphaicQBYGES3AwcLbrEJY0Ah90JkwVMMM6Bf4OGqXHGD3guyi6q5Vdy
	4xMBkrAcC+8nps/qjOLth5bpRGGwI7p3+/B1VI8UwAwMl7fPChVCAMhPmeyGKk0sabzQfyAyv9+sN
	iR1bzc+FbQ/4e+QzD9u1GRJiAE5eUNKITo+4RmE66zzEF3u+WCysPf6KhCKLNNucYi3GFeTEOfxLF
	EQ8U9paH3vSnW0xCVEAbFA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57116 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHnB-00000004AAt-12lw;
	Fri, 18 Dec 2026 01:39:33 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton NCT7719W
Date: Thu, 17 Dec 2026 12:09:22 -0800
Message-ID: <20261217200924.989903-5-linux@roeck-us.net>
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
X-Exim-ID: 1xeHnB-00000004AAt-12lw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57116
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 35
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDnAMl9jjgbxLzlSzgj7Lenj3iNTT9hfq+DNJqa0Hdh09kmEsatgg0JtrwRMtq0cGh2r6KJbKAu5ePkWkN+OTp9PQ1o7VUkG2TAe6V7tmX4ujCIS25Hc
 ZwQ0IVRDkAkUd4w25qkOmHW7TNtBCiTuKQX6PWqpOHBljex69lf4GLQItvj6uFY9f0Hz3vHveWj8vOn+LLtF2X+/5t+qKF6J0TP34mhdkJO9cJ78llca0eVU

Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
(1 local, 2 remote) thermal sensor, which shares the EMC1403 register
layout for temperature monitoring, limits, status, and fault reporting.

Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
index d7873a37c329..124df07ec3b0 100644
--- a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
+++ b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/smsc,emc1403.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: SMSC EMC1402/1403/1404/1428 thermal sensors
+title: SMSC EMC1402/1403/1404/1428 and compatible thermal sensors
 
 maintainers:
   - Svyatoslav Ryhel <clamor95@gmail.com>
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - nuvoton,nct7719
           - smsc,emc1402
           - smsc,emc1403
           - smsc,emc1404
@@ -104,6 +105,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - nuvoton,nct7719
               - smsc,emc1403
     then:
       patternProperties:
-- 
2.45.2

