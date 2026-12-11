Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999657;
	b=VazfL5FJMq5/C2vTI99SYEx37Y/LV0nNsUg+g9KOrj+YaA6TXUguA1sS4wdyykMQsq0m
	 z849BvJT3xIHvi+Ba2sV2hGnzvWuXypCNMXBXCdyA4nWSMN/p/Sd9n0BuP5zz16sAGNe5
	 54FhKTjH/RqZWK91TZesf+ABY59cKsyi6Jzu3t4jeqA/YhnwdCzKMzAwfcIEWpUoxAkvG
	 6CNi6r2Sgh8XwvftVZom1tl9rH6/BBiUrpPoAZUNt3HDMXKSPdBVRNbjWlKXY4ic4dZk8
	 bIcwbL/8ZS4axEL3pPb9q9wN20o3HqQ4r8UR8n1v4pnTpkVEswpIKmqXJDZUXbjqzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999657;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wj2lIVehHDKC+UsFCfwios5/z3EOqI+OVV+f9j107hs=;
	b=GBYl9yGbu+sGW+xos4DaB4miCRpDmGCcYlmRiwuxWcF+lFtbbki9vCctgyUdZOnKBe/Z
	 wLZbACVXmG1og1tUtgn74czRdREKitK1B64zxh1ALcDSl0PrtgUS+zrxzRMbf+B4LKzZX
	 sb+lzGjQignFoUIGJHOpmeLemsFEjCTe9786WYSJkSr/BA7r9KOYgCOD4DKzAcNXw1lRg
	 6v/JaiAYDWBAUfO4g7JPk3Jw6wlQdTLOE0oqiATwa+fP1JuXOIh/aApGElD2uqgmWA3Ku
	 uddlOgPd7401CD0jNs/5GcIDfVlMDwnOaFvCsIFFZlv4kgTe8GBS9VOvJIOVsEOgQyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsEW2kcW;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F799606A681
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F799606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XsEW2kcW
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id btfoxjRXuX1kwc1hPxIVNN; Fri, 11 Dec 2026 14:34:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1hOxpcBGl0cZc1hPxioZ2; Fri, 11 Dec 2026 14:34:15 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1c09e7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=iHwBjlyiAAAA:8 a=0uyGxbwpAAAA:8 a=sIgbUyGC70J14WPuaUAA:9 a=CjuIK1q_8ugA:10
 a=FqKxDHr5ALgA:10 a=uNSKXYNwxGiU6LD0JREI:22 a=hZY3xirRavLfAPdBY7Wt:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wj2lIVehHDKC+UsFCfwios5/z3EOqI+OVV+f9j107hs=; b=XsEW2kcWKK1NdVrj5Bj05pz/74
	y7n6dTUHTiswjZ8omAhF+UBdGZMS8EnDPOpcFsxVr+t9uAkg/qFN7PtBUQUVK8An5/+9TpfxHPndz
	Nals2IEPicdUE19UrehPnnZ/PIb1ilXOKik56sdytc/dbiIQvzhw0t4iELWEnmTt53N8wQxSAvLX4
	8mYlsfPxEg0Mg7wUiJfEA0WXFvQ2XB/JC9nAmKCuHnPAfvUyh0Tglc35ZdAoFFmpog2cdH3YSTsig
	ME+9yRwkgbBiWB8IrKFK2EveXVF5sa8/tQpQ9hLJoSLqpLh3rbJSaUSKTCwH1lZeLTAtj8IEZD5Ta
	fO7QLGDw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52776 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1hO-00000001c7q-2RI0;
	Fri, 11 Dec 2026 20:04:14 +0530
Date: Fri, 11 Dec 2026 06:34:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Cryolitia PukNgae <cryolitia@uniontech.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Antheas Kapenekakis <lkml@antheas.dev>,
	Alexei Solcanu <alexei.solcanu@pm.me>,
	Pei Xiao <xiaopei01@kylinos.cn>,
	Dom Rodriguez <shymega@shymega.org.uk>, zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH 2/2] Documentation: hwmon: (gpd-fan) Update Duo and Win 5
 documentation
Message-ID: <ee48f671-4c7a-4dcf-ac41-af573f8341bf@roeck-us.net>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
 <20261210-gpd-v1-2-299f1027eeec@uniontech.com>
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
In-Reply-To: <20261210-gpd-v1-2-299f1027eeec@uniontech.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1hO-00000001c7q-2RI0
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52776
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 82
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfORQYGxqdZp3yHINFCShRAFZwJozKXy3uffnVfgKa59x2bN+voTA1y0kwBp9uTkFHZhitLpYyUUVXkQsadOefSDHwjq/1dryk/F4Caf5gw76nW6ManBz
 3gspc+PD3RrHvB0GIJmgyUAUM6BysRRfSIxaeaVuBnT1R/Eopsc6cXfXQ5hzbLVQDGmwh7Km1uRnQh7+VWNKN/W0A7s1AMRIOZegSVu5MasAcLaaNIH0LCWS

On Thu, Dec 10, 2026 at 03:18:42PM +0800, Cryolitia PukNgae wrote:
> From: Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> Document the duo board quirk instead of win_mini for the GPD Duo.
> Add the GPD Win 5 to the supported devices and the duo quirk, which
> it shares with the GPD Duo.
> 
> Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
> Closes: https://github.com/Cryolitia/gpd-fan-driver/issues/27
> Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>

Applied.

Thanks,
Guenter
