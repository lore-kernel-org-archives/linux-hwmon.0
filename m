Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653513;
	b=gyAJfecIkogRyNCDniKLSxQU3lsEsF1ttoFy/oSyrt76IfKv60lkirernecX7QoIKM+x
	 eayWLCKOKr3Axsgvt2AVytADPdYC7JvdzFCFSjIGr63s6tYZ5D33d0i4MPAW1KcakbeIj
	 mcG6Hx7FRVfoc/Dt2N9P00+C0r1zBv2+Wk8jphxmam7Akdxau8tTGWJwJyWCEG66vbTQa
	 lGvj9dEYNckADVCZE/hUb7NDThTLCluBbdFUJ7mk/VGuOPAJzElvjzDoUCRJIbtWAFida
	 ttpbTLEzWgUACWmWY6u2Z5PwH5S1MA25jBiR3aI9YQBPL0gjnFE99M5oNQ6oGkjn71w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653513;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=JZGrR1fiVle3eFQjiemWf/n8/TtH4N1OBV4rCJ2NWis=;
	b=vPOd9KZjovUqf9adetAgi+T9VobJMRTJE704fiaoLJ30cADV1iS+dFTTxe+lZJlo+B0m
	 l7tn0XlRpo4h0blwDBov3PP7zP0xYD2GjPLSMkE7LZiIVMuYClWBuHZr7E4G+J1/Ntkds
	 kuT6PGVWgdGy9bndXBRwLput3Yn/OOPWBAzJdEoHTA4oHABIV0oQhnr9FQBM1i4FBP8n+
	 luhRfENpDdDtlgjUSa7u8+T16rzDgKV3McWibgubXGROnpZ6NV6842qxJfqNluw4hEIuS
	 d3oknEJ3gQ3hdY53gEft6QDhgjJF6lrITFwW1Cnvn4DTP8PMY42Aw8ad+GQdmygZ71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ABfu3T8e;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE78606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 04:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ABfu3T8e
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id ecFRxBGSU4vCDelnTxl7Cn; Sat, 19 Dec 2026 04:11:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id elnTxKU6nPGlCelnTxBN1H; Sat, 19 Dec 2026 04:11:51 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b260407
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=vh4xdrGcpWS3Dzd--FAA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=JZGrR1fiVle3eFQjiemWf/n8/TtH4N1OBV4rCJ2NWis=; b=ABfu3T8eFw5s
	EOpALzQ+yNnKaQfEuns8R6cvnEJw1geyMtEePNFVsn5MAacGOVSdchiLWTEvz4f5xPSQAJBk6g6lj
	C5mjljZ1rU9Bq8cuw1wylsPSVCnGfgduQFldnxMIzGRTdJOk69M23sWostnsq4anQOMvYr+K4tPxy
	BngslUJKjfdUv6C4MMIQwEqhbXsPWarh2WuU7JOapt3viNjUl15EmQYcHlBSiGPRknTqjbm6JNcIg
	/pSngbIDAefiT/KtZ9Icxkv0vdU6WOB/viH0RjAvoHFGe57TQmt8Ory3HLQ4nVtjzPAe/WurdDraw
	2uroAuLtpv3RtKosbVHalA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35052)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xelnS-00000001Kel-3MhG;
	Sat, 19 Dec 2026 09:41:50 +0530
Message-ID: <8e975f55-b013-459e-9607-2302b9c19133@roeck-us.net>
Date: Fri, 18 Dec 2026 20:11:49 -0800
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/4] hwmon: (pmbus) Select page 0 before reading
 registers on probe
To: Arthur Korn <akorn@google.com>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1797645133.git.akorn@google.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <cover.1797645133.git.akorn@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xelnS-00000001Kel-3MhG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:35052
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLvQlB5OcJ58qgoF4Xpl6gkV1i9O34oss1OfyTcc1nVtmtwYnvKpcFdpP7kKsV/5VGEvJG4U55roOwElJjdN77vMj+Zhlue+9ABzyhOivoA7Ity3OR7+
 pSv2avlihqmdPLgo3Wq0TSr73mwJ/CuoRrTQEwgGzZvHhUqOr+/k60s4gupZwuEANBdrFU45XiSYjI3oQo08yEG2fL2tcRssJOG9qzBFbsBL6rwAQXfVDsAN

Hi Arthur,

On 12/18/26 18:14, Arthur Korn wrote:
> pmbus_do_probe() initializes data->currpage to -1 and calls
> pmbus_init_common(), which reads PMBUS_CAPABILITY, PMBUS_STATUS_WORD
> (or PMBUS_STATUS_BYTE), PMBUS_WRITE_PROTECT, and PMBUS_REVISION before
> pmbus_set_page() is ever called.
> 
> Hardware testing on both Delta Q50SN12072R (bound via the generic pmbus
> driver, which enters pmbus_init_common() with info->pages == 0) and
> Infineon XDPE1A2G5B shows that when a chip is left on the PMBus
> broadcast page (PMBUS_PAGE = 0xff):
> - PMBUS_CAPABILITY returns 0xff without PEC and fails with -EBADMSG
>    with PEC.
> - PMBUS_STATUS_WORD returns 0xffff, PMBUS_STATUS_BYTE returns 0xff,
>    PMBUS_WRITE_PROTECT returns 0xff, and PEC reads of PMBUS_PAGE itself
>    fail with -EBADMSG.
> - Binding the generic pmbus driver on Delta Q50SN12072R fails with
>    "PMBus status register not found" (-ENODEV).
> - On Delta Q50SN12072R, PMBUS_WRITE_PROTECT is also paged (0x80 /
>    PB_WP_ALL on page 0 vs. 0x00 on page 1), so probing from page 1
>    misreads WRITE_PROTECT and exposes limit attributes as writable.
> 
> Writing PMBUS_PAGE = 0 without PEC succeeds on both chips and restores
> valid PMBUS_CAPABILITY (0xb0 / 0xd0), STATUS_WORD, WRITE_PROTECT, and
> working PEC. Selecting page 0 in pmbus_init_page() right after clearing
> I2C_CLIENT_PEC and before reading PMBUS_CAPABILITY therefore solves
> both the probe failure and PEC detection on the first pass, with no PEC
> retry logic.
> 

Looks good. I plan to apply the series (likely skipping patch 2) after
the upcoming commit window closes.

Thanks,
Guenter

