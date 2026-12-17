Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527404;
	b=YNRSUXK9FmxpDmPN04qfQYoc4CGul1fCHGPxfHjTnyHLOXlsdYupqe/kqCpivb5XP4G2
	 JAnrhYxyfU1V4vbf+lazqHgy3Aogk1aRj1Chx/iS9J2tIltvq+IE1+0FcAmSdaDFMFjXd
	 8vCxZdBgdPWtmIYfGxWW4r6ppa3fS7jiI16AFC494/9Z/OF6iOw6/O4FzMrxk+sKMsx08
	 KSATc6x8rsLxAF/DI9CY715v4mahmmMYyuocR6cPikDH6CLYDEtJETKSytlfK8oft8bx0
	 RQ752GqnKvuzaIaaqmUb36fsywGkUS4Vz+mLnfhvgrhHvOoyBl+dHVssM0dgQFElsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527404;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=1KqJP31WWaJMAm2je3Nx/JZ0CTZ/1NO86e+3bm5OgiU=;
	b=MYGBsKGM7QPwVaJCnPBFqPW/pfbp0L+69/5HLDk/5FXQTD88ZYTnyuAl6Ogzxbp9lNWO
	 CFjQgPtK3Q/qLcDUgsM9rZqX1GeE/QgCuc7mgSBZiW5s9zLtjn217qOztCQ/ygFr9kNuA
	 hgkb8Dz5+ic/PvwWSL2uAPlCDr+7ujyYMtqJkytUD2YvJFDJI2v8+2Pt7z5naH+jvsli0
	 9vaVeQm4+dflPzy39qkAGJ0v0ZGO/RB2qNYlaSpvTGjmoaoLqzII1JUcE+04H5lnCvC+t
	 LLCrcCJ1pIufhbepBDvvgxpLUVcWZixEAeThku015p+paE59nNl8B4kXmecacIxtEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YZDDuIRt;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3952606A323
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3952606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YZDDuIRt
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id eD70x3icg4vCDeEzTxTyWr; Thu, 17 Dec 2026 17:10:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eEzSx3uJOl0cZeEzSxhVpo; Thu, 17 Dec 2026 17:10:03 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b24176b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_jlGtV7tAAAA:8 a=AvuErKRcFSaielDq_OwA:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=1KqJP31WWaJMAm2je3Nx/JZ0CTZ/1NO86e+3bm5OgiU=; b=YZDDuIRtTQwN0L7kRJtXFdgRnp
	TGdMLMmKkL/e7VA/qbgkwnT8qhKBKDoLegQASVabdSKUxQOftOmB69J3LciK3ePrd92CsEHkiMxvf
	MzdZntU3c56qbA8W6K2OwO2uzXf/VCSehp6xHkrGkrn0FIrW4VbYj8hsYMr+yYTs6SA7T3ow4newr
	4tH9Z0xMxBCApALIuEJB9ZOeSHQIGmx82VTtgryK+VzxcaLnx36ypNMneUtQcocGounkFuv2lYEVc
	1gNNtTxaIMY9oh7kkWGmuS3NzYn+Dsalh1P4kamznEiuJGwBmzWy8yjz4pUQqhUA3ar6ke89s1cO/
	lUIztemg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38280 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeEzS-00000002p5U-1LMW;
	Thu, 17 Dec 2026 22:40:02 +0530
Date: Thu, 17 Dec 2026 09:10:01 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Manas Lad <manas.lad.kernel@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (lm63) Use str_low_high() helper
Message-ID: <109c8bed-096a-4b96-a414-0b7ffadfc823@roeck-us.net>
References: <20261217082049.65197-1-manas.lad.kernel@gmail.com>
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
In-Reply-To: <20261217082049.65197-1-manas.lad.kernel@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeEzS-00000002p5U-1LMW
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38280
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMSed5MHe7HovyuGn1MxNru4+hCXN8SLfiT7V46102V4Nx6j5HSIg5apNNU99N8UAlc+cga/5fAc8BsBFHSerDvzV0rb248gxaVpzkwheoaIKyy+eU34
 BYsdpZG3hxGx1fU+e79vv/znIY5T1Y9Jrz62EjYpx6fzy1aoE2wgW0f+qitWHH5GBv+q8X+f9iXbujSdOJg4Mk/h/HRdX1x8cRq874qOaOlChlDBwnblbHN9

On Thu, Dec 17, 2026 at 01:50:49PM +0530, Manas Lad wrote:
> Replace the open-coded ternary expression returning
> "low" or "high" with the standard str_low_high()
> helper from <linux/string_choices.h> for
> consistency and readability.
> 
> No funtional change intended.
> 
> Signed-off-by: Manas Lad <manas.lad.kernel@gmail.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply this patch after the upcoming commit window closes.

Thanks,
Guenter
