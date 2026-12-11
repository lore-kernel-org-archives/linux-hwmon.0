Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960850;
	b=G9EXNXrADein3dUOtzBNP5OZ8eYqo/Yo8B/PRjUf4fhO+ZrXWiRwk93/3nCoUFINF5gf
	 U6v/FFGIqFzKP2NR/zQnmaObNB5rVZa+BQQjSygvAMjKwfgDPNoxO6YtUMQ9kEh1GCizN
	 M++IAj2iIQFm615iGP7SIBMcZzuKypCAsa8mpWoS5JucXypRjq+qmkHhA5VPybzGp8Sg6
	 aGJtrFdPf7PZJPMQIJ7CFQ6pRgkT24YevEybqHkRLDi3GFAHKoyxrgITwgqQojUmghgd2
	 w8iaX0zQ0eaGuX9aYe9xCrNZawV4d1bKjp9VCD4Bem54Tn5Qd59ZXBwYpMQl8ZgGvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960850;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=phPbAGjWQz5gm3bpyEQl0mq7HjTuM+8uSt7xtUUmCs4=;
	b=OjhCVUJp+i6xZOe01sji8CQoZ6iirfyMq5FB1fRbHyPjtRifeS9ny9ZV5fyb3spNULGF
	 AmdpDkVwjVm2k5rmg356hyvbinU/esavCebOykmNZyk+Y7qvDfMrv+GLpqs2POBbKZXCc
	 QDU5l+4m9jFozuLrptOFQtptZMgSG+mvpMGOvxokrkhVsDX1dPkGYOpGldlHiESQr+gH+
	 dVTtQwn6ndo778tWv8yj8TXqB72coMj2wCu0QI6yLATMFc/hhESlOR6hoHoq+QdbSY5dW
	 PlQNpLalmtgMPoPuBDptXtrZeI/E1EcBZ12+Su4L9vzXGLIfitWlbV5z0FtsLEWywkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ugwvH8Cx;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88D7606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 03:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ugwvH8Cx
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id br51xrN5eAR1ibrbVx24BF; Fri, 11 Dec 2026 03:47:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id brbUxhxY8YsqSbrbVxQddV; Fri, 11 Dec 2026 03:47:29 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1b7251
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=Defske_praeNIy9OCe0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=phPbAGjWQz5gm3bpyEQl0mq7HjTuM+8uSt7xtUUmCs4=; b=ugwvH8CxBXP1Fu9DdnX2DndB8U
	YOEpV0wu0775wGBLs1aycrmZ1G4wBgYcwujYY6lkgvIA1XuIW30cykPUlV1Dw5FjDOUGm4PR2Di9Q
	jEX9k+svXKqzoOScquqvRMxlHuteJQPL4mWcG5EXViFZ8j2tAvVRlijY67QgiB+HothdAr70hzsYB
	ZJw0FKT1KOG0tTr8ARbudBUBL2BId6ydTVvgccGKuawxrOMxAgA3ZZS5gkjPE2angWfAuUnFo9+6o
	Niq+fY2nI7jeC4870FmO8IMdSNTJBLWki42ZkLVvxnkGi77zRMtsgnZkMzB64ikRgOgR7vUXjfBFl
	yqZ7K+fA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:54224 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbrbU-00000000Npl-21LO;
	Fri, 11 Dec 2026 09:17:28 +0530
Date: Thu, 10 Dec 2026 19:47:27 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <7eee3282-c44e-49dc-bc5b-6b661488dcd6@roeck-us.net>
References: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <tencent_7D5CD8CF7F8B643DF086639ADA8167EB3D06@qq.com>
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
In-Reply-To: <tencent_7D5CD8CF7F8B643DF086639ADA8167EB3D06@qq.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbrbU-00000000Npl-21LO
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:54224
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfL+JYi7MGrzFTIiMvhGzEyO88DVmaD96q9nUWqkcVfjtyvVTQFy/BYknYVPxCK8LS47Cf7I4q995wY+3XEg4WMkUBIUIT0wp24U+usyNxHtsQhF6AU5s
 piplrgCNk3BFOXn1gFMyww0U4zsz73UsHcAPjibIZbKoV7z1AYrTGYp942k7b5NDeTHptSEwGlzB+cSakUyOlxkTBgf5OHCbKdSUYjNGVdQVZVoRYhmo1flp

On Fri, Dec 11, 2026 at 11:40:44AM +0800, Miao Tianzhong wrote:
> Hi Guenter,
> 
> On Thu, Dec 10, 2026 at 11:04:48AM -0800, Guenter Roeck wrote:
> > Do you have a hardware monitoring use case for this chip ? It is a pure
> > A/D converter which should really reside in iio. ...
> > I would very much prefer a rewrite as IIO driver if that is possible,
> > and declare the hwmon driver as deprecated / to be removed.
> 
> I use the PCF8591 on an Orange Pi Zero 2 to read analog sensors
> (thermistor, light sensor, potentiometer) and drive a setpoint through
> its DAC, so I agree that IIO is the right place for it.
> 
> I already have an IIO driver working locally: four voltage channels, one
> output voltage channel, the input mode selected by a nxp,input-mode
> property and an optional vref-supply. I tested it on the board and I am
> about to send the series. I can follow up with a patch that marks the
> hwmon driver as deprecated.
> 
> Max offered to do the rewrite as well; I am replying to him so that we
> do not duplicate the work.
> 

Excellent.

Thanks,
Guenter
