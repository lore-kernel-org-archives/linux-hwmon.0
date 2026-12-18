Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619124;
	b=MJczjBOIE0cKuDGqI9A+2uAo2pYOnQIx19tfa5d9HlD2HGI8YvFmCC/dWlM14+bcbhuM
	 cA4laJ/wHB/BilRPhQ0Z3SeRBkZr4FMbxM9obmEW7Hv9smOXKEc21XR+ppsHr9Hpke7eh
	 oXID5m50iSbW3NvZ9lP6tLq5JW1jkhfJ8hIzqGYi1e7/L1It72G/fzZDxWeMz7CGHnlK9
	 Icokk5AV1W02eF06MjWQL/AAGgXr3vPJMT3sxuKkuXd0p4K2iV5K8Ld7sBiTAHOZau0z7
	 gItRomjbo5sjNhDGZkVOTdmublPxQ4sGyqgymlO9d9xbwUDcfcof5vdHDwA/WFbxMvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619124;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=KJg/6QiwT5l2+jHGQGCKJbQptLh3nQ/wdv0GCWTPfdE=;
	b=omTG72G4G7c1jOvuq1o9zoxvvn0wZh/Zl846YJnM9ddTwvtG+jHU2oLXw8WYhblNLmTU
	 bm3Zi3Q+7YIBoh4Aoow8DD62GyprkV8bIS1QTmkWGl+Or+k3itLrYW3w/ffGIohex9DyZ
	 HzfXywsdUTkqTbxQ4RkCUxNgdrlz9SUNUNLWj09UZRVjQhYzn481ayDY5uJRdH6MO40Sv
	 gZ+9LjWm4ksfYuNE75yayr/CFN0CLxFcQruHlVt0/YuplLKc6T0lOnuq35Eq1kU0z8LQH
	 mcCYsEYkryS/eI8r4ob9+c5lqwCYUbcg8/gCUPqBFDu4jBfkw/L3NViu3qat5o7GyyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ztEduXP2;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FC6606A6B2
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FC6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ztEduXP2
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ebJNxAlwNV16IecqpxMomg; Fri, 18 Dec 2026 18:38:43 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecqoxBQIquGcDecqoxmX2e; Fri, 18 Dec 2026 18:38:42 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b257db2
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=JJ6_dacA3vhLXD9X5SIA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=KJg/6QiwT5l2+jHGQGCKJbQptLh3nQ/wdv0GCWTPfdE=; b=ztEduXP2Ogds
	7osYxj9So4OVfDvwD/nm89ELboGTUBMw2KdGdqFLrExIYVjxfqxyIEYyaR58XDzJJW7p6s4olDVkN
	qdKrZNig6DvLq3LVL1UfXceqQYEYFlHrIXgI2rxu6Fb5OIVp8+ERl0ENm319n/B4CoIYDhFT7nZ0c
	MkrotrCVS0tZBpnpZbR3OLBWu8vW1sfgnr9QShCN7pSb+zJxCzN65GMuutM0OARfcPYcLGOJHqb4E
	w+qNIINxgAGeU/m6xntUYWHMkQjL+ykHUBidjUehZ/kM+JZCY8QUktagTCXHLlQZXvUUNC1jJhw5M
	GfJzjJyN0F7Z17+sI4CmnQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46630)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecqo-00000001WpC-0pK2;
	Sat, 19 Dec 2026 00:08:42 +0530
Message-ID: <876ceb94-05de-4e89-a5be-25dc317a1574@roeck-us.net>
Date: Fri, 18 Dec 2026 10:38:40 -0800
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
Subject: Re: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton
 NCT7719W
To: Conor Dooley <conor@kernel.org>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>,
 devicetree@vger.kernel.org, Sheng-Yuan Huang <syhuang3@nuvoton.com>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-5-linux@roeck-us.net>
 <20261217-supernova-matron-2e1f66459910@spud>
 <dd683bff-193f-4a5b-9bba-3f48e5575d8f@roeck-us.net>
 <7e6bb33d-ea84-4c8c-b696-fc84f88c1479@roeck-us.net>
 <20261218-acronym-plenty-0315b3e3f8c8@spud>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218-acronym-plenty-0315b3e3f8c8@spud>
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
X-Exim-ID: 1xecqo-00000001WpC-0pK2
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:46630
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFyDPHeVKLv8ih+VketnODAHT1YgEHXb97cr7ZQJry5ELH6vzfqvYMKQzcglDh6k7MiRbUXAsQcIKCZPE0F51gwKxV1Yw85vWrkx3GJ7C/2nPAoJhMyS
 jtrxJQn3EZ6sSBR2v5TKKSN0WqdgLLAHlWwmpyGqPml21YGbv8NeH1alBE8y5oOO5ZBraVImn6Md8m8t0H336o9lulmGqJv1O/No02i5GPGk7d00YI8mTYyZ

On 12/18/26 10:22, Conor Dooley wrote:
> On Thu, Dec 17, 2026 at 02:38:58PM -0800, Guenter Roeck wrote:
>> On 12/17/26 14:17, Guenter Roeck wrote:
>>> On 12/17/26 12:31, Conor Dooley wrote:
>>>> On Thu, Dec 17, 2026 at 12:09:22PM -0800, Guenter Roeck wrote:
>>>>> Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
>>>>> (1 local, 2 remote) thermal sensor, which shares the EMC1403 register
>>>>> layout for temperature monitoring, limits, status, and fault reporting.
>>>>
>>>> Please note in your commit message why a fallback compatible is not
>>>> suitable, or use one.
>>>>
>>>> Perhaps this is obvious to you, as a hwmon expert, but not to me!
>>>>
>>>
>>> Sure, will do.
>>> Here is the updated (AI generated) commit description.
>>
>>      Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
>>      (1 local, 2 remote) thermal sensor, which shares much of the EMC1403
>>      register layout for temperature monitoring, limits, status, and fault
>>      reporting.
>>
>>      A fallback compatible such as smsc,emc1403 is not suitable because the
>>      NCT7719W has incompatible register access and data format differences:
> 
> FWIW, you could just cut it here, the detail isn't required.
> 

I just wanted to avoid the "what differences ? Please explain" feedback.
But, sure, I'll drop the rest.

Thanks,
Guenter

> Cheers,
> Conor.
> 
>>      registers 0x03..0x08 (configuration, conversion rate, and local/remote 1
>>      limits) use separate write addresses at 0x09..0x0e (reg + 6), temperature
>>      and limit values use signed two's complement encoding rather than unsigned
>>      format, local temperature is 8-bit only (no 0x29 LSB register), hysteresis
>>      (0x21) is 5-bit (0..31 degrees C) and applies only to critical limits, and
>>      conversion rates are limited to 0x00..0x08 (up to 16 Hz).
>>
>> I'll add this in v2 (to be sent after the commit window closes).
>>
>> Thanks,
>> Guenter
>>

