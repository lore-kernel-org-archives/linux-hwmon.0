Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060470;
	b=UpuVcwX5aPhI89G/bdcAC0tAYhanWQE5aAygKg5opBMiGkePBHzGwfMaHjHBXbzvzkCm
	 kRjkZitPAd9ZxjPhpLbfgyvNW8zthMNwq14ixFo96Iv39vjEhcauUy9Me5UBulT9LTBNc
	 aFZtKlG3wgZBga4kSbFyfpHQcAUxLRmuMgrplRR1v7VWVglQLwjvW1txZCFUNhx1l1/qb
	 ll1fAxh1TX64BsZp+LL1xo4BeZ/hD5CMKow3PYxV4qHE00JDnLGCDIbFs9a6pakO0GLOu
	 Ti7t0F5QkvuRZvFNw32VIPkq249bavTR7m3H97eyXtq7GzJguizMQM4EwiZaXxGVcpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060470;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=QJl9D74gE+XkKXQ+TpjcNV3CgU0cWvmhXMnWXUmQK7U=;
	b=Q3WEvbZdz/ekEiIeOSj3Z+6uBFhtftE1bCtJNqk+hwYLYS93kqTcipJgeryhEOsxFZeT
	 IloXYi9424uiMrw6OePkhDgVAejr++veGmj+kPs1TaktwZejhoyw28NUjruyzkRRjnjc6
	 aI7nWGJheWmgXSFnX6VuLXLU2qSWZ1WCMdofx/tF3YpDX7DcRGf6vpsKG/KB0z78dkhYa
	 84T0SMwg6gHQipqJUTJf1YwzEzwMnVwoqR+FIBzMxnsaxuU/NYZZe8UCp/qEFpt60fFjF
	 N/3l7PEU7M7XGcPTQlNhQuA4VKuKdF1nS1OqQxSFRH533rv4N36beYY3Rp2AowPYkZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TpN4ADPX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFFF606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 21:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=TpN4ADPX
ARC-Seal: i=1; a=rsa-sha256; t=1798060466; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kGXVj7kmQdGndJwTnvq1I9U1orn7aXSC/sTnvvTaO/6F/6TLk/BBVZX6ifA2phuRI2zRgZBES1J5h/A1sC2woEbuQ4NDDzQC3k+ZRBfdzSnoKg4Jg7aJvKsPkuGTmWPAE0mEhC5G6bLE2BS9eBipN6wQisn3yhMDEhGajt+hIh4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798060466; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=QJl9D74gE+XkKXQ+TpjcNV3CgU0cWvmhXMnWXUmQK7U=; 
	b=HlDeBgo1g2KnL+GQMgQJOS3+8Uh3oFFQ/vdAIiGddcw5f2exbVxug4W6SEWfm3gx0BRLnKbivLMOGqULwrzxqtP8qANz1nW1D9DFUbX3B1uSdZJ9N5Orfvb3+DamYjHNi5FFy3tXH7HndTcT67otpGns7XULd1lMfIVeiuzHbn0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=TpN4ADPXkQeRBLkLNbVWWOqFE0HoPcKwZWGuwyjcN3kx5LgKkF/Ta/qAxd5Erh/BJQeqPvb/F14ov5lWYIadwye9ghBOWkc+0RqNdojKrwH34KOHQmYijMi4MxOZjc7urfCdTyLg6dDQC/rO+klAseZR0PyA8vzpabjH7QN1CEk=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=QJl9D74gE+XkKXQ+TpjcNV3CgU0cWvmhXMnWXUmQK7U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798060464598723.9542392032149;
	Wed, 23 Dec 2026 13:14:24 -0800 (PST)
Message-ID: <3a3f355a-c732-4d74-a2f2-b8d94ffb389e@bmak.me>
Date: Wed, 23 Dec 2026 13:14:24 -0800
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
Subject: Re: [PATCH v3 1/9] hwmon: (it87) Restore start pwm value when leaving
 manual mode
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261223202922.1968227-1-brian@bmak.me>
 <20261223202922.1968227-2-brian@bmak.me> <sashiko-outbox-286588@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-286588@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/23/26 12:48 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] hwmon: it87: set_pwm_enable() leaves cached pwm_duty stale in
>    auto mode
> --
> 
> commit e5812948624806a068abb48b8652befd5b49f4c4
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Restore start pwm value when leaving manual mode
> 
> This commit caches the automatic start PWM value while a channel is in
> manual mode on chips with newer automatic fan control, and restores it
> to the shared hardware register when switching back to automatic mode.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index d0bfc8e3fa088..f05fbc8e2f3da 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
> 
> [ ... ]
> 
>> @@ -1775,8 +1788,12 @@ static ssize_t set_pwm_enable(struct device *dev, struct device_attribute *attr,
>>   			ctrl = pwm_temp_map_set(data,
>>   						data->pwm_ctrl[nr] & ~0x80,
>>   						data->pwm_temp_map[nr]);
>> -			if (val != 1)
>> +			if (val != 1) {
>>   				ctrl |= 0x80;
>> +				/* Replace manual duty cycle with start value */
>> +				it87_write_value(data, IT87_REG_PWM_DUTY[nr],
>> +						 data->auto_pwm[nr][0]);
>> +			}
> 
> [Severity: Medium]
> Should this also update data->pwm_duty[nr] to data->auto_pwm[nr][0]?
> 
> Earlier in set_pwm_enable(), it87_update_pwm_ctrl() populates
> data->pwm_duty[nr] with the manual duty cycle.  Because
> it87_update_device() caches register values for 1.5 seconds, reading
> pwmN via show_pwm() right after switching back to automatic mode will
> return the stale manual duty cycle instead of the restored start value.

Seems Sashiko doesn't take into its context what it wrote in v2... Doing 
this would cause a potentially wrong mode to be seen. To avoid that 
race, this tradeoff is acceptable, IMO. pwmN doesn't really mean much in 
automatic mode. If someone really needs to read the automatic start 
value, it's available in pwmN_auto_start.

Thanks,
Brian
