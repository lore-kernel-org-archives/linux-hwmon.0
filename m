Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350058;
	b=bl9Ms+ILA/9U52yv9UREYy9xeCVLXIkx3GNbGY4ZRmUsAMdSD8SrpP0JrF8DmItNTaKq
	 fuQ2oKyt9RmrdZEX6TccUzbKg78osot8bUoKnZrIviu4SzM6FRfgQSJeVzEuDB2DRTfDW
	 eyAuZp0pFGgokBxOcgslkhSwV54c04Y67P3Z7B2y+jsq8Jm9MyRT88zoeGF4la9niWDBq
	 Q2fihO9gyQKgSI3eoQ3VbZENAPo9MzeDIlZwAban0ryJ5iOdPeLMyeUY5dxPZgFtpsx+P
	 W4EHfsScUbFjyyGkCiyyVOxoJuSTvWRZ6cuuo1F1YC/mFHZq5oylku5e6TRd9a1BK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350058;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=gbRD4gz32hiQT7Yz4f6CTzeLFlRpZdBJ1PsLb9HW5v4=;
	b=Oxy029rhEKzUCXBveGIo8rkcOemY3qerF0S+BKFCi5c0Lx620R01lzKG+Xp4xk8W7raK
	 ywUxanPudjAPqPcSBgA6UEpvC+pSWek3W06FTruB/JKUFq78CZdvvfrE09guaim38wxf4
	 lA3V4kKEzXZJ9taSfucoMfqdgMIYb4lere54tEWgpLNC6D8FcDqh/LZRudQOKQa7rfKRM
	 9u6hsuu95PruxNhpp9NvS3s5V9KIXy/oGhDR9vjtZdGH9FQq7LTZcElxBIg4FYmmK/5a2
	 FK+U4hAu9jy6QigZmZCEd+QyhcCDyrhRoboe2laGw4190vAeQUl9vl4PU5+cYfEcWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WCyszW2h;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70CD606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=WCyszW2h
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id dSGyxzci1yb4YdUr3xpwzD; Tue, 15 Dec 2026 15:54:17 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dUr2xUdhqXduOdUr2x3tQo; Tue, 15 Dec 2026 15:54:16 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b2162a8
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=QyBr6rIJ4m9lfLSJNhYA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gbRD4gz32hiQT7Yz4f6CTzeLFlRpZdBJ1PsLb9HW5v4=; b=WCyszW2hoIy/g5cvkOF0clXeES
	akmjp/zrJMHrn//FbXmELL3WQBQxVWGMW0wiiI5UPWwY49tkNaCCJVrE6S0Jt2dl008aJ4Cw+e6wS
	JGKmkrf/mezpipZsVvDXaiy4D3SV4Z8Zg7PCwPeOAydGowTCKnRm3fHAzw97scfVxtDOvfcsQrhbT
	dpDCc7QoetElMtA4LpjNg0PGeP5Iqt+622MmkyN/yfmLcgExDELNIEgGGZ8mD4EcqkDcPAB6BvFvq
	ALFm3XZoT7stwcNJGLtFqIKeLZD/yAsC7BT6AnLoCiAgxnQFn3sZ8eviXSPYqC7Ph4XvAHeKKmOpL
	Y+dqfUDA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:37632 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdUr1-00000000SNP-1T03;
	Tue, 15 Dec 2026 21:24:15 +0530
Date: Tue, 15 Dec 2026 07:54:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Paul Granger <paulgranger60@gmail.com>
Cc: Pali =?iso-8859-1?Q?Roh=E1r?= <pali@kernel.org>,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to
 fan control whitelist
Message-ID: <fa0c064a-eb49-4ee8-a505-551b5ac22631@roeck-us.net>
References: <20261215050258.15083-1-paulgranger60@gmail.com>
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
In-Reply-To: <20261215050258.15083-1-paulgranger60@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdUr1-00000000SNP-1T03
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:37632
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 19
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDamKGIYx/HEvX0DbMtDk6T7AL+VPln7JlohPSqnCj5MCm+ztx/ZMrAaesPvhwOvSiVmg38+to7ywd0xNcysnGc5/i7v/JfOXyt8aREdvmhoLX/4XVeC
 /1FUfUZe7Qca/LInWBH1q29cnArG9WPS7cBu/R7HZI3lNJiId7pMgj+27eJPTq2/S/IplDQVHNM5NRKsyjtK+aqsv37jla8zN8t4vLi/suKWN5C7cXKgZaP6

On Tue, Dec 15, 2026 at 12:02:58AM -0500, Paul Granger wrote:
> The Dell OptiPlex Micro Plus 7010 needs to be whitelisted for the
> special SMM calls necessary for globally enabling/disabling BIOS fan
> control.
> 
> Tested on my own Dell OptiPlex Micro Plus 7010 running BIOS version
> 1.39.0, using a locally modified driver that forces the 30a3/31a3
> command pair: "echo 1 > pwm1_enable" followed by "echo 255 > pwm1"
> raised the fan speed from 1791 RPM to 3970 RPM, and
> "echo 2 > pwm1_enable" handed fan control back to the BIOS, which
> then brought the fan speed back down.
> 
> The 34a3/35a3 command pair was not tested.
> 
> Signed-off-by: Paul Granger <paulgranger60@gmail.com>
> Reviewed-by: Armin Wolf <W_Armin@gmx.de>

Applied.

Thanks,
Guenter
