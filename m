Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181796;
	b=Sm3HyJ9ZgDkZPLUxhEaG7/ZBJVsEuV+Brjge8IsXvuw/kIFlS22ofHOzUPQOGzCicDBf
	 efnLFJdfZ5mcXvSGxGvRtQgaYmo/wSAVMacj76XoxCjrdaBhIdIwas4HJNsPPWaqOaTHM
	 l6DYDND74s6emTBD+EVo0Ene2WPPhn5T6+MCq/FfQdWCxTI0KpQLp++H+sGeZQVxaHi1t
	 TAr9yRODeoRhd3vL2HH69SDoX5bt+4BWMvGGggP7LRcCLLCm7tgK9aWT63izRS7AYp3lY
	 sC5Njq0UTZn3bs30PMyRHzyo0WRfDRW8ZFOXsOvJ2sDs1LnJ5O8St7gupOySJp81Bjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181796;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=ByYT7FpvsKZcKydXcr5whnCb5ZKPyefioZy6MfCbOWk=;
	b=Ag1AN7H9KhVRPUFiQOUXBfnl2uwjXQCvwKzG5gYMvXTm8MEMYWZoYRjblFaIb4Q98prl
	 +7px+D6DaxN2OfgjaGQVevfxcdqJtxJaB3VDXfL4YYO41tZTRE7NETYUbIU/Kr4NrYLgQ
	 XNhYj+BsySFeiJVj/rw4XGtYC5kK56SaygWvsUQ7SApg9i7EXPQqiZD58Q4zcYXCKatFq
	 1cz/3TvfscdLWnveQJZbjaVKL6r42RHfrh9s8ihB6V8yBh1Srdt3T7r1Qr5XO0uSRQWJ0
	 UqZFU9ex66Iis/Fsr0nZQtDhR8jXAb7nv6GCXN+i0KqQQXI3I24h8mzhd+sCrI1zlKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tz5dgfq+;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B50606A32D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 17:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tz5dgfq+
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id cNcDxxDBlAR1icn59xHde6; Sun, 13 Dec 2026 17:09:55 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cn58xwklV4Qrncn59xO3Jo; Sun, 13 Dec 2026 17:09:55 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1ed163
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=xNf9USuDAAAA:8 a=GF9jFtDx7QhhGnFNJvcA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=ByYT7FpvsKZcKydXcr5whnCb5ZKPyefioZy6MfCbOWk=; b=tz5dgfq+kyDy
	aXZDUYABJDAtsf7LHoPXk9r6UCTByEn0nBvMqrRLanGTUljwUWL8aiqLC0+dWER3xB/jkk6S8PEbx
	gH6NzbIxlU9sP3i/kxtXGUHLs9lTmrDSZgiqjEnkgBBH2UZ9P4Sb7k3k31OK4dLHq2GopIVcst2YG
	Nyr+6yzdiW+vii0BTBu3LjqrhkeO1y9uSTM0RHg259B5gyjcJQAVcAzyTY5HYE3HdrjF7mTEn0B99
	aD76e7Pir1blr/a4qOCsicClCSgHWRNLo0WSJPIBarFNxYpPzm+T6hz7qtlKE3oz4H7+MynkCs1wa
	CAbiBp7PCXxUAvR0tq7/og==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60742)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcn58-0000000458y-3ABk;
	Sun, 13 Dec 2026 22:39:54 +0530
Message-ID: <fc9999e4-59b4-488f-9990-c3f0a609c10d@roeck-us.net>
Date: Sun, 13 Dec 2026 09:09:53 -0800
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
Subject: Re: [PATCH v3] hwmon: (surface_fan) Expose fan1_min when
 minimum-speed command is supported
To: sashiko-reviews@lists.linux.dev, Emfox Zhou <emfox@debian.org>
Cc: linux-hwmon@vger.kernel.org
References: <20261213163100.1193405-1-emfox@debian.org>
 <sashiko-outbox-266975@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-266975@kernel.org>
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
X-Exim-ID: 1xcn58-0000000458y-3ABk
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60742
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHKRnfeIfkZCHvqJCP3HG6MaCNKwHoObhqa+tHFKJ9kUAIwfMtK1ezmreUb3Xq9YU92DlLDaZ9UsHyITTu98mmP3Fh1Vixw78Mbjv1Vao7cwHewwfmdC
 lSFU6Dk+XSJRdIdZsDBk4V4KCmYnEbEpJwRBZuyUovyrNddlAs0mXE1LTHXXF5jPONRUGGhFb9srX4OBWpdb9DG3EX/JS3PNPf2KdAQNWemZlD/vO3OucFd1

On 12/13/26 08:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: surface_fan_hwmon_write() skips attr and has_fan_min
>    validation
> --
> 
> commit bb9a6cef8814e5853ce99fdbbe0c4837eab23129
> Author: Emfox Zhou <emfox@debian.org>
> 
> hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported
> 
> This commit exposes a fan1_min sysfs attribute on supported Surface devices
> to request a minimum fan speed via the EC FAN 0x0b command, clearing it on
> driver unbind and restoring it on resume.
> 
> Link: https://lore.kernel.org/all/20261213155048.306862-1-emfox@debian.org/
> 
>> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
>> index aafb4ac92e6c6..863536cfc2c94 100644
>> --- a/drivers/hwmon/surface_fan.c
>> +++ b/drivers/hwmon/surface_fan.c
> 
> [ ... ]
> 
>> @@ -35,14 +53,46 @@ static int surface_fan_hwmon_read(struct device *dev,
>>   	return 0;
>>   }
>>   
>> +static int surface_fan_hwmon_write(struct device *dev,
>> +				   enum hwmon_sensor_types type, u32 attr,
>> +				   int channel, long val)
>> +{
>> +	struct surface_fan *fan = dev_get_drvdata(dev);
>> +	__le16 value;
>> +	int ret;
>> +
>> +	val = clamp_val(val, 0, U16_MAX);
>> +	value = cpu_to_le16((u16)val);
>> +	ret = __ssam_fan_min_rpm_set(fan->sdev, &value);
>> +	if (!ret)
>> +		fan->min_rpm = (u16)val;
>> +	return ret;
>> +}
> 
> [Severity: Low]
> Should surface_fan_hwmon_write() validate type, attr, channel, and
> fan->has_fan_min before calling __ssam_fan_min_rpm_set()?
> 
> hwmon_genattr() attaches hwmon_attr_store() even to 0444 attributes like
> fan1_input, and hwmon_attr_store() calls ops->write without re-checking
> permissions.  If root runs chmod u+w on fan1_input and writes to it, this
> issues FAN 0x0b and sets fan->min_rpm instead of returning -EOPNOTSUPP.
> 

Outch, that is a core problem. Don't fix in the driver. Turns out if can
be used to trigger crashes for drivers with no write function because the
core assumes that the permissions can not be overwritten by userspace.
I'll have to fix that in the hwmon core code.

> On devices where fan->has_fan_min is false, a non-zero fan->min_rpm also
> causes surface_fan_resume() and surface_fan_clear_floor() to keep sending
> FAN 0x0b on resume and unbind.
> 

The problem here is that the code checks for min_rpm, not for has_fan_min.
Any reason for doing that ?

Thanks,
Guenter

