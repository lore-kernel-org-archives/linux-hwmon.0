Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527332;
	b=tcwhNke2cVhOLWehmn9dGbcVRDu9qolRZwd/POW178tkuiKdN9tSFYoeVwNQ+G17Wo0K
	 bCjAGFxbuB1BcMHJwefYfDHUtG1G7G1MbzS1MC+s9D8c2v7dEOHM/lgChKSeUSc55vXoY
	 svBkCzn675xUqBAISL2+EXI2ZgA1fW4ydP1PtJBti8LXAn0eGxT3lywtvPVeiKFMBzmF0
	 aJHfIswz6CWmZ+JhDVb/5afg3TC3/ex778VWvRX5qeLsaV7X/Er9+93F0WWet4rRqsDv5
	 0GocH0Z+Z+DpC0uvbx3/nDry0TBRn6VKwYp9vA8mdxOCoJI7AqN1uSh1IXPf2YpwC3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527332;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=42f10f6hVWglEzS2KMooIeJq4RL2FpiW84IQTpEryvQ=;
	b=kgbiaIrxXGBZJr1GmlTlUEKvbbwawnEQuVVmGMxCGNMQVPoxwueNinAqRGVP3HgtjRvf
	 0IYZ0dbuDG8tiD5QDot/6/+uU1wLf0UFYotLfK+dGowg/R+fn95MVUh5XTbu3nMeml4DT
	 B9TlfuWkcHUm6wZr+tiYHJtehsboru1Ti2wk3wrjKs6CjTURleBDjG81AVRrMA3jNGGzG
	 wt01yhZMlRzUFxFeT05I79rtu9VEtpY+QhYFmcHyPp57bGrFsNXMicvYfgwJnwC1+a0eC
	 8ORqoLyaA/I7JR97minb/3nexR18xGvaQmefUkHl7QsC1T9BhOOJOCslJ60HW6gAzgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CmOvZ+Pq;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE99606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=CmOvZ+Pq
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id eEwqx4MQH4vCDeEyIxTxWt; Thu, 17 Dec 2026 17:08:50 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eEyHx3rLul0cZeEyHxhTPy; Thu, 17 Dec 2026 17:08:49 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b241722
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_jlGtV7tAAAA:8 a=hp92afwQ2PmnUEAxIioA:9 a=CjuIK1q_8ugA:10
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=42f10f6hVWglEzS2KMooIeJq4RL2FpiW84IQTpEryvQ=; b=CmOvZ+PqwUFFjSJMDvO/q994fw
	LnO6s6sGSKNNRcVucAh2/rx8z2bT6nd6ERZU6g3f1f5bMX+PqP1dOqdt/JFXwHa3aYsiQ0sqUuC+2
	cBa2puQpfxi5gTYwRO/2uFUMz6eo3Dqmz2ktWvVJ4kYGIrYUccQek+uz7jt8zkO0KHNS8RKVHZS3H
	4eMAkzTN0bQxAMGgTSa2Ar/x5vz6FcMiZ9hB6BjnQL1KkE+q6r69gLxzNArBi/0IniRVCKjSn6mJ1
	x03zf/0W5CKZn+X3DOCXC+KAlvvIADanQ05Tj1bRCeYn8XF49qIrXEDQ1b48JqQX3ArRrNwPpjydH
	TMsWCyfA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51528 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeEyG-00000002ohy-4Azj;
	Thu, 17 Dec 2026 22:38:49 +0530
Date: Thu, 17 Dec 2026 09:08:47 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v2 1/3] hwmon: (nct6683) Convert to
 hwmon_device_register_with_info()
Message-ID: <a9781a6c-b8ee-468a-9001-fda69d91ad52@roeck-us.net>
References: <20261217074242.189824-1-killallthehumans@gmail.com>
 <20261217074242.189824-2-killallthehumans@gmail.com>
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
In-Reply-To: <20261217074242.189824-2-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeEyG-00000002ohy-4Azj
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51528
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJ9N8zSuHJflQmVenCuq9SUSYJY57PCVR9tmI/oSmWPHjhnI/F6++A/Z7QV/ZfBFjicD8bv8ND9BXWDHQ8J5r0SSI4gVP3BNaM1r8Fl4cJF+KZmc9oA/
 nuWL+uHUDpHR25cASCKpi1Dakp8wxg1WnY9LTN39qfhcJhHfnjg/KshjyHrEenSmt0gwcXDoJC/Nq/gN7s1WpfGjTHGsiiDL5D2CzHGSoOTVv/LyFA0B0uO0

On Thu, Dec 17, 2026 at 07:42:40AM +0000, Darren Horrocks wrote:
> Register the voltage, fan and temperature attributes, beep_enable and
> intrusion0_alarm through the hwmon_device_register_with_info() API
> instead of the driver's own sysfs attribute templates.
> 
> The number of voltage, fan and temperature channels is only known at
> runtime, so their channel information is allocated in probe, as the
> attribute groups were before. The visibility rules are unchanged:
> voltage and fan minimum limits, low temperature limits and temperature
> hysteresis are hidden on Intel boards, and tempN_type is hidden if the
> temperature source does not determine a sensor type.
> 
> The pwm attributes and the fan curves of the NCT6687D-R remain as an
> extra attribute group for now.
> 
> The attribute names, permissions and values do not change.
> 
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

For my reference:

Reviewed-by: Guenter Roeck <linux@roeck-us.net>

I'll apply this and the other two patches after the upcoming commit window closes.

Thanks,
Guenter
