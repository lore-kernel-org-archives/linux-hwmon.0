Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099128;
	b=5UHWF3WjQTTlQ92/esjusXn4BwqsSqw+RvdmXej44ZfhAbimuMvip9km/K7yUTMftGVL
	 mwa0DyTRTmsdIFjttCEiqD1YDhkBrQaMFSxHjPPplPjTpOwl205SzWHDdkfWLdHHutAjk
	 Aq04HmfbYrpdU2U7tRrLUvUtvYUiQduVKTtUPH8pjhGwD45a7ZWTUnP/3UCyHO9QjoeU1
	 kXpuOleF7oPhsJCJRW320FucjjL+jbeAG9lt60TYNm7jBHce+KC/p93ICJ2GZnnv6qgLT
	 frhi8d0PBf4h6VV0rdjVGZU4gLk/8Pc1W5BBJPdAIgxN3YYGv1il2JiK3HvTgpD5XmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099128;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=0yuA57lXXvo90FHR25QtafVMViEmf52SyxDRTUKTEjA=;
	b=CA1nW49Cb5bhetXach5R1UZGN+azVvRxsBVr2WUVxyuNWRfWzXAvR7EVT6hmqDKeynKR
	 gHu0aREJR5LyJuVcS5OvKyH3lVKT8YnwPdFZbMgj+lvIa8pX0MLLOe9lWfxo0+qMZ+Edw
	 g1LNKW7Nd373pDzlXsh6MPObd4IpDeuodc9VvgJOcsGuvg17eWz3HjNdO5hu6uS6rNCyy
	 hY7CU8QJx2w5Zw/lsDG2xZNFUMddULmm0tFmegu4OAavy7OPL3WpmaiJlrBorGckd3mYL
	 Ghe6kL9V1lEenWF7FjNvm2HHDZy9DLBeSr1osJRyujDCKAdkst02F7D4LRZTCyzFIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wnjVQGwN;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CADE606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 18:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CADE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wnjVQGwN
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id cBT1xajW8VK9UcRZnxbtOu; Sat, 12 Dec 2026 18:12:07 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cRZnxOOGj4QrncRZnxyqP7; Sat, 12 Dec 2026 18:12:07 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1d8e77
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=1SfoubeiwDt8q-W-pigA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=0yuA57lXXvo90FHR25QtafVMViEmf52SyxDRTUKTEjA=; b=wnjVQGwN3feD
	JOru1PRreRl/alEWWznrxuBvAQaumk96By8bTiCqFwyY6+hlXQprH6OfK0ApXMejk9g691D/VUYxc
	adqIut7p5IyTxGxRaretv+K1PFoIF1AR/OD4F4NsEN+NQfQersiFuwlQ8gLOL/uB6x79SnK7AUZ9b
	etr/RWR0rHN5BNXWLTDko3P6U0fRe2LMPGRW0fcLRO8NX4gqVjWGRkNYr5veUJAK6zV5ECPqU+yzn
	GKYmmKNBlKjSWwFaVJwlyr1RwSOxQNuHdtVPlwEQxF/9gIaaCdnu1ouHotsCm9VwcTTGzgZ0jTxcR
	q99OlynP6YVNGJr0EvxWNw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49956)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcRZm-00000001dJ9-3mKA;
	Sat, 12 Dec 2026 23:42:06 +0530
Message-ID: <ab4061ed-c8bb-4b5e-a3ad-ede6dd3bba57@roeck-us.net>
Date: Sat, 12 Dec 2026 10:12:05 -0800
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
Subject: Re: [BUG] ASUS FX608JPR: spd5118 returns -ENXIO on s2idle resume
To: Stanislav Kobolev <anonaboba@gmail.com>, linux-hwmon@vger.kernel.org
References: <CAB96pQVmZm-sDma=NsnM9UCJO1tfhTdMXvw+8-pDbC_9YKwo_g@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CAB96pQVmZm-sDma=NsnM9UCJO1tfhTdMXvw+8-pDbC_9YKwo_g@mail.gmail.com>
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
X-Exim-ID: 1xcRZm-00000001dJ9-3mKA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:49956
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKncWQSIpbTWx/B55Zimia9kMYhA0hY1kk3JpKXu4F0uRYISMJ0gVnS+gOEAt9XZBalx5SI9iy8UpNiyV0zZhhTi2NzVGQfg2BIB8SNy0oKAnKccOhUp
 kE1/a2+DBX93PLf09sPub/vDWygPsD/QUxQJrkseUpGiRFaj9t7mJVqC8FG4W7Be67CmMoUbiU8EbdUW6MxFyfrgHH0BIpgXicQx/QWhl6H1Z8TM0NjgkuOd

On 12/12/26 09:04, Stanislav Kobolev wrote:
> Hi,
> 
> On an ASUS TUF Gaming F16 FX608JPR (firmware FX608JPR.312), spd5118
> repeatedly returns -ENXIO during resume from s2idle. I see this on both
> stock Arch and CachyOS kernels, including 7.3.6-arch1-1 and
> 7.3.7-3-cachyos-eac.
> 
> In a 14-day journal sample ending 2026-12-12, there were 33 suspend
> entries and 32 logged exits. All 32 cycles with an exit logged had an
> spd5118 resume failure between entry and exit. The affected device
> appeared as 14-0050 or 19-0050. I don't know why one cycle had no exit
> logged, and I'm not attributing it to spd5118.
> 
> Example from 2026-12-03 (UTC+02:00), on 7.3.5-2-cachyos-eac:
> 
> 21:36:30 PM: suspend entry (s2idle)
> 21:36:45 spd5118 14-0050: PM: failed to resume async: error -6
> 21:36:46 PM: suspend exit
> 
> The system resumed in the logged cycles. I haven't checked whether the
> SPD temperature sensor remains readable after the error, so the user-
> visible impact is unknown. I'm reporting the failed driver callback,
> not a memory integrity or stability problem.
> 
> Would a before/after read of the SPD hwmon temperature and a resume
> trace help distinguish a transient I2C error from the device remaining
> unavailable? Is there a specific trace you would like me to capture?
> 
> Thanks,
> V9EQ

There is no transient I2C error. Problem is that the BIOS marks the
I2C address space (0x50..0x57) as read-only, which is fatal for DDR5
devices because they need write access.

See upstream commit d2e24a5bc9f1 ("hwmon: (spd5118) Select page 0
unconditionally during probe") which will result in the driver no
longer probing on that system. Workaround is to not load the driver
in the first place. Details from the commit message:

     Some Intel i2c controllers can be configured by the BIOS to reject
     writes to the SPD device. This often causes problems when the register
     page needs to be changed, usually during resume.

     Avoid probing on affected devices by unconditionally selecting page 0
     by writing the SPD5118_REG_I2C_LEGACY_MODE register during probe.
     This will fail on affected controllers and thus prevent the driver
     from probing.

Guenter

