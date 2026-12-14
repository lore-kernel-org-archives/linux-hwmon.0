Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290455;
	b=wn5XyrxsImzKlY/+UzsMYfMsWOY2L7YfuyEQxCNDmi39BovT3F10cQm6uBRzmSELxqnC
	 5/OXAMEZJyCwBM8y5m3fSOQ76Eqxx7SaBOFa/uGniZv7sHDfGDxfGQ7XuYW+XLUb89Jh8
	 ++DPpFm7It9Ifqjsd4D5U0qC9aDst+/Cop/afZsIj7CX19GU4+0RohRT4rHDV5Skv8ySN
	 M2rE06lhq+ZSJc00WLtBab6I9LGhbxOkBNywD/bJqH4xdsiUAXsO/3O2H0SRG4mCSrqyM
	 XH3FQhaWqph/dgTSzl9YA+Wc19zsX/pUuN06l+epxv2XhEGkGzuilrKg2HkPyj7PpUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290455;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=HfAh6B1pUcsVCCQF1n9QKSO+IJJOslDfSdEt0v1gEXE=;
	b=TOJD+1US3QsqC7u9Vn749donePLcWm87RCBcggSPGB/5LaMR6pGniqI8M5rSMKxvKVbi
	 D0IO5bI66zsPObA56i1hVzULQySuHpWVMvOuIkKBHc56oCTgkgPpwW73QHXv2LUVCEOTl
	 04ddJdSz3Q9RFujcljo28KXaNMcqtJCDDiaDJo2DOe7boLWL0fBUroZNZc6Z1Uxu+g3k9
	 R6PpkZM9GKEPw4a/eMqlYFvIcqRLK9v9DAb6qSpZWTvvYVDjWo3y203XSVKg3oJ3qufO8
	 KJ2zDz0KeiAI6zHuLRWsJCpcwkg7l1b9WgOlKTtwpQn8P7vnGI5ZWqNIya0jnW9qKwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HIWv+KMD;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD584606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 23:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD584606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HIWv+KMD
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id dEKAxxDS5yb4YdFLixkBqs; Mon, 14 Dec 2026 23:20:54 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dFLhxfkSGqJ31dFLixApuU; Mon, 14 Dec 2026 23:20:54 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b2079d6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=RF00TdSWAAAA:8
 a=L5lHME5hfE_9kbBKKf4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=_nx8FpPT0le-2JWwMI5O:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=HfAh6B1pUcsVCCQF1n9QKSO+IJJOslDfSdEt0v1gEXE=; b=HIWv+KMDqWlf
	fQUduJHhJfZIMWWSiiOGU5+APj1sSwjESbC55INU1CuHtdg8ACnz8z2LWbbZ+Fyw1owGgYB+KWUBI
	Z9kcFDnd9mRHLUNFtDMwWAb2LlToKszIU5QFPvk4QcXTFxc8bsOXcLTt5Uc++xANilkP3UgbNrpm2
	Tw99xv9xrC3vXoKMWbOaaNn/ZjZ04ncsSNORkKImtqrDa2bK3IXO6066Cj6BP/81zYPmb0CHm4kuk
	xoI12lEHnxecdFzvmWTn+b9rCD7tXZusjt2aRyhXFQMU5afu+4/kgLWOxLZOOCvtNwj3tqd4zMYoS
	sAC46ftM9cxAZKcPcgS/aQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:36204)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdFLg-000000016l4-2zaf;
	Tue, 15 Dec 2026 04:50:52 +0530
Message-ID: <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
Date: Mon, 14 Dec 2026 15:20:50 -0800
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
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
To: Stefan Wahren <wahrenst@gmx.net>,
 Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>,
 Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com,
 Jonathan Bell <jonathan@raspberrypi.com>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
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
X-Exim-ID: 1xdFLg-000000016l4-2zaf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:36204
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHa2xH402NwMXDBe/RwEAUyZ+edGj7Z99xYLcOmxOew717hdndIWGeJ+1wDtf9IWv/g/2LE0wA00ou66ayFL430f4js8GIy7PybwhKaVPyskxz/5ynLm
 yAklNRWrNj9yeQbhoh37ZNX7nlk4AbHZVEJsV7R8YlSkKD6ypk0cK9z+YfNGBGlTLPJGGpM6W+FBwS8g4p9ZCBLaYxOdBYIgyEcnIQJvUKdVUyqmBS7vAw6y

On 12/14/26 11:26, Stefan Wahren wrote:
> Hi,
> 
> Am 14.12.26 um 19:23 schrieb Guenter Roeck:
>> On 12/14/26 10:13, Stefan Wahren wrote:
>>> Hi Cheng-Yang,
>>>
>>> Am 14.12.26 um 09:28 schrieb Cheng-Yang Chou:
>>>> Hi Stefan,
>>>>
>>>> On Sun, Dec 13, 2026 at 09:16:59PM +0100, Stefan Wahren wrote:
>>>> [...]
>>>>>> +++ b/Documentation/hwmon/rp1-adc.rst
>>>>>> @@ -0,0 +1,35 @@
>>>>>> +.. SPDX-License-Identifier: GPL-2.0
>>>>>> +
>>>>>> +Kernel driver rp1-adc
>>>>>> +=====================
>>>>>> +
>>>>>> +Supported chips:
>>>>>> +
>>>>>> +  * Raspberry Pi RP1 (on the Raspberry Pi 5)
>>>>>> +
>>>>>> +    Prefix: 'rp1_adc'
>>>>>> +
>>>>>> +    Datasheet: https://datasheets.raspberrypi.com/rp1/rp1-peripherals.pdf
>>>>>> +
>>>>>> +Authors:
>>>>>> +
>>>>>> +  - Phil Elwell <phil@raspberrypi.com>
>>>>>> +  - Stanimir Varbanov <svarbanov@suse.de>
>>>>>> +
>>>>>> +Description
>>>>>> +-----------
>>>>>> +
>>>>>> +The RP1 I/O controller contains a successive-approximation ADC with 12-bit
>>>>>> +resolution (ENOB 9.5 bits) at 500 kSPS. It has four external inputs and an
>>>>>> +internal temperature sensor. Each reading starts a single conversion, scaled
>>>>>> +by the voltage of the vref supply.
>>>>>> +
>>>>>> +Sysfs entries
>>>>>> +-------------
>>>>>> +
>>>>>> +======================= ======================================================
>>>>>> +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
>>>>>> +in[0-3]_label        "ain0" to "ain3"
>>>>> It would be nice to document somewhere if and to which signal ain0 ... 3 is
>>>>> connected on a Raspberry Pi 5.
>>>> Well, i couldn't find this in any public document. On my rpi5, ain0 and
>>>> ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
>>>> as if they were not connected.
>>>>
>>>> Phil, or other rpi folks, do you know what ain0 and ain1 are connected
>>>> to? If that can be shared, i will add it to doc, thanks.
>>> please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.
>>>
>>> Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
>>>
>>>      iio-hwmon {
>>>          compatible = "iio-hwmon";
>>>          io-channels = <&rp1_adc 0>, ...
>>>      };
>>>
>>> AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
>>>
>>
>> Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
>> has no clue what its sensor pins are connected to. The question is
>> if a chip is typically used for hardware monitoring, not what
>> specifically it is connected to.
>>
>> There may be reasons for making this an iio driver if it is known
>> that the ADC inputs are (or may be) not associated with hardware
>> monitoring, but your argument, without context, is just bogus, sorry.
> Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> 
> But shouldn't the driver avoid exposing unconnected ADC channels?
> 
> I'm not aware, how to achieve this without io-channels.
> 

I hwmon drivers it is usually done with per-channel sub-nodes which
would be disabled or not provided in devicetree if a channel is disabled
(and could provide a label if the use is known for a given hardware).

Either case, if you prefer drivers to be implemented as iio drivers and
not as hardware monitoring drivers, I'd suggest to feed the driver/patch
into a recent AI model and ask it to provide a list of reasons why this
driver (or any driver, really) should be implemented as IIO driver.
I played with it, just for fun, and found that it is really powerful. It
it will (very likely) provide you with a list of strong sounding arguments.

Thanks,
Guenter

