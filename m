Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348492;
	b=fFcgFY6yQYI7Fpolb1tl+sfndMJZ1vOx+RvMj7tDgtagTsMSgm9jYpEYNqdRTwo4ZsTl
	 7CwmvMG70gHnnLaY3jNUI/iCkIaXNnhMySyeipzJgGrd2wjqEMqusuGQIO/fzh1Bc0wuJ
	 i2iuEkx9R2+zGkJb1i+cPzxolgmbsX2a2Blk6W/4ZIGWw0GCh+3vUvpy44Mk1KQzuwY7c
	 /2Gg2QGwWvPmf/CDLHcNu1I32jNdOxsbM2ix0T+bFOSig9NVjhrXD+nqS0XGuBXYyNnyc
	 Hddug5b3XBIsSQelTrFwpC0IK6dGI5tnsdsLGSo5NAcsuYwRBI/11sY5OQvUTcvLk9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348492;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=xZqQvUceyiSdQTdOQgge9iiD3gaUedM3mwvRHh+kT0A=;
	b=qFmLBtejsZBO1gFgj99AaR0SmYHbFWU2KISI6/iIpiYiQqQb87BUbrc3ApQhyr3AvsXc
	 0h+tKurZZ7tdVFSNZTZAX4Qqgc1ckZkHYM2kxp2JddrP6kIJ/r2oXNjJMZNSgo+/9fuow
	 YFYIvgYTAgcJW83Yc5MNsHoD7pJ+MLcxtwd7jdTUDTYuA5USJyUQTw/7GMX6hWHuDxTEU
	 3esQ+k6O8v1+RnFMncazFtsoD2oT1VK/dUjxyJcQ6T/NQJsBZ1ayndiUdfzADUb7J7oiK
	 A609BJgI0wAuES+mBflRvTizzwgcs0A+fL+MhizyB6oMPV272Q0hr9chVscjLTFNaJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LqXueyLQ;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93052606A326
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93052606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=LqXueyLQ
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id dTE1xqyYyVK9UdURnxvf7I; Tue, 15 Dec 2026 15:28:11 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dURlxL9hWI1BWdURmxljcT; Tue, 15 Dec 2026 15:28:10 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b215c8b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=IpJZQVW2AAAA:8 a=yzz1ATAVpvI6BLhTNdMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IawgGOuG5U0WyFbmm1f5:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=xZqQvUceyiSdQTdOQgge9iiD3gaUedM3mwvRHh+kT0A=; b=LqXueyLQU5Mw
	sXUibSURXlKrWuFY2nFVE9EC8LXEsbPVG3JasLhXkiNkNylheSB36crjIlMS+9uQEkXX5MDsvYlI7
	JTnVmyn+TgLLcG+Tt8V1f88Rm4kfeqbzcihz5HC181sSmTqByQ4RJoVezedfMFGWk2q3KO0EBiXAw
	Aevu9uhmkpgLQBB0nYSRz5rLEkmnOQTKOgDpAorJNSUvWu4Sxc/BrQ78uXx62+1gH/BKj6IoYHhbi
	vNwYi5Xj6ZI5e5jRJgeCOH4ZgUWpvYIRO9q8qOtEPBpZwSjxs6SSrttVeIvHDfnCWYOerFeYmKaLR
	GgLPL8JXtGFZ5ZfTI2oX+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44442)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdURk-00000000G4Z-2UAc;
	Tue, 15 Dec 2026 20:58:08 +0530
Message-ID: <aee05dd1-9baf-4a6d-917e-4884571a2321@roeck-us.net>
Date: Tue, 15 Dec 2026 07:28:06 -0800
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
Subject: Re: [PATCH 07/10] hwmon: (pmbus/lm25066) Add support for LM5066H1 and
 LM5066H2
To: Julien Panis <jpanis@baylibre.com>, sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-7-d8d49ec150d3@baylibre.com>
 <sashiko-outbox-268782@kernel.org>
 <9ca66c2c-d4d9-43fa-9d3b-5804c09392e7@baylibre.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <9ca66c2c-d4d9-43fa-9d3b-5804c09392e7@baylibre.com>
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
X-Exim-ID: 1xdURk-00000000G4Z-2UAc
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:44442
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAn5RLDPj7XydYge/d5xpMJk/hzWrgmJ1QpRJS+FCbW8wFMUB0vFMXHmF2p90XeVXimYUSloyFrRWjaJjr3DL7ZLq19mdYnuRnvXPPS3W9gtf9hbca5J
 jY/dkHSQ8RQ8yKyxZ9eZuljMgXSLcZD3x7vZoB/umjD9nfnea9fQAQjbUGYHUGd9ARznf3p62n3Snr34iJbmtaviJ4aa+2J42wDonrgcMM5TPugHjawhYCZM

Hi Julien,

On 12/15/26 06:54, Julien Panis wrote:
> On 12/14/26 15:54, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 5 potential
>> issues to consider:
>> - [Medium] hwmon: (pmbus/lm25066) unscaled b offset in lm5066h_pin_coeff
>>    for 10/12.5 mV
>> - [Medium] hwmon: (pmbus/lm25066) 0xa0-0xa4 collision in
>>    lm5066h_read_word_data()
>> - [Medium] hwmon: (pmbus/lm25066) wrong write order in
>>    lm5066h_set_current_limit()
>> - [Low] hwmon: (pmbus/lm25066) lm5066h_setup() writes registers before
>>    DT validation
>> - [Low] hwmon: (pmbus/lm25066) missing Kconfig update for LM5066H1 and
>>    LM5066H2
>> -- 
>>
>> commit bd790abae4761912cfb4201a1d9127d6061f41ed
>> Author: Julien Panis (TI) <jpanis@baylibre.com>
>>
>> hwmon: (pmbus/lm25066) Add support for LM5066H1 and LM5066H2
>>
>> This commit adds PMBus support for the TI LM5066H1 and LM5066H2 hot-swap
>> controllers to the lm25066 driver, including their conversion coefficients,
>> min/peak/average telemetry registers, and device tree properties for current
>> limit and ADC full-scale range.
>>
>>> diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
>>> index e6617f47ca84e..8f0fba02fe469 100644
>>> --- a/drivers/hwmon/pmbus/lm25066.c
>>> +++ b/drivers/hwmon/pmbus/lm25066.c
>> [ ... ]
>>
>>> +/* Input and output power, indexed by ADC full scale range and current limit */
>>> +static const struct __coeff lm5066h_pin_coeff[2][LM5066H_CL_COUNT] = {
>>> +    /* ADC full scale range = 1 x VCL */
>>> +    {
>>> +        [LM5066H_CL_10MV]  = { .m =  4256, .b = 6690, .R = -3 },
>>> +        [LM5066H_CL_12MV5] = { .m =  3404, .b = 8003, .R = -3 },
>>> +        [LM5066H_CL_15MV]  = { .m = 28370, .b = 4699, .R = -4 },
>> [Severity: Medium]
>> Should b be scaled down by 10 (669 and 800) for these two R = -3 entries?
>>
>> pmbus_reg2data_direct() computes (Y * 10^-R - b) / m, so changing R from -4
>> to -3 requires dividing both m and b by 10.  Compare the 2x FSR entries at
>> R = -4, where b is 6692 and 7998.  Leaving b unscaled inflates the offset by
>> 10x, shifting power readings down by about 1.4 W (10 mV) or 2.1 W (12.5 mV)
>> on a 1 mOhm shunt and shifting written power limits up by 6 to 7 counts.
>>
>> [ ... ]
> 
> The values are the datasheet's, verbatim: SNVSCT1A lists m = 4255.5 x
> RSNS, b = 6690, R = -3 for 10 mV and m = 3404.4 x RSNS, b = 8003, R = -3
> for 12.5 mV, consistently in the READ_PIN, READ_PIN_PEAK and READ_POUT
> tables. I agree they look odd: they are the only entries with an offset
> of 6 to 8 counts, all the others are below one count.
> 
> I checked them on an LM5066H1EVM (250 uOhm shunt, 48 V, 4.5 A load),
> comparing READ_PIN with READ_VIN x READ_IIN converted from the same raw
> readings, at every 1 x VCL current limit:
> 
>      current limit      PIN / (VIN x IIN)           PIN / (VIN x IIN)
>                                  published b                    b / 10
>      10 mV                0.981                    1.018
>      12.5 mV             0.967                  1.022
>      15-25 mV          0.942 to 0.977 (0.958 on average)       -
> 
> With the published offsets, the 10 and 12.5 mV points line up with the
> other thresholds. With b / 10 they would sit about 6 % above them. The
> board only develops about 1.1 mV across the shunt at 4.5 A, far below
> the datasheet test conditions, so this is not conclusive, but it does
> not support changing the datasheet values either. I will keep them in
> v2 and ask the datasheet owners to confirm; I will send a fix if they
> turn out to be a typo.
> 
>>> +    if (new2 != *setup2) {
>>> +        ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP2,
>>> +                        new2);
>>> +        if (ret < 0)
>>> +            return ret;
>>> +        *setup2 = new2;
>>> +    }
>>> +
>>> +    if (new1 != *setup1) {
>>> +        ret = i2c_smbus_write_byte_data(client, LM5066H_DEVICE_SETUP1,
>>> +                        new1);
>>> +        if (ret < 0)
>>> +            return ret;
>>> +        *setup1 = new1;
>>> +    }
>> [Severity: Medium]
>> Can writing DEVICE_SETUP2 before DEVICE_SETUP1 transiently activate a stale
>> current limit on a live rail?
>>
>> When LM25066_DEV_SETUP_CL_CFG is already set with a 10..22.5 mV threshold in
>> DEVICE_SETUP2 and probe reconfigures to 25 mV or 50 mV, clearing
>> LM5066H_DEV_SETUP2_CL first immediately exposes the old LM25066_DEV_SETUP_CL
>> bit until DEVICE_SETUP1 is written (or permanently if that second write
>> fails).  For example, switching to 50 mV with a stale 25 mV bit can trip
>> overcurrent protection on a live rail.
>>
>> When *setup1 has LM25066_DEV_SETUP_CL_CFG set and new2 clears
>> LM5066H_DEV_SETUP2_CL, writing DEVICE_SETUP1 first while DEVICE_SETUP2 still
>> overrides it avoids the intermediate state.
>>
>> [ ... ]
> 
> There is an intermediate state, but it can not trip the rail: it only
> exists when moving from a DEVICE_SETUP2 threshold (10 to 22.5 mV) to the
> 25 or 50 mV setting of DEVICE_SETUP1, and the stale DEVICE_SETUP1 setting
> that shows through is then 25 or 50 mV, i.e. always above the old
> threshold. In the example, the threshold goes from at most 22.5 mV to
> 25 mV and then 50 mV. What can happen is the opposite: going from
> 22.5 mV to 25 mV with a stale 50 mV bit briefly loosens the limit to
> 50 mV.
> 
> Still, there's no reason to allow either, so v2 will write first whichever
> register does not select the threshold yet: DEVICE_SETUP1 first when
> moving from a DEVICE_SETUP2 threshold under register control to 25 or
> 50 mV, DEVICE_SETUP2 first otherwise. Your suggestion alone would not be
> enough: coming from pin control with a stale DEVICE_SETUP2 field (it can
> be stored in the EEPROM), writing DEVICE_SETUP1 first would enable
> register control with that stale, possibly lower, threshold. Writing
> DEVICE_SETUP2 first is the right order in that case.
> 
>>
>>> +        ret = lm5066h_set_current_limit(client, cl, &setup1, &setup2);
>>> +        if (ret < 0)
>>> +            return ret;
>>> +    } else {
>>> +        cl = lm5066h_get_current_limit(setup1, setup2);
>>> +    }
>>> +
>>> +    if (!of_property_read_u32(client->dev.of_node,
>>> +                  "ti,adc-full-scale-ratio", &val)) {
>>> +        int new2 = adc2;
>>> +
>>> +        if (val == 2)
>>> +            new2 |= LM5066H_ADC_CONFIG_2_FSR_2X;
>>> +        else if (val == 1)
>>> +            new2 &= ~LM5066H_ADC_CONFIG_2_FSR_2X;
>>> +        else
>>> +            return dev_err_probe(&client->dev, -EINVAL,
>>> +                         "invalid ADC full scale ratio: %u\n",
>>> +                         val);
>> [Severity: Low]
>> Should both DT properties be parsed and validated before writing hardware
>> registers?
>>
>> If ti,current-limit-microvolt is valid and ti,adc-full-scale-ratio is not,
>> lm5066h_setup() returns -EINVAL after lm5066h_set_current_limit() has already
>> modified DEVICE_SETUP1 and DEVICE_SETUP2 without rolling them back.
>> Similarly, if the second write in lm5066h_set_current_limit() fails, the first
>> register write is left modified on the device.
>>
> 
> Agreed for the first part: v2 will parse and validate both properties
> before any register access, so an invalid device tree leaves the chip
> untouched.
> 
> For the second part I will not add a rollback. A failed SMBus write at
> probe time means the bus or the device is not working, so a rollback
> write would most likely fail as well, and probe fails anyway. The next
> successful probe rewrites both registers from the device tree. With the
> new write order (see the previous point), the first write alone never
> changes the active threshold to something else than the old or the new
> one either.

That all makes sense. Please add comments to the code explaining your
reasoning so we know the context if/when Sashiko complains again.

Thanks,
Guenter

