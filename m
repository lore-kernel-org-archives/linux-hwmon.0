Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362426;
	b=HvN3wPEYKQAjaHaG4RSTzG9EAtcJ0h6961+kpnuCmw5Hb1tvtqGg9sdHxJTnQ6mvxLrx
	 VWp6SS9Yp0A7HInh4PSLcRpZFQh/Wp9b0korDbAV4p/Zl1VtACzMstrwPSpw2/4bqhYOw
	 wsh/nMZ6tqIgF7pcrDIrmQt9P7ALcGpaIze9pTJ7EBnGSWzqUecFScB8AZkl9VBDWxqVg
	 2LEAT47hpU2eOIJrJjlSbe6Uip61JNtz1duifKtMoBh7tkwFZtarmoOToCq6i8AkUfLuV
	 v8HB9yvIvMLgmP1bCzaHjIgzRgHI1L/u8/EuLeA105Rd0MO1Ok6jhRNbyYeozJ9gf3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362426;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=PFAYJN+yI7XWExMrlpBRAAdFxZCXlfElWZfb3eeUXHo=;
	b=pkA7iqZshpLbCb3FEE9URMDb8hGTsbvG9fEfO451G3BOarqpPTurjqC3WWTDt++Ed+Ih
	 XdsQb0WKuPnQ83Zl8+h5U1S7zYuXC3j3g0pob4u/ziTkf/fBbo8m5YCnvvwst4+2xQR7H
	 phn2PM8hEnjD3780KTjq2lsHudx4fRjI/zdnPutpY6nUriSAsMcKImUgIHVvx8n0Grykt
	 e3k8aQ6ns/50F79mgknwTjxb8jrqLIJMpSpGPR6RTc7Es7UM3hnjUKf7abXWIX7SoqXeQ
	 j5vmdmN+kHK4qs5PT3MXu9mHDePgVhCd7u0eDrZIw28gq/oEjuSc3UekUO3+eMlzYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="i/dLAm0Q";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18EC606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 05:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=i/dLAm0Q
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id Z8fDxjcypV16IZLvVxN5xD; Fri, 04 Dec 2026 05:33:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZLvUxSPviI1BWZLvVxn4Fe; Fri, 04 Dec 2026 05:33:45 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1250b9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Bx0sN5TXytPoWsm3M6cA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=PFAYJN+yI7XWExMrlpBRAAdFxZCXlfElWZfb3eeUXHo=; b=i/dLAm0QMeC3yteJz3VodatuJR
	e2TFOhM3AgbyI7rqVOzkSFBbC76NCdD8WhdGozHcS1FaPD/CyMp3Vfio8faYJBrM7yMBJ0yOpy5dg
	UQ2Y2ADucaxauM8yXEpgpd+zWSvN1EpG3XhgXWo3/bMpwg79OdyrHAHL0/wssXWDcTM8r2fUrGWGS
	pxqMwHXD9WIbnYRKV67fHKqjvK2s2Rlcb1L+xOSAa60yrxLr3K+XHlekK4N7iR/ExKXzTvAYdpT9R
	KfDgOVaF8VycGhKpU5LX0sce78/U35QLxfvIoUKpeUArCYxXHYajQg+XeXNa34JhqkEVtYdNN1gUT
	v5E3LBpQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49716 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZLvU-00000000bZY-1sER;
	Fri, 04 Dec 2026 11:03:44 +0530
Date: Thu, 3 Dec 2026 21:33:43 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Delphine CC Chiu <Delphine_CC_Chiu@wiwynn.com>
Subject: Re: [PATCH] hwmon: (pmbus/ltc4286) support building the sensor as a
 module
Message-ID: <48c3a9f8-6096-44a1-bddd-7084b0381dd6@roeck-us.net>
References: <179634903882.74470.12607115542458648726@163.com>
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
In-Reply-To: <179634903882.74470.12607115542458648726@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZLvU-00000000bZY-1sER
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49716
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLiuaFExuDX8FOIp3YzkUeQTS8uxRRNM+wqaqm49SIUvTsznjY8HZVx28sFLgznmAZhNLpWOgn5Y8TNy0Zr4KUe8f7W8nDSqqXXKOs+v86lsFKz+RW7X
 hc7qaBYnzDF7qRbC2olWDIJRuRmJpse5uL7mDwT0a+40hHT0yBp96IPOYvOX5jydwN7lwU3y1MyB3pgbTWcflW10PC2/r8TLjObYKE12jsWFKQwulSFfZKi6

On Fri, Dec 04, 2026 at 09:50:38AM +0800, Pengpeng Hou wrote:
> With PMBUS=m, Kbuild descends into pmbus/ for modules. An ltc4286 object
> placed in obj-y by the boolean sensor option is not part of that build.
> 
> Make the sensor option tristate. Export its existing OF match table as
> well: an I2C client instantiated from a device tree can produce an OF
> modalias rather than an i2c modalias. Keep the existing I2C IDs for
> other clients.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 0c459759ca97 ("hwmon: (pmbus) Add ltc4286 driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
