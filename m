Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263072;
	b=H1fouWwKs+FtHesNipvPnke1YntSlLV1CTfH0rUjPzfGl6rIU37lTWOpG1wlaCOhsQLi
	 OE6X5y0QjaP6vpRDZUrthZDwcdv+tqdXvLssJ7msx3nv8BwkTVPvw4qnZ1Y48nXU0xAGP
	 KnTDWXdb6A8Girg4b62K7DJ/j9S0u+bmVwcZ6DixO8DLBOMn7VRYjk+9jnuG8T7jh9h7X
	 beQ3j6SC3eSvESVBVJOsYCs7CofcSUw8ShuIazl3HfScLgbmXN9B9xXvXYiIYJE5lum9F
	 vZThjgR9abH9UNhC5YqAoCgZqbxyI708J0Sg785PnvF9XaEeLCB6UqzRuI6uWlB0z5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263072;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=fVNtVrVu+L+BKuBE5fJfSPvKmu0KZ5QO+UOuQpfyIiM=;
	b=P6cy93XNkhrf85uHbgksAP4kZUcnQ1ptQ+clt6H/y+RjRgteWPm7P3+uZCcVkjA2gTYZ
	 C8TDr5kj5RPyYXRrTt30VE8ekd1M4oZSYTVABYXqa5RWJFZ0Uct0thtcqHvV4deKeJBe7
	 Vys0hb0Rp/HSWIsdEmvrVnsxx2SLg/NE5HjZtRqocZMiqZq5LjDqV59GAOX3sJrlIVy0f
	 fDznmGzTUCAY+8V8L1W+PAK7soaICJBjAvRWos/7XbNEGNsL3FeSJXIlUZKcvqkc5+1mV
	 qVC0LTvR4lRaUEHyjfLT/ElU8T+6QOE3G3ROQVXBFj4YtXj6dSgV3MzIIc3XFITYXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VOYuWg80;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F2B606A32E
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14F2B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=VOYuWg80
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id d7KZxlvoP4vCDd8Dxx0KfQ; Mon, 14 Dec 2026 15:44:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id d8Dwxd9zZ4Qrnd8DwxnPYR; Mon, 14 Dec 2026 15:44:24 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b200ed8
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=5KLPUuaC_9wA:10 a=M0FbrtG7MMAA:10
 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8 a=QR4q9WVQ5Kj3_om3XC0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=fVNtVrVu+L+BKuBE5fJfSPvKmu0KZ5QO+UOuQpfyIiM=; b=VOYuWg800gc4
	Veb4SkNSfXHyYhlODEQCHc0ZSs1GIF8yfzfvUFVihs0H34hiPu1hPz0cgay+6wqKbPcM9+0DhcI0c
	BJJmY2S0FIh2w1d6QpAeVroLpKUW+MEWcS1OqflldaVrlrXYDjeK2OVtoipqxVuMJniWmmIVxRvpP
	zLIOKkf4xEkxELupXngWOGQsvlHc7yXn/NeXxWcQ/SFj1b5MhzwzUgUUB0kW6CMpW5KhrCc4zNikT
	bO07Qam3n09w9dIwJtKL0GA6PUiwmCbiWnanfR0bRKf+rNq1nO/GGY2AqQFWKbwmlki+3+Tbz/jxo
	Kl00v/OZBooZjB4i+pPETw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60230)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xd8Dw-00000001zKh-0p5u;
	Mon, 14 Dec 2026 21:14:24 +0530
Message-ID: <4c96dcea-e934-4254-a93c-06a12af1f542@roeck-us.net>
Date: Mon, 14 Dec 2026 07:44:23 -0800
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
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0gaHdtb246IO+8iGFkdDc0NjIpIEhhbmRsZSBUT0NU?=
 =?UTF-8?Q?OU_in_fan=5Fshow=28=29?=
To: sashiko-reviews@lists.linux.dev, Syh-Xiong <1850029304@qq.com>
Cc: linux-hwmon@vger.kernel.org
References: <tencent_E2A7AEF30B13FDA29FA66EA8251472BEE308@qq.com>
 <sashiko-outbox-268697@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-268697@kernel.org>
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
X-Exim-ID: 1xd8Dw-00000001zKh-0p5u
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60230
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGfRhupnKbRfIKkbR9kVyrcE0YxSCQp2TxFWweqq5clrtbnzSLiWiNDlEX98nJv6i7f4Wu1dIdVWkkpnNfgOMx4VHu9FIatbM5zmJA6GK5qfIDVxQVdu
 +2uYvS/AEhSQY+zy6pFwkq9FaAQAoVIawoe8gA4vS4jnDyMsRLnwALKiGqV2ZTQ+sKxT9Dx45+aVBIG6tk6/VD4fJKcMNPPxOyLWsAKi3FUGn4TV5xKXKjEn

On 12/14/26 06:31, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: adt7462: plain local copy in fan_show() leaves TOCTOU
>    race unfixed
> --
> 
> commit 54ddfc64fddc5e2cccbb1d2df9500ecfdf785c37
> Author: Syh-Xiong <1850029304@qq.com>
> 
> hwmon: （adt7462) Handle TOCTOU in fan_show()
> 
> This commit copies data->fan[attr->index] into a local variable in
> fan_show() so both FAN_DATA_VALID() and FAN_PERIOD_TO_RPM() use the
> local variable.
> 
>> diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
>> index 6b22b17b89ac0..6c4b8266a762a 100644
>> --- a/drivers/hwmon/adt7462.c
>> +++ b/drivers/hwmon/adt7462.c
>> @@ -1040,13 +1040,15 @@ static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
>>   {
>>   	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
>>   	struct adt7462_data *data = adt7462_update_device(dev);
>> +	u16 fan;
>>   
>> +	fan = data->fan[attr->index];
>>   	if (!fan_enabled(data, attr->index) ||
>> -	    !FAN_DATA_VALID(data->fan[attr->index]))
>> +	    !FAN_DATA_VALID(fan))
>>   		return sprintf(buf, "0\n");
>>   
>>   	return sprintf(buf, "%d\n",
>> -		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
>> +		       FAN_PERIOD_TO_RPM(fan));
>>   }
> 
> [Severity: Medium]
> Does a plain local copy of data->fan[attr->index] actually close this
> TOCTOU race?
> 
> adt7462_update_device() updates data->fan[i] with a plain store under
> data->lock and drops the lock before returning.  Without READ_ONCE() or
> holding data->lock, the compiler can elide the local variable and reload
> data->fan[attr->index] between FAN_DATA_VALID(fan) and
> FAN_PERIOD_TO_RPM(fan), or tear the 16-bit access.
> 
> If a concurrent refresh writes 0 while an unprivileged user reads
> fan*_input, reloading 0 for the division in FAN_PERIOD_TO_RPM() still
> triggers a divide-by-zero oops.  This also leaves a KCSAN data race on
> data->fan[attr->index] and on data->fan_enabled via fan_enabled().
> 
> Using READ_ONCE() in fan_show() paired with WRITE_ONCE() in
> adt7462_update_device() (or holding data->lock across the update and
> cached reads) prevents the compiler reload and data race.
> 
Yes, you'll have to use READ_ONCE/WRITE_ONCE to fix such races.

Thanks,
Guenter

