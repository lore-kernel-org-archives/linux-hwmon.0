Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060060;
	b=w6ArxrfJP4fRfVGj5OZ7Tca+nDjbSsrsHCmbjcxTbguzD7XFflxrMnq+qe3HLepHyuHO
	 4Bv5XJ9LwHtmF53BYPJ97c5gUuiJfKvbKtRKhGKvgXgbhzIkK2j3EX5Pvyd31A0lsNS5d
	 7b5itLgfswlxJ+sDZXY3bSb1irX3y6kwTq4aPXqT9bpvC1CXA1nLglpEMDrByj8g0hoJb
	 GYbC4nFMHidLCd3iV8/xrxRvNLL2ufEIkYbAzmqSVI6HtKH9NV9hkOOV2lKt3nt/n8qKG
	 upBxmHCs7o8a+EdEkO5mVd1DYhGE/TMizyClm7//vzGZLmCdPe3s3AtHFfM8dd+gXiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060060;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=TMRLNzVnXJLUimjZ6PZjw71qAGBdyO05rXN2onSkCEI=;
	b=BG73OflpRiczwawAD1kswppt3tMYpPU0qfjbMwQTGeusIcu9Zr2AO1EG4IbD1BgM/U7a
	 G4bTLQBUh2PjkbdPKFvDDQ2Z7fYhWZEdPjX/x4/3qvujAMGF5mad5F8Z15RQoIz32Tnhn
	 0tES6r6bNAXlkY4FRZQZlZvnyVYNifljfm995Qkg7Z/qDxUJSgYI2A9KrdscLKT8FW+K8
	 kMqXckvFoA5PFW00oOLq9djIYGWggB31mu3qySnyxha3LP/o9ZZlPZsRkrFWNCYPhougK
	 0uhOziP+MDFLRg8zvaWI/5Oxcpp31WEb/2FDyb2xQkp6q4XvfJr+K+4mZVinbv/RqIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=WCPlMCXj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F07606A333
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 21:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F07606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=WCPlMCXj
ARC-Seal: i=1; a=rsa-sha256; t=1798060056; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Sw53NYW1Ue0hpTZLQf0KCAksn40ia70Z2XdIW3Kp8cyAmhEGyjv+3MyE4gMu+9slAjViurQmDk+tsQPD5TyR4GaB5jHOaoWXCHC7c5xzsuN1NM6eyIClU2hYmtxP5uuCjZIbjb1aaZLlcsQmMa/+pShbFp2uUA01oWyKQ5AFuvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798060056; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TMRLNzVnXJLUimjZ6PZjw71qAGBdyO05rXN2onSkCEI=; 
	b=hGeeL3bejwimoQwGQUxxm8vyZHbAJ/HmfT47/1bcEgoCjw3Z4+Ebs0eUMd1eWNmCZoYpywlBe3HoSwOeuf5U37ZeT5C6+6g2TwDhJ1zsCyJ5ZhyfQnfUCyRYV3B8KfoGjXsd7DFptpIWd8GfecplTkBiIMsqD/3O/j4pF3GOhzY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=WCPlMCXjmy5KHwepzTdF+DDeQLQg7MBQ+3T6ipSWti+paMjhM1kWbSD7WSnqVdI8zx4i5Za0aMVhgR2tJOQZ22kxQBTTF5wTtm17v8Xu5ivQYoDLQbpYo6zjk5XioapRp+QQPLKC9Ma5ap6Le+xX1h2sVTYmpPuypcvL6SEnvY4=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=TMRLNzVnXJLUimjZ6PZjw71qAGBdyO05rXN2onSkCEI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798060052948161.91870871193203;
	Wed, 23 Dec 2026 13:07:32 -0800 (PST)
Message-ID: <6aba47c2-c677-41b1-9705-e52ad85896f4@bmak.me>
Date: Wed, 23 Dec 2026 13:07:32 -0800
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
Subject: Re: [PATCH v3 9/9] hwmon: (it87) Restore limits and settings after
 resume
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-10-brian@bmak.me> <sashiko-outbox-286590@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286590@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External



On 12/23/26 12:54 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: (it87) temp beep enabled before restoring temp limits and
>    offsets
> --
> 
> commit bb80d14fc2f7ea28035f69a477f21e9d95caf5f4
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Restore limits and settings after resume
> 
> This commit refreshes cached sensor settings before suspend and restores
> voltage, fan, and temperature limits, temperature offsets, fan clock
> dividers, and beep settings on resume.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index 382f10e29a45c..0ee06fd95519d 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
> 
> [ ... ]
> 
>> @@ -4279,6 +4283,65 @@ static void it87_resume_sio(struct platform_device *pdev)
>>   	superio_exit(data->sioaddr, has_noconf(data));
>>   }
>>   
>> +/*
>> + * The chip can be reset during suspend. Restore the limits, temperature
>> + * offsets, and beep settings from before. Do not restore the fan control
>> + * settings, since the BIOS can set its own values before the driver resumes.
>> + */
>> +static void it87_restore_settings(struct it87_data *data)
>> +{
> 
> [ ... ]
> 
>> +	/* Bit 7 enables writing the temperature offsets */
>> +	reg = it87_read_value(data, IT87_REG_BEEP_ENABLE) & ~0x87;
>> +	it87_write_value(data, IT87_REG_BEEP_ENABLE,
>> +			 reg | (data->beeps & 0x87));
>> +
>> +	for (i = 0; i < data->num_temp_limit; i++) {
>> +		if (!(data->has_temp & BIT(i)))
>> +			continue;
>> +		if (temp_has_low_limit(data, i))
>> +			it87_write_value(data, IT87_REG_TEMP_LOW[i],
>> +					 data->temp[i][1]);
>> +		it87_write_value(data, IT87_REG_TEMP_HIGH[i], data->temp[i][2]);
>> +		if (has_temp_offset(data) && (data->beeps & 0x80))
>> +			it87_write_value(data, IT87_REG_TEMP_OFFSET[i],
>> +					 data->temp[i][3]);
>> +	}
>> +}
> 
> [Severity: Low]
> Can writing IT87_REG_BEEP_ENABLE here trigger a spurious temperature alarm
> beep on resume?
> 
> Bit 2 of IT87_REG_BEEP_ENABLE enables temperature alarm beeping, while the
> temperature limits and offsets are restored in the loop below.  If monitoring
> is already active on resume (for example after firmware reinitializes the
> chip), enabling bit 2 before restoring those limits can briefly trip the beep.
> 
> Setting bit 7 before the temperature loop and restoring the beep enable bits
> (0x07) afterward would avoid this.

Prior to the beep enable, it87_resume() already calls 
it87_check_limits_regs() (which sets high limits to 127 C) and 
it87_enable_temp_low_limits() (which sets low limits to -128 C). So, I 
don't think this issue will happen.

Thanks,
Brian
