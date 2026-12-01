Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166436;
	b=zvxszAJQh4YRZfUxMZ2WVYbFn5mfuevQe3LkzFD2dZ3mFlH7XglOGSuza/wm8lwfqIrX
	 NDcxV46DDBQRSFBfbN1u4xaHz8tNuMOmXuyb3WpfhpPQn06Bo1MAUUTZ64xaGa6Suf6yk
	 iDEsW3rxJI2xIYbQfPKE7BTEGFIkmon5242kGMddNiVCaqGufytpT9TMGtlo4AMmbNXIN
	 sL8PDqdSJAOTrYlDpQ+jjxOpXS0Vv159CZsxPU7RmGn4VjDWYfiPtFRwdm4bTaKaXi3I/
	 xbguu6c8OD2ZjdfsVGrYowfM6zYFqJwcraPn4XMAb9XeM2FBFU2Z9q7YK53bT1k/ygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166436;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=MnvlNOHbD2AO7kwfe4Rqm39gxxX17Zt1n30VzOrcVK4=;
	b=yfJJQmW2ySkdsdvgKdVqRKxNsjdvTIgFluEU2RadWJ/cmzQ0RSksuRQ38Fw91ScVu4r3
	 EtMFZR0MoQgwVSOcroZsfX53PPhjtsNXedMb8NKpYwVmniGc87bpNVTfCKnIh9TaITNul
	 /CJiLbaKmTayuUdaUAcMgsJuorjX1gsiKBbbDOoPtpkLlii3D0RlPcRnynGp/3pZ36q9B
	 ZMSuDtkZyngpcJiFXl2KTCDT8yMOeK3KgOqHgTm0kQlzHjmI33Nla5+sNDoZAtozj/pgi
	 sR+s7uh9PFPcjlXwsP9KjsHUuDiasCaQO3ACZk3/3K99rNHueuMPs5cPzrnlI6k7LfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YCXylk75;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67963606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 23:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67963606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YCXylk75
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id YLaexYbLdVK9UYWwNx80nP; Tue, 01 Dec 2026 23:07:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YWwNxubJGxqjjYWwNxf7af; Tue, 01 Dec 2026 23:07:15 +0000
X-Authority-Analysis: v=2.4 cv=bZxrUPPB c=1 sm=1 tr=0 ts=6b0f5323
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=OUXY8nFuAAAA:8 a=B9TvHbllr_r4vSuxd4MA:9 a=QEXdDO2ut3YA:10
 a=cAcMbU7R10T-QSRYIcO_:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=MnvlNOHbD2AO7kwfe4Rqm39gxxX17Zt1n30VzOrcVK4=; b=YCXylk757EcF
	oUp1+ToSXD6w+oNTVIK4kdrJYe/k/9rqpS97kB+z9b6ecEjefOTBbjw1JuKhw8fL5ZcMdXaOBvcyy
	PYszsTo1oClkH52KIT0z/W131MRZFGdTILUjXCT4vScijD0CopX8Xl51BxxoWuPVqiCN9IAm3OsrN
	pBI2OciAKGkw3fJKbPQhXU/9rGzDgP8M41bNG443YIOV9JHH0Fv31mEYus5jQUrb6MlleUjQqAX8p
	2/Y6/OleSkGh7LP80Q0Py+WwRLDVMmK7JHN8jTSzrK5gs+pLjl61oDCE5Xbwuz5sTBJEYpM/2E27s
	ashvKnRzCXlldaKIung9yw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56306)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYWwM-00000002rSN-3vfF;
	Wed, 02 Dec 2026 04:37:14 +0530
Message-ID: <bd7be2cd-3fdd-42fe-a682-4fb2490de285@roeck-us.net>
Date: Tue, 1 Dec 2026 15:07:13 -0800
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
Subject: Re: [PATCH 1/3] hwmon: (max20751): Add support for MAX20754
To: sashiko-reviews@lists.linux.dev, Debjit Ghosh <dghosh@juniper.net>,
 linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201183859.2704824-1-dghosh@juniper.net>
 <20261201183859.2704824-2-dghosh@juniper.net>
 <sashiko-outbox-243998@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-243998@kernel.org>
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
X-Exim-ID: 1xYWwM-00000002rSN-3vfF
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56306
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBXK/tcxaIzH/gpy12y6hFrXRusdgfhIuxGyDLHH8jFQwVnG0S3FfJoEoCaBDivgwfGJkwyR51166hiA2tRfikLZw2jmEQugX9rM7XQzQ2LQMuBotp6H
 Jz8apPhqN3G0kSxuDTJ9N1+OwQSu0qDJELI70UZRey0l/hb1PGiNVp1fQwBXFi39IfqkHMDq1KtnosdqtlAxSdvKvd/JapSIf3f72ZQ1JONdYWHB5digQ3wR

On 12/1/26 10:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] docs: hwmon: broken max20754 toctree entry in
>    Documentation/hwmon/index.rst
> - [Low] hwmon: (max20751) Kconfig and sysfs doc not updated for MAX20754
> --
> 
> commit f8c1a12d192b45df3e5f2a2b4fe1c6ed4c75f02e
> Author: Georgi Vlaev <gvlaev@juniper.net>
> 
> hwmon: (max20751): Add support for MAX20754
> 
> This commit adds support and documentation for the Maxim MAX20754 PMBus power
> controller to the max20751 driver.
> 
>> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
>> index ddfcd077d96e7..f6b489260b30c 100644
>> --- a/Documentation/hwmon/index.rst
>> +++ b/Documentation/hwmon/index.rst
>> @@ -173,6 +173,7 @@ Hardware Monitoring Kernel Drivers
>>      max17616
>>      max20730
>>      max20751
>> +   max20754
>>      max20826
>>      max20830
>>      max20860a
> 
> [Severity: Low]
> Does adding max20754 to the toctree in Documentation/hwmon/index.rst break
> make htmldocs?  MAX20754 is documented in Documentation/hwmon/max20751.rst
> rather than in a separate Documentation/hwmon/max20754.rst file.
> 
> [ ... ]
> 
Yes, this is wrong.

>> diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max20751.c
>> index e85676433dca1..92103ca5b5758 100644
>> --- a/drivers/hwmon/pmbus/max20751.c
>> +++ b/drivers/hwmon/pmbus/max20751.c
>> @@ -1,6 +1,6 @@
>>   // SPDX-License-Identifier: GPL-2.0-or-later
>>   /*
>> - * Hardware monitoring driver for Maxim MAX20751
>> + * Hardware monitoring driver for Maxim MAX20751, MAX20754
>>    *
>>    * Copyright (c) 2015 Guenter Roeck
>>    */
>> @@ -12,27 +12,47 @@
>>   #include <linux/i2c.h>
>>   #include "pmbus.h"
>>   
>> -static struct pmbus_driver_info max20751_info = {
>> -	.pages = 1,
>> -	.format[PSC_VOLTAGE_IN] = linear,
>> -	.format[PSC_VOLTAGE_OUT] = vid,
>> -	.vrm_version[0] = vr12,
>> -	.format[PSC_TEMPERATURE] = linear,
>> -	.format[PSC_CURRENT_OUT] = linear,
>> -	.format[PSC_POWER] = linear,
>> -	.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
>> -		PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
>> -		PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
>> -		PMBUS_HAVE_POUT,
>> +enum chips { max20751, max20754 };
>> +
>> +static struct pmbus_driver_info max20751_info[] = {
>> +	[max20751] = {
>> +		.pages = 1,
>> +		.format[PSC_VOLTAGE_IN] = linear,
>> +		.format[PSC_VOLTAGE_OUT] = vid,
>> +		.vrm_version[0] = vr12,
>> +		.format[PSC_TEMPERATURE] = linear,
>> +		.format[PSC_CURRENT_OUT] = linear,
>> +		.format[PSC_POWER] = linear,
>> +		.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT |
>> +			PMBUS_HAVE_STATUS_VOUT |
>> +			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
>> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
>> +			PMBUS_HAVE_POUT,
>> +	},
>> +	[max20754] = {
>> +		.pages = 1,
>> +		.format[PSC_VOLTAGE_IN] = linear,
>> +		.format[PSC_VOLTAGE_OUT] = linear,
>> +		.format[PSC_TEMPERATURE] = linear,
>> +		.format[PSC_CURRENT_OUT] = linear,
>> +		.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_STATUS_INPUT |
>> +			PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
>> +			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
>> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
>> +			PMBUS_HAVE_TEMP2,
>> +	},
>>   };
> 
> [Severity: Low]
> Should SENSORS_MAX20751 in drivers/hwmon/pmbus/Kconfig and the Sysfs entries
> table in Documentation/hwmon/max20751.rst also be updated for MAX20754?
> Kconfig only mentions MAX20751, and Documentation/hwmon/max20751.rst does not
> document the temp2 attributes enabled by PMBUS_HAVE_TEMP2 or note that the
> power1 attributes apply only to MAX20751.
> 
Please make these changes.

Thanks,
Guenter

