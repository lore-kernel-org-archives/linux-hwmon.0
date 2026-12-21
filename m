Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797896278;
	b=CLRiFW1mEOxJNBCord1IVKzBWI+AxNrKmN3V/nOvpCxWS6g4w26Q1OQt6bgPJFgmeSZJ
	 +/m+VNr3FGkSsAB5YTZzhnlGVFoAYo77y//dEQNwGdSt38lo/FGO7OIgfcrrolaIpBmrV
	 xqP57UK5T401smNugXUv0QNSsPzW/7NI/00cZaE8s7hSJqNGldtTOfvNWf1YuMWD7EB0J
	 LRGBneaaoy0jP9pc7SK3AZIVdn1sxp51meebEaN7+YLLaS0E3xSZ2dvuwKlFFbJtC18/0
	 m6QjE70VJ6+xNK8y1M6ZvI3J1F3jF7lmSCA750prjJADf7BdUOzxQucmjDvpPKmKlSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896278;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=SZUPapefOqH+BrDMMJDUOSKs97H1BFagl3Zt7kdq+U4=;
	b=D3R1RRdtU9sJwN6kceK30GgFDe0iR/Uftp6c5/ieNo+Sc+xsUr7xG5uwCXVV+h74cqdq
	 0UwA8kvw0vJ00AwTWsRao0GZm1tPITTQxJD9OjU6tO1oY+QRawl87jlYmTSwa3d2Jo0oU
	 0Xa1L/5GZ8H+pRDp/H0yIexUrNu+7NaTx8ReXHXMLgFtQ0r2iMapQOq8VEoJ+vkU8CyiP
	 zKAgtIi61WZ4Q1NRohQxC8xDyz+T7sP6k+8t9BQrRMPh9cheNhNZZ0+21YeYv6XSFvGSd
	 pyezte0Fju6gQMZS9Gqd9TnQ7/4+icXrO2NaB8PM2rTQEUpoaVJmD+JdHMN2wPxZZxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=GFfzdFQp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C17606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=GFfzdFQp
ARC-Seal: i=1; a=rsa-sha256; t=1797896274; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dTVvzh7KMNrWaJ1B7kgR1v/EYFmCQ0yBG/sN36xCP8gTOCyLy54s9wFR5/KQMI7+E7SPjfxj3zeEwnStD5yv3IfmVPup9l4RPO54cIf1HTSot+djGnlRJpPQIYSDzHLzIp/FDgPUDZ84P8zVmbCWkH9ZxURSTFlkTSxvb38mL7Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797896274; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SZUPapefOqH+BrDMMJDUOSKs97H1BFagl3Zt7kdq+U4=; 
	b=QziLBnBv6jOefCHLBPWt3YImgQmQk+7tXxbUBzkReBIQLtZUMPpqFrW4QY4vHu+lAD+4SwEp0N8LD5EocCyeXr16gm99HVrPnn+2XiCpjvJ9ONZZFgzkr1eF4G4TyweYUnP2OnG9R7z/EGC1AcAOg3A9pnRvkzaBKB0OUQClGr0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=GFfzdFQpWblsA6Yyw8UreEvuFM4k8vXEjMk/wTI3c/FKizq1nxg968wOIhfNYRwQMbCJ/Rr/cK46ochtxIyImmzGLyzjFxh2PFj/OJLVmbzbOfWyrR3gwCExjZHpdbVO3R6tFCXhe0O7iCMXA4YLeHrf0EgfDCNoPA5LKsCuDio=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=SZUPapefOqH+BrDMMJDUOSKs97H1BFagl3Zt7kdq+U4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797896273472451.04024897995134;
	Mon, 21 Dec 2026 15:37:53 -0800 (PST)
Message-ID: <5426c321-89de-4bd6-8bab-20e0703c2efa@bmak.me>
Date: Mon, 21 Dec 2026 15:37:52 -0800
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
Subject: Re: [PATCH v2 1/9] hwmon: (it87) Restore start pwm value when leaving
 manual mode
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-2-brian@bmak.me> <sashiko-outbox-283406@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-283406@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/21/26 2:31 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: (it87) set_pwm_enable() races with lockless
>    show_pwm_enable()
> --
> 
> commit 2a3e065f3faa09738b255348be29757cd07ecd63
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Restore start pwm value when leaving manual mode
> 
> This commit caches the automatic fan curve start pwm value on chips with
> newer automatic fan control so manual mode does not lose it in the shared
> register, and restores it when switching back to automatic mode.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index d0bfc8e3fa088..e72271800f7f3 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
> 
> [ ... ]
> 
>> @@ -1775,8 +1788,13 @@ static ssize_t set_pwm_enable(struct device *dev, struct device_attribute *attr,
>>   			ctrl = pwm_temp_map_set(data,
>>   						data->pwm_ctrl[nr] & ~0x80,
>>   						data->pwm_temp_map[nr]);
>> -			if (val != 1)
>> +			if (val != 1) {
>>   				ctrl |= 0x80;
>> +				/* Replace manual duty cycle with start value */
>> +				data->pwm_duty[nr] = data->auto_pwm[nr][0];
>> +				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
>> +						 data->pwm_duty[nr]);
>> +			}
>>   		} else {
>>   			ctrl = val == 1 ? data->pwm_duty[nr] :
>>   				pwm_temp_map_set(data, 0x80,
> 
> [Severity: Low]
> Can updating data->pwm_duty[nr] before data->pwm_ctrl[nr] expose an
> inconsistent mode to concurrent pwmN_enable readers?
> 
> it87_update_device() drops data->update_lock before returning to
> show_pwm_enable(), so pwm_mode() reads data->pwm_ctrl[nr] and
> data->pwm_duty[nr] locklessly.  During a full-speed (0) to automatic (2)
> transition on a channel without on/off control and auto_pwm[nr][0] < 0xff:
> 
> CPU0                                CPU1
>                                      show_pwm_enable()
>                                        it87_update_device()
>                                          /* drops data->update_lock */
> set_pwm_enable(val = 2)
>    it87_lock(data)
>    data->pwm_duty[nr] =
>        data->auto_pwm[nr][0]
>    it87_write_value(...)
>                                        pwm_mode(data, nr)
>                                          reads pwm_ctrl[nr] (0x80 clear)
>                                          reads pwm_duty[nr] (!= 0xff)
>                                          returns 1  <-- torn read
>    data->pwm_ctrl[nr] = ctrl
>    it87_unlock(data)
> 
> Because data->pwm_duty[nr] is updated and written to the chip before bit
> 0x80 is set in data->pwm_ctrl[nr], a concurrent reader can see the
> intermediate state and report manual mode (1), alongside a data race on
> the cached fields.

I'll fix the bad mode in v3 (once there are more comments) by not 
changing the cached duty cycle when switching to automatic mode, and 
leave the cached fields read without a lock, as the rest of the driver does.

> Similarly, in set_auto_pwm(), calling it87_update_pwm_ctrl() before
> storing the new value temporarily writes data->pwm_duty[nr] into
> data->auto_pwm[nr][0] before the register read completes, racing with
> lockless show_auto_pwm() readers.

I don't think set_auto_pwm() needs a change. it87_update_pwm_ctrl() 
reads the register before it updates the cached start value, so a 
concurrent reader sees either the value from the chip, the previous 
value, or the new value. This is the same as with a regular update of 
the cache.

Thanks,
Brian
