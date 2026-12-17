Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538173;
	b=boLTE7aGjUrrPuGu9W9xJg0u5YeLOt/FOrW6PLiRaTnF3fXVQH5g4kh+aCLAna4narYI
	 ByV6WMZG4zXn3WwKuTRuk3p8heJIW5Xbb9QfckI8EwBs2us/xazV4Xd2//FWjDG7fi67m
	 ky1M7Q+Cn+JV2Mex6SCWdAxQefj0zdAW2aHfNoAg8KmjGtjGtijfsJzo2vrdmZxs2/9N1
	 UCyOcqCdq+xssh9ee9Y+NUDTBfHmfIDGpjQ2wlxLRz6Bk1MbHM0H2nNAHpCDX4PssdJbQ
	 nN7YUUIBusILIwKoW6NawqMxCvejo70I+Fp8lrdnz6zSSqgW/RR6yTIsemQ/KEq1kqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538173;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=bc/M6loIK4S2FQawt+73IWqxZHOYcUqwbG835sHZX+c=;
	b=jbRqMncZrWCDJpZaHaBOr6amaCxERu/eGzy7u3aK5xXjsNkAwXUx+CXs65I/a40rY21l
	 v7A3Qe4duMarlcSsuS1A+glwaQwhiMTG4tirbTgASngdnjoUrj/7l09/SrWYnA9LxmCRt
	 yls1CQZHPa4+7QcaT9dzr/MZkh5PP+uV+kvDV+pD7O4TNU8rvGucHN1sA7x9b5YsP0Gm4
	 gQvNOdnWTF72XJIf4MfdVfY61w8B8sKLYotdDHtq1F+a457ompdmtR/fyNrwZ9wCPm54L
	 y/9vT1Eyii01hFLnL3OZDMzfxj1A2B7HJIYzzmoB9HxCD8Q6Rghq3tlgPf0E7LL0giA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RXkvdMT9;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAAE606A32F
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAAE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=RXkvdMT9
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id eEYgxI2HNX1kweHnAx7EuK; Thu, 17 Dec 2026 20:09:32 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHn8xOZ9lhDA5eHn9xd7jQ; Thu, 17 Dec 2026 20:09:31 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b24417c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=BxgfbMJPAAAA:8 a=_jlGtV7tAAAA:8
 a=v5gCgrvKcO1-cQUxAp0A:9 a=-j4ASRGczZqhCHD74e4j:22 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=bc/M6loIK4S2FQawt+73IWqxZHOYcUqwbG835sHZX+c=; b=RXkvdMT9QJYr
	g/KCh6PaUYjYLoD7LSpFzf4pn1DcMA6fa2i3xbaZ/surG0aFnS34lrFuPF9Df+BFRKKF8fBqv3eql
	G99Xy1KofmSrQKsxeAExjN6SUK+tYOmQs/upf4CRMs2/l6AOL24BIA6tC7v47W8n51r0M/ODdwvUf
	gi4F5SRG5Uu1WIFiXpzOBwPmjLjTp8RfHt+Iw2nYavxZSA/lrNH2WOac4q8qDSn45X8REEOOuONEf
	dmxJgxQisuaDkRbUre4meOKZvbvplc5fqESukboVTGSA6zzXQifwUV6YUORfrldS4ONg1dk7ejqmt
	w7gMAr2Nzv17MbmF5gNHBw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57094 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHn8-00000004A2G-2W80;
	Fri, 18 Dec 2026 01:39:30 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 1/6] hwmon: (emc1403) Fix diode fault reporting on EMC14x2 chips
Date: Thu, 17 Dec 2026 12:09:19 -0800
Message-ID: <20261217200924.989903-2-linux@roeck-us.net>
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
X-Exim-ID: 1xeHn8-00000004A2G-2W80
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57094
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKzCyjsnMlCRzUreZbk7PcqQlF+VlOpQtet0Lr7eolPtCkvTVJlFOOlhQndGt6fdpltUnRd2yIKr5+aPIFSYr4Id+2OJi2CgCs6jhwiWcSkqcodrAzjM
 C5jI0cf3k2JPXkkbQTycddRUWFFfzYlzxSLhQbE9g0HfgegCnZMr5rf21tl9WCe8/uQwHmzVaQPdRPvFAYRP6sA4qXDlpUcSfLL5rtiRcMRQx9VxYFUZFdJN

EMC1402, EMC1412, EMC1422, and EMC1442 report external diode fault status
in bit 2 of status register 0x02 rather than register 0x1b. When the driver
was converted to the with_info API, the special handling for emc1402 was
preserved for min/max/crit alarms but omitted for hwmon_temp_fault, causing
it to unconditionally read register 0x1b.

Check for emc1402 in the hwmon_temp_fault case of emc1403_temp_read() and
read bit 2 of register 0x02 instead.

Fixes: 1094360dc860 ("hwmon: (emc1403) Convert to with_info API")
Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/emc1403.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 97508a2ee852..48ac0d471488 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -370,10 +370,17 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 		}
 		break;
 	case hwmon_temp_fault:
-		ret = regmap_read(data->regmap, 0x1b, &regval);
-		if (ret < 0)
-			break;
-		*val = !!(regval & BIT(channel));
+		if (data->chip == emc1402) {
+			ret = regmap_read(data->regmap, 0x02, &regval);
+			if (ret < 0)
+				break;
+			*val = !!(regval & BIT(2));
+		} else {
+			ret = regmap_read(data->regmap, 0x1b, &regval);
+			if (ret < 0)
+				break;
+			*val = !!(regval & BIT(channel));
+		}
 		break;
 	default:
 		return -EOPNOTSUPP;
-- 
2.45.2

