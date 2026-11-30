Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079750;
	b=USPFE3Ai0+McMrGYpZvm0drkvSorjzDTWmrtYbWDyxEcNe/ANrbjM5MkodaRzGBdPMH4
	 i1Xt1ZBvem5Z3A88BVRzLBfFNuT2ASXlQX042n0wuxpsGQuSRgC5LbuTmM9KYoFP8s6FQ
	 jHTj27i26pJebYFUjpxWeey7V7xuANenOMz9Jq8PKY40fgUjMAjI1mC7fRO48zIAW5HFo
	 kO4q+7N/6TDspCPUtkyvtE3LYY6fueNxZxGYHAyxpHIFHb5bPAAiHf9n51T67igirZUJr
	 YtQMZ7i3ya0qlNyMas9zbkXmgDEjeDK/lM/Q0TK4Wj30lgQG/qEm6pFc8fF7IYVqFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079750;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=8SfuD/Q4HI52noWji/mG1iC9B9NCz8ZR5uvM6AfD+as=;
	b=MIe3XeI4vMiGALG2LiKCrY/jkiwDdpcDrTkO5KjxWuvkIaAVdTvuXDdD7Kbf2tAvnPPs
	 6z+DQgNEcDThNYc6TTPzi+e7DMk8UttCqPNMV6DwOH4rpLpBjjAg4oWsYbo2jL0oQCAqT
	 XMEHTMKDlZYk6WcPsU1zkfoxXRtN7lvWyzLS0xgazK3q8BAlzdsB4viu+T939llnyL5OI
	 7NSbxZvqCTARob9ppwALIxoTkw6z88Td7+nCJjAM4meMAqhANVTlBi6LuNHlWmNn8/pHL
	 02p8HVFJuFRYw+wnyuDMXC/L01lcocfvswozjk3Ss7yHfBP4EV+rx7/J1P98FsUzhbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MxPVQP+7;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA3FF606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 23:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA3FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=MxPVQP+7
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id Y9PoxSlQxRiNxYAODxNLMg; Mon, 30 Nov 2026 23:02:29 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YAO8xwk8fb2qJYAO8xkuEg; Mon, 30 Nov 2026 23:02:24 +0000
X-Authority-Analysis: v=2.4 cv=A7tsP7WG c=1 sm=1 tr=0 ts=6b0e0085
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=Q-fNiiVtAAAA:8 a=foHYmlcQPbDFzrdKnFMA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=8SfuD/Q4HI52noWji/mG1iC9B9NCz8ZR5uvM6AfD+as=; b=MxPVQP+7bIk6
	Abt7Hz+cHsQtzDmeH2I/w0tQLf0ykdmj5p0ZKVWHFBdI/e0W1vWaxRsFQudOq63QAVgrlUEyK6Pmd
	aKheP4xncu8/sedSXz0uIisFfvm3VFrB159h3lH8s4RsJT178NHOoP8VC5JJud6tZKmhfGofAc7Nw
	ggaKUFnUiauzF/rdkVhlmOr2y/i9jMbX/CpuZ4+TalaZXa/k+Zd1JknS7+Myk4n1B7ztHjqWzs/Bd
	1M74gmjdQ/j+bXzMK1R7j6kAg63ZVzJLsH6JnJnPqHVd5m8XbJ5BOaVbLHGU0vzBtvoy9J1Ej+Re2
	Qt4w10tnnxVd+rwrt6uVRA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53376)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYAO8-00000000wX6-0oiz;
	Tue, 01 Dec 2026 04:32:24 +0530
Message-ID: <af67fee5-4506-4163-8276-8488635817cf@roeck-us.net>
Date: Mon, 30 Nov 2026 15:02:23 -0800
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
Subject: Re: [PATCH 2/2] hwmon: ina2xx: add support for TI INA236 power
 monitor
To: sashiko-reviews@lists.linux.dev,
 Florian Fainelli <florian.fainelli@broadcom.com>
Cc: "open list:HARDWARE MONITORING" <linux-hwmon@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
 <20261130223310.2979752-3-florian.fainelli@broadcom.com>
 <sashiko-outbox-242124@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-242124@kernel.org>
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
X-Exim-ID: 1xYAO8-00000000wX6-0oiz
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53376
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMfJ/prHpXYGXy42KZmYjBE0EpN8hY2ClQAIkD20E6oPfOvcuwFfsKUNOO3SFGLSIyCB5KL8I9gMQMMOvb01coAV8WguPx319HnNn0pvku9t9O4Nq3qP
 /qi102ZuivvySb2PU2fl2jA1BhMvmdrcQen8fCJIpgrV8SdJB4MDVMKAvT0if1HwoplZufCO8T1ELt/UIhyvjcKXdqodPtstfzej+0Wi98ucdM/f7kkm5hI7

On 11/30/26 14:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: ina2xx: redundant ina236 enum and duplicate ina2xx_config
>    entry
> - [Low] hwmon: ina2xx: missing INA236 in Documentation/hwmon/ina2xx.rst
>    and Kconfig
> --
> 
> commit 351424d3ad21da9a6be43b706bb618d413e818b0
> Author: Yuval Raviv <yuval.raviv@broadcom.com>
> 
> hwmon: ina2xx: add support for TI INA236 power monitor
> 
> This commit adds support for the Texas Instruments INA236 power monitor to
> the ina2xx driver by adding an enum value, configuration table entry, and
> I2C and OF match table entries.
> 
>> diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
>> index 19b35f3bf3a3c..3cacf07f805d5 100644
>> --- a/drivers/hwmon/ina2xx.c
>> +++ b/drivers/hwmon/ina2xx.c
>> @@ -126,6 +126,7 @@ enum ina2xx_ids {
>>   	ina226,
>>   	ina232,
>>   	ina234,
>> +	ina236,
>>   	ina260,
>>   	sy24655
>>   };
>> @@ -225,6 +226,21 @@ static const struct ina2xx_config ina2xx_config[] = {
>>   		.current_shift = 0,
>>   		.has_update_interval = true,
>>   	},
>> +	[ina236] = {
>> +		/* same electrical characteristics as ina232 */
>> +		.config_default = INA226_CONFIG_DEFAULT,
>> +		.calibration_value = 2048,
>> +		.shunt_div = 400,
>> +		.shunt_voltage_shift = 0,
>> +		.bus_voltage_shift = 0,
>> +		.bus_voltage_lsb = 1600,
>> +		.power_lsb_factor = 32,
>> +		.has_alerts = true,
>> +		.has_ishunt = false,
>> +		.has_power_average = false,
>> +		.current_shift = 0,
>> +		.has_update_interval = true,
>> +	},
>>   	[ina260] = {
>>   		.config_default = INA260_CONFIG_DEFAULT,
>>   		.shunt_div = 400,
> 
> [Severity: Low]
> Since INA236 uses the exact same configuration as INA232 and no code path
> in the driver distinguishes between them, could the ina236 entries in
> ina2xx_id[] and ina2xx_of_match[] point directly to ina232 instead of
> adding a separate enum value and duplicating ina2xx_config[ina232]?  Other
> compatible chips in this driver (ina220 using ina219, and ina230/ina231
> using ina226) share the existing enum ID directly.
> 

I agree.

>> @@ -1140,6 +1156,7 @@ static const struct i2c_device_id ina2xx_id[] = {
>>   	{ .name = "ina231", .driver_data = ina226 },
>>   	{ .name = "ina232", .driver_data = ina232 },
>>   	{ .name = "ina234", .driver_data = ina234 },
>> +	{ .name = "ina236", .driver_data = ina236 },
>>   	{ .name = "ina260", .driver_data = ina260 },
>>   	{ .name = "sy24655", .driver_data = sy24655 },
>>   	{ }
> 
> [Severity: Low]
> Should Documentation/hwmon/ina2xx.rst and the SENSORS_INA2XX help text in
> drivers/hwmon/Kconfig also be updated to list INA236 among the supported
> chips, per Documentation/hwmon/submitting-patches.rst?
> 
Same here.

Thanks,
Guenter

