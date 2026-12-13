Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174623;
	b=lBSxd/Uwv+5Hj4w1voh8+WbSwGST9w9Mh07HNWGkoWfvS3iszgFi3/IkIHLEB2OgL6vG
	 OUa3uuFmLzvbiUZClbftbQ+Wp1iI6sFbHXZFoZ62h+m6veelEVh+soW1OeDyM7qO04lIY
	 oXiAFgs7si5XXebaX8kcdGGRM1RO3j6ikhmbab/gK13PJJFXQNX0dhZpc74JD1zc8gY6e
	 y3pyhBPWD6lISW/jwoNzrT1jufs2Ko0az+jOfgTZpt5pvE06FWx9H7U+1Rq15n4KDLQ+c
	 XV+zcQUnz8keN6SwjJXepz+gbyt6R6OvnEqirrg26eteZCZNeHyPUPg2DGRve8dqLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174623;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=9nSccjcdEjrbW9jtRb7dXgLZhTUj+W+lgL5xMj84XFo=;
	b=XDqlzJb6fE8oq0eNcalXkcDljjadEBfH+9UfYFQtY3lMPy+QODzZcrUrt8PjIjMFzIfe
	 h1v5LdYN0M6ISfKj6xFm0UOXDH6a9CwChwCURb4E9Zf4uzEFEkfDVnJGc54bVg73+o9xw
	 7eoUWFwlSgiQC/UUU7tznJkvitarspiuLNPr1BusjzOXyVgPNuGGzeqKZ1YYvDYOMjIka
	 dR7fKelZ14hKLJmiZEXN+WscpmBFEEDkLzwpUbuOMUgdbVuAydNjlIFA/x+eyY+gb9Lo8
	 +BjKUhk1xBKA5y+kpzQ+SBtFawGvcG9GfK0VPX13/Oq9xcQhkNvYc88KFgjkqZohK3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OzH6owE0;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1957606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 15:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1957606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OzH6owE0
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id cYsdxtogrX1kwclDMxTw4Z; Sun, 13 Dec 2026 15:10:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id clDLxNgdwZHbuclDLxwcdU; Sun, 13 Dec 2026 15:10:15 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1eb557
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=xMuVnn1iFIHWjrb05jwA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=9nSccjcdEjrbW9jtRb7dXgLZhTUj+W+lgL5xMj84XFo=; b=OzH6owE0zJmZ89VEtbbbOx6vsk
	6p78GYWPRvXl/xbZVHM4EcZLAQd660kyQNG45Jt3OXQbst0F4oK6X36jccg4p0KnxPMJ1GhzciKz9
	rkOAz+XJGipF1Qkr0xxhnunQYzgi1G80Xt1d7xFQFDIxQrsBN/JqoTKG8ijzNxBbcl4FlUOy0IK2B
	lvgFQgHx+dJGoPX6xdTAnonhI2XWkPV1V/yhAZVwvwulkCUaOHvrFL86ASHuL42wah4JnLRQFdnbr
	io2HvD/thNBAAiot2oogh2LoHFAZaIQZWILwrlpaa4jcgtaV3H1La1eyjZ7r0fbuipxQ0GXIUBPh1
	TPcR3XBw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51094 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xclDL-000000036EQ-12md;
	Sun, 13 Dec 2026 20:40:15 +0530
Date: Sun, 13 Dec 2026 07:10:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: SHT15: move to IIO or keep in hwmon?
Message-ID: <8d8857ec-ca45-4fe3-a18b-f47ef83a80d9@roeck-us.net>
References: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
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
In-Reply-To: <tencent_AFC2E4FF51249F80FD1CBBD4CC3C55EFEB09@qq.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xclDL-000000036EQ-12md
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51094
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJO3YBHg55lWpcxs6JKTD+H9WbozCYV1MvXYy7qXYmdnpNljJsRgJfay5ZGdBKvgj1QWcWjyZr2przgPtV6i6Cix8MufAV8XyKa6ScG7JUQ+CPC3LTU5
 +DLj7KJ0UtcoMmeEFJ70FycXggJC/Q2opMOiiecVZe26XroBI8xsCfdlFhlcSu7s7HEWnNgLSt6djAhvEXoOUjiI+iYML8ND82q1QkTBwvB6v1iMCCnlAx2C

On Sun, Dec 13, 2026 at 10:32:02PM +0800, Miao Tianzhong wrote:
> Hi Jonathan,
> 
> I am planning to refresh a couple of older sensor drivers and would like
> to ask about the preferred subsystem for the Sensirion SHT15
> (drivers/hwmon/sht15.c).
> 
> The temperature-only drivers (e.g. DS1621, LM77) clearly belong in
> hwmon, so I plan to keep them there. For the SHT15 I am less sure: the
> chip provides both temperature and humidity, and hwmon has no humidity
> class, so the driver exposes humidity through custom attributes. The
> device is connected via a bit-banged two-wire interface (GPIO), not I2C.

Please do not make up reasons for moving drivers to iio. From
include/linux/hwmon.h:

enum hwmon_humidity_attributes {
        hwmon_humidity_enable,
        hwmon_humidity_input,
        hwmon_humidity_label,
        hwmon_humidity_min,
        hwmon_humidity_min_hyst,
        hwmon_humidity_max,
        hwmon_humidity_max_hyst,
        hwmon_humidity_alarm,
        hwmon_humidity_fault,
        hwmon_humidity_rated_min,
        hwmon_humidity_rated_max,
        hwmon_humidity_min_alarm,
        hwmon_humidity_max_alarm,
};

If you have a preference for iio, or dislike hwmon, please just say so.

Guenter
