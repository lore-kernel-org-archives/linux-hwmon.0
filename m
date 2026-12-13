Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120566;
	b=HCkxpkPdb7LvHdjZ99DCzKWPMvgOdtsYGbUl09tSzUmiotPi73JCM0DecOyqy9Oda/Ia
	 l4sZHK7HFpv4GGIvnEAnm+2WenfmVSjvRT3gkXeohtfgOgxKs/muMmuTtJQDjMlV2fA0A
	 9CvRtbikXsrUu3WO9xplFRBmD3w1PwCg2R1XUStOX/m7UaKNENLVmIAEOhGcueHY1xIA5
	 2KgF3AQ6cHZV6mVRUUPlrqJMOue7aLAP6Zb5e2AnPwhLaAHx0BHc3e3Hy8256EWBz0QRj
	 e9MViYB98q5XrdP5HthE+lbJu+hsiT96zXp6z+/akJsIfi7wpXhyFAQMBQPVR04GY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120566;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=G8IQCLl0RKwo2J108xO9VDNgKal/ggyZkb63suCoVFU=;
	b=jH68bLanrJZILB2OOZjv/+k2mYw44WB/11b4nkOCnXtV8SFaSCYAzlLbcpQ/Z2lbGv+J
	 5NHKngrEiwUDb9CYiBqD/SKl0yR+6fjIZy8Q089byi2bcEsK7jZiJ7oBX5TvzSADYAut+
	 L+cY2slXn/CPh3XscjuED8jL6ktmzqlMeLVR0HShfDTEYi/JNIIv2syCXnumj10ZGyttZ
	 sEjlMY64ajIdZ/QsIDqBR67qalWYMBoNctqvBbIot6Jelgg3QNQ+8yfIObRzlTjec11gT
	 6JvOFJnxxyYzi0OEI2RoPOJzyZdfSpJKkPfyOa7iAnbklR6tnpiVCNeAmAaDxQijVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bkX4UZEm;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A340606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 00:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A340606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bkX4UZEm
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id cRWJxdw8PVK9UcX9UxcymP; Sun, 13 Dec 2026 00:09:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cX9TxAieRXduOcX9TxspxP; Sun, 13 Dec 2026 00:09:19 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1de22f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=QJHc0ukBaHxwdqhGkYwA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=G8IQCLl0RKwo2J108xO9VDNgKal/ggyZkb63suCoVFU=; b=bkX4UZEmLg27
	57atGEU0BTBW0sTIEg4PYj9PaDjPu7Rx1qzowGqZ/V6QVgSYoz+6VylE/+cgBcS0DYjNVmnDpHBqf
	KWi07swlI6x55aHEgPvNkW6CYpExrjCjANrIECMuXcUuYvIvwp2ODlvZD15s9xViPcH9vAJVgKeep
	1KDNIgH4gfU1wdxWV08d+0xIxf6IEMPbf05pah9WLM/yVNRamiCFw6JhDKqJc6x6tEJmgdkwGbyUd
	xjgY4uqHutfAn5SqFIw66FH1fjeFLLzTvIgdvn85FlGVgBmI45nC0D6U+F/xFojplrTaO8ghlQC9C
	a2UZGZ3cKBfV0wUAMOD6DA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46028)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcX9T-00000004NkM-1GwJ;
	Sun, 13 Dec 2026 05:39:19 +0530
Message-ID: <70bd4d8f-0d1b-4b5c-8303-3a5114ac673d@roeck-us.net>
Date: Sat, 12 Dec 2026 16:09:18 -0800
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
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
To: sashiko-reviews@lists.linux.dev,
 Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
References: <SN1PR12MB2528DA7C9D0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com>
 <sashiko-outbox-266020@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-266020@kernel.org>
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
X-Exim-ID: 1xcX9T-00000004NkM-1GwJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:46028
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIJ2tsLNzTg9N/4+nPUPDxEFV2gnF+lGBy2pO6+L21enKE/RYZvCbQz8EpbDQnWlTziOSp3IrdDX5GeecqFDsBF+w7HBfmyBJaeiU6gCfxeYS0+zdKNv
 RENH21tKFLd2S0xM5QO7Pxgn3Qr8j1ciO0T9J9U17U/EZS7iEhoiPwXdSBWhaJsctM95JCMAqO2xpEOszLNz4/2Kr/IaD033KxkAiFMVycoGgk9H3TwyemB7

On 12/12/26 13:10, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] hwmon: NULL/ERR_PTR dereference in razer_pwm_resume() during
>    probe
> - [High] hwmon: use-after-free in razer_pwm_resume() during device
>    removal

Guess that explains why using the hwmon subsystem lock is at least difficult.
I don't have an immediate idea how to resolve this. Feel free to
use a local lock after all, but add a comment explaining the reason.

Thanks,
Guenter

> --
> 
> commit 24f77add989fc80a5a9bff84432eaca3679993b5
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
> Controller, exposing fan speed and PWM duty cycle controls along with debugfs
> entries for firmware version and serial number.
> 
>> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> new file mode 100644
>> index 0000000000000..3bfc58beea016
>> --- /dev/null
>> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> @@ -0,0 +1,562 @@
> 
> [ ... ]
> 
>> +static int razer_pwm_resume(struct hid_device *hdev)
>> +{
>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>> +
>> +	guard(hwmon_lock)(d->hwmon_dev);
>> +
>> +	__razer_pwm_resume(d);
>> +
>> +	return 0;
>> +}
>> +
>> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
>> +{
> 
> [ ... ]
> 
>> +	ret = hid_hw_power(hdev, PM_HINT_FULLON);
>> +	if (ret)
>> +		return ret;
> 
> [ ... ]
> 
>> +	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
>> +						       "razer_pwm_pc_fan_controller",
>> +						       d,
>> +						       &razer_pwm_chip_info,
>> +						       NULL);
>> +	if (IS_ERR(d->hwmon_dev)) {
>> +		ret = PTR_ERR(d->hwmon_dev);
>> +		goto err_remove_debugfs;
>> +	}
> 
> [Severity: High]
> Can razer_pwm_resume() dereference a NULL or ERR_PTR d->hwmon_dev during
> probe?
> 
> __hid_device_probe() assigns hdev->driver before calling razer_pwm_probe().
> When hid_hw_power(hdev, PM_HINT_FULLON) runs before
> hwmon_device_register_with_info(), it calls usbhid_power() ->
> usb_autopm_get_interface().  If the USB interface is runtime-suspended at
> probe time, that synchronously invokes hid_resume() -> hid_driver_resume() ->
> razer_pwm_resume(), which passes the still-NULL d->hwmon_dev to hwmon_lock()
> and crashes in mutex_lock(&hwdev->lock).
> 
> Because hid_bus_type does not set .need_parent_lock and hid_driver_resume()
> is not serialized against probe, a concurrent USB resume or reset_resume can
> also call razer_pwm_resume() while d is NULL before hid_set_drvdata(), while
> d->hwmon_dev is NULL, or while d->hwmon_dev holds an ERR_PTR on the probe
> error path.
> 
> [ ... ]
> 
>> +static void razer_pwm_remove(struct hid_device *hdev)
>> +{
>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>> +
>> +	hwmon_device_unregister(d->hwmon_dev);
>> +	debugfs_remove_recursive(d->debugfs);
>> +	hid_hw_stop(hdev);
>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
>> +}
> 
> [Severity: High]
> Can razer_pwm_resume() access d->hwmon_dev and d after they are freed during
> device removal?
> 
> hid_device_remove() keeps hdev->driver set across razer_pwm_remove() and
> devres_release_group(), and hid_driver_resume() is not serialized with
> removal because hid_bus_type does not set .need_parent_lock.  hwmon_lock()
> also takes no reference on d->hwmon_dev:
> 
> CPU0                                CPU1
> hid_driver_resume()
>    razer_pwm_resume()
>      hwmon_lock(d->hwmon_dev)
>      razer_pwm_send_report()
>                                      hid_device_remove()
>                                        razer_pwm_remove()
>                                          hwmon_device_unregister(...)
>                                        devres_release_group() (frees d)
>      d->report = ...  <-- use-after-free
>      hwmon_unlock()   <-- use-after-free
> 
> This causes use-after-free accesses on both struct razer_pwm_dev and the
> freed struct hwmon_device mutex.  Additionally, hid_hw_power(hdev,
> PM_HINT_NORMAL) runs after hwmon_device_unregister(d->hwmon_dev); if the
> resulting runtime suspend fails on another interface and usb_suspend_both()
> rolls back, it synchronously calls hid_resume() -> razer_pwm_resume() with
> the already-freed d->hwmon_dev.
> 

