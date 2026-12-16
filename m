Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433675;
	b=0i4KUbCXGvDH7GNJNJsrBGzlgXGey6c/1daH1w3ywg/3qaqCbmtn6MCvcDCXvdsoAYH9
	 xOQG9UcEkM636sMsN0pigazRP9OLYmAM576JpAGCNDcCr3w6ik8klYJyjbBOZO+hU6uLV
	 2Ce5y2tPm8/q6THb2JnW1LpxfWJS5cpM3FKPHe36Hg65FlduN2YbbBEf2X5iFJ4OPTURD
	 17ikomw1T3YJyqaBGR6xGX1lq+30Nin7S4jcdljD9Rf6CPYSIGK8JK6Onqji1lcvU7IxW
	 exJ+LpbHyRsMISbkOYlEealpF75WOvNRc8aFizLT4cuDuO9VddX0wzaF/ETqhpf0yYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433675;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=9uyKwdBY9/A9FkaVTqiDHqUAX7LVYWY4oqFdQWqXbj4=;
	b=hkcUt9o5xfCtuQDoodxOj38TE23UzsfQ6FV3WbKB4beMKxxTFe49CWRfT6Q7wPL1Qz6o
	 UUmfoCgr7Sro14MfCZ3dwo66pAa//tnWTwrmVZbN6oOyvbu3KQy3FlI3hZtMy2qvrj6tn
	 1tTZqOURx4M153ogNzlP0bMPpsm4XcVdc07c+kD4YAX0erFyPyzeN0/9M2amDr2yvQyx+
	 7ZtGwZDzw19O5sxgbAbpFWUsttX4w3hwz411tYwbXzhuIKk543+hHtENYQ+K332VLyf+4
	 qSd6K3TZDwembHFv+7FmbUbUTKa/zQ8AaZRW7e3KqyoxZiSnziEoFrqkc+SUC3oR5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jdcXkY6z;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342DC606A33A
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 15:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342DC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=jdcXkY6z
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id daZ3x9wIUAR1idqbixgmzE; Wed, 16 Dec 2026 15:07:54 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqbgx0Izu4QrndqbhxlaJH; Wed, 16 Dec 2026 15:07:53 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b22a94a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=ggywQpPdaNZWaFcY0MEA:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=9uyKwdBY9/A9FkaVTqiDHqUAX7LVYWY4oqFdQWqXbj4=; b=jdcXkY6zgmoWpIeK1qA6/TVjeG
	SAsWwrAtLXjbZIuLQ2awpFjz88iwhxKMvihzIzwoahZPWlbpzDNqClR+GmtwexKcHO7enOMBy+WOa
	kM5cWarUatMPU5Jc6kALlrSWOetSg9o5gQttutgxfyel3yAdv4RCXH0Av3EUH0Zg6Meky7i9z/ANI
	YJVpQ6sHznpYZ2WR3Jfk6RMZU1xlXWg9WDbJRjRDXHZYW+/cq2pOGF+8Tl8EaVaKdnfvmnLWYQnSD
	V3PIK7k8KUJDnXrpRXcAxPxBP5ubJXffSPpJNYqMDNFkSRfRvipo0tA35u4ODqG8pObO8wOuax8YM
	s1zE0ppA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43440 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqbg-00000002j6I-1M86;
	Wed, 16 Dec 2026 20:37:52 +0530
Date: Wed, 16 Dec 2026 07:07:50 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: linux-hwmon@vger.kernel.org,
	Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell Precision M4800 to fan
 control whitelist
Message-ID: <a321f329-d328-42f5-afb5-dc0497c083fe@roeck-us.net>
References: <20261216015918.8878-1-rosenp@gmail.com>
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
In-Reply-To: <20261216015918.8878-1-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqbg-00000002j6I-1M86
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43440
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDomJnyxGAjGz7+Y2mXimVzRaUFrGSy1eT55a8ua1PBx5Bvlvz8OYjdhTbPGuEf2G+neF4TAQ4DeQ+2lQ3R6+nabonE3aOi+nBgJOo46WxWWV9zNtO1D
 eTD9hk8GGZh2lgI1wqIvJdeRg7OsSAY2hBxN0jIy5e8Sx1ddKDsbO2YGpg9ySRBUFGYtk9odivpAg6xlQ9StEIvXmD302gn+UxtUaC8kRFweT19EVcRIciJq

On Tue, Dec 15, 2026 at 05:59:18PM -0800, Rosen Penev wrote:
> The Precision M4800 BIOS (A26) handles the 0x34a3/0x35a3 SMM calls,
> which switch the EC between manual and automatic fan control.
> 
> Without the whitelist entry, the driver falls back to per-fan
> "automatic" state 3, which the EC on this machine rejects with 0xffff:
> writing 2 to pwm1_enable fails with -EINVAL. Writing 1 only sets the
> maximum fan state, and the EC's automatic control undoes that within a
> few seconds.
> 
> With the entry, pwm1_enable=1 keeps the fan at the requested pwm value
> (pwm1=255 held ~4900 RPM) and pwm1_enable=2 hands control back to the
> EC, which then stops the fan again at idle.
> 
> Tested on a Precision M4800 with BIOS A26.
> 
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
