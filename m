Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839743;
	b=ZgSyG3KF/YIm3ztaO1HUatpvlbkShGk05XngYu1T6AiCkiTesLnP5C/ejxvAcnRGVIac
	 HOUVQkh3nwkky85AMLbb2iMK1mU7pncB8Mtz/iu1X7oTUixB013mh/7Bf8AXwSJt5Ns3m
	 h8mAwERWyI7sluMKaVU27pgzwLLh2mJSPw/OhodrW+aV3XqgE1X/xZo3pRCDzE3rE4IdK
	 xhlpo6jTFajY5lNM+fri/1Rwbjq6hfWnvaRkvvfpJMshs5wxJgXz16U0mdPQAsHOPbWrd
	 C4e4lore/pEdF3FqbzenIpgqbBm9CGC61sgan79G69Dm7SwF8RuWmxAnh5pY6CcoRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839743;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=0PjVb4goHL3G00l1ckKhkTKKfL7F+jc/JFxDty3lgrU=;
	b=DFTGa1MXd4IvfULOWXgufQVv10Z0nOMlmXZVagw/ymUXhL8oFh2ZElwYdLzeLpIU7lQV
	 dzhYP92SqmkAe8W0dZ6exI23ou8/4s+pqzQ3IW4oPDNMaYt8sdYTWxIlyub4TsK/YzD8i
	 NGcfYPfhqiZRK7vc+AMYO2k1/McTaJx7dX/+QjZz3fa8pVYPhj0d7IQP9vneMhJFRiEXp
	 dGgtXC0pR7pJTK4IMnhtKsvDNYxp976po49EHTTEar0bZrKNWjQv2aBBTLjdra56PzLLK
	 x4drekyTwZIXCcvNIolv7tWiIEbXfgYgQPhHFEs8KQalIune3UEEVuTgO/Sq/4hG+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gLWvMZzp;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34044606A32F
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 18:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34044606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gLWvMZzp
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id bCasxhT4dAR1ibM6AxoMtD; Wed, 09 Dec 2026 18:09:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bM69xiYG8DPUgbM6AxXkzl; Wed, 09 Dec 2026 18:09:02 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b19993e
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=pYP7XiRA485HzmRNkvcA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=0PjVb4goHL3G00l1ckKhkTKKfL7F+jc/JFxDty3lgrU=; b=gLWvMZzpS4dE
	uxM0UNEgpLuzW0X4DbC2EjMmDgtwJTspz4Il1obAsPUmdCaGAQRlgSS9bBhRIDGN9Os3V/VV+ttnF
	jdwMePbcChHD29isns0T8Lo/uaEWDFhv6bVk3y1X7RunM9i4D8+56fqqTz2bolr+JCHdKWtwqWEIB
	Rj1xETTszfkFnCudjKkk3L6sqoAKNl44uvh34h+eVfCLRRt3Nkh+3ORvWOuMHEj8wGmmO8Wr0qPvd
	/bZfJFpuPKn8v7eY1n1dGRSTJIUPgTZiyFqwXW3ZiYk/j4huHpPo7AMbJ6JKbsUdDFHf5094+2cUg
	KjMPKBGswKp8EwgbCTEY0Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51890)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbM69-00000000HUs-2XLb;
	Wed, 09 Dec 2026 23:39:01 +0530
Message-ID: <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
Date: Wed, 9 Dec 2026 10:09:00 -0800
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
Subject: Re: [PATCH v2 3/3] hwmon: Add Maxim MAX17135 temperature sensor
 driver
To: sashiko-reviews@lists.linux.dev,
 Michiel van Beers <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-3-83c7d4e04dba@gmail.com>
 <sashiko-outbox-259186@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-259186@kernel.org>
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
X-Exim-ID: 1xbM69-00000000HUs-2XLb
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51890
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfE8ga/xwjiEp+QjCLo58hSblGsSbFX3fCBll04+1xr7X1tpp5oUeiOezXiBZbOks/KJalVpBx/jqzY59skrawUdxD+q7u6e+mYyLqMKyVihA0kocPj0B
 UM+VtyGdP8pi/rzpoCUf5f5PfVfm0kiy50ZK8v5e5M/Xzr1WxtP5eDp5qJX+QlW3ZRqb+5bUu0kUdgsOfyFKd1s2Z364/znvuRm6/LvXOqyKWwYjz0LbKXLn

On 12/9/26 08:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: max17135_hwmon_probe() never clears
>    MAX17135_CONFIG_SHUTDOWN
> --
> 
> commit a1e74ac290c2b57f8c16771cad329da3adcf645e
> Author: Michiel van Beers <michielvanbeers@gmail.com>
> 
> hwmon: Add Maxim MAX17135 temperature sensor driver
> 
> This commit adds the max17135-hwmon auxiliary driver to expose the die and
> external diode temperature channels of the Maxim MAX17135 PMIC through hwmon.
> 
>> diff --git a/drivers/hwmon/max17135-hwmon.c b/drivers/hwmon/max17135-hwmon.c
>> new file mode 100644
>> index 0000000000000..c49f98e8c8e35
>> --- /dev/null
>> +++ b/drivers/hwmon/max17135-hwmon.c
> 
> [ ... ]
> 
>> +static int max17135_hwmon_probe(struct auxiliary_device *adev,
>> +				const struct auxiliary_device_id *id)
>> +{
>> +	struct device *dev = &adev->dev;
>> +	struct max17135_hwmon *hwmon;
>> +	struct device *hwmon_dev;
>> +
>> +	hwmon = devm_kzalloc_obj(dev, *hwmon);
>> +	if (!hwmon)
>> +		return -ENOMEM;
>> +
>> +	hwmon->chip = dev->parent;
>> +	hwmon->regmap = dev_get_regmap(dev->parent, NULL);
>> +	if (!hwmon->regmap)
>> +		return -ENODEV;
>> +
>> +	hwmon_dev = devm_hwmon_device_register_with_info(dev, "max17135",
>> +							 hwmon,
>> +							 &max17135_hwmon_chip_info,
>> +							 NULL);
>> +
>> +	return PTR_ERR_OR_ZERO(hwmon_dev);
>> +}
> 
> [Severity: Medium]
> Should max17135_hwmon_probe() clear MAX17135_CONFIG_SHUTDOWN in
> MAX17135_REG_CONFIG before registering the hwmon device?
> 
> In drivers/regulator/max17135.c, max17135_suspend() sets
> MAX17135_CONFIG_SHUTDOWN and only max17135_resume() clears it.  After a warm
> reboot from suspend, the sensor stays halted and temp1_input, temp2_input,
> and temp2_fault silently report stale values until a suspend/resume cycle.
> 
> Clearing MAX17135_CONFIG_SHUTDOWN via regmap_clear_bits() during probe
> (here or in max17135_probe()) would ensure conversions are running.
> 

Good point, but it seems to me that should be handled in the regulator
driver since suspend/resume which sets / clears the bit is implemented
there.

Guenter

