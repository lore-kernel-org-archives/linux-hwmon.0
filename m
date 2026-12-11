Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998133;
	b=thBnaH/D7Wv7XqRRUbbc60WrRKmzEwnlCOk46/ZveAQDzOxRAjdf/y/aWHkDlr/6+7OY
	 fZdBSGf05IzZ8eKpPzSuTPxoWrvFJdvmnXiYwMgxH3LfF2SNN6oOf6+7r2ZT7oGANNKT+
	 cgepUT9GC3ynT17h5omRCJ2SE1klFGqxk9pwfZpip5a9Xmb4Fs+XgZr4Io5FkddTFJ2jh
	 Pfp4RfHmPBrDpui2DqUNnVtNUbjfChFso/UmGQdSCvBfF2W1ibtCvouiAWL29Uvjllp5a
	 yoIvQ1l4kss+6fjFwfuswk72Wc4Y1SJ9An9NuoYheC1bZIOPkFjfhAzmTPN67lXk4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998133;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=EZhFc5XAR+qcicbsw8YlVHbJXldPjnkEYfYVLzrkngk=;
	b=t5+yTTh1bASVuVoL6PTHjb231pkifOhQKkdNsGjyqsayk/UJshOKb5t8m1JB8hpK0eZI
	 vZ+C9+ZDcz94TVgXpYlpEZYjc/cakq+QYv4pFM3oyDIwc4uv+2V03tQPUbo14FZWxqOR9
	 0ifBdLmzSXhxQ+mfSIPMb+9Lcb38iidNoH7wRcbEtNy6ndVVe7bBj4SfBhcCa6tY5amZH
	 ylAQ214jT5/HV6vEnV62nVQj+DXHRum3xg7oB+nu7Qm071YgJNZQ6/pZ0AUwjmJe40F5W
	 dS23cDM7A0qOfHhVmk55f3q0XPslzmiIwT64RZcA9JubT9SW//9ZDLUFpe5KzfKzPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ETYhDVZt;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E33E606A336
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E33E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ETYhDVZt
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id bwG1xVWyiV16Ic1IqxMQPa; Fri, 11 Dec 2026 14:08:52 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1IpxxinnDPUgc1IqxacR5; Fri, 11 Dec 2026 14:08:52 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1c03f4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_lNg8hgRXKZZcB9skhcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=EZhFc5XAR+qcicbsw8YlVHbJXldPjnkEYfYVLzrkngk=; b=ETYhDVZtNTF/PpLjNCJENPb4vO
	NnrGqZda49BW+wCDKwQjA0RoE9BnBPm14DcGC2T3IekBUPyFtbZb+pwm+nW6Tb+p953EYVvK68AJ7
	eQGEzWN4WkRx1mFqOATiaVhlxewonivOGUtPrNA6wPDjegD1+VAr5ucNL+pPrRhdtFSk09J44+2BF
	pCwm3CvJfgxjY5YdUOb6ExxPrpSIlylwSsIVuQaTFRBAHOLxyjmpYSYVFWVfJbS88GEHa0lm5f7mS
	3Vwbwkeh9vACEObnfST9fE2IOihqutK6qfGCpBYSiW239WaC/I1L323sArh9T11tRIo4v4Aad8K/7
	3xszxg+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43434 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1Ip-00000001IkJ-1tYq;
	Fri, 11 Dec 2026 19:38:51 +0530
Date: Fri, 11 Dec 2026 06:08:50 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Asaf Nuri =?utf-8?Q?Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
Message-ID: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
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
In-Reply-To: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1Ip-00000001IkJ-1tYq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43434
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 7
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKBELV7UoB/59+4nDJSGRRPVpLQ0TnOjVN00sZ4zBRiEPhxMmJfMbkTuuVPvk53hdzeY5NEmoiWaKdqoAo98c+4SpZnP+37MjEMgPSTmY4m7RI9UmkpL
 gx2LUzhmZQ4fyCH7uQt+NvY5fAv3avXuT5fb81ej1qjc35DREqMERAOA7Wq8uTkFJ6UlO6hwNN57X9OA2Fp0J50W35hbwozGiuIYEorMkY3ZbD7XuMlFMHMm

On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
> The coretemp driver is orphaned. I'd like to volunteer to maintain it
> and share the workload with the hwmon maintainers.
> 
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sure, why not. Applied.

Asaf, if you would like to add yourself as maintainer as well,
please feel free to do so.

Thanks,
Guenter
