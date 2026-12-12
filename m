Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096251;
	b=25PnIu2MLSdaGRdJeRoC4duMlpWhW+EOmHYxIkFOxz2A+MpW2TAlsGjW/Bhw0RFDXV9Q
	 5q81SLJ5M18wKQR2E2PFo0kN+18DWVEXz02OV840fvBlythymvjSo3iJlV+NwFgqu37Q0
	 AkIo3x3xtLji/sQXwrTzsMToqfZBRgJEF1lEQL1QStseVJ9BDEUI0lSJ+Eq1EJpB1zqrG
	 QaKgUIo4unaj5VTTOEMufxLDBNHnIuWqDMQtnzE9TCA1yKFdTiTmIoJnjNHRKufbo95Xx
	 e5weZkUs+HhP6sLlo78RdPnUZZTzlGHc18enF2SlZZDIDW/83UAVbDKCp41qVaRdzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096251;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=/VMK/pCbI6T8aCMEnDNNQRGxfQjzNCYfdefSxwaP/PY=;
	b=tmeVwd0MQ5ds8kcow23tpQIWyIxAjUJkZH4O6vsUXtqFJ6qYdCDdoPgYTM4FpzNSjDmh
	 Z4874r+iL7NCZqDhrLH5cL7ldx1bFx7UO8v4gCc26GjQG9OGvswmUh1C3p3UhoMtB7oT6
	 IkvgTs7kNhUVVWIj4xZSIId3wzZ+bHZODtZevSbVW4NlNSVDafyRPXthoU+4GpxV0lBi8
	 9aGlDlcpk6JcW95PjRlwtZIIxXsabFHq2GhWIC1irBlDNH6jfHO4dCkQAybQbI2ipoMRq
	 mYq2oZS9nMZk5dWKHzqnlkF01R77Yy9kTjW7+9nt6Qnkxp8gal68yeEiRYwp7xBxNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rtUFrlUx;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DA1606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rtUFrlUx
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id cQf4xdkumVK9UcQpOxbhgx; Sat, 12 Dec 2026 17:24:10 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQpNxZYoFYsqScQpOxAvdO; Sat, 12 Dec 2026 17:24:10 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1d833a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=13S_p6_lEBV_Y99yAqgA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=/VMK/pCbI6T8aCMEnDNNQRGxfQjzNCYfdefSxwaP/PY=; b=rtUFrlUxQchO
	Bl7eTjb/SMqfiRh69mkPIoikCE5RoPpwTA7J4WQaIVAxIKvSYLWUCCvHp008xIWsel3zxlvSwekdc
	UdIGeK+WDr0fJItUlvD+8bXkbki2yiM3kRr8poESmf1JksUrrvzRGQfETnprqKQ2K4opRiiXsqxtG
	ydFzeZ+0tCOiUjXR1gHuMsURauT8n0gNWepqtpJcdTqF2SKdifwrC7mTRlr6apMQa+QsurK5oqUFe
	9GoZxutUF/YnIiDLV9PacTNITsqvYjB6HpxNZqgxokC3AjDBR53YOILvUXz7NzwAIe4OLPenVowql
	uoot3B8w+ou+CdmrMrUbFA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56082)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQpN-00000001HUk-2ejI;
	Sat, 12 Dec 2026 22:54:09 +0530
Message-ID: <2a4eff64-01b5-4291-8434-32a94f07386a@roeck-us.net>
Date: Sat, 12 Dec 2026 09:24:08 -0800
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
Subject: Re: [PATCH v4] hwmon: Add Razer PWM PC Fan Controller driver
To: sashiko-reviews@lists.linux.dev,
 Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
References: <MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com>
 <sashiko-outbox-264680@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-264680@kernel.org>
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
X-Exim-ID: 1xcQpN-00000001HUk-2ejI
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56082
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 37
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfN4YFidcVKg3rRsheHKghmBYfJIb90OX4CT/KM89ZnDXyynXzxt7sYsjpLMFXyBXb6bMSLljfRxh9pPJ9fVOICyBXXjhrjxGsjslbXLQCz2mm0FPdllV
 T2YRjPu3aFHPhPp/q3c8JVQt3zncHbmgtn0FzheqZyOuIOr/seZ3ePhSznkIjHVgU4DncFynCUDXOUd77aC9W14gZQQVKmVmBnA7X99CP2Rj1VNjFKUBdpDW

On 12/11/26 14:32, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: missing hwmon_lock() serialization in
>    razer_pwm_resume()
> --
> 
> commit 764848e2ced8c6e2c842d2f9cdfbfc893ae1c797
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a HID-based hwmon driver for the Razer PWM PC Fan
> Controller, exposing fan RPM readings and PWM duty cycle controls over
> sysfs along with firmware version and serial number attributes in debugfs.
> 
>> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> new file mode 100644
>> index 0000000000000..df74b18b1ca40
>> --- /dev/null
>> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> 
> [ ... ]
> 
>> +static int razer_pwm_resume(struct hid_device *hdev)
>> +{
>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>> +
>> +	for (int channel = 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
>> +		if (d->fan_type[channel] == RAZER_PWM_FAN_TYPE_4WIRE)
>> +			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
>> +	}
>> +
>> +	return 0;
>> +}
> 
> [Severity: Medium]
> Can razer_pwm_resume() race with hwmon sysfs callbacks on d->report and
> d->current_sequence_number?
> 
> hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks under
> hwdev->lock, but razer_pwm_resume() calls razer_pwm_set_pwm() without
> acquiring hwmon_lock(d->hwmon_dev).  When CONFIG_SUSPEND_FREEZER is
> disabled, userspace tasks remain unfrozen during dpm_resume_end(), so a
> fan[1-8]_input read can run concurrently with resume:
> 
> CPU0 (resume)                     CPU1 (sysfs read)
> razer_pwm_resume()
>    razer_pwm_set_pwm()
>      razer_pwm_send_report()
>        hid_hw_raw_request(...)
>                                    hwmon_attr_show()
>                                      mutex_lock(&hwdev->lock)
>                                      razer_pwm_hwmon_read()
>                                        d->report = ...  <-- DMA buffer race
>                                        razer_pwm_send_report()
> 
> Because hid_hw_raw_request() passes &d->report directly to usb_control_msg()
> without copying, concurrent writes mutate a buffer actively DMA-mapped by
> the USB host controller, causing DMA data corruption or interleaved control
> transfers with sequence-number mismatches and spurious -ETIMEDOUT errors.
> 
> Factoring out an unlocked helper for razer_pwm_probe() (which runs before
> d->hwmon_dev is registered) and taking guard(hwmon_lock)(d->hwmon_dev) in
> razer_pwm_resume() would serialize these accesses.
> 

Sashiko has a point. Please fix.

Thanks,
Guenter

