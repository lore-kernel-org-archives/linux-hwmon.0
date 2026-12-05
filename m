Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488067;
	b=l7/9Hu3Xup/9rw2KbuK5uFHU043cEn48g+bz63YPu8ievOWIbGnXOUrOGLOWjET51ihA
	 zo1ANPgJk1tGLu9p/+97JOs0wwkFyAIAYMbVCj3u/e/Nw5ayDW5sgUFf4eDpkwdE15AvB
	 m7JKl4XOyYs/UIFW7B4p3SkVHjyIEFDIJD6vk9LYXrihi+XamuFM6MSIxjxhavfdH1EYu
	 M6p5PJliWqltqfZ8KGalikAmHTFEAQIt5jlt7loElvoXEUf3GhqjXXtjByHMjqk04Cg2B
	 +abUmsdGYJPrYgC9oUXVrR0AwM5HVwEjox/rK4b8UwvrmHNeAWUgizQoWUmBH24A4AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488067;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=beTnoRigdGbkk403FvGXBT+Hr0iIUF/tglbpcNullnE=;
	b=lo64ypqiTvoAa/eIchJl04Dj8W3DKfB8LDVK4+TjoLvLr141afAx6D5XycbCNIzZjV07
	 UmkrgHXJzBsJpk0uvy1PwhWTa0UMJbw5BkfGJx6dxWKS5y7FF8j0UbdGBG6zxHQuWOTck
	 LwqgndaIQg3T7kAbRyYWsEODy972Bx0ep62KDJwVuUkCo3n1E9RciLgwy7TbOcNglOErq
	 dBnBCfwQAY0wjzuNeYKMDoQvjlwJHfPVY2uKnlD9zsGJQwbZhTfnO/To7THOqB3fapduB
	 5Gc2Mza/6ymO4TFhGV97Pmw2artSD0ClG8DoXPrGBrbmuL87MUtiWgww0t3f/J3HGSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bjbepLTp;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D60606A32F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 16:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D60606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bjbepLTp
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id ZmYmxNZEHOOJnZsbyxoS3L; Sat, 05 Dec 2026 16:27:46 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Zsbyx2xvOl0cZZsbyxPgXV; Sat, 05 Dec 2026 16:27:46 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b143b82
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Xv60KJdS4U87wMpr9j4A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=beTnoRigdGbkk403FvGXBT+Hr0iIUF/tglbpcNullnE=; b=bjbepLTpIHHsvD18A/XoDvNWHk
	lJvfi5mEwsPu+BdiRHNj8TjAV1+gUo10z4qAcnBZOqvzBGlXXjnICyzVt4iXjfR5kRVdgmNaQ6R9S
	r9eRSN6NaAzoSC5Fo9qo8dwVa2U8gOJRDgmegLeV4Wi4nqf61aE+SYQN/rlGKEps5MycXC54UWXQC
	PSnt2dTLrKV3BD/9S6ycxyoHm83bkKJ0cAbjbZU82r+8Diuc+kbc0PVgz/kpg0b4kX3+8WFrgRF0Z
	m+kWZCMRklOhomoc8mrcOVI0Fe2SoiSbRkiJgjD0Gr9TRPEwlrRTJWYRqLI3LVeVOe6FeA54MR5Ex
	eSwIvebA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53632 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZsbx-00000004KZd-3E0r;
	Sat, 05 Dec 2026 21:57:45 +0530
Date: Sat, 5 Dec 2026 08:27:45 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: linux-hwmon@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] hwmon: (emc2305) fix division by zero for a small tach
 reading
Message-ID: <3df20c76-328a-4fff-8a49-10c628a17d50@roeck-us.net>
References: <20261205012416.100-1-shxzhaosr@163.com>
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
In-Reply-To: <20261205012416.100-1-shxzhaosr@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZsbx-00000004KZd-3E0r
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:53632
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEp0oPjjSC/9rPnXQvu/tteWxzoimNQ4HN7bzMr1Kuwr9MLGnXtacXPByUk6Nb0LBjgrDI03YxncPaBtyvFw920aMTimrjDUs0iR6zXKVdcV/el90QEf
 tg9TScVMbRWpFrbHph5KT96/Gr/uI1VmkbqDzynkigHIkEGqRNKs2/x3rMcK2NyRzOgAGxN3duq4A9RbU6lsrvBWemVkBJUng6HS77hWh5NBUNDJ22eaEyTs

On Sat, Dec 05, 2026 at 09:24:16AM +0800, Shirong Zhao wrote:
> emc2305_show_fan() guards the raw 16-bit tach register value with
> `if (ret <= 0)`, then shifts it right by EMC2305_TACH_REGS_UNUSE_BITS (3)
> before dividing:
> 
> 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
> 	ret = EMC2305_RPM_FACTOR / ret;
> 
> A tach register value of 1..7 survives the first check but becomes 0
> after the shift, so the division is a divide by zero.  The register value
> comes from the fan controller (the driver never writes it); reading the
> read-only fan1_input attribute of a faulty or emulated controller that
> reports 1..7 therefore crashes the kernel.  Userspace only triggers the
> read; the zero divisor is device-provided.
> 
> Re-check for zero after the shift.
> 
> Fixes: 0d8400c5a2ce ("hwmon: (emc2305) add support for EMC2301/2/3/5 RPM-based PWM Fan Speed Controller.")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Applied.

Thanks,
Guenter
