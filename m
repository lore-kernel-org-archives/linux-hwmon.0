Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318798;
	b=BvC/Y4R6BQT2IhGA9mRHp8pEKO8HyYT8sw+pKUqWmbWlm8D+fIOubniBi/D1xFvYs3Q6
	 CUJsiq+8XdPd6lC3S3zyU1d+745FCHIW78tudMGWGPx0W8+zgz+scu/rr4Tb54ljUrxrj
	 drhrZg5ED1MMgiJ2IAiyFCNu9G6Ep/zMLEs+tFp0i4+2PJfc0JY4QOakRUPBEqwte+Pu1
	 os5XuWIRXtD7JO7l/w0G6Hmdfh32HPcEL/dqiuw5h3vVZN3yqLc/4SlTWPCMZQLI0ZP7K
	 pr2UzPApXhxg8RiRQo4A5WJZvgRsD0eKlqPIYyp5oD6rKLy5c8UmlTC/W0WUYD26hnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318798;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jP39vRMcD3uAonRntxMBh8QqmyWF4vElz4mi/zGRBzc=;
	b=SUGtBfgExraJS4ajZxmYfYAazjYY3pqCHt+w45APVjmPBoB+Dnn4lfFHmfxZTDuiKEav
	 vG0psHEXSnfLCU9WkXStNW44ipKuaSZc+WfRkDuv6b6TttNCeaw2FD/PdkemKqbyvURmQ
	 R0mRJuBukLbRufc6p4B3MOlyXjA0OPkjTVoU/08Cx5+Z0AC3bEd1KaBkyNrxq5BRiNUx1
	 XD0clCbmfB35R0uUJDy82mAlLsMtdfnXW2lnr0rjWpABlHgywI1jPiOkaHZZknyIUyZdi
	 VcDMsqJAPdOh4dcgbMojtIuzJ4mEsJ4NvbrJJ8mtdmN2SBLIgmUbeuy0G33zg5lEqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ovTxXY6+;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DF5606A322
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 17:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ovTxXY6+
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id Z7WfxmCTAVK9UZAZqxPQ2L; Thu, 03 Dec 2026 17:26:38 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZAZpx74uyI1BWZAZpxTrN6; Thu, 03 Dec 2026 17:26:37 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b11a64d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=3OfnbWqpRXkE7MXKp-4A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jP39vRMcD3uAonRntxMBh8QqmyWF4vElz4mi/zGRBzc=; b=ovTxXY6+1N8Z3Sh4k1UHPMRexO
	hKJTOE1K58JLDpWTc4LxmCYYognFUThWeMx+hGqPCQZdoaQrkN8SjyjAfKItca6Hsaq/odjTTyyHc
	BLMa5NjxClVFWR+iFCDpTLKv3pnUF2nSJPQZy+IwATYx3OaW5EnqUXyAvGxsUX/sW9fVLqu4ILR+u
	pOeng0zQb+NqSj8c/tIzSGHzMAkgr/OkougdpTr62iodslfYbvrmVIAmUMvR9vXZaSx++jrwud1NS
	2QDxlAotZi7LKmC3HwZZ62SJZ/7xJXXM29iDWLj/uKGYuWrIkbHRjjLCLfEIQ5C6frt8NVBynI4VJ
	QqcsNRcg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56412 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZAZp-00000004EX0-0EKA;
	Thu, 03 Dec 2026 22:56:37 +0530
Date: Thu, 3 Dec 2026 09:26:36 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: Re: [PATCH v2] hwmon: (xdp710) export the OF module alias
Message-ID: <a715f2cd-6ea9-436b-a6a2-7f53971242df@roeck-us.net>
References: <20261203034406.62675-1-hppiscas@163.com>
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
In-Reply-To: <20261203034406.62675-1-hppiscas@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZAZp-00000004EX0-0EKA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56412
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 12
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKvdAqY/cMkH2lU+NLgrUuCpqIy1Mrf2bYgOlelpuGqITzFiizxoBp6XsIy/L0K7Ed8NAYwatNwcWH0bSebETnd6sfJtgFJQJZGk8SJGXT1g3t/Ue9IW
 GTHrfD633afyOl7mLtWS1nuE4uVgEzkl/J9WZslSRptumkPnKXaXZpEPcMNDeI/kFphYeLLudcF4/uJVFlH66H5Oy08g8K8SpITaRtSqn8+35NCz+ogu5VuH

On Thu, Dec 03, 2026 at 11:44:06AM +0800, Pengpeng Hou wrote:
> xdp710 exports its I2C ID table but not its OF match table. Export the
> latter so the OF modalias generated for a device tree client can load
> the driver.
> 
> Fixes: 35fe06d94e39 ("hwmon: (pmbus) Add support for Infineon XDP710")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
