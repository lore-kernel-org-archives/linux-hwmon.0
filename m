Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685972;
	b=WD2S+ihvo/OBFAAgfrZee82EVFxG/T26a+DMHqx5CjgIwVBgKzmhGzEQgcazUUVl+LWx
	 OhfcHG9f1xrBn6Q4Cn2cPQbigriMosINf2TjoX5slYbM2yMaLth/4CvdQ1NUHlPno5qlQ
	 ONO+mHbeXQSzSTxyBRltjSEcw3uv28TQTEM5zCdGq813HEfZnzx4t6Jq8cDqtZVjRD8E8
	 jxRcSoQ39aOsM14h6H5JpgkJllJwqLeNBrJbtSl43ZTl80DCMnOTQdJhDSFRTJZA3KPkW
	 Vi64O5gzxCG4EOmhrUVb3LYjWajD3DZkIx0Zb+0C74noOFsm543CQBLe3D+N5AU2qsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685972;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=bb1IFAhoAYGP6D+uesFmWjlbLJWUsPnvZuVZ0xoLtJY=;
	b=EaKsry/kvdr+AjwFpPJM27unMAsFpH9FpErb3WlCJfG+10Bza+P81vYNm5o1IvXOj1ky
	 sUIJevZ7y0dOp57GVHNuMV5zeTQM7ytHURPNlxoEybvSe0syFtxFZ0ipOYBuZhJm3Tcay
	 Q2s/wTvjDu3Kf34e7wwGAmiuCmpo+8cIg1skCpDAYuk8Fn74l+WuvBAJHVqhrg7zcfa4n
	 PHtTkFkHb3wKWZeLDuHgBSCjXlvtRaqPJS0cNV5UFwKoHD5FGSEMK6/ePeNyoQoLDAVOi
	 4Qhe4f10FesxFbRlHD0FJdNjOBLbm0kuoI3tR7+BmGyYpgNMvaJTlgvF1SKyPuDxuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SLXGkKqw;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5663F606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 23:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5663F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SLXGkKqw
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ahlXxaie9AR1iai5uxX48a; Mon, 07 Dec 2026 23:26:06 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai5txkkx4uGcDai5uxBoJo; Mon, 07 Dec 2026 23:26:06 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b17408e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gAnH3GRIAAAA:8
 a=VwQbUJbxAAAA:8 a=JBnCzPiHfych0WnR7WoA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=bb1IFAhoAYGP6D+uesFmWjlbLJWUsPnvZuVZ0xoLtJY=; b=SLXGkKqwTdAdB1XQT17KDvI1k7
	tZGxx4+b6wixIz2JnjVhW1rLWaQcYy552BcoHtS2e7D4vVVNC7ujNo6rjp9AdGeEYwLnxj3B2ve9V
	+hQL9YKhzYY+UkQxTz9JIKs5UC5xp+y/OlAeARnkdT/l9584VGRm2hrv8Uj2QmuYweAaxQC/5b797
	RA3LjWW4gSSNBByhUDr8wfiagETtehnzcrw4EOaV7ke1xJjAtN5iA7yeNWb7oyzyLy6azPSGId8cN
	d6XC2by7nzopaDjDaLERhgPEHAQVeAsTFGTbsPPzPYxF31/SNwPXt/rjyzeOkUYTmLXC/9wY5J9F9
	LztDHacA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60974 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai5t-00000000OGw-1jeJ;
	Tue, 08 Dec 2026 04:56:05 +0530
Date: Mon, 7 Dec 2026 15:26:04 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Christopher de Guzman <christopher.deguzman@analog.com>
Cc: Guenter Roeck <linux@sinkhole.paloaltonetworks.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: hwmon: ltc2978: Add LT7170L and LT7171L
Message-ID: <665318a8-f734-4f55-b8dd-32b5de67bc64@roeck-us.net>
References: <20261125-ltc2978-lt7170l-lt7171l-v1-0-7b8d0d5f4266@analog.com>
 <20261125-ltc2978-lt7170l-lt7171l-v1-1-7b8d0d5f4266@analog.com>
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
In-Reply-To: <20261125-ltc2978-lt7170l-lt7171l-v1-1-7b8d0d5f4266@analog.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai5t-00000000OGw-1jeJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60974
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKAsYCXOEZ23rYpIJpdCX61PgfHkWMTUt1agtZsChaQRUzUPJMkvv2/tLimvp+rIumDrQrrrTkrF2MYAgagAleBDvVI/k61H9QBdwdpwofJGnpdBoF3Y
 6OIFLv/1EmZbf2Iv48fWyBWk4zbg+SsMn1A6xCIEu7Qa4rEAVDd129TqRP0f1XB34wxA+W6RhJf8vSsb/qN6/rdqilaietAzqGhDqM7jmut85mlZNszvQDCc

On Wed, Nov 25, 2026 at 12:47:35AM +0800, Christopher de Guzman wrote:
> LT7170L and LT7171L are pin compatible with LT7170 and LT7171 and add
> a pulse-skipping mode for improved light-load efficiency. They report
> the same MFR_SPECIAL_ID and IC_DEVICE_ID as LT7170 and LT7171 and have
> an identical telemetry register set, so document them with a fallback
> to the compatible base part.
> 
> Signed-off-by: Christopher de Guzman <christopher.deguzman@analog.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
