Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096048;
	b=cOChi/kMMFcDNr+VCfmbZMvDe3rFf/oTm784JN3rTgVP3AbScMkdLq0N1NF1jkp9yEwD
	 Cbbvzq4Nh77TwcXBmHy4BGN417ScL0stJu73h53ITyuTCxXW4ZS7U1yplrVd03LjVLSq8
	 751Q7Tuqm1IB7DBNpDBPKDVd643XoL3TkuFiO0c9VCaKKTyMUsFOoleB6xEyOpFJKNfe9
	 PHPMgaTVRAHMFqsCgjUOaaavvMBDfwMxsq92QfhkME85Imyvnkv+qwvmJ51bICTq5fTN7
	 N6Q1ag/PCkXT6p1Y+dgohFpEv02hXk8dsGy2dbYAhpncvFK4ZS3iMDbEwDnNwDWYXDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096048;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fGdLbHKbVg9XIcH4vjozk0YP0gdAtha5YQltpf9ap84=;
	b=dTxdTdmFfS1ztxVA7jP8n7Fl9KICePGThaIDxbQPurHIxR1Z692/HwRCI3GIlOECQCBz
	 pjA3ZtFrknHSUfSK6j6gxPrIbG3GjXY06zMtpnrPVveNsnYQV/YKmlPTsHKjUYujjI7if
	 d0TxDApD/NvYdZWQ1jdwLlh/cYIpsOzvNDGsot+B2gXsbmJyjIlf4fuPKIpklYJ2qf5AU
	 UhscCEYSrns7oCgye3kW7cM72ZCfWJ50xG74GAVOqVGGvaayUwjz6Tot298h79lg5JwWJ
	 oxLbXcConiiqb2l3MiM9BeUB6wmbFav3vsxysbbIATCNYPMhnr4v35SOjErIM94KP7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=R3jPxtGR;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECC9606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=R3jPxtGR
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cQQNxdhayV16IcQm7xUWFT; Sat, 12 Dec 2026 17:20:47 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQm7xv44skya2cQm7xF3U6; Sat, 12 Dec 2026 17:20:47 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1d826f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=3MH-SCagSvRF0SbpOfMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fGdLbHKbVg9XIcH4vjozk0YP0gdAtha5YQltpf9ap84=; b=R3jPxtGRkjxOpr51jt1TqbNKA8
	fJbxI03fOWXvdSOL/RRncF4pjkPt+SbgygTNCY5Ea1K9xDUTAAHgC4LhSNHS2J2o1HxVe0kpxaxdb
	FNTILacz68s0Fa8RA5twaPCo/lwy2EwxIkC7AcfwYMNf/hcN1ZZxeJK2glPz9eZ7G1U0Co2alMbxq
	EoELT/87NyUpZ5+rEaUM5yLY42a/te2rgp/XXhrMrsE0om+ZH/lANEPTLTufmIwfCgxbZu09N1Imk
	LUAxKFWoGlrBcBBm2kCIYsnnNwy6+1QUVLBXQst+PlB2xZ7Hi+IssGeYyQar3b/OJ98Hp+XQbdYX/
	Gm59TiPg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50874 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQm6-00000001FR9-3ViI;
	Sat, 12 Dec 2026 22:50:46 +0530
Date: Sat, 12 Dec 2026 09:20:46 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Message-ID: <f25e1fe1-4d99-4788-86c3-90c8e49a1578@roeck-us.net>
References: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202757.72180-1-ayushkumar2.0ds@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQm6-00000001FR9-3ViI
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50874
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 31
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNQJWXtoMWqCuyTyb/2WNtel2KSZ13sk4mYmTGi6I4nihwSqwFZAD3rUIA8DcVcPdgbm7oq908kEwgb15IIC+ZeINyWx1jWRgtU5dKbiiPXXlOJP/9tO
 1OwZqYvDeNRD9BVU39CfSQsLpvrA0+Ivtg6oytVi8F8RJmyIzxN/sZtYt07dyp+7LhsvP8dl2obu4DzV2jHP8g2p6zR3usHJy6lNdqBwwCYwrYgy1Zu8j5wR

On Sat, Dec 12, 2026 at 01:57:57AM +0530, Ayush Kumar wrote:
> LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
> entries, with a 4-bit field of the PROCHOT interval register. A value
> of 10 to 15 reads past the table, and prochot1_interval and
> prochot2_interval report whatever follows it in kernel memory:
> 
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
>   index 11 is out of range for type 'int [10]'
> 
> With the register at 0xfb the two files read 1685091679 and 7105653.
> 
> Report the longest interval for the values the table does not cover.
> 
> Found by running the driver against random register contents with
> UBSAN enabled, and checked with the register set to 0xfb: 37200 for
> both, and no UBSAN report.
> 
> Tested on Linux 6.8 with a simulated chip only, not on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
> 
> Fixes: e46957edfb85 ("hwmon: Add LM93 support")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Applied.

Thanks,
Guenter
