Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135991;
	b=khf7KjzjImPzPVWCc4VfmK0lteYYEfJvkpzt6ZY+9JoTH6jn4TPOjBKyG+HtnIwfyi8O
	 62yJi9SNEwjcIo3DZ3MpGn8YU2HyJ2oxVBJhwPvSjBcY/10Kn/9+Tw0widiRWAeavekmS
	 YqCbxkh/5CP3CepPdsrs5Qlu9o7s1dWiSeN1gMK4zPEq0Rt5T34OW6MoI8mzILcwS5l7x
	 LsaWcIVK4YD5u1eUKuRl3jjzH6vFmgezj3hn1FvH5z/Aaiv2LYVne6ZOrd+u82rU1OG6x
	 0zvjB3rE5amg8DIL/vU3itqDcOkrpLrmr9k3A5YqY7MnBIh2wAV64B7hcSEJNjGk8aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135991;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=EM0D964rHVnqR03vo8tt80ux/33SJOH6CXafOLcXMSQ=;
	b=oExsarOglI7lc51jlOlauUL7qnqUuBvJIHEyH3+nyEsMQEPVyEMHFUIzrmLSiiB5mneu
	 kkyfG27Ni8TUHJ3kCOyJn+FFXAQoEAox3+23hmBfdLFMgxZ5Ly5KMWXO/wsIeoOoCBJSW
	 mCayMTx7aS1ksxlnH9mk94sOpgNuo1rSOrUva3HIMhPHxH7RTzNb7HnMd3iETUzm47tpc
	 eZ0Ysr2iXaHN0PGc/4MFD57u0VxMmnByBHt2Q7poDnKBJImJK5Zzq+whslErI/kIUYHnP
	 ptfajlPEwZHNuRg/in2Mth4pJ/z7Y2iXV9CijCDqgPqxu2owa74xInlH0J/HLzic21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sVpPZAeg;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEA4606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 04:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEA4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=sVpPZAeg
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id c9axxakq24vCDcbAMxro7d; Sun, 13 Dec 2026 04:26:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cbALxhd8bxnYNcbALxbmCY; Sun, 13 Dec 2026 04:26:29 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1e1e75
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=LQsNRC1ly3viMC6Dh-QA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=EM0D964rHVnqR03vo8tt80ux/33SJOH6CXafOLcXMSQ=; b=sVpPZAegiH4F
	tqKdPNKxFQSCTqDDrqZ6atvcinqIdQVnam8k3wk1ud2yh2Kx7ikz5FLZ2NHgkgEfB3OuEyaqz79Ne
	WkQ7ulTWfhFpweTKVDzwrAY242hmr5vcWF87oMzcO5GGXTf/pA+eocbXqDoifeeCfBvnayCyTvUKx
	RR4kHAJP406+mTJxUE6f+CBsEgalH52yHF5Mgfa+0zAN7o5eE92dgbTLyMLvSRvw+v9T9EMRccmyP
	pQVZ0pTja2X0n4trvoYimQvfO9hB9Lkia5XcvHGn/rE/kjEGS5OoySa2fbL34QXa5IfMOA+kseIIs
	An7rPaM8eWM0zg/ECU0mQQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60154)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcbAL-000000026tN-0lzm;
	Sun, 13 Dec 2026 09:56:29 +0530
Message-ID: <6794b92e-f805-4f91-b6eb-cd3c76ffbc41@roeck-us.net>
Date: Sat, 12 Dec 2026 20:26:28 -0800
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
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org, sashiko-reviews@lists.linux.dev
References: <70bd4d8f-0d1b-4b5c-8303-3a5114ac673d@roeck-us.net>
 <SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
X-Exim-ID: 1xcbAL-000000026tN-0lzm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60154
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFlXWQOkKMNtTdYwEOoqk+NCNHdmGzv/WV7F4tvfRukE/uGSeDh2Y1ZuUg59I5kZ2yfFc/ECvzAR9ZnBsqXeFpz2cg2ZIe/6D6KBrazLvqNN9gLqHzxi
 mLageXd09TIM0Pg77SU1Ih/YrYIe1gxAapjK0gQjGq6p3JyE8v9Us5BQjsOMLzb4NRawE2nM6fUAAVLRp+Bfq/nJULAHFLLkLOsbn1FBhbVX8Rw14lE5qOPP

On 12/12/26 19:57, Victor Chernyakin wrote:
>>> +static int razer_pwm_resume(struct hid_device *hdev)
>>> +{
>>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>>> +
>>> +	guard(hwmon_lock)(d->hwmon_dev);
>>> +
>>> +	__razer_pwm_resume(d);
>>> +
>>> +	return 0;
>>> +}
>>> +
>>> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
>>> +{
>>
>> [ ... ]
>>
>>> +	ret = hid_hw_power(hdev, PM_HINT_FULLON);
>>> +	if (ret)
>>> +		return ret;
>>
>> [ ... ]
>>
>>> +	d->hwmon_dev = hwmon_device_register_with_info(&hdev->dev,
>>> +						       "razer_pwm_pc_fan_controller",
>>> +						       d,
>>> +						       &razer_pwm_chip_info,
>>> +						       NULL);
>>> +	if (IS_ERR(d->hwmon_dev)) {
>>> +		ret = PTR_ERR(d->hwmon_dev);
>>> +		goto err_remove_debugfs;
>>> +	}
>>
>> [Severity: High]
>> Can razer_pwm_resume() dereference a NULL or ERR_PTR d->hwmon_dev during
>> probe?
>>
>> __hid_device_probe() assigns hdev->driver before calling razer_pwm_probe().
>> When hid_hw_power(hdev, PM_HINT_FULLON) runs before
>> hwmon_device_register_with_info(), it calls usbhid_power() ->
>> usb_autopm_get_interface().  If the USB interface is runtime-suspended at
>> probe time, that synchronously invokes hid_resume() -> hid_driver_resume() ->
>> razer_pwm_resume(), which passes the still-NULL d->hwmon_dev to hwmon_lock()
>> and crashes in mutex_lock(&hwdev->lock).
>>
>> Because hid_bus_type does not set .need_parent_lock and hid_driver_resume()
>> is not serialized against probe, a concurrent USB resume or reset_resume can
>> also call razer_pwm_resume() while d is NULL before hid_set_drvdata(), while
>> d->hwmon_dev is NULL, or while d->hwmon_dev holds an ERR_PTR on the probe
>> error path.
>>
>> Additionally, hid_hw_power(hdev, PM_HINT_NORMAL)
>> runs after hwmon_device_unregister(d->hwmon_dev); if the
>> resulting runtime suspend fails on another interface and usb_suspend_both()
>> rolls back, it synchronously calls hid_resume() -> razer_pwm_resume() with
>> the already-freed d->hwmon_dev.
> 
> hid_hw_power() calls *our* suspend() and resume()? That's not at all what I
> intended, I thought it simply powered on and off the USB device.
> I guess I'll go and and change the hid_hw_power() calls into
> pm_runtime_{resume_and_get,put_autosuspend} calls on the usb_device of
> the controller then. I don't like it, but it should be the behaviour
> I intended.
> 

Honestly, I was never able to figure out how power management in the Linux kernel
actually works. Nowadays I pass the output of Sashiko back into Gemini and let
the two sort out the details. Let me know if you want me to do that with v6
(or v5) of your driver (Sashiko still isn't happy with it); it would either find
a solution while using the hwmon subsystem lock, of introduce a local lock if
that doesn't work. I could also do it with both v5 and v6, and we could then
decide which solution we like more. Let me know.

Thanks,
Guenter

