Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887043;
	b=eul6rVFyquBwISo66CMoMidcMuW+RJ+1O6vGmfx4eElDO0UDWNukJALoc4cEfd09alEF
	 T5sCZzsmP4KmFL2s4Q61Af6mieoD32pIsWHHFdjSaRAhHL4dQZySx89BNxzswgNVSMwGE
	 Q/T+8/7/Y82hB5uV77J8tDIwfpxhkREsI/6Jmk9/MixlaMQfIzEjchCzsw8TqBfcasJ8c
	 i/JzJ9YS3Rj0u0ZiBIN1UNVY/y4Uh7HYexBTintApj6pu6L+2keovKkLnzdUsoaAc7dzG
	 uMC+noYQKcVIhRLYaCopUch5y+akuEtAdMFAKJfUHCVOXz6gqKQF4ztejZNDkRfu9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887043;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=IFnB6CDvFZiq3onzUpoPrpFUC6m1eqZBJ4AIlKa5sXM=;
	b=EeDUkTXQlhx4bLLKDSm6IcW4Zm3MGEsuwO9XinS8g8B+V/AVVJtujibQlcUKjmD147KE
	 QN/6kSeMS4kSpaoFrugkZ/pI3N/qoRwJUo/7Ikzp0McQ1THGnC1au1uoTEftHG19SXIKm
	 br+uSPp7BIYf7eYgMs1023fhjDtLcQbHLkHCqNqmrKX5CGqSdRQ+Ju9Cfc+rYpWu1AcTp
	 +Cq91VtvDXEtn0JnHvBussaL9uFvGxBYKJEUi3j2mkWh++8mdbPwpqNN5MKqAvcRbdoup
	 P+h5q6RB06o0RKpNZRTWxKfgwWvsMPCcI8r4yJaC8M0rRPRwj/WDuUCEFRymj+qIBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=s1JA2nuo;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA8D606A321
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 17:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA8D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=s1JA2nuo
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id X3zBxgkQvyb4YXMG2xatjd; Sat, 28 Nov 2026 17:30:42 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XMG2xhCDeSgq1XMG2xF7fM; Sat, 28 Nov 2026 17:30:42 +0000
X-Authority-Analysis: v=2.4 cv=c8KrQQ9l c=1 sm=1 tr=0 ts=6b0b0fc2
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10
 a=WoPjCpCImSOVVK_ux44A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=IFnB6CDvFZiq3onzUpoPrpFUC6m1eqZBJ4AIlKa5sXM=; b=s1JA2nuo+uv99ocoP+8wse7oPO
	h5wK6VChdJJDJmAh21mX8mHNH3MpsizXvhJOP1PGF/sWUjNW/m/Qro0l1ZEHd6gSRwelB7KDiDuuP
	20vVHko47ZfBEvgKFw8tT1F2HS4V9HtQzOmgJPb2Hd2idqQYQEUEqSt+ysR8KVKdRqe9qiRm5GQrI
	EKMVM+YWYyUdjfGSytL+zKaHjKCLmHMAFmFMHhgG9Vsa+NfS8gciED+bDfI3OnHsXS6IH1fMaKJMA
	IwgBKAEu5Uw36BKROf0h/0rmz5vGHUi4OFqVFvopTrpq+LXwZ+eLs1tc6WfvBs2zjRLWB+lIlYDUP
	RnMAMD9Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58730 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXMG1-000000002pe-3ByJ;
	Sat, 28 Nov 2026 23:00:41 +0530
Date: Sat, 28 Nov 2026 09:30:40 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (nct6683) Make pwmN_auto_channels_temp of
 NCT6687D-R writable
Message-ID: <68a7dde4-5a62-47b5-9203-b892bb4a23bf@roeck-us.net>
References: <20261117071645.587863-1-tomasz@bojanowski.me>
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
In-Reply-To: <20261117071645.587863-1-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXMG1-000000002pe-3ByJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58730
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMPn/pDD1eSaF0QiTNnJmH4WKly/qjQN+Msjw7JzLT2TdzYQ4dPg/ux60mYAIFncx3wvkR0lrBGu+FUstZ1yMKYFNW+p6Vc38XqA2M085pNTCUTzPNEl
 fSQgs6A8FfAuwsH5rsKbKaEmI1TjZoOwb+8GWKgiDRzD7ji8SbT5NWxuZvXtRk8hs1NRLbJqSKo2NwclTh2zYz80snRE73i9DUp2xCDZA0vZYKAMyAGbernM

On Tue, Nov 17, 2026 at 08:16:45AM +0100, Tomasz Bojanowski wrote:
> Allow selecting the temperature used by a fan curve on MSI boards with
> an NCT6687D-R (customer ID 0x20d), in manual and in automatic mode.
> 
> On an MSI MAG B850M MORTAR WIFI, the BIOS setup offers four temperature
> sources for the fans: CPU Core, System, MOS and Chipset A. Reading the EC
> before and after selecting them shows that each sets a single bit in the
> lowest byte of the fan's source register, the bit of the monitoring
> channel of temp1, temp2, temp3 and temp4 respectively, and that nothing
> else in the fan curve registers changes. The other bytes were never seen
> in use, and how the EC would combine several bits is not known, so only
> a single temperature reported by the driver on the first eight monitoring
> channels can be selected; other values return -EINVAL. The range can be
> extended if a board needs it.
> 
> The attribute is writable if, when the driver is loaded, the curve uses
> one such temperature. Before each write the driver checks that this is
> still the case and returns -EBUSY otherwise, so that it does not overwrite
> a source which could not be selected again.
> 
> The source is written in a configuration phase and read back, as the
> curve points are. If that fails while the EC responds, the previous
> source is written again. Sources selected through sysfs are restored on
> resume, after the curves and before manual mode.
> 
> Tested on an MSI MAG B850M MORTAR WIFI (MS-7E61) with pwm16 and a test
> curve rising by 10 per degree Celsius around the measured temperatures.
> After selecting temp2, temp3 and temp4 in turn in automatic mode, the
> duty cycle followed the curve for the newly selected temperature. Invalid
> values returned -EINVAL and left the source unchanged. A source selected
> in manual mode took effect after switching back to automatic mode. After
> suspend to RAM, the source and the curve were the same as before, and
> manual mode was still restored. With the driver unloaded during suspend,
> the BIOS restored its own curve but the EC kept the selected source, so
> restoring the source on resume could not be tested on this board.
> 
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
