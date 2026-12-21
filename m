Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895213;
	b=iiNoQIF3j7F770yRC0j+76ER/WlmKcL/kosc8kAXG4yKb9xb0dhqQH6w8i7CTKFxMdo0
	 n6kF3xG2ZBZcZ5Fbr6TR19HOvkNYTx2UIeMp02uYAP0S2NBCyfLZDQiV9lR8klkOY/N78
	 U6cVTkP/VffPXkqJDkL4N3A+2xZOALQlVgYAWcr+4xuLLxndKqrtFzKEUVbSgVKfWp+ES
	 ZraDojao5/MR13M6c/yhUuo/oHWZK/5dp3JkdBAA9qO/JZzVozKbMzbSJE0q+4kzvacX2
	 t4A5fa/OQUIm/5ww5cY3Sks0dQgY7Z2QyEOS9tSWltyxXTzxa3DIqKHSfJii8SUFP1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895213;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=/7b6kDkHWf1peSUlL29jQil6BFiyKUxsFXjPjLSk2SM=;
	b=bftV13rxSWb4Cdvay3/m2g9yaqDSztEApRGdjwKrrtrWkAxMs6Lls79SciOH9uY0uhme
	 ZMz5eBJBqwZIZrkei9YTruRidd0HM9hnxaLg+szAslwLHuj107yHZ7+YGiLiyvfBEvLcd
	 gpGoJCSMO2lGHBGAY1RctCdF3FaCev7RGjTdpl3StLq8f6w7tiR0qbxY6QODI+O+SUha4
	 /YcbM9FCR9JiCr+zR81djOaunwK/jmMt2XnIPgeYCkzu+RzGeFUqfBDXFzTrgqf4iahHS
	 qElVVjVDdHclnGwkwDNB6LEpDDVNGPiZIubgoi9K1zGncy9EW/LwOafURSr30AFBKMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PbQs3SH0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.109
Received: from sender5-pp-e109.zoho.com (sender5-pp-e109.zoho.com [165.173.182.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0FE606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PbQs3SH0
ARC-Seal: i=1; a=rsa-sha256; t=1797895210; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=EaXmxr9LHrq7Hor6r/R8NXt34iOwLQo0qBiHlSSsoHX1OomAmcOvtjTW7JD/MWW3I8Dhq1QFpOq5C1CtYBZLZbzOQagaQP0s3HPP6MphD10jkKO8m1/MyOhMShuh5k9zDwN1O3zGWP9hm3fijTU0IdqJpZI+h4Tkc618VU5shF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797895210; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/7b6kDkHWf1peSUlL29jQil6BFiyKUxsFXjPjLSk2SM=; 
	b=lW+L9F1hBeAWe/oqA8SrVocUMzGbQL3QcvxoD/JA6MEhAsT27Zxj/LNZjPU3REEPFTEOjrDYwKm4tMpb/9sj6TGKp2ETRK5IMxRjJV2t5vmzbSB7F89cEya5P/vpvZuNKPnd1O+RO80FleD4G9X+0B+Ymj0Sq3m0ISjwxd4oZ8I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PbQs3SH0F2doIJvm4AUxRurmlgaLFRvd1poGVIU2WGLhhxPbUchau03VIgO2hDRV9k+cRUHSS6JYoFpIkv8q14sPjlDsqwVlNzIrhovhnuLuEzBV7T+/GsoPxLano2o+7yXNkX0vk3R6klzU5CA5IF+/afhMf+blB6vI3vI1t+w=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=/7b6kDkHWf1peSUlL29jQil6BFiyKUxsFXjPjLSk2SM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797895207883411.5041237982796;
	Mon, 21 Dec 2026 15:20:07 -0800 (PST)
Message-ID: <2631707b-b31d-4d6e-9225-e61d85408048@bmak.me>
Date: Mon, 21 Dec 2026 15:20:07 -0800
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
Subject: Re: [PATCH v2 4/9] hwmon: (it87) Fix in5 and in6 limits on IT8696E
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
References: <20261221221542.12374-1-brian@bmak.me>
 <20261221221542.12374-5-brian@bmak.me> <sashiko-outbox-283404@kernel.org>
Content-Language: en-US
From: Brian Mak <brian@bmak.me>
In-Reply-To: <sashiko-outbox-283404@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/21/26 2:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: it87_update_device() still reads unknown IT8696E in5/in6
>    min regs
> --
> 
> commit 7bf2a3f7d7c292b88b6773ec80a2449bc401eb1e
> Author: Brian Mak <brian@bmak.me>
> 
> hwmon: (it87) Fix in5 and in6 limits on IT8696E
> 
> This commit clamps the in5 and in6 high voltage limits on IT8696E to 0x7f
> (1.524 V) and hides their minimum limit attributes to avoid spurious alarms
> and writes to undocumented registers.
> 
>> diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
>> index 3590a85fb3972..4cc2806777ecb 100644
>> --- a/drivers/hwmon/it87.c
>> +++ b/drivers/hwmon/it87.c
> 
> [ ... ]
> 
>> @@ -3549,18 +3578,27 @@ static int __init it87_find(int sioaddr, unsigned short *address,
>>   /*
>>    * Some chips seem to have default value 0xff for all limit
>>    * registers. For low voltage limits it makes no sense and triggers
>> - * alarms, so change to 0 instead. For high temperature limits, it
>> - * means -1 degree C, which surprisingly doesn't trigger an alarm,
>> - * but is still confusing, so change to 127 degrees C.
>> + * alarms, so change to 0 instead. High voltage limits above the usable
>> + * range trigger alarms as well, so change to the highest usable value.
>> + * For high temperature limits, it means -1 degree C, which surprisingly
>> + * doesn't trigger an alarm, but is still confusing, so change to 127
>> + * degrees C.
>>    */
>>   static void it87_check_limit_regs(struct it87_data *data)
>>   {
>> -	int i, reg;
>> +	int i, reg, high_max;
>>   
>>   	for (i = 0; i < NUM_VIN_LIMIT; i++) {
>> -		reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
>> -		if (reg == 0xff)
>> -			it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
>> +		if (in_has_low_limit(data, i)) {
>> +			reg = it87_read_value(data, IT87_REG_VIN_MIN(i));
>> +			if (reg == 0xff)
>> +				it87_write_value(data, IT87_REG_VIN_MIN(i), 0);
>> +		}
> 
> [Severity: Low]
> Should it87_update_device() also guard its IT87_REG_VIN_MIN(i) read with
> in_has_low_limit(data, i)?
> 
> On IT8696E, every periodic refresh still reads undocumented registers 0x3b
> and 0x3d into unused data->in[5][1] and data->in[6][1] cache entries.
> Skipping those reads avoids unnecessary I/O and any unknown read side
> effects on those registers.

I think this is fine as-is. The cached values don't get used anyway, and 
I see no reason to complicate the logic further for this.

Thanks,
Brian
