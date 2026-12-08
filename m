Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752508;
	b=tva+mxjPW/0p+KXTyUPsuYxACvcecByeWQMhcalL15h5lChTHAiJzi7IpDqOYxsCf/66
	 fWgUXpg1EBTFzU0aKOt7ADTsGZOVFjCLDd+JOYfqSfxWGP8tZw6cX8H/uIvqiWZGd1NWP
	 irxjoAYv2KMhpwJjyvef0cohkyixNRzsJyoHLjoA/czgPAEBrhW9Ry6uph3bwYTIQsIt3
	 x3Xsa1xULYQkhVYxDk582TTQUMZTmNcRdC4aBOBIxOAr+B9zEWgVnF8n7BXC+kNMAqIy5
	 Nl7B7ZkiMQBMjVnx+jbbOsEU2YkAE7pcucGbfDHY1zvkuOUnzVdCUYFKL02754Usoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752508;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pREi9WVcJnDDPpx5ZPuhMpNRLZTrWiHzS+cT5be+QVY=;
	b=sFP1kIIL2ZjPFr5ez7W89wiz81RMPdMxokNlXuiaZTluMPuv+Quxj6LS7l6n3F911LJF
	 mvcFSXcXJyPmtEsBFDSzqEN189fg3pPoIMYAyAbjvQ4k8Yh5kEfjdci5nyPGGnWkAyuKN
	 5I8cGhCjklA1S/1qRh2eqA1hEbzzzu00bgsrXUGMD1BkW2w1g8EYto4N0BSRZHK62Jk80
	 aRVPhzE7quRPGhWL+ZVSvjDzzM1qJkIWFAN3XEREkChWmAoYob5rg2JXlzST5CG/5r/rc
	 l54y8lD8Nz7DPqhKrH9z++5wcJW3txy+cqQLybbNAhnrj7j3sWIjvmCtLR0+5cITvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZQWLVgS4;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AF1606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 17:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZQWLVgS4
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id avjgxUsn4yb4YazP9xwAPb; Tue, 08 Dec 2026 17:55:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id azP8xGCeMkya2azP9x3Uzf; Tue, 08 Dec 2026 17:55:07 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b18447b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Q-fNiiVtAAAA:8
 a=cLnqpbAJoEb431QjH4gA:9 a=CjuIK1q_8ugA:10 a=VCH6RX_xyMsh1vI9b2MT:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pREi9WVcJnDDPpx5ZPuhMpNRLZTrWiHzS+cT5be+QVY=; b=ZQWLVgS4nbN9f3KguUJtwgmkHO
	aRRBjnyS2DrLcrUjQ9j+iYOReEphtI6xRmXZqmY/yMQyRK9/evnWqvmFNgfGG8mRcgrcOpXdeKsGd
	BI2muMXfajxjFqyYhKUGJVeNuTPq5cCM75qoRGW5mXNuGBRQ7OqBLkpOvQnzYe7JJ2jtYxRcFz1yT
	g7hiY2FlWFb2Pl96R04/mgjlb+VyUC9HjnowUsSVLlN2++jWBm9wzX4wUpupcY5qrmQktYglw/w2a
	cFw+ew54mkjVS6KFfU+dll0Ey52viXkVExmALvUdMfepKZYmjnNU0+K2aVmBAnqjIikNALQ9xuHDK
	SjR1klvA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xazP8-000000019I3-1uhR;
	Tue, 08 Dec 2026 23:25:06 +0530
Date: Tue, 8 Dec 2026 09:55:05 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: linux-hwmon@vger.kernel.org, Yuval Raviv <yuval.raviv@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	bcm-kernel-feedback-list@broadcom.com
Subject: Re: [PATCH v2 3/3] hwmon: ina2xx: add support for TI INA236 power
 monitor
Message-ID: <48271d11-51b6-4a91-a643-cab9657d8103@roeck-us.net>
References: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
 <20261201174532.3114634-4-florian.fainelli@broadcom.com>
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
In-Reply-To: <20261201174532.3114634-4-florian.fainelli@broadcom.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xazP8-000000019I3-1uhR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 22
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMVpAekfCiCBw4oM35AmfBU77qpj9p57chOgZlslemxR1ZEZuZFtn2b4KJhScX+v1t51g/ng+8dgfKaVDSaLooQefozKUIJFryPezfj8KtfH+5TraZ2i
 xRuHmlI1r4zXo5Zc76ufd4J+7CK5F91huD+5m5DFmz/WJHrhbWJo6+5RGSG8mA9PSZ7XbRK7A/iH0e+tDqE3WP5I8+Q5sNwkRauvRLaHjjnQKjYelvqtEhRK

On Tue, Dec 01, 2026 at 09:45:32AM -0800, Florian Fainelli wrote:
> From: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> The INA236 shares the same electrical characteristics as the already
> supported INA232 (calibration value, shunt/bus-voltage/power LSBs,
> alert support, update interval), and no code path in the driver needs
> to tell the two apart. Add it to the I2C device ID table and OF match
> table using the existing ina232 configuration, and list it in the Kconfig
> help text and in the driver documentation.
> 
> Signed-off-by: Yuval Raviv <yuval.raviv@broadcom.com>
> [florian: forward porting, commit message]
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>

Applied.

Thanks,
Guenter
