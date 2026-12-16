Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432841;
	b=DH16l32oxq3QjKUZmZ0GgKOZSOJ3eoQdfFO3GLlLH4ce5T7u77yfhGF+WNdbevusAh6W
	 BA+4U972umZxik8IVsF4fMKnaZwJekYuDh8rp4hDaYc2YU6VTK50Aexd1naMVXd5TfJAe
	 4Tp61jqfvViCEVMjoQmgo+MK2i/oEd7B8WTs49iXgrrPKgazrvZ2Prem3f7OReQqqHAQn
	 BJltKHB4EuGhGjoQZG4aj/OwP1XPN9rwa0xAovmM1/oI8dTCLPvFsCK7far151oQSCimY
	 WQV+QuhvBRwK4amAAoaXkpnIBLeB1kuCS4UI29ujL6Bkec8xx7qN6UrbniCAd9LeS6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432841;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=QbBPszxxR302XS9uA52AEavj0xNfhRvm2c6Uu3BAOCs=;
	b=Mrfb6poKUMkxmmVrUkmfhjIhSX8agUqIeX8T5wLeSUCAgBFtENQIULCZzmueex3EzxGi
	 GI3TE6K5InmLrnNja4ClXNW/Qhv/8+PlgfqwlCQnSRGS91ytgDq70ygYBw4W/CyK4y0OU
	 JMH+ZghnKEk0Qi9m3UGJRIq42m9DasodsC8g9ZjBpxMmbP3qGF52JYeTS1V8XTkRJbHUe
	 n7Uf9YgZFrB2Bf/Sjn5DbKxdUusyFhm6NWyNZQ4Z49FFLTvLvJjePJOB1SbOpGjbY6O7N
	 r0lVAKcC/us8p3m2q98eR8GzcdK3MztxAln1ZiVCnq6cGJdL9SJHEBzjcYw2u8pzaNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HUTb9kCG;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CA9606A321
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CA9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HUTb9kCG
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id dpLrxBCevX1kwdqOHxtKmu; Wed, 16 Dec 2026 14:54:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqODxsuiDI1BWdqOExFb7O; Wed, 16 Dec 2026 14:53:58 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b22a608
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=dZbOZ2KzAAAA:8 a=L9xicBeP6TiYQNflbtUA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=QbBPszxxR302XS9uA52AEavj0xNfhRvm2c6Uu3BAOCs=; b=HUTb9kCGsX2P
	RI/6i7I7gYxBCrMgjoAHucNEEaBi3KLRDpRYBDlKRTOPil8RKqMP0L4jbOslssal1Lp11YuwEnz5t
	LDzeUcc7pGxGqhwMFXgocdvmt5CjHRLXgi2q+qPHzK62ftaKuqsenqEzXKhijPWsIvuLFwBu3VRQX
	vk7vQpU6h2k49s/tMjWwKOfQ+IBmvKjHwUIibGYCMRZrgnKriO9jXTNZEN9c87b9ClF1ZyyPrCj+/
	7Ywc7dLVAK5rYzyJieywTeH/t/K0t8rzJNFkFeRXVoHvLRH9XoiQyuISkP5kV7gZoMFjhN1poFEBd
	w6uK5wrtLVaHZHr3Dy5Crg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44374)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqOC-00000002bTr-2gLj;
	Wed, 16 Dec 2026 20:23:56 +0530
Message-ID: <7f76edba-0ed7-44da-ad08-391e59ae78a8@roeck-us.net>
Date: Wed, 16 Dec 2026 06:53:54 -0800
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
Subject: Re: [PATCH v2 2/3] hwmon: (ds1621) convert to hwmon info API and
 regmap
To: sashiko-reviews@lists.linux.dev, Miao Tianzhong <3514767322@qq.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
 <20261216-ds1621-v1-v2-2-1d1a96cfb392@qq.com>
 <sashiko-outbox-272462@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-272462@kernel.org>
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
X-Exim-ID: 1xdqOC-00000002bTr-2gLj
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:44374
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 46
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOwKw2VhZBfoYbcHW34T6qguGiYzS0twPWuPr2Coa+FC1f5RFtvebWyf4sx5PZ1OZHtT2j7kAFIkm5RNBnGOya1BwiliCnd+gq1fgm9NPX/7TsSjnZAb
 dVKgmrVFXVwILn6SIzNDjNWfT/cDmt4pQIz9vmCqeLI7ohJhs4sJyktsABNp95OVPRQfdKGFLDRohXNWJwcGOk8I67680AL169CNTRP0saOvhFuVeBSz56md

On 12/16/26 00:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] hwmon: (ds1621) missing select REGMAP in Kconfig breaks
>    !CONFIG_REGMAP builds
> - [Medium] hwmon: (ds1621) ds1621_clear_alarms() can clear newly latched
>    unreported alarm
> - [Low] hwmon: (ds1621) commit message falsely claims baseline used a
>    fixed delay
> - [Low] hwmon: (ds1621) patch mixes API conversion with unrelated bug
>    fixes
> --

Still some work to do. Please implement bug fixes first, in separate patches,
followed by the conversion.

Thanks,
Guenter

> 
> commit 79a5f1f7603e4fb4087fc29140ffa6bf78d09d70
> Author: Miao Tianzhong <3514767322@qq.com>
> 
> hwmon: (ds1621) convert to hwmon info API and regmap
> 
> This commit converts the ds1621 driver to regmap and
> devm_hwmon_device_register_with_info(), replacing its private cache, mutex,
> and custom sysfs attributes.  It also propagates I2C errors, polls the NVB
> bit after nonvolatile writes, and adjusts how alarm flags are cleared.
> 
>> The conversion also fixes a few things. Alarm flags are read from the
>> chip before they are cleared, and only the reported flag is cleared once
>> the temperature is back within range. I2C errors are returned to the
> 
> [Severity: Low]
> Should the bug fixes and behavioral changes be split out from the regmap
> and hwmon info API conversion?
> 
> Documentation/hwmon/submitting-patches.rst asks not to mix bug fixes,
> cleanup, and functional changes in a single patch.  Separating the signed
> alarm comparison fix, alarm-clearing changes, I2C error propagation, and
> NVB polling from the API conversion makes review, bisection, and
> backporting easier.
> 
>> caller, and writes to the nonvolatile registers poll the NVB bit instead
>> of using a fixed delay; the DS1721 has no NVB bit and is skipped.
> 
> [Severity: Low]
> Is "instead of using a fixed delay" accurate?  The baseline driver does not
> wait or delay after writing nonvolatile registers, so NVB polling is newly
> added rather than replacing a fixed delay.
> 
>> diff --git a/drivers/hwmon/ds1621.c b/drivers/hwmon/ds1621.c
>> index 9c4590efee7a7..a13b3e0acff19 100644
>> --- a/drivers/hwmon/ds1621.c
>> +++ b/drivers/hwmon/ds1621.c
> 
> [ ... ]
> 
>> @@ -153,216 +226,311 @@ static void ds1621_init_client(struct ds1621_data *data,
> 
> [ ... ]
> 
>> +static int ds1621_clear_alarms(struct ds1621_data *data, unsigned int conf,
>> +			       unsigned int mask)
>>   {
> 
> [ ... ]
> 
>> +	new_conf = conf;
>> +	if ((mask & DS1621_ALARM_TEMP_LOW) && (s16)in > (s16)min)
>> +		new_conf &= ~DS1621_ALARM_TEMP_LOW;
>> +	if ((mask & DS1621_ALARM_TEMP_HIGH) && (s16)in < (s16)max)
>> +		new_conf &= ~DS1621_ALARM_TEMP_HIGH;
>> +	if (new_conf == conf)
>> +		return 0;
>> +
>> +	err = regmap_update_bits(data->regmap, DS1621_REG_CONF, mask,
>> +				 new_conf & mask);
> 
> [Severity: Medium]
> Can this regmap_update_bits() call silently clear a newly latched alarm
> before userspace ever sees it?
> 
> When userspace reads hwmon_chip_alarms, ds1621_read_alarms() passes both
> DS1621_ALARM_TEMP_HIGH and DS1621_ALARM_TEMP_LOW in mask even if only one
> bit was set in conf.  If only the high alarm was set and has returned
> within range, new_conf & mask is 0.  Because DS1621_REG_CONF is volatile,
> regmap_update_bits() re-reads the hardware register and clears both bits
> in mask, wiping out a low alarm latched by the chip after the initial read.
> 
> Clearing only the bit(s) that changed, such as with
> regmap_clear_bits(data->regmap, DS1621_REG_CONF, conf ^ new_conf), avoids
> touching the other alarm flag.
> 
> [ ... ]
> 
>>   static int ds1621_probe(struct i2c_client *client)
>>   {
> 
> [ ... ]
> 
>> +	data->regmap = devm_regmap_init(dev, &ds1621_regmap_bus, client,
>> +					&ds1621_regmap_config);
> 
> [Severity: Medium]
> Does SENSORS_DS1621 in drivers/hwmon/Kconfig need select REGMAP?
> 
> When CONFIG_REGMAP is disabled, struct regmap_bus, struct regmap_config,
> REGCACHE_MAPLE, and devm_regmap_init() are not declared in
> include/linux/regmap.h, so building ds1621.c fails.
> 

