Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752446;
	b=gmjNgHSJ/5pqAstbHkAOhtMnQOlkWr1XW2gx8UNBCDQBxGqzGFABawjrecJ+IBH10lSt
	 otsfzXZKbzq0wIdBe2nMA1zNhTqC9n34e5fg7Xe6nBdmn5gjA0tO34uDyokoGOxp26hAK
	 E7vafO0Scjh2T1UpMZbV6yuxsP3PVBx/UnEaP4Qx62xQY/I3/9h6xBKVuKPvMlJKJMNpl
	 krC5tzuJieWk0vtTqrlyADhYHY/cdVlalQ4FE7TeCl4j62ovdC7EM/TM6bdyjnfbfHuoL
	 wCPaCKUk9LbFCy9uD9fTs0I9t8RXyjKBSbU7SJFJT0Gzlt5Q9IpLN+o+IVIA2DyArmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752446;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=2KP73V9gME4tJocSniDsl9ADrLVlJUGAe80oPjiBMw0=;
	b=ubBvY1K2lVbPEwJN/3DHQmKXfpei7fCUMGB2AUwp4w3IDtdNWRcDVfJvgYxHcul1qzkY
	 kg/sWZGQUj0VibCz7GDofmntI3X855TczMk4Blyh4N5okMdeQ/aSmMwyemrIxNW9jiOKB
	 V8Shz/SlnYextztHPYjc5DT9gNe9gHND2XuA1tQA0mfJGPPU0puIEebDzToUiYpGXBmxr
	 pUh0blcG+NPDrGwE6Kre0XD4RC0JJA8uj90ANE3Q/woMTSMIDexS39bXbKXmbUH3bfwyU
	 a3PUoWMQWIYok3mSw7GBzALxVWfCkf0i/gX7UK2HcmxGTl/lBG+82lfZNgDZFuDDvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0BrVEVfw;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B954C606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 17:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B954C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0BrVEVfw
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ab1uxKHbzX1kwazO9xqnBB; Tue, 08 Dec 2026 17:54:05 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azO8xJADXI1BWazO9xKXXZ; Tue, 08 Dec 2026 17:54:05 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b18443d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Q-fNiiVtAAAA:8
 a=k7HUN9gdAQc8AZQ0w0QA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2KP73V9gME4tJocSniDsl9ADrLVlJUGAe80oPjiBMw0=; b=0BrVEVfwD55CPUgnXhAwrkyonL
	Q0OamPPlEDBsOvbRCU3Zn2qBBo6d/ECvoonlv4DHK+fWCWDkC2iOUkzm1b/QqZdvPcDWTzKWf7BkT
	+DaMRyy9E6o4JMbhuP1DNY/gQHGAJ7zRdYBWtLBW/OG9iGclf3+d7fzX+cRAxn6QUnYfH27iC57so
	jqL/jO5LlTAY8QZMKcEPsbkNH2t30/g3nX+5L7emmUr8QnU1xo2MKwml1rn8mX+iaf372cYlPaVpo
	N/knZUcEVIGxv9bMODiQP/Msif6F+xawpB/xjqtW+o4TULi1e777xZRewgzpR+1j7MOlQkr4LciOA
	bf6JncDg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57744 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazO8-000000018ll-1xoa;
	Tue, 08 Dec 2026 23:24:04 +0530
Date: Tue, 8 Dec 2026 09:54:03 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH v2 1/3] hwmon: ina2xx: document INA232 support
Message-ID: <2847a964-8c5f-4cd5-ba20-ecf041164cf4@roeck-us.net>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-2-florian.fainelli@broadcom.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174532.3114634-2-florian.fainelli@broadcom.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazO8-000000018ll-1xoa
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57744
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIq6krB0abbvgv8fIYtb3fl3MyK9szqmTYzshxQ8yqG+qa5HtxVm+9fD2CWpo1+2pM0QUnq6ar6JCJEa9f6dsMGu4v1N3kJYHF86DEkIr0vkzy4jH9hW
 VyD9BcHkAI+QuwTImBk1JzvfJbqFh55SB6ZhMEyIzDY04QTlXNvcomBjljNJfcCMbWNAhQY6TfC51FhE2XRdJNXVwcBrc+jlHUYcO5Z2FKM2DZVT5lZM8erw

On Tue, Dec 01, 2026 at 09:45:30AM -0800, Florian Fainelli wrote:
> Commit d1db9b08fbf3 ("hwmon: (ina2xx) Add support for INA232") did not
> update the SENSORS_INA2XX Kconfig help text or
> Documentation/hwmon/ina2xx.rst. List the INA232 in both, including the
> supported chips entry, the description and the alert/limit sysfs
> entries.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

Applied.

Thanks,
Guenter
