Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859853;
	b=LaFPVFxWjOExZJi7ScjECWe06aJqmCXGZFAPO098oW7QXOFtbN6nBfZ+/eMM/DEAUoxK
	 WqBE2O8FUeFTmMnjvcayDyQfavisxmcHwtTNCSpUDSQSpZHUyMwFGuGETXE/4qS04+X/C
	 JHKfmihmBo2KsR8ouUKvDoul0OmYl32PAVCS/NEIM5u0RNW2Unf89f4ha3BVYRyRSrhsl
	 mahEcPYXpWuF9dPWkGrg6zadVSNCdi2wpvXehNElT+GTBH7b9IWAK9RCfxW7XuwmrN5SV
	 0Eo32attDjL0pq0m6NdvtJvu4241/lBLcphYWT7sN8xGl9dDD4zEfwlgGSoYW7y+ygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859853;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=VZ1IJV7YyRA9DbOpj/HTo9GHxzkvjks6w9cu74NaSlg=;
	b=sMNlFnM4+Gsnblu99zYfZtcxG/P07oUp7Tx2KYHrjmrOnahjFdnWepBzbQa4LENZ7Sbx
	 MwuaK9OOEY4MhQV4hCDBKwMjpApy2tWy6mIpb0dIis9eRFv/UTCsHFoJQZ2wBGky/nfQn
	 9sIDERvjHm5jXjCyqmfw5RumpgqUa8a2xz82s6mWOyBC/3g0FPVNqdGem+qniTzoMGqtI
	 pp9meQTP/gs5T1ZYxaAQkXtG6ICppEvSjAKQ2BBjF1//HQi3Xuumm59R6LXYNHG+6ICLR
	 MH6wnfUEjgsKaflxswWaeDFYgaTHQFOOCZiekpjLp4qY+mosIKreVtHCC/J7Pjrna/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Is84ldPT;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C9606A331
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 23:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6C9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Is84ldPT
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id bL1QxKKG44vCDbRKWxTF51; Wed, 09 Dec 2026 23:44:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bRKVxjKO6l0cZbRKWxoBuC; Wed, 09 Dec 2026 23:44:12 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b19e7cc
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gAnH3GRIAAAA:8
 a=SNi14skqmYyHskzzYrAA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=VZ1IJV7YyRA9DbOpj/HTo9GHxzkvjks6w9cu74NaSlg=; b=Is84ldPTW0Wc
	Kaf6K4YZUc0SCzltYu8iCszONa+jyhWF9yt5N8jiHxa4c0mtbZ9lrBT1OyMyXc6FssHMKWOHHJ+oK
	UwXiabQ+b1xX+FfrYkRnZ4HG7VQ23ouEBNkb6xHxLAjOI0tuo5TA8U4aEEVOkMsmE1yjmrwg2Gyc4
	YUVnsk78U33r8jVQcmRP0gz++pb+1DciHQw33l9n98xaPfnsZ5jSnq+DSzUuuPkMbDPgBc5H0TgvB
	H+NMFMTYgqyv4+dxDRRZSFIz+fW0tMk71IlajKFay4i20d0goMvqtvBMGgYa8Nm6D1VxuB9+dBxfT
	wfsOztSDBG4cBRlvhtWY6g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38190)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbRKU-00000002yV0-2pLP;
	Thu, 10 Dec 2026 05:14:10 +0530
Message-ID: <12e39121-24ec-47c5-aef4-7d7f8fefb838@roeck-us.net>
Date: Wed, 9 Dec 2026 15:44:08 -0800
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
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Mark Brown <broonie@kernel.org>,
 Michiel van Beers <michielvanbeers@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>,
 Pablo Mazzini <pmazzini@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
 <179685379814.65207.2456386783788588697.b4-review@b4>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 xsFNBE6H1WcBEACu6jIcw5kZ5dGeJ7E7B2uweQR/4FGxH10/H1O1+ApmcQ9i87XdZQiB9cpN
 RYHA7RCEK2dh6dDccykQk3bC90xXMPg+O3R+C/SkwcnUak1UZaeK/SwQbq/t0tkMzYDRxfJ7
 nyFiKxUehbNF3r9qlJgPqONwX5vJy4/GvDHdddSCxV41P/ejsZ8PykxyJs98UWhF54tGRWFl
 7i1xvaDB9lN5WTLRKSO7wICuLiSz5WZHXMkyF4d+/O5ll7yz/o/JxK5vO/sduYDIlFTvBZDh
 gzaEtNf5tQjsjG4io8E0Yq0ViobLkS2RTNZT8ICq/Jmvl0SpbHRvYwa2DhNsK0YjHFQBB0FX
 IdhdUEzNefcNcYvqigJpdICoP2e4yJSyflHFO4dr0OrdnGLe1Zi/8Xo/2+M1dSSEt196rXaC
 kwu2KgIgmkRBb3cp2vIBBIIowU8W3qC1+w+RdMUrZxKGWJ3juwcgveJlzMpMZNyM1jobSXZ0
 VHGMNJ3MwXlrEFPXaYJgibcg6brM6wGfX/LBvc/haWw4yO24lT5eitm4UBdIy9pKkKmHHh7s
 jfZJkB5fWKVdoCv/omy6UyH6ykLOPFugl+hVL2Prf8xrXuZe1CMS7ID9Lc8FaL1ROIN/W8Vk
 BIsJMaWOhks//7d92Uf3EArDlDShwR2+D+AMon8NULuLBHiEUQARAQABzTJHdWVudGVyIFJv
 ZWNrIChMaW51eCBhY2NvdW50KSA8bGludXhAcm9lY2stdXMubmV0PsLBgQQTAQIAKwIbAwYL
 CQgHAwIGFQgCCQoLBBYCAwECHgECF4ACGQEFAmgrMyQFCSbODQkACgkQyx8mb86fmYGcWRAA
 oRwrk7V8fULqnGGpBIjp7pvR187Yzx+lhMGUHuM5H56TFEqeVwCMLWB2x1YRolYbY4MEFlQg
 VUFcfeW0OknSr1s6wtrtQm0gdkolM8OcCL9ptTHOg1mmXa4YpW8QJiL0AVtbpE9BroeWGl9v
 2TGILPm9mVp+GmMQgkNeCS7Jonq5f5pDUGumAMguWzMFEg+Imt9wr2YA7aGen7KPSqJeQPpj
 onPKhu7O/KJKkuC50ylxizHzmGx+IUSmOZxN950pZUFvVZH9CwhAAl+NYUtcF5ry/uSYG2U7
 DCvpzqOryJRemKN63qt1bjF6cltsXwxjKOw6CvdjJYA3n6xCWLuJ6yk6CAy1Ukh545NhgBAs
 rGGVkl6TUBi0ixL3EF3RWLa9IMDcHN32r7OBhw6vbul8HqyTFZWY2ksTvlTl+qG3zV6AJuzT
 WdXmbcKN+TdhO5XlxVlbZoCm7ViBj1+PvIFQZCnLAhqSd/DJlhaq8fFXx1dCUPgQDcD+wo65
 qulV/NijfU8bzFfEPgYP/3LP+BSAyFs33y/mdP8kbMxSCjnLEhimQMrSSo/To1Gxp5C97fw5
 3m1CaMILGKCmfI1B8iA8zd8ib7t1Rg0qCwcAnvsM36SkrID32GfFbv873bNskJCHAISK3Xkz
 qo7IYZmjk/IJGbsiGzxUhvicwkgKE9r7a1rOwU0ETofVZwEQALlLbQeBDTDbwQYrj0gbx3bq
 7kpKABxN2MqeuqGr02DpS9883d/t7ontxasXoEz2GTioevvRmllJlPQERVxM8gQoNg22twF7
 pB/zsrIjxkE9heE4wYfN1AyzT+AxgYN6f8hVQ7Nrc9XgZZe+8IkuW/Nf64KzNJXnSH4u6nJM
 J2+Dt274YoFcXR1nG76Q259mKwzbCukKbd6piL+VsT/qBrLhZe9Ivbjq5WMdkQKnP7gYKCAi
 pNVJC4enWfivZsYupMd9qn7Uv/oCZDYoBTdMSBUblaLMwlcjnPpOYK5rfHvC4opxl+P/Vzyz
 6WC2TLkPtKvYvXmdsI6rnEI4Uucg0Au/Ulg7aqqKhzGPIbVaL+U0Wk82nz6hz+WP2ggTrY1w
 ZlPlRt8WM9w6WfLf2j+PuGklj37m+KvaOEfLsF1v464dSpy1tQVHhhp8LFTxh/6RWkRIR2uF
 I4v3Xu/k5D0LhaZHpQ4C+xKsQxpTGuYh2tnRaRL14YMW1dlI3HfeB2gj7Yc8XdHh9vkpPyuT
 nY/ZsFbnvBtiw7GchKKri2gDhRb2QNNDyBnQn5mRFw7CyuFclAksOdV/sdpQnYlYcRQWOUGY
 HhQ5eqTRZjm9z+qQe/T0HQpmiPTqQcIaG/edgKVTUjITfA7AJMKLQHgp04Vylb+G6jocnQQX
 JqvvP09whbqrABEBAAHCwWUEGAECAA8CGwwFAmgrMyQFCSbODQkACgkQyx8mb86fmYHlgg/9
 H5JeDmB4jsreE9Bn621wZk7NMzxy9STxiVKSh8Mq4pb+IDu1RU2iLyetCY1TiJlcxnE362kj
 njrfAdqyPteHM+LU59NtEbGwrfcXdQoh4XdMuPA5ADetPLma3YiRa3VsVkLwpnR7ilgwQw6u
 dycEaOxQ7LUXCs0JaGVVP25Z2hMkHBwx6BlW6EZLNgzGI2rswSZ7SKcsBd1IRHVf0miwIFYy
 j/UEfAFNW+tbtKPNn3xZTLs3quQN7GdYLh+J0XxITpBZaFOpwEKV+VS36pSLnNl0T5wm0E/y
 scPJ0OVY7ly5Vm1nnoH4licaU5Y1nSkFR/j2douI5P7Cj687WuNMC6CcFd6j72kRfxklOqXw
 zvy+2NEcXyziiLXp84130yxAKXfluax9sZhhrhKT6VrD45S6N3HxJpXQ/RY/EX35neH2/F7B
 RgSloce2+zWfpELyS1qRkCUTt1tlGV2p+y2BPfXzrHn2vxvbhEn1QpQ6t+85FKN8YEhJEygJ
 F0WaMvQMNrk9UAUziVcUkLU52NS9SXqpVg8vgrO0JKx97IXFPcNh0DWsSj/0Y8HO/RDkGXYn
 FDMj7fZSPKyPQPmEHg+W/KzxSSfdgWIHF2QaQ0b2q1wOSec4Rti52ohmNSY+KNIW/zODhugJ
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <179685379814.65207.2456386783788588697.b4-review@b4>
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
X-Exim-ID: 1xbRKU-00000002yV0-2pLP
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:38190
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDbLRqaOUcbwpgHFKNLCH25NF+HqQ/OVRtnBuC2qCFZUDhKGBP/VxY9wX2O9LI+l156tpNmt9bE7m2i/hY0ynLYRh1OQgRuunPS6KRrYhSG3f7RbwOm+
 H+86NZiC58YwIOmff/nLFZQ/J7120BWxvaWPOXt+jrO9zF9jQznK1zM0w1/WQvo3mPceeR09PqgLzmJdyDI4o5BDTKHTuaC9oK7hZ1bYlkpuyLsXhbJRBBC3

On 12/9/26 14:03, Mark Brown wrote:
>> Add a driver for the MAX17135 E-paper display PMIC.
>>
>> The display rails POS, NEG, GVDD and GVEE share one enable and one power
>> good signal, so implement them as a single regulator, vposneg. VCOM is a
>> second regulator, supplied by vposneg.
> 
>> @@ -0,0 +1,646 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/*
>> + * Maxim MAX17135 power management IC for E-paper displays
>> + *
>> + * Copyright (C) 2026 Michiel van Beers
>> + *
>> + * Datasheet:
>> + * https://www.analog.com/media/en/technical-documentation/data-sheets/MAX17135.pdf
>> + */
> 
> Please keep the entire comment block C++ so it looks consistent.
> 
>> +static int max17135_vcom_enable(struct regulator_dev *rdev)
>> +{
>> +	struct max17135 *ddata = rdev_get_drvdata(rdev);
>> +
>> +	/* VCOM is panel specific; a default value is not calibrated. */
>> +	if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
>> +		dev_err(ddata->dev, "VCOM is not calibrated\n");
>> +		return -EINVAL;
> 
> Should be -ENODATA (see set_machine_constraints()).
> 
>> +	ddata->pok_gpio = devm_gpiod_get(dev, "pwr-good", GPIOD_IN);
>> +	if (IS_ERR(ddata->pok_gpio))
>> +		return dev_err_probe(dev, PTR_ERR(ddata->pok_gpio),
>> +				     "failed to get pwr-good gpio\n");
> 
> This suggests that there should be a dependency on GPIOLIB (with an ||
> COMPILE_TEST for coverage).
> 
>> +	/* Start with everything off, also after a warm reboot. */
>> +	ret = regmap_update_bits(ddata->regmap, MAX17135_REG_ENABLE,
>> +				 MAX17135_ENABLE_EN | MAX17135_ENABLE_CEN, 0);
> 
> The regulator API rule is to leave the hardware untouched unless given
> explicit permission to change it by machine constraints, why are we
> deviating here?
> 
>> +static int max17135_resume(struct device *dev)
>> +{
>> +	struct max17135 *ddata = dev_get_drvdata(dev);
>> +	int ret;
>> +
>> +	/* The chip reloads its NVM presets if it lost power. */
>> +	ret = max17135_write_delays(ddata);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = regmap_update_bits(ddata->regmap, MAX17135_REG_DVR, 0xff,
>> +				 ddata->vcom_sel);
>> +	if (ret)
>> +		return ret;
>> +
>> +	return regmap_clear_bits(ddata->regmap, MAX17135_REG_CONFIG,
>> +				 MAX17135_CONFIG_SHUTDOWN);
>> +}
> 
> I see that we do not have a register cache or otherwise restore most of
> the state (eg, enable).  This will go badly if the device lost power
> over suspend, we'll have software state out of sync with hardware state.
> 

Sashiko pointed this out for patch 3/3 since MAX17135_CONFIG_SHUTDOWN
affects the thermal sensor (which is also not enabled in the probe function).

Guenter

