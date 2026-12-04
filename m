Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362366;
	b=MPAtuqileX2hY0c098ov9oIAZxIpPlkjf6BR22h9qZExWaAlelYzDzfd3VdsYjxSX2a8
	 GJapFFsjnE6GxI2jwFTQb17o0SifXijg99jWT1rdpvUwtSGFM7dV2Yzl9fP+Db1cK00RI
	 flJxnYYMYQvU5s8Z0YtFTIL+1bBu9A1YbzdBm9MzLLgr45ZPy6+lw/8jkeM5lJyL0FGKs
	 o5TFwQ/E0n2EZ24Yv9RlsJOB5RTaYE910JuECr9Q79PPEChyB1TBIAlbO+0aRefpmM/5Y
	 A21+JontylQkWGgEGy4c/khDrMT3t3a1icF7w6sDNhByhzQUhbgYvDaRLj3vYC5jt6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362366;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=0P79EcVopPxGOvriPgEnaPG1RM3Qdi1QPCFLyBEk9Eo=;
	b=cfeQsbfNDrkYP/TSlLMIqOgBNZ12hHCIZ19LBf3Di9soZlvlyiFt23Z37rWIvbJuGsvs
	 55FbVxfmOS8UTHQhciPp8Gr6KP5mzX4aysw/+nKZ/OWRyyBpj+MbabH3Ul+pKttDvfP1P
	 +EicMb26hwS4ICCzETWVE9n0IZxLT7x/jReUHXq9RrRLmWbCamkxtmtBWlYyfA2FQbGd8
	 w5IWp99SaN5JHblYmsgirE5wEWfRSJjP5CFurC1rXvJNSWhp2lNp62IMpTP4BumCV8lL7
	 rEo02q7DXLlJl48Dlxx008Ar2zVBlPhqsRPv56T/iNrMqLknBaZkPJpYn/cF+SMHfCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=IPBMLAw9;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8BE606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 05:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=IPBMLAw9
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id ZDuMxlXWTV16IZLuWxN5fi; Fri, 04 Dec 2026 05:32:44 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZLuVx8HbRYsqSZLuVxTtaj; Fri, 04 Dec 2026 05:32:43 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b12507b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=9MDRqcYBW4wMODXjstkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0P79EcVopPxGOvriPgEnaPG1RM3Qdi1QPCFLyBEk9Eo=; b=IPBMLAw9VIHLJHLbWgC8J5Vi1E
	9f/XcR0Zg3GEUSAHZrw9t6XOZ8vW2yRQ0jqW0kWIsWLCF4qpVLq3GKHHjlQrT+W3nBE5CvUUPiNHN
	oOW+AYmtPMm0YbK8spdLHPz3oVQMgaj/ZV+WeB+9jNi5DWbEZ5+JjQm85pXJhQdOIuUHvT+fO1SO0
	CuRFkvSUthgQDekNzjMIHuTDXKsXDYYMpHwQQ5K1HnlwDagKu6+SorEC45pMLJ4VnKwZd4pgJsMQ5
	AoGUD/YMNsU6UPexTuRGIRJ/3nCMNo5aWjOa9di30Y0GOdW1HPwftEL75KIn/hcCYqgxzjfNx5qFR
	9kqEQP0A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40968 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZLuV-00000000b1M-0zxG;
	Fri, 04 Dec 2026 11:02:43 +0530
Date: Thu, 3 Dec 2026 21:32:42 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Liviu Dudau <liviu.dudau@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	linux-hwmon@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] hwmon: (vexpress) use IS_ENABLED() for
 CONFIG_REGULATOR_VEXPRESS
Message-ID: <9266c6b4-b544-4403-af51-5d313f6e3a7d@roeck-us.net>
References: <179635096045.74470.14679551183623100373@163.com>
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
In-Reply-To: <179635096045.74470.14679551183623100373@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZLuV-00000000b1M-0zxG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40968
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJMGCyoLtT0KbODcwEQpwGh3vf+7+Ec9JeBYFptu8f33JxrvhYgANZh6bsgBmUtfgy8q0JZn6Q1camelnW53f3pp4wc04Hhy7wmHfQVTogUf/Tfc8qS3
 7yRnQ1Bxu/mCsm2xR1GyC5OBKoAE3AiDNtXR85BuOjdFub+dW6eNZGhZ6zTi2L+ruudvl2quqaktNer3Shr6G0HPULQVw99Rp3aQAstNXOTT0IzczgvfPep7

On Fri, Dec 04, 2026 at 10:22:40AM +0800, Pengpeng Hou wrote:
> Both the Versatile Express regulator and hwmon drivers match the voltage
> node. The hwmon driver is intended to expose voltage only when the
> regulator driver is not configured; its current guard still claims
> voltage when the regulator is modular.
> 
> Use IS_ENABLED for the voltage attributes and match entry. The other
> hwmon sensors remain available.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 48ed88772446 ("hwmon: Versatile Express hwmon driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
