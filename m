Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765659;
	b=FVczy7W/QSuqWkg+arGwuRVP7UXqGsd6/d0hYdQSMDkKpykT2MKFz99ju5RNvU3Xh3fT
	 RaiwBjEHiSKHqKhp0DPbybMZufZVMcNMIwf+CUP/e7KKVC+I+sVzoPSAmbjIRfZHuuWpj
	 rF46M/iRLKrYlXjqeUMsu8rnWAD7pvvuUg09h5ByfysNDcKVIGwypbZho6E2KJi5C/LpE
	 ayKqJjaJFQVvEUDLcHAgd594VsDPY2ib0Pm/cNi6q23GGNC7iKKQ7iDc9ig0wuCpcp+oK
	 L06tjEzN3w1dILk9LZTKi1/uTs74+AfSAfA/sqFEE5MCMxVTTvPlw+W1goU92fX/E3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765659;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=;
	b=fq+7DQDk0EDmiIV7iW++0qB7qiheLQOnxzerx89nBQK94YD0tZsngy/6/iNypXI6Tq2S
	 hmRqajLPU3q1a7TnNInO/JIMJpIWRfn2ew89FBCISmpFp7ubpn7d42DHjGIwVRyVZnfIe
	 2mtKvGgrVvvzTyA7IpugdvD0/9dPbFSy9l2Bif6yBJwkJP8sM3g2TvQ9en+mSIcURA5iO
	 ll2RcXS0m6zQzFBwOwjQM+3VCxLtjWZlY58ozXmt8V9UXPkYpS7vERulwlZqhOfhmCpr9
	 QxWQch1doy6GYjF9UG7X/S0IoJ9X/x1EH+BQQnVjp2NsA3Xf/eccUDQnFfwq5pmLJAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57EE7606A681
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 21:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57EE7606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id b25vxDLAtV16Ib2pGxwtBw; Tue, 08 Dec 2026 21:34:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2pFxopCo4Qrnb2pGxsS9u; Tue, 08 Dec 2026 21:34:18 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1877da
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=JKehuDfFQZTrFoS_TUgA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=; b=FzCSkDIwpwuv7BfhNg5hfwWEml
	CD2hJy+S4hAY4ZAcqd1KdBLWqH8Jk4CodI/O3F96JQP4Dd+eKHEjUD9nXh7ZI2NuhddsdG/zsE7/M
	luPn2WH4I7H7Vk+UTRM/tBPfds3gVHDSLJs4kraAJGPCYgFDPoO4ZE5bANtfVSmb5tON4J5XL45SO
	fTlhl2BDkqvw1hCjlKutNe0vUCBOJJg6e6mv3IupgeEkVv0rUpvEGDsD3Ku82clPUGovH7Xng2LTf
	jIlO4ETSPOVYQLjJELoTG5i2PX89JNXA6Vw/BIyWYrRlk0FnHqlW72sywBlStZhY9VAKnrnoZqPvb
	LLJydmbA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47056 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2pF-00000002uaD-2L4I;
	Wed, 09 Dec 2026 03:04:17 +0530
Date: Tue, 8 Dec 2026 13:34:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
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
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2pF-00000002uaD-2L4I
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIcYsbU7x8jD7ZCpZmLHAoXFJ9Lh5iZNt8u+e9Ppa4lEA7w+8x3nHfyYBEGdWMHVZ4DkVekys+0Lx4YW/j6+WJ6gIAzBQmO45KhvxOIzZm82tMxG4ZOt
 u11oeBfixLZXSiycVGTbwksWFC01nx1SalS/vQLE4EkGObggPi1bAbKr4HNA7bmpxMp74XVn4rtiHXlK4RTNw7hPVCBivMwOl4SyCtEKf5RTyzlwKNhGyRoj

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.
> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter
