Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538168;
	b=qEOGMNhDnXmTyTVcOTNqvYDm8OXdglrNqUHGpKwnF4qjli2kh2xMNFWGzZBpfVI+xd0S
	 Nw/vO0VZm/8+Wgqhg1CbbqYhoWJSpl8fEVMypTw7INj+sNV0FRLnoLAV4pK65vAfP1yUZ
	 fbtw+qLJ402e/ZCqsKKLhcDl4zA4B05sAHybuBda7SJfnDX6LCFFl9wiTN7YTyRwc6L+B
	 K9JP9Yp6A1cEMpSfr7EJ1QpSAeoDQnpjzHfuXB/+vN51x6/QpZ6a9l0xCgZOUG7mXxOxp
	 Blhh97f8YABiRy3V6t+uS5ZpoGSnURSsvcqwsyWpu6Gd8i3wlxtEhLPGGQJBCrohTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538168;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Z6vwfYSorf4t7qtbpthtIyaHcVjNc5GKkF2JwWb0S+s=;
	b=qxNhHahqUjgx0WB6qYPLc5CPT9xhbrf3FRCOE3Ucdkj23lzIF2PC2Gq9+mM8MJTTypFs
	 ieuUy+kjvH/PEazJ1kRfWZMF0lxL5/Mylm7vWOeFh5NamMzN8aHqKwdee3MYEmCzNJDPQ
	 BD/1VtI8rBxo3JQ8Tl/S6qdWJAehft9OleOl9rPX2bU1QC5VnzfIpTGhpu4HGOIY1Ap/n
	 thav/B8b4isLjY9a5sV/oml9hbCF+kaonZGw+NB30rVK9p3qHZ5W0+QU2ES0i3eg5Dche
	 UI6tRJzwA7PM2TooRvAC+kBAAGiEMwgST1omOwreEbF5Ol2qtlD/wNhzDRSJkKkgR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5ENhQIST;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C540D606A329
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C540D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=5ENhQIST
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id eHe0x5KQF4vCDeHn4xWp2j; Thu, 17 Dec 2026 20:09:26 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eHn4xa5yJuGcDeHn4xEmal; Thu, 17 Dec 2026 20:09:26 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b244176
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=MO0KxLtrXCYdb8DCExkA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Z6vwfYSorf4t7qtbpthtIyaHcVjNc5GKkF2JwWb0S+s=; b=5ENhQISTiAkaHmjx2cQYDpjMLu
	l9aS1LfAUBCJUjDICctutGFtl0kPMAgOnoKQTUanvzNL+Bbz7hbcBG7Wy1RK/bDd8v8aJD7LdIjuI
	8r8WCtoSmnkvC96zQJr87SMH9VnbK96oTr+H8NGBx5ZwZv55TcqiusiQOJzCelmJcTYNcrz2iOBjU
	89SB+cFZ/E0kTEw72jESCOEnhcOW7JN0On1hH8i0GFC4jhp1puhFP9BEfFTWliZjy2Uva6ys7TPxo
	jlIUbWxVgkL+//IuahiifVFP4IK+hLu+psaokfXZcGuUtICT7/U0IGhIQeNtim9exGB46QjDCc1XC
	YqIPLy3A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35806 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeHn3-000000049yW-34BF;
	Fri, 18 Dec 2026 01:39:25 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: hwmon: (emc1403) Add support for Nuvoton NCT7719W
Date: Thu, 17 Dec 2026 12:09:18 -0800
Message-ID: <20261217200924.989903-1-linux@roeck-us.net>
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
X-Exim-ID: 1xeHn3-000000049yW-34BF
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:35806
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNb3COQpn1Jj6KgUCJ9+CU0Ty7I0tK9g2iBg0VLFDtqpWH5Qj6zFlVcjJw7oDPm5Dzh+x9HNC74Uwyjf+qS0xj2EHbvq16JqIFTwuYvy29tVTwu4nyFO
 jJxjBlR49Uj8Anq/0fuW/KSRVWJpCX/xDFOZrdbuM3AXUdaNfnJ+amn9TUtw/qoNUlR1FzYkgWPA9J9goaMC/1XH2y85GVGYmYmG3WHC19pdCXDptm560bJM

This series adds support for the Nuvoton NCT7719W 3-channel (1 local,
2 remote) thermal sensor to the emc1403 driver, along with bug fixes and
preparatory cleanups identified during development and review.

The NCT7719W shares the EMC1403 register layout for temperature inputs,
limits, status, fault, hysteresis, and conversion rate registers, with
separate write addresses (reg + 6) for registers 0x03..0x08, signed two's
complement values (8-bit local, 11-bit remote), 5-bit critical-only
hysteresis, and conversion rates up to 16 Hz.

Patch overview:

  1/6: Fix diode fault reporting on EMC14x2 chips, which report external
       diode fault status in bit 2 of register 0x02 rather than register
       0x1b (regression from the with_info API conversion).
  2/6: Fix negative 8-bit temperature limit writes (masking regval with
       0xff) and signed hysteresis clamping (lowering the minimum bound
       to -255000 mC) on EMC1428/1438.
  3/6: Add the nuvoton,nct7719 compatible string to the smsc,emc1403
       devicetree binding.
  4/6: Clear the standby bit (register 0x03 bit 6) during probe so
       conversions are active even if the sensor was left in standby mode.
  5/6: Centralize per-chip capabilities in static const descriptor structs
       attached via I2C/OF match data, removing scattered enum checks.
  6/6: Add driver support, I2C detection, Kconfig text, and documentation
       for the Nuvoton NCT7719W using a custom SMBus regmap_bus.
