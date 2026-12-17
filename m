Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527379;
	b=uKYNWJrmU08LFV0o+2G7wWnS1W5KKuVKkH6RoZHrLn0Evodyh3gS8SEUyVHt5tlCPTKt
	 Z7gfIswUi9Hmi/ryWJq8MfbYQzqKUn+7Gf2/HJuEWKy1BnQ6NZW8e0L5vq3g4O8vRn+p2
	 shH2e6lf1PoyLnauGPxCIqEOylPF3CKMtWqHvmeHlLn2H2tVAs17hoLdn1AEOB6CoWlzW
	 PpE3IH1WwgLR+uhuUE6iBghMWg0LPl8qomFs40K0F44OGII5KRu3BXf0Tqart1v//K4Gy
	 h7c/pZhNvrQzWWA73LlPJRHYiwwH5MTBfRamlg+dP3bu74lwdaz7CJoMzmLnQJKdRRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527379;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=oKeg2a6gUyET6q7dOIBKjD19S+0pcAkXQSNhrMz+fgI=;
	b=VLCDHXYqRAZs7pfnEDDCyhCyt/0rJg2FyVpc8FkgBisS0z4wEtZutt7AQqDTdhd99S3I
	 rv0YWxjK1xi5xQG9FlzhTD2PKvWXYtNxwOWOLVgaCMCyvnJatqbls5xbwPPUaT32i70r0
	 2GEAnpSrqyhpRl+3Dg74cR2XStlXc8rsEtJdbEqAE8g6IbN/xAuJu8kpGVun5/agVPZkW
	 RsYL9hi7KblV4P1SDrrPmHs6tX5qTI8Ec+77AANyD9cVlKueRP3ZFlgZToOSMWJQiG6dE
	 WelIVgxskOueVJul3iFrZHwZ67cGQCzbKkP8Wn+pSFirRCIzbygOn8p4xXGvl3fMRJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wkBTtdor;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D673606A323
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D673606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wkBTtdor
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id eEWox3KrkVK9UeEz4xFiAY; Thu, 17 Dec 2026 17:09:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eEyuxGriHhDA5eEyuxWbm4; Thu, 17 Dec 2026 17:09:29 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b241752
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_jlGtV7tAAAA:8 a=4H9w2huqknGSPnKYj_UA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=oKeg2a6gUyET6q7dOIBKjD19S+0pcAkXQSNhrMz+fgI=; b=wkBTtdorPg0ShlVql3b5wBuZU5
	f+6GE21urnlUifzGbuZ6rWhwVL7yGWHjX3zgaOlEfmZBI/xIYp5x4n07q06bNOj4Hx9c6vb6APXG0
	ePZgILTzSqBlt/PUzbtlMjkmMGUBEgEMUzFEnOZFBGktdqS+MbnTAPSNUWPvpfGBLz+3Ja+I/Po4Z
	7E1zoT+pI40q74Zl9Jg2hafxvkNkhyJ24zDFMYNz1FbcB6SWw8yj3F3IOkLFG4C3fpod0ap4iKvyn
	+Y0znRecQZNhsyoiOuD6eHJVioqfrt/iGYE+4gH8kqxX3JEUhcY1z/RFpnFnBmTrsXcvWRl+1SxU2
	4SwjPTuQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37470 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeEyu-00000002ou5-1h3Y;
	Thu, 17 Dec 2026 22:39:28 +0530
Date: Thu, 17 Dec 2026 09:09:27 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2 3/3] hwmon: (nct6683) Rely on the hwmon core for
 locking
Message-ID: <74081b18-2c95-4f38-8533-88e50605f760@roeck-us.net>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
 <20261217074242.189824-4-killallthehumans@gmail.com>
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
In-Reply-To: <20261217074242.189824-4-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeEyu-00000002ou5-1h3Y
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:37470
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBlLa8osnDwMLyHt6wXJFSd1b6VFB/WSOilk63JBVcYSI3UnpZjrx/X5mJqYm4b6YztYkb2418wP8K4UDtymDbQ929xt4KMp/EOSuF+zDRJhYvzVr6Du
 VvqebOT3p25pR/50spLrVIZu2MREqRiokd6JDkk6f3UOCwm8gvrDi5odW+gCf11qDUmR2QH4aNUs/HNBOxlZX6KIkP/WIh2rYspO/4Q/PSR5tvzDZaCj3b5Z

On Thu, Dec 17, 2026 at 07:42:42AM +0000, Darren Horrocks wrote:
> The hwmon core serializes the attribute callbacks of drivers registered
> with hwmon_device_register_with_info(), so the driver's update_lock is
> redundant for all attributes registered through the hwmon core.
> 
> Drop update_lock. Use hwmon_lock() for the fan curve point and step time
> attributes, which are in an extra attribute group and therefore not
> serialized by the hwmon core, and for the suspend and resume callbacks.
> Keep a pointer to the hwmon device for the latter.
> 
> nct6683_restore_fan_control() runs after the hwmon device has been
> unregistered, so it no longer takes a lock: no attribute access can run
> concurrently at that point, and PM callbacks are serialized against
> driver removal.
> 
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

Thanks,
Guenter
