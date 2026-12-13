Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204861;
	b=YZYGcgWlNoQE2awVIniRsWrsY9aPe6aDtKfejdKyZ88Tj8Lqzpew7h3zq0V5KBlLOSZF
	 MnegaKajmOR4uhIevIOB8fyE0MnaUqw95ZxLoqlz2hbVs1B+LZoY5QnuC4Eb+9KGm4SA/
	 QfcYF/fhOai9BFxJQMeJ2GVMzwtUfza6KJNZjHhd8TCU7hCqGwH1hLRSOHpR6rGsGz7Wy
	 tLOVE5DNS8pxuf3q0m7EaPb+x90Q07gx1OawPcFEeCDHUUD4LJS8nxpfO9j4ijRfFPZpc
	 OUketQKrebYzcnO7keOMuzot9Pv6itCsw67qyJMUsZHM/dBQfVQ3Q4FprQxceOzftJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204861;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=7YdiFFzbVbsjJwZtBbpQtdSG1oSAMDaLAGfvFn8cC/M=;
	b=Iu40wVJ9SzCxP9z+u0fsNbR4OaB8c1wltzYnrpjfdzCgiwQ+x7phxyGTHYDR6nK8oKlD
	 mDaIPvjEDDZEphs5TPMr/hvzSXLPLwA72uhEB41ojHKEU9cGFnLXN4o3fJ54FHZFpiZfN
	 +coSGCm31hb9yBVEaAVEPuzGlFjsCFe9e2qBXdacfi1N/j9PEMTHFwO8c+t8G2zmQSiR4
	 Mushh18zb7aGSS6mGIgNDS3rzgNAqQVYaoOnJACBkp9zb0MdtS2jScANYhkTA7ho95SzD
	 3EDhuY7wgnsyZWKN2dQhZMsQwmLFpBb2ySpLuv8ko/iq51if/GuyvnGmVMXIhrv4rGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SSgISjT;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23697606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23697606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0SSgISjT
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id csY0xF5ZDOOJnct5AxpnfP; Sun, 13 Dec 2026 23:34:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ct59xqGohdTimct59xVgG3; Sun, 13 Dec 2026 23:34:19 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1f2b7b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=G90fYjjL3zeZ5r2txCQA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=7YdiFFzbVbsjJwZtBbpQtdSG1oSAMDaLAGfvFn8cC/M=; b=0SSgISjTpfd+
	NlQ4XGbPqud1TwIVEx5MDkSSVmB5Iwrvtj1GIKuip6d8P/bBPCutnXfV1cT7whw12jySt4gp3I1Gg
	0ffDMmQtBkWeSg4vsVRbhTw4pMv08u1bJlv1qbLZRH3+20KQ2fm6kSHnBRhPsRc63OVIH95cyZ50U
	t7LXNZXf5c2lWOl6j9MEY+xxBKS1ODlKBllGp9HQudUOnsyUR7HQ0141icELxOxdgeFY1FKm/K1ZO
	gOcyeMe/q89QJ5ezcatoYdlUXYOXVl04JHmSU+80B+nGJdG0EFrXYKsVvvE4InBzIKEhAjtuUkQoP
	fykOHz3RddyhHL9iKd6XUA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58022)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xct59-00000002eMl-1cQ4;
	Mon, 14 Dec 2026 05:04:19 +0530
Message-ID: <bc408e73-c8ef-4fd2-a7fd-8c5dd01b4f9d@roeck-us.net>
Date: Sun, 13 Dec 2026 15:34:18 -0800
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
Subject: Re: [PATCH v9] hwmon: Add Razer PWM PC Fan Controller driver
To: sashiko-reviews@lists.linux.dev,
 Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
References: <SN1PR12MB252815A80EE59C4D8E73065BA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
 <sashiko-outbox-267451@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-267451@kernel.org>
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
X-Exim-ID: 1xct59-00000002eMl-1cQ4
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:58022
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 35
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHNt/nIKL/fn7oy4umG+apCWX9jl7z9gvrQx3fEnTrPVSwi8utUWvOUcnyFx3IEvU41Tk4PBFMBQJy4IdCYoTjow7wxi6KXnrlLBAnymCU2NJqpE++5C
 fJMKjca0KJijINOXeQo2ZgTkwCJnd+WtCuLwgpxVPVGftlMi6otFfLcyOmrQWg6sItEkFgWB1pPFfkR87RlEeWKJ+9EZvxK/bSFZ1/6c0/Q8OJR1nSWbnJJy

On 12/13/26 15:30, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: razer_pwm_probe() mixes goto unwinding with
>    scoped_guard()
> --
> 
> commit 9a92c143377e17b8d615e5332b723ec5c9e474c1
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC
> Fan Controller, exposing fan RPM readings and PWM duty cycle controls
> along with debugfs entries for firmware version and serial number.
> 
>> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> new file mode 100644
>> index 0000000000000..673d722e3019f
>> --- /dev/null
>> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> 
> [ ... ]
> 
>> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_device_id *id)
>> +{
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
>> +
>> +	scoped_guard(mutex, &razer_pwm_pm_lock)
>> +		hid_set_drvdata(hdev, d);
>> +
>> +	return 0;
>> +
>> +err_remove_debugfs:
>> +	debugfs_remove_recursive(d->debugfs);
>> +err_hid_hw_stop:
>> +	hid_hw_stop(hdev);
>> +err_hid_hw_power:
>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
>> +	return ret;
>> +}
> 
> [Severity: Low]
> This isn't a bug, but razer_pwm_probe() mixes goto-based error unwinding
> with scoped_guard(mutex, &razer_pwm_pm_lock).  Kernel cleanup API
> conventions advise against mixing the two styles in the same function;
> using plain mutex_lock()/mutex_unlock() here (or converting the probe
> cleanup to devm/scope-based helpers) would keep it consistent.
> 
I think the current version is good enough. I am going to apply it.

Thanks,
Guenter

