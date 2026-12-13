Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189462;
	b=d9jXmeWQAOCdEr/Z2XuhKbWOFdzvfbWyFVOQuZT7h62LzJfYL4WbsW22jQix3k/nCfx/
	 utFypuJ0EzO9gvIt6LqkSY+jpLW/e7S8pt1wSmE3DleGnPyz+z+mYbX5qc3JeRvUR1lpu
	 D/6elm8+HRdjHlZurBFh/P8JMVEok1KX6H0WRfnFDlFy/DX+4NVdrTAwMcXVgP6aeIXm1
	 jSC8/H1eIoKQ+/oYjHX6dIa07qErR8xm2H2nXxIdsco4SU/8X4QeRLT7i0bSz9sRHhl26
	 NJgS+DkSwVc8p2b3V067zucFKUmf8lthUqcpFADhZ7x1pLn/QVVDWfYBnbkkR7nPO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189462;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=H+wjGK0iwOVeX4XJChJ37EW1p2PAGTdV6Wcc8D7QE+E=;
	b=rGYD8WOYeSZIY9os6DaQCvaxg1KdWaUBRa+Z81C2qPLdPCbYnSVfJHul59oJ/wsGblaI
	 fDHhdNd+rfjmcEnCS25hFa+mk1NQTz8UOvpNmDLPSgl/blG/t/7XYiQYkpnjuKag+nOWV
	 iPLks8thBqx3g/M9qIhfZUvuQPmtH/71o9ktvgLN1amjXogspNIRPtHsrAJVh7pXQ4udi
	 EFXAIHiNQ87K3II0RZi/L6aVSq/0Oq5S/Z71jfy6eZbkRsn4AhonALqs/noRlKjnQ8u1E
	 RaaBHAwfH1aTG4FyVvcoj5MIDtB2IbYIDcy06Thytte0zxgPGsyJIMbrHN2LuGkRM3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NLlhHY0R;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56229606A329
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56229606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NLlhHY0R
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cNcNxxDEKAR1icp4nxI4Ua; Sun, 13 Dec 2026 19:17:41 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cp4nxXmlXkya2cp4nxhR7I; Sun, 13 Dec 2026 19:17:41 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1eef55
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=GOBQMGZU6XKfhziHLoUA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=H+wjGK0iwOVeX4XJChJ37EW1p2PAGTdV6Wcc8D7QE+E=; b=NLlhHY0RnWNi
	a9LqKwxUe6FNB62HuGl6KSXX3KfO7qNjfMXNT26mLrIXnF8WwmJPxHc+2AjOrBkhNSbRy6qkH+mUV
	RwV2bkG4FzztSukfsFaK6UmabxZSSTEINBB7ySu7IHccEXhImc44V6gcYS86bIHPxsr0d9YM0Ifxt
	rRkEfzVZ5/Xl+JWICAoTCAXnOkBJ4CZJrj7fdCBmxIWRqowLZMDSjGjN6AbMmizlRucx8jSoiYAUH
	Nj2FnOmyR/1BZHBPFzIBMqTjsEKfSYrWULAPpaFxkc14TJyzm5WKeX0MHTomhA02p7pH/b3WOaGEd
	HF1hmVlpOqHAfJT6DXDPvw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48160)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcp4m-00000000kS9-3KS6;
	Mon, 14 Dec 2026 00:47:40 +0530
Message-ID: <ec2ea27e-5c6a-445e-aace-9e47c58972e3@roeck-us.net>
Date: Sun, 13 Dec 2026 11:17:39 -0800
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
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
To: sashiko-reviews@lists.linux.dev,
 Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
References: <SN1PR12MB25287F16F9BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
 <sashiko-outbox-267163@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-267163@kernel.org>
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
X-Exim-ID: 1xcp4m-00000000kS9-3KS6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:48160
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAbb7+bmYOa78EPCfiSTxe0QiVSrb5S0w7u3pH1qI9fwZORSNMvSzzijYurJaXLxTGI52Dmpr16qPUE2CpXIyQ36buF2fwk9TkBjZ98p12kZ724o/kV1
 x7w4IjgKKZ3xCpJG2lX9MCDf+Ao2BiDk9Ew8p3iiy0KeNljxCCrbNv+iHggCeZCACfeFJsyqqVIF/U4Qxl2suZMyD5r0Yh2eX9Npnziod4LodL1VS3oR4yqJ

On 12/13/26 11:07, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: use-after-free in razer_pwm_resume() racing with
>    razer_pwm_remove()
> --
> 
> commit a84b6a867784dcc0ef193f6d6a10218b8c13faa7
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
> Controller, exposing RPM readings and PWM duty cycle controls along with
> debugfs entries for firmware version and serial number.
> 
>> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> new file mode 100644
>> index 0000000000000..8e2aab6663f03
>> --- /dev/null
>> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> 
> [ ... ]
> 
>> +static int razer_pwm_resume(struct hid_device *hdev)
>> +{
>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>> +
>> +	/*
>> +	 * hid_hw_power() can trigger a resume before probe finishes
>> +	 * registering hwmon_dev or while remove is tearing down the device.
>> +	 */
>> +	if (!d)
>> +		return 0;
>> +
>> +	guard(hwmon_lock)(d->hwmon_dev);
>> +
>> +	__razer_pwm_resume(d);
>> +
>> +	return 0;
>> +}
> 
> [ ... ]
> 
>> +static void razer_pwm_remove(struct hid_device *hdev)
>> +{
>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>> +
>> +	hid_set_drvdata(hdev, NULL);
>> +	hwmon_device_unregister(d->hwmon_dev);
>> +	debugfs_remove_recursive(d->debugfs);
>> +	hid_hw_stop(hdev);
>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
>> +}
> 
> [Severity: Medium]
> Can razer_pwm_resume() race with razer_pwm_remove() and trigger a
> use-after-free on d and d->hwmon_dev?
> 
> Clearing drvdata in razer_pwm_remove() does not wait for an in-flight
> razer_pwm_resume(), and the two paths share no lock.  System resume holds
> device_lock(&udev->dev), while hid_device_remove() skips parent locking
> (hdev->dev.type is NULL) and only holds hdev's device and input locks.
> 
> Even with CONFIG_SUSPEND_FREEZER enabled, releasing a pinned HID-BPF link
> runs on the unfreezable system_wq via hid_bpf_reconnect() ->
> device_reprobe(&hdev->dev) -> hid_device_remove() concurrently with
> dpm_resume():
> 
> CPU0 (dpm_resume)                  CPU1 (system_wq)
> usb_resume_both()
>    hid_driver_resume()
>      razer_pwm_resume()
>        d = hid_get_drvdata(hdev)
>        hwmon_lock(d->hwmon_dev)
>        __razer_pwm_resume(d)
>          /* sleeps in fsleep() */
>                                     hid_bpf_reconnect()
>                                       device_reprobe(&hdev->dev)
>                                         hid_device_remove()
>                                           razer_pwm_remove()
>                                             hid_set_drvdata(hdev, NULL)
>                                             hwmon_device_unregister(...)
>                                             /* frees hwmon_dev */
>                                           devres_release_group(...)
>                                           /* frees d */
>        d->cached_pwm[...]           <-- use-after-free
>        hwmon_unlock(d->hwmon_dev)   <-- use-after-free
> 
> Because hwmon_lock() takes no reference on d->hwmon_dev,
> hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> held, and devres_release_group() frees d while __razer_pwm_resume() is still
> using it and issuing HID requests after hid_hw_stop().
> 

This is becoming a nuisance. My local instance of Sashiko didn't report that.
That seems to be new. I'll need to talk with Roman about that. Anyway,
I'll try again with Gemini, but this time I'll suggest to check if using
a local lock would avoid the locking problems.

Guenter

