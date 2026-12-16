Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460591;
	b=NpkhGgNJm64mlCpWkmlIAuD262KIQOGEdLSDubCGs+NNfRZiyx83hKZO7BQfPqzvr/W0
	 NXxfdMm/BLFyRj82A+f2qDU2ljWUigUE3irBqGpWRNZWyH8HoC1N3ZPkANFxOADsi4sf1
	 FvZypM9/b1aYi851BjAqvAYMMvTcnfFbrNrUx4o6L8phkoRnsUjylNnG2tlQGff34hC9F
	 gu/LQmz6Ngv3OoT6ABk5BF4Bty/2ycEgrVP5q+Y/rOFxUnsCSdC18Gcy+GA03Gl3yYw5V
	 cL+CqMXLvEr3tWBADLEYRfryLVG1uWFCJ6s/pnZpcQejZCnFeixOQVwX1E2QiGSY85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460591;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=oJcCnsVwprwTvEfKNBEDYBr07OkeJ8DWvP6Uz3is18s=;
	b=NBrSsYgTrFFAtmB/c1+6BIEO6HPBCjotZWDSMRRjKRcIa/JGsV/787Rr4V1MDw1Dnglf
	 xXgWjTvHIb/ogWOe7D5qVwAE3xFu7YtI9ahGpsmR8IVeo1is5sKBjMxvb1HeUFpzFM/af
	 qPPnmHo3amrZ1mQCkYkSChH6W1eLmsvQ6832MsvqZ+0yga27Qn/Xz1fDSqDpkwMLOm0zH
	 Ic9xpujY0pJ1ywc1HeIwxVSUMHVBSBqbIDNMjjADLy0cZTVFNV448wgdeAxaYNFL2bAmI
	 1UQFhIhML0eX6PJ+BV7Kupib3jUb7XJSRWnEoD+tQlRUs7Ob1q9kYt0eCwNBMOTx0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sj3wV0Oh;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20302606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 22:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20302606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sj3wV0Oh
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id dpY6xCXCeAR1idxbkxkcpd; Wed, 16 Dec 2026 22:36:24 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dxbjxGUwm4QrndxbjxxUP8; Wed, 16 Dec 2026 22:36:23 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b231267
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=fmpRZj5W7RirD4coWK0A:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=oJcCnsVwprwTvEfKNBEDYBr07OkeJ8DWvP6Uz3is18s=; b=sj3wV0OhLTye
	1wRgiw9LWpYbJfDW85S7FWbAKorYXZSPfOXkl5zELK7YZbteuSAUkFndNqivI9Tgaq6UrSYuM2SM0
	Fy6nVO0829naYCEvKpOsUcTSwRJW4ZtLyouHYF65FO+fO3dfVMrcTOuGGQLSr3akynkx88wr6hF9y
	c+dEWrhhCv5zxJtPT7B475002pitj3Z51KGJMCMFAjyRHBNJI/k4WhJKu4WkrJFB5oaLXQhr/UVGR
	cFGoRioqhV/5uCkhSGhpyIvQ1/Vtk48zSen5qZT6atUckM+BnQ72/28VCoyJUhPCbcCObmVAUmXTL
	Z99n0+2bEA2z6TJZGPqpFg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40006)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdxbi-0000000244j-39re;
	Thu, 17 Dec 2026 04:06:22 +0530
Message-ID: <48094146-51f8-48e5-98eb-8dfcfd687058@roeck-us.net>
Date: Wed, 16 Dec 2026 14:36:21 -0800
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
Subject: Re: [PATCH 2/3] hwmon: (nct6683) Register pwm attributes through the
 hwmon core
To: sashiko-reviews@lists.linux.dev,
 Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
References: <20261216203352.18448-1-killallthehumans@gmail.com>
 <20261216203352.18448-3-killallthehumans@gmail.com>
 <sashiko-outbox-273845@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-273845@kernel.org>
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
X-Exim-ID: 1xdxbi-0000000244j-39re
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:40006
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMbVHJ2K28ai5fAsStj0ElhxSKcOXeaa3gLlOrmwJVgqQCerASEoCgwNmo2kSxzbI0fd9vyQQmsQ1asDD/bTbSvQzgI8+bVuqgwzMSGoV4hqtPz/QX11
 VVQdFRVaIlcNR21xKLmqzkru/7djh7xeE7nAHl4xgrge1zGO1Cr0OmvMYKpkh+L/cYrchzAyUilKvtJd/gZxVq8CxESW6UBZ3lR3YUuZ7hPp2fRybqvVHWep

On 12/16/26 12:42, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: nct6687dr_auto_channels_temp_read() sign-extends bit 31
>    on 32-bit

No quick idea how to fix this. Maybe restrict NCT6683_NUM_REG_MON
to 31 on 32-bit platforms ? It is a bit hacky, but I'd be ok what that.

Thanks,
Guenter

> - [Low] hwmon: nct6683_probe() gates curve attr group on have_pwm not
>    have_curve
> --
> 
> commit 6ab1d568a410bda9675ee2e8815ff917215c332c
> Author: Darren Horrocks <killallthehumans@gmail.com>
> 
> hwmon: (nct6683) Register pwm attributes through the hwmon core
> 
> This commit moves pwmN, pwmN_enable and pwmN_auto_channels_temp from the
> driver's custom sysfs attribute templates into the hwmon core via
> hwmon_device_register_with_info(), leaving only the NCT6687D-R fan curve
> points and step times in the extra attribute group.
> 
>> diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
>> index 041d9cc9a866a..29a491abc38a0 100644
>> --- a/drivers/hwmon/nct6683.c
>> +++ b/drivers/hwmon/nct6683.c
> 
> [ ... ]
> 
>> @@ -1227,17 +1153,14 @@ static u32 nct6687dr_src_read(struct nct6683_data *data, int ch)
>>   	       nct6683_read16(data, reg + 2);
>>   }
>>   
>> -static ssize_t
>> -show_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
>> -			    char *buf)
>> +static int nct6687dr_auto_channels_temp_read(struct nct6683_data *data,
>> +					     int ch, long *val)
>>   {
>> -	struct sensor_device_attribute *sattr = to_sensor_dev_attr(attr);
>> -	struct nct6683_data *data = dev_get_drvdata(dev);
>>   	u32 src, channels = 0;
>>   	int i;
>>   
>>   	mutex_lock(&data->update_lock);
>> -	src = nct6687dr_src_read(data, sattr->index);
>> +	src = nct6687dr_src_read(data, ch);
>>   	mutex_unlock(&data->update_lock);
>>   
>>   	/* Bit n of the source register selects monitoring channel n */
>> @@ -1252,7 +1175,8 @@ show_pwm_auto_channels_temp(struct device *dev, struct device_attribute *attr,
>>   	if (src)
>>   		return -ENODATA;
>>   
>> -	return sysfs_emit(buf, "%u\n", channels);
>> +	*val = channels;
>> +	return 0;
>>   }
> 
> [Severity: Low]
> Can assigning u32 channels to long *val emit a negative value on 32-bit
> architectures?
> 
> nct6683_setup_sensors() allows up to NCT6683_NUM_REG_MON (32) temperature
> channels, so bit 31 of channels can be set.  Previously
> show_pwm_auto_channels_temp() formatted channels with "%u\n", whereas
> hwmon_attr_show() sign-extends long val to s64 and prints "%lld\n".
> 
> On 32-bit platforms where long is 32-bit signed, a mask with bit 31 set
> would be reported as a negative number (for example -2147483648 instead
> of 2147483648).
> 
> [ ... ]
> 
>> @@ -1428,29 +1339,11 @@ static umode_t nct6683_pwm_is_visible(struct kobject *kobj,
>>   	struct device *dev = kobj_to_dev(kobj);
>>   	struct nct6683_data *data = dev_get_drvdata(dev);
>>   	int pwm = index / NCT6683_PWM_TEMPLATES;	/* pwm index */
>> -	int nr = index % NCT6683_PWM_TEMPLATES;		/* attribute index */
>>   
>> -	if (!(data->have_pwm & (1 << pwm)))
>> +	if (!(data->have_pwm & BIT(pwm)) || !(data->have_curve & BIT(pwm)))
>>   		return 0;
>>   
>> -	if (nr >= 2) {	/* fan curve */
>> -		if (!(data->have_curve & BIT(pwm)))
>> -			return 0;
>> -		if (nr == 2)	/* pwm_auto_channels_temp */
>> -			return (data->src_writable & BIT(pwm)) ? attr->mode : 0444;
>> -		return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
>> -	}
>> -
>> -	if (data->have_fan_ctrl & BIT(pwm))
>> -		return attr->mode | 0200;
>> -
>> -	if (nr == 1)	/* pwm_enable */
>> -		return 0;
>> -
>> -	if (data->customer_id == NCT6683_CUSTOMER_ID_MITAC)
>> -		return attr->mode | S_IWUSR;
>> -
>> -	return attr->mode;
>> +	return (data->curve_writable & BIT(pwm)) ? attr->mode : 0444;
>>   }
> 
> [Severity: Low]
> Should nct6683_probe() now gate nct6683_pwm_template_group on
> data->have_curve instead of data->have_pwm?
> 
> Now that every attribute left in nct6683_pwm_template_group is hidden
> unless data->have_curve has the channel bit set, nct6683_probe() still
> sizes and registers the group based on data->have_pwm:
> 
> drivers/hwmon/nct6683.c:nct6683_probe() {
> 	...
> 	if (data->have_pwm) {
> 		group = nct6683_create_attr_group(dev,
> 						  &nct6683_pwm_template_group,
> 						  fls(data->have_pwm));
> 		if (IS_ERR(group))
> 			return PTR_ERR(group);
> 		data->groups[groups++] = group;
> 	}
> 	...
> }
> 
> On boards without NCT6687D-R fan curves, this allocates persistent devm
> memory for 16 template attributes per PWM channel and registers an
> entirely hidden attribute group.  Checking data->have_curve and passing
> fls(data->have_curve) would avoid the unused allocations.
> 

