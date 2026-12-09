Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840275;
	b=bg1bvbG45Hef/mlg6/hX2sN4vBlZw2uHZKZ65X5xoG2pd5W1HbgQGF0aQk3xtPd3SFn8
	 kVjMI3Bpks2Wm5mLWuiuTTH6Jh7dejytG6RAkhCFc76h1Ad4zU4jqWZDZ7KKnZMChrFG1
	 R3YMCYuRRgcCxv2T/lRBvXJgPglnBRsrZku4szU7gt5zu/P7uI2kFD3XoVwPMu1DJD4UZ
	 gSHH0d5sjGmErqyCS0ohRict0c7k1KbZGO0L/8yJnjgXpRuaBKTgshUjJ8F+94Zw+y/XY
	 d1epp2xCRPiu+xi22v2slnp3CdfteJroZ58ZUj7A1nQI3H92QmZv/AU/VUvU2Z/vX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840275;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=EcmVLXbOnwmYxoRwB+VC4MyXRweVyJCvC2LVZ/IoEx8=;
	b=s9MesSj30jckYfup18owIHIfhW5rHZrGAtzMjGu1aLlAxLZw64rpBoRPu2kCfV0GAerH
	 5WaK6Cp9hGq4Y189zwvhydmqnGXwc1LRfku0mVK4OiiUs8UvaTxkaOPgYSz5vRCK2JZNA
	 oMG2v3xnp3QLeV+QGwi6vWYqPF4ku5YiSOxa0C1r0F7YYUtwU2AHOrhGqCqDm1AqrH4fz
	 XfyLkbYOoqOaBxo9EmUfGTSUs9OiHzEJOgzp1kSyan3CfW4BXsB2FIlD9Gr7Q3agI5VaF
	 1Dv8CpVhnxQOFDhxNy3hWxgv7lDiVLX12tbUVfzZo+stt7N5ijDPJJLOXTxJvOL3D7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZduNAWYW;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CC1606A31D
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 18:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9CC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZduNAWYW
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id bMDFxnmr3OOJnbMEexLOn1; Wed, 09 Dec 2026 18:17:48 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bMEbx3Lje2M28bMEcxQ90t; Wed, 09 Dec 2026 18:17:46 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b199b4c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=wM3WAm_ECIvYFycARXcA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=EcmVLXbOnwmYxoRwB+VC4MyXRweVyJCvC2LVZ/IoEx8=; b=ZduNAWYWZ7FP
	u5RPJvtWc4vsgHvKsN0cpsoWJZivlltHVBjTxTnY8ARacuMybmhi+jCkkWTFWCZO73fx91hQ8+J4x
	QBoCJW9bS2nV8vr/EVPup+zjb28+wtBx+l0RtyUVLKrjmA3zJmVSICtcGeMSxuUVd9eiXS+OG4VLO
	Rt0sWdEObU44aTMtBn3NWFuDZRjzAKaiylQUFRm77+C/FzasHjbY5FgKBDTy648tfE8bz5DJx7aAl
	vg+xlVPR60JYjodqYj1cAPBlnQYUED/apfTAVGd214xFgLEhFcetppgaS1LIXhpYvyPcOrrf2nEUe
	Q3wJgacMYkLZJiXUAM3A0g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:35780)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbMEb-00000000M4u-2fAL;
	Wed, 09 Dec 2026 23:47:45 +0530
Message-ID: <6633145c-56f5-421b-bb06-906ffed85673@roeck-us.net>
Date: Wed, 9 Dec 2026 10:17:44 -0800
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
Subject: Re: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
 sashiko-bot@kernel.org
Cc: linux-hwmon@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
References: <sashiko-outbox-259015@kernel.org>
 <SN1PR12MB2528BD6208DA401917D08CF7A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 xsFNBE6H1WcBEACu6jIcw5kZ5dGeJ7E7B2uweQR/4FGxH10/H1O1+ApmcQ9i87XdZQiB9cpN
 RYHA7RCEK2dh6dDccykQk3bC90xXMPg+O3R+C/SkwcnUak1UZaeK/SwQbq/t0tkMzYDRxfJ7
 nyFiKxUehbNF3r9qlJgPqONwX5vJy4/GvDHdddSCxV41P/ejsZ8PykxyJs98UWhF54tGRWFl
 7i1xvaDB9lN5WTLRKSO7wICuLiSz5WZHXMkyF4d+/O5ll7yz/o/JxK5vO/sduYDIlFTvBZDh
 gzaEtNf5tQjsjG4io8E0Yq0ViobLkS2RTNZT8ICq/Jmvl0SpbHRvYwa2DhNsK0YjHFQBB0FX
 IdhdUEzNefcNcYvqigJpdICoP2e4yJSyflHFO4dr0OrdnGLe1Zi/8Xo/2+M1dSSEt196rXaC
 kwu2KgIgmkRBb3cp2vIBBIIowU8W3qC1+w+RdMUrZxKGWJ3juwcgveJlzMpMZNyM1jobSXZ0
 VHGMNJ3MwXlrEFPXaYJgibcg6brM6wGfX/LBvc/haWw4yO24lT5eitm4UBdIy9pKkKmHHh7s
 jfZJkB5fWKVdoCv/omy6UyH6ykLOPFugl+hVL2Prf8xrXuZe1CMS7ID9Lc8FaL1ROIN/W8Vk
 BIsJMaWOhks//7d92Uf3EArDlDShwR2+D+AMon8NULuLBHiEUQARAQABzTJHdWVudGVyIFJv
 ZWNrIChMaW51eCBhY2NvdW50KSA8bGludXhAcm9lY2stdXMubmV0PsLBgQQTAQIAKwIbAwYL
 CQgHAwIGFQgCCQoLBBYCAwECHgECF4ACGQEFAmgrMyQFCSbODQkACgkQyx8mb86fmYGcWRAA
 oRwrk7V8fULqnGGpBIjp7pvR187Yzx+lhMGUHuM5H56TFEqeVwCMLWB2x1YRolYbY4MEFlQg
 VUFcfeW0OknSr1s6wtrtQm0gdkolM8OcCL9ptTHOg1mmXa4YpW8QJiL0AVtbpE9BroeWGl9v
 2TGILPm9mVp+GmMQgkNeCS7Jonq5f5pDUGumAMguWzMFEg+Imt9wr2YA7aGen7KPSqJeQPpj
 onPKhu7O/KJKkuC50ylxizHzmGx+IUSmOZxN950pZUFvVZH9CwhAAl+NYUtcF5ry/uSYG2U7
 DCvpzqOryJRemKN63qt1bjF6cltsXwxjKOw6CvdjJYA3n6xCWLuJ6yk6CAy1Ukh545NhgBAs
 rGGVkl6TUBi0ixL3EF3RWLa9IMDcHN32r7OBhw6vbul8HqyTFZWY2ksTvlTl+qG3zV6AJuzT
 WdXmbcKN+TdhO5XlxVlbZoCm7ViBj1+PvIFQZCnLAhqSd/DJlhaq8fFXx1dCUPgQDcD+wo65
 qulV/NijfU8bzFfEPgYP/3LP+BSAyFs33y/mdP8kbMxSCjnLEhimQMrSSo/To1Gxp5C97fw5
 3m1CaMILGKCmfI1B8iA8zd8ib7t1Rg0qCwcAnvsM36SkrID32GfFbv873bNskJCHAISK3Xkz
 qo7IYZmjk/IJGbsiGzxUhvicwkgKE9r7a1rOwU0ETofVZwEQALlLbQeBDTDbwQYrj0gbx3bq
 7kpKABxN2MqeuqGr02DpS9883d/t7ontxasXoEz2GTioevvRmllJlPQERVxM8gQoNg22twF7
 pB/zsrIjxkE9heE4wYfN1AyzT+AxgYN6f8hVQ7Nrc9XgZZe+8IkuW/Nf64KzNJXnSH4u6nJM
 J2+Dt274YoFcXR1nG76Q259mKwzbCukKbd6piL+VsT/qBrLhZe9Ivbjq5WMdkQKnP7gYKCAi
 pNVJC4enWfivZsYupMd9qn7Uv/oCZDYoBTdMSBUblaLMwlcjnPpOYK5rfHvC4opxl+P/Vzyz
 6WC2TLkPtKvYvXmdsI6rnEI4Uucg0Au/Ulg7aqqKhzGPIbVaL+U0Wk82nz6hz+WP2ggTrY1w
 ZlPlRt8WM9w6WfLf2j+PuGklj37m+KvaOEfLsF1v464dSpy1tQVHhhp8LFTxh/6RWkRIR2uF
 I4v3Xu/k5D0LhaZHpQ4C+xKsQxpTGuYh2tnRaRL14YMW1dlI3HfeB2gj7Yc8XdHh9vkpPyuT
 nY/ZsFbnvBtiw7GchKKri2gDhRb2QNNDyBnQn5mRFw7CyuFclAksOdV/sdpQnYlYcRQWOUGY
 HhQ5eqTRZjm9z+qQe/T0HQpmiPTqQcIaG/edgKVTUjITfA7AJMKLQHgp04Vylb+G6jocnQQX
 JqvvP09whbqrABEBAAHCwWUEGAECAA8CGwwFAmgrMyQFCSbODQkACgkQyx8mb86fmYHlgg/9
 H5JeDmB4jsreE9Bn621wZk7NMzxy9STxiVKSh8Mq4pb+IDu1RU2iLyetCY1TiJlcxnE362kj
 njrfAdqyPteHM+LU59NtEbGwrfcXdQoh4XdMuPA5ADetPLma3YiRa3VsVkLwpnR7ilgwQw6u
 dycEaOxQ7LUXCs0JaGVVP25Z2hMkHBwx6BlW6EZLNgzGI2rswSZ7SKcsBd1IRHVf0miwIFYy
 j/UEfAFNW+tbtKPNn3xZTLs3quQN7GdYLh+J0XxITpBZaFOpwEKV+VS36pSLnNl0T5wm0E/y
 scPJ0OVY7ly5Vm1nnoH4licaU5Y1nSkFR/j2douI5P7Cj687WuNMC6CcFd6j72kRfxklOqXw
 zvy+2NEcXyziiLXp84130yxAKXfluax9sZhhrhKT6VrD45S6N3HxJpXQ/RY/EX35neH2/F7B
 RgSloce2+zWfpELyS1qRkCUTt1tlGV2p+y2BPfXzrHn2vxvbhEn1QpQ6t+85FKN8YEhJEygJ
 F0WaMvQMNrk9UAUziVcUkLU52NS9SXqpVg8vgrO0JKx97IXFPcNh0DWsSj/0Y8HO/RDkGXYn
 FDMj7fZSPKyPQPmEHg+W/KzxSSfdgWIHF2QaQ0b2q1wOSec4Rti52ohmNSY+KNIW/zODhugJ
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <SN1PR12MB2528BD6208DA401917D08CF7A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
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
X-Exim-ID: 1xbMEb-00000000M4u-2fAL
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:35780
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 10
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMUS+6N9yDjkrIMRZWXHa62/kBRxxp4OehnFMABOE/ruDc6nMJQCA+bYctWWxyBYbKYtPaCdqzCzqzVbsjT2zMsm3Q3PljLjSI394ErgFw20kFAGGd1a
 9xB7bpeI82n9Nv51xCM2PZvTVVSYBnBPtPku3OV118sRzHBj635eA+muC1dKd56/MVMiFEebRT33E5+jdRoJWE67jsQFUjG1UAEXUQf92vSys/alVFcIvuES

On 12/9/26 08:19, Victor Chernyakin wrote:
>>> +static void razer_pwm_remove(struct hid_device *hdev)
>>> +{
>>> +	struct razer_pwm_dev *d = hid_get_drvdata(hdev);
>>> +
>>> +	hwmon_device_unregister(d->hwmon_dev);
>>> +	debugfs_remove_recursive(d->debugfs);
>>> +	hid_hw_power(hdev, PM_HINT_NORMAL);
>>> +	hid_hw_stop(hdev);
>>> +}
>>
>> [Severity: Medium]
>> Can dropping PM_HINT_FULLON before hid_hw_stop() cause a use-after-free on
>> usbhid's URBs?
>>
>> During HID driver unbind or module unload with USB runtime autosuspend
>> enabled, __device_release_driver() does not hold a runtime PM reference on
>> the parent USB interface.  Calling hid_hw_power(hdev, PM_HINT_NORMAL) drops
>> the interface usage count to zero and queues usb_runtime_suspend() on pm_wq.
>>
>> CPU0                              kworker (pm_wq)
>> razer_pwm_remove()
>>    hid_hw_power(..., PM_HINT_NORMAL)
>>      usb_autopm_put_interface()
>>                                    usb_runtime_suspend()
>>                                      ...
>>                                      hid_suspend()
>>    hid_hw_stop()
>>      usbhid_stop()
>>        usb_free_urb(usbhid->urbin)
>>                                        hid_cease_io()
>>                                          usb_kill_urb(usbhid->urbin)
>>                                            <-- use-after-free
>>        usbhid->urbin = NULL
>>
>> hid_suspend() calls hid_cease_io() without taking usbhid->mutex or checking
>> HID_STARTED, so usb_kill_urb() can access a struct urb that usbhid_stop() has
>> already freed before clearing the pointer, risking memory corruption or a
>> crash.
>>
>> Calling hid_hw_stop(hdev) before hid_hw_power(hdev, PM_HINT_NORMAL) keeps the
>> USB interface active until usbhid_stop() has freed and cleared the URB
>> pointers.
> 
> This initially seems plausible, but then isn't it a problem for almost
> all USB HID drivers that call hid_hw_power(..., PM_HINT_NORMAL)?
> This driver calls hid_hw_power(..., PM_HINT_FULLON) in probe() and
> hid_hw_power(..., PM_HINT_NORMAL) in remove(), but is this any different
> from the many drivers that make the same calls at the start and end of their
> "write" routines? (e.g. appletb_kbd_set_mode() in hid-appletb-kbd.c)
> It seems like for those drivers, a write followed by a device unload would
> cause the same issue. I would expect the USB HID core to prevent this.
> 

Other similar drivers in drivers/hwmon/ don't implement calls to
hid_hw_power(); they call hid_hw_open() and hid_hw_close() instead,
which handles the hid_hw_power() calls. Would that be another option ?

Thanks,
Guenter

