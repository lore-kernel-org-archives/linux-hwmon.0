Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479936;
	b=VxM0yaPxRnt7aWoeNzIo/3v92zltei4XdHwIABI/rAbfFjpCeq4jZTDLDtcoGeQccGqE
	 xu36zl+LwkahWeo+N7Uuacldqi1a/r5VhhAeB8xbKxwwc/dTg4MWWZ3ib9Xk50OBqGGGv
	 GDNq1QugCwh96mhtZ2eh9Pnjyg0xN/8nk/VkEt0hGx28mDN1pv7RJmOqIrSCEkRwTkckW
	 jr4Rp2VQKY2ftzt0EokCBZdjpGHNVAEAs5FV6mP6ipQDSKlc1ibSbNB63JXhr9LMsG1TA
	 L98oe9KD/F/ixPZ1hr9lbK+nzYuQ7oSRl5Ra9B/V++EklEBghyZQ4/kdzgDDrK2S8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479936;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=4vW3/slatI9Idzud4tfgwDLXE19u5CFRK9Xd3HRRdes=;
	b=sp7kbyvk1p5+ClERj5VfKdMGqt4mUA33aR4vCZhlVqnToi2DHbl+k4dr9GhVle37Qoy8
	 rL+2r1WWyGmEY1A2ucppRq99vvbIYXqsebzCqJFTsUZWtJJ111FwA0bBcoYY1nPhcK/UB
	 L3vFjI+Zie/sVyaPSeOOGddxJHj4qOY5zg+KZWKKgpC60VV+KZgudhuGBk2LpNX7b3kow
	 H+s7gJPmR3MigIsQaKsY20cl8YtQbrBz/gUyDHwXqQ+boqb6KiVCbgJcffo3gblLr4meT
	 ew/tWBxs4SDPdR0WAVs7N8YYadrVqsu88PezFYvXFCeNkjgnagKl/rruH9p5AXmdMtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NM518521;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E742606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 03:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E742606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NM518521
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dzG8xYARcOOJne2dlxIxpl; Thu, 17 Dec 2026 03:58:49 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id e2dkxtOpsZHbue2dlxfkSZ; Thu, 17 Dec 2026 03:58:49 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b235df9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=pGLkceISAAAA:8 a=BxgfbMJPAAAA:8 a=LY2z-V1JvFzg5VNqbtwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22 a=-j4ASRGczZqhCHD74e4j:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=4vW3/slatI9Idzud4tfgwDLXE19u5CFRK9Xd3HRRdes=; b=NM518521zX1H
	grvsd/fBcHa4aOCBFkaLYSEsBeAOEd3F8AObAEAEzQJGY6zUbbvEELf7paqFShJJCFHYNHCpPBL0E
	OQ0cWNN0bgSmWrrR83Tjo8pnFcb0LEStJuoLmMr2SN1s7MuLuMwLHqZQ5WgFVMzJ1JRzGZUTn3wDz
	Djj5EJ2MMdySOhGiK9HXmOq8sriskorV6TU1sydeZ91WOPXLMnh/89YOZN1weg6W9sVwrprEDslxe
	9yL95lNgnuGf9FAteySsZwrnJBQUgh0HKN7dPlhj/cdmBhEoWK31rYy5U9iCz9vvzxsk43DHkCTvo
	xUY0+VAnjlU88ZQxV35DoA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45056)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xe2dj-00000000Czc-0gLx;
	Thu, 17 Dec 2026 09:28:47 +0530
Message-ID: <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
Date: Wed, 16 Dec 2026 19:58:43 -0800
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
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Sheng-Yuan Huang <hsyemail2@gmail.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hwmon@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Sheng-Yuan Huang <syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
 <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
 <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xe2dj-00000000Czc-0gLx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:45056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOPKvxBtwC00ywbOWCoQ/e1fwTmIVbWiEBk4FI7ZiOfeNwOfdcFo1QuvT3qKrKpVPCX39SL1CmdLlFwbJskXb/7YVli7einDpJ0Zjk4URBki8IG9F/bj
 MaI2OM54ptrDoqYIm50UtV8sSJ0NSml6c3oN+cKQW1u3CsHZbiWEer7JTPSCWn1kzzX0xYDw/C4IqPD/daMYsl0dRUGOtZ+lYqShCbJAia5PnFFM/gDoH+4V

On 12/16/26 17:04, Sheng-Yuan Huang wrote:
> Guenter Roeck <linux@roeck-us.net> 於 2026年12月16日週三 下午1:56寫道：
>>
>> Hi,
>>
>> On Thu, Dec 03, 2026 at 04:46:35PM +0800, hsyemail2@gmail.com wrote:
>>> From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
>>>
>>> The NCT7719W has one local and two remote temperature channels.
>>> It uses signed temperature values and requires separate SMBus byte
>>> accesses for the high and low bytes of remote temperatures and limits.
>>>
>>> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
>>
>> I finally got into this. It ended up being too difficult for me to
>> determine how to proceeed, so I ended up asking AI for advice. In short,
>> it recommends adding support for the chip to the emc1403 driver.
>> You will find the rationale below (best viewed with a markdown file
>> viewer). As added bonus it went ahead and implemented the changes.
>> You'll also find it below. Please feel free to use it as starting point
>> (or not, your call).
> 
> Thank you very much for the feedback. I'll look into folding this into emc1403
> instead of tmp401.
> Also, I'm busy with other work at the moment, so it may take a while before
> I can send out the next version. I'll review emc1403 and work on the port as
> soon as I have some time. Thanks for your patience.
> 

No problem; it is too late for v7.5 anyway. Sorry it took so long
to provide feedback.

Alternatively, please let me know if you want me to submit the patches
(after all, the AI did the work already). In that case all you'd
have to do is to review and test the code.

Thanks,
Guenter

