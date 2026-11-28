Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795887767;
	b=HJBs6B1QdYDDLa8hWho27SRZc2nH0KU2suwGHUmo/3v8NDvTI0X6kv7bdYcK46yABlEq
	 Y5pf+T7c3kOOb78gSsQQFqWAJeKSxUMCtlyyzXiYY+ir75sC8bJ39GvANN3n25ypvoHQA
	 fZn88yTIccMD1lKcQkky17HI83rcJG7CWjW/ulcyAOWhciT6HF34VTmTi3Ug2CjVcMcmg
	 0sJzYmXeqQmL6mR3o1TTmgFunDPy2mjDwghv9NOO+zgzQTtcLbGgwASuj3EBPixB3QM6W
	 JL4seiQ4ukE5XTY2sN7Up183wLekVEwz1exQR2FtlxmxFIkKkqGJxdf4Lz4nMTEmpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795887767;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=3y8o5rf93bMJe/qkYCNtnd/Fwl4nGibxk4LovORGw/E=;
	b=jtBBDH3Ftr4vJA3en4ZTGAMo5D7tq2X38d3BJlh4n5xbLsrTx6F4SFHmhNW62c7GYzTu
	 oH/ePQ78N/TxHAe5qrEt8+0sHajb6AGJXnCN1hABQsOnPc1FV6wCwRPY73WzNrbMdpW+o
	 FbvcdO5LmnuWKQNPDQnqwpLDdr9SDKdzBZAV2t/PPwD/o9KHOcKP2vsRTYgr4VG/3e3/x
	 Ae96VfrEyNGt/syuA8jOB5lXoGn0C61vjrPD2AdiRyAapd1nftnLA2EWQ/NJA48kYLDlt
	 cfuhUErPJGTfFbJmdYZEk7F+HNlL7j2FPS1uCaf+PWtO+mo5P2xtmw94WsdoKDqaE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BIh0mmPW;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BCE606A31C
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 17:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BCE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BIh0mmPW
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id XI3KxJt1Z4vCDXMRixv9AB; Sat, 28 Nov 2026 17:42:46 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id XMRhxa0wxb2qJXMRhxZIQf; Sat, 28 Nov 2026 17:42:45 +0000
X-Authority-Analysis: v=2.4 cv=A7tsP7WG c=1 sm=1 tr=0 ts=6b0b1295
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=iox4zFpeAAAA:8
 a=_jlGtV7tAAAA:8 a=jRv6SZqfwPPOu8Mw20sA:9 a=CjuIK1q_8ugA:10
 a=WzC6qhA0u3u7Ye7llzcV:22 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=3y8o5rf93bMJe/qkYCNtnd/Fwl4nGibxk4LovORGw/E=; b=BIh0mmPWzem1+G318kY6ef1+/C
	5uk5PLZ2CEJ4JdNo5ZctwpMXv7J9MustqxNy4nGePPVd0xm4MR6WvNczK9hkXsNSU7Fl7iCWTzf9A
	ThEDA+CVbScVR1yRp99K+n2Tvo7je1G+oRM6Ou5hHamTaaBdHXuH/4/m5QVF76EoSWYpFPp0FqsFr
	+ClhcrWiAg1lSWZhviYKCCDIOAXCtwQg/C0f+t8gD+5/UMvriIfGHHBGefK0QIkVCMbraRRWBtAuB
	TovO7mcJEtk+dzbozXZlzzCZLyNgBVQhMBpq2DoQPyn7ghDi2K8pBRafe3JlTpqyK+3ELx1KoHfL1
	wA0TUdoA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58802 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXMRh-000000007VH-0TSi;
	Sat, 28 Nov 2026 23:12:45 +0530
Date: Sat, 28 Nov 2026 09:42:44 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Andrea della Porta <andrea.porta@suse.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	linux-pwm@vger.kernel.org, Gary Guo <gary@garyguo.net>
Subject: Re: [PATCH v2 1/1] hwmon: Add driver for Raspberry Pi RP1 fan
 tachometer
Message-ID: <0d047acc-7921-4482-a130-9c630cf3f1eb@roeck-us.net>
References: <20261124173900.31266-1-andrea.porta@suse.com>
 <20261124173900.31266-2-andrea.porta@suse.com>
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
In-Reply-To: <20261124173900.31266-2-andrea.porta@suse.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xXMRh-000000007VH-0TSi
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58802
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 18
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA8onwYLSqxRoX0rl5oxMJZuMWuxu/0hFqyNZFQ9QfnH4J0Jdt3AcHPoLXHz1fuPrA+39Lfvq/GHClrcHHazC1coktwDp3BKgjKunoCSJW2o1M2gnMJ0
 pnpAlgvQqoVtFGAciXR/l+jHDA3Vs2Qvmr9aJHqpGzfwfWj1uschtvj5oIFmBQHaeBeBhutgH1lm2VMYWyAcCTZgiQxsCzblqH4/x6i+B8JMoKVqad/DBR2B

On Tue, Nov 24, 2026 at 06:39:00PM +0100, Andrea della Porta wrote:
> Add a hardware monitoring driver to support the fan tachometer on the
> Raspberry Pi RP1 southbridge, found on the Raspberry Pi 5.
> 
> The RP1 PWM controller block contains an MMIO register that holds the
> current fan speed in RPM. This register is periodically updated by the
> RP1 internal firmware based on the tachometer pulses.
> 
> The RP1 PWM driver registers a "fan" auxiliary device for the
> tachometer. This driver binds to it as an auxiliary driver and reads
> the RPM value through rp1_pwm_read_tachometer(), exported by the PWM
> driver in the 'RP1_PWM' symbol namespace. Since the auxiliary device is
> a child of the PWM controller, no Device Tree node is needed and the
> lifetime of this driver is bound to the one of the PWM controller.
> 
> Provides the standard hwmon sysfs attribute 'fan1_input'.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>

Acked-by: Guenter Roeck <linux@roeck-us.net>

I assume that the driver will be applied together with the changes introducing
rp1_pwm_read_tachometer().

Guenter
