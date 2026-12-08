Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746096;
	b=uwYCmQT0O0/7DoNk03uj7nIeIpgOvn1kqdgiFtCCwtXHgAkpc5rsij8nWOsOMbzpKYPw
	 ikd5PnFIe3p5PU9/xIUbgiVFD0Rirtf2CZUYaJRSTFIzagvTOrRL98KKBqm/8ycPOhx8i
	 Wsc9yC67bBRKusJDjN6hZatP3NdnosQ7q6a1Utow12iY0o527lH7zX7RMVSvzBLOj7+bm
	 VC7/Z4Lmia2F+KZXcnPZuXck3cPEAKWfnmfokJar2rkWoSp1Wi4BmhO+WU5KylwJAF//I
	 jJSaGmerZlPTh/Qdlah6pPDlKxrFqlEpjwxPMmE1skBCvYMns2sP5Ty7XFJMBTmNO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746096;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=1hIqe+Cj9/frzXD93occ8NWEDIrA3EBkOahLfqJTcVk=;
	b=dZFLZJYp89Cg8zsNICG63XdE5yMEqBkqDl11LI1MHsv3Cpj/CStRfCi/SruTVoj8gdBJ
	 mPIAHNdOliXgPn5obsoF7xJ/ZJQpW8oW0mj3vXGl+s2zIqq9QZumd2k52Fk9irub2/yTV
	 jP/lNGNAIhb3UY3Enr4SPbG4Z9nFKxN3BDjXdTMjsqWPHd3eG3kSqD09qmMhByOs3MN+d
	 wwusWey19SDzTTqcR8EJuzwS/e9B+Ooxnl2i90RCZHMpI/PP0uuZaB/nyfpuX5i3Wa2rC
	 RsH8whgPmfd7ljo2jQR2dIrfGluAL401pLIEATUgCBA4VQt1FNwWsdBAXFkIKrP4l/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mnkz4ZNa;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F7F606A333
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 16:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F7F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mnkz4ZNa
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ab1jxKH6vX1kwaxjjxpkRF; Tue, 08 Dec 2026 16:08:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axjixbwyCdTimaxjjxmmpH; Tue, 08 Dec 2026 16:08:15 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b182b6f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=DZSlPDJo7pwrE5qFirgA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=1hIqe+Cj9/frzXD93occ8NWEDIrA3EBkOahLfqJTcVk=; b=mnkz4ZNa4IAU
	KlqSEWIhhG4GHQ9amDPOnjSOvzsBlX7XAHb9VqLSTOUvjSoCrhx4UITjiPSCYEuioNb6SdBAUXEid
	6rE2jTe4JNGLoKNxQpJ4Z+T+NHDsOnt0QyrMpSkz32S737L206ED3S32lfUmaSMhED3ub/9g6JR2B
	09qk9Coa9/ab/fgGns8Msu69Au9CqWpGdI2vJe3oq2H61vZEU7/S7hxwoTv7+EtjmjWYRgmWYwkkM
	b5iz4u/C3uECZbjcvUOHC+8R5UOKL2oaT60Pt2ayAlcSUBGp7S8CYqfn5GqKp83cDT3FT2bwbgud6
	U9Ni+bM9AbW38PDhhH+0PA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57744)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxji-00000000EpP-2C6C;
	Tue, 08 Dec 2026 21:38:14 +0530
Message-ID: <34f9db5e-180c-4020-a3e8-31f24b8ad55a@roeck-us.net>
Date: Tue, 8 Dec 2026 08:08:13 -0800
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
Subject: Re: [PATCH v2] hwmon: Add Razer PWM PC Fan Controller driver
To: sashiko-reviews@lists.linux.dev,
 Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
References: <SN1PR12MB25289CFE2379FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
 <sashiko-outbox-252525@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-252525@kernel.org>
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
X-Exim-ID: 1xaxji-00000000EpP-2C6C
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:57744
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOZXS1L6PhwPsZf4W7L8GbYyb53tLldUCWbaZaAUDCfnXdEvbNn96JoPCqnzq/3APJzomuA3C16oJg5oUENXYhnP4OpfCmkpeEaU0ISmgzfachNa3Lb+
 2sHs9/myT9iSVN/SuaARz6suxeOxtMFciI43r35HLMFlfcRw0Ng7XYOEPi3cPTsX44eM8gU2aqsN/AJ2rINqAF+JA6Ji2TlIbMukX8JEHZdsc39Ao3f8CZn6

On 12/6/26 08:20, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] hwmon: razer_pwm_resume() races with sysfs I/O without
>    hwmon_lock()
> - [High] hwmon: missing USB runtime PM handling breaks Razer fan
>    controller
> - [Medium] hwmon: missing lock in razer_pwm_resume() races with hwmon
>    sysfs callbacks
> - [Low] hwmon: unnecessary hid_hw_open() in razer_pwm_probe()
> --
> 

Looks like there are still some issues to resolve.

Please take a look.

Thanks,
Guenter

> commit bc8fa49033c42e2a23c26024dacf00ffbe85b610
> Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>
> 
> hwmon: Add Razer PWM PC Fan Controller driver
> 
> This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
> Controller, exposing fan speed and PWM duty cycle attributes in sysfs along
> with firmware version and serial number entries in debugfs.
> 
>> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/razer_pwm_pc_fan_controller.c
>> new file mode 100644
>> index 0000000000000..5fd8a13faa834
>> --- /dev/null
>> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> 
> [ ... ]
> 
>> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
>> +{
>> +	unsigned long timeout;
>> +	int ret;
>> +
>> +	++d->current_sequence_number;
>> +	d->current_sequence_number %= 32;
>> +
>> +	d->report.sequence_number = d->current_sequence_number;
>> +	d->report.checksum = razer_pwm_compute_checksum(&d->report);
>> +
>> +	ret = hid_hw_raw_request(d->hdev, 0, (u8 *)&d->report, sizeof(d->report),
>> +				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);
> 
> [Severity: High]
> Can hid_hw_raw_request() fail with -EHOSTUNREACH once USB runtime
> autosuspend suspends the device?
> 
> usbhid enables autosuspend via .supports_autosuspend = 1, razer_pwm_suspend()
> unconditionally returns 0 for PMSG_AUTO_SUSPEND, and usbhid_raw_request()
> submits control transfers via usb_control_msg() without waking the interface
> or setting HID_CTRL_RUNNING.  Once usb_suspend_both() clears udev->can_submit
> and flushes endpoint 0 (which can also happen during the 10 ms fsleep()
> loop), every subsequent fan[1-8]_input read and pwm[1-8] write is rejected
> with -EHOSTUNREACH, and failed PWM writes leave cached_pwm_might_be_stale[]
> set so later pwm[1-8] reads return -ENODATA.
> 
> Rejecting PMSG_IS_AUTO(message) with -EBUSY in razer_pwm_suspend() or
> holding hid_hw_power(hdev, PM_HINT_FULLON) across probe to remove avoids
> both -EHOSTUNREACH failures and lock-ordering deadlocks with hwmon_lock().
> 
> [ ... ]
> 
>> +static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
>> +{
>> +	int ret;
>> +
>> +	d->cached_pwm_might_be_stale[channel] = true;
>> +
>> +	d->report = (struct razer_pwm_report) {
> 
> [Severity: Medium]
> Can razer_pwm_set_pwm() mutate d->report and d->cached_pwm[] concurrently
> with hwmon sysfs callbacks?
> 
> During USB runtime resume, usb_resume_both() sets udev->can_submit = 1
> before invoking usb_resume_interface() -> hid_resume() -> razer_pwm_resume()
> while userspace is unfrozen.  Because razer_pwm_resume() does not hold
> hwmon_lock(d->hwmon_dev), razer_pwm_set_pwm() can execute overlapping CPU
> writes and USB control DMA transfers on the single shared d->report buffer,
> violating DMA-API buffer ownership rules, clobbering newly written
> d->cached_pwm[] values, or causing spurious -ENODATA on concurrent pwm[1-8]
> reads.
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
> [Severity: High]
> Does razer_pwm_resume() race with hwmon sysfs I/O on d->report and
> d->current_sequence_number?
> 
> hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks with
> hwdev->lock, but razer_pwm_resume() never acquires hwmon_lock(d->hwmon_dev).
> When USB runtime autosuspend is enabled, runtime resume or a failed
> autosuspend rollback can run razer_pwm_resume() while a monitoring daemon
> polls fan[1-8]_input:
> 
> CPU0 (sysfs)                    CPU1 (runtime PM)
> hwmon_attr_show()
>    lock(&hwdev->lock)
>    razer_pwm_hwmon_read()
>      d->report = GET_RPM
>      razer_pwm_send_report()
>        hid_hw_raw_request(...)
>                                  hid_resume()
>                                    razer_pwm_resume()
>                                      razer_pwm_set_pwm()
>                                        d->report = SET_CHANNEL_MODE
>                                        razer_pwm_send_report()
>                                          <-- corrupts in-flight DMA buffer
> 
> Interleaving SET_REPORT and GET_REPORT transfers across the 10 ms fsleep()
> polling loop corrupts the shared DMA buffer and sequence numbers, resulting
> in checksum errors, -ETIMEDOUT/-EIO, or parsing another command's reply as
> fan RPM.
> 
> Factoring the channel restore loop into an unlocked helper for
> razer_pwm_probe() (which calls it before d->hwmon_dev is registered) allows
> razer_pwm_resume() to serialize with hwmon_lock(d->hwmon_dev) and
> hwmon_unlock(d->hwmon_dev).
> 
> [ ... ]
> 
>> +	ret = hid_hw_open(hdev);
>> +	if (ret)
>> +		goto err_hid_hw_stop;
> 
> [Severity: Low]
> Is hid_hw_open() needed here when the driver communicates only via
> hid_hw_raw_request()?
> 
> razer_pwm_driver connects with HID_CONNECT_DRIVER and defines no .raw_event,
> .event, or .report callback, while usbhid_raw_request() sends
> usb_control_msg() directly on endpoint 0 without requiring HID_OPENED.  If
> interface 0 declares any HID input report, usbhid_open() sets
> needs_remote_wakeup, starts continuous interrupt IN URB polling whose
> reports are silently discarded, and adds a 50 ms msleep() during probe.
> 

