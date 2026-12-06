Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544299;
	b=NaB+Nb13QK+djA+MYr7/fbIo/PUmmL2Ki6bzRCWTK6+KtATYoiJrxn1AMLptnMMwTt0y
	 pHmF8iKOjlSH+MPWoT5qDM83hLoitDE7NQnuqPods/pE9HIvThG0iKNBd3RqBj0AChHFL
	 QrLMkUkt8n61c54G78tWFAt0OJB/bw4KMuv/T5PYPNBvHNql+OaJLpjHdcZQEWDKQEYN0
	 e90BWB3PP+/UmaeKI6dNb73JcFQfQZlnOv+2m3DkKFiI8TrE8DdQ3BeXrKXgFK1q402yZ
	 sU5pIkExRfVjv00jwp39hcV7LBjj6nUNUcMtUnnquKEVnHBfIEl7HmdELtY+VV3DvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544299;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=8Uq5uE+dWn5Zz6CrAN6BcGlCT9cDums+1hlPQ2vmxac=;
	b=5NmIm/8CvAh1xKL2bFeUtoe9p6EX/YX1Do+Q6nGfZAEN4MRWH7C5isvp6mIj4WruAA99
	 itVFqYotUFf2Ve4TnbL/RuAbuAJiKOZrCJQXpfpHnESxRpkSgcBslYAKrVI1d0VF0p0qG
	 2JnyWOJEV3meAZAlTELCej7CxTzuK8P6FE1G6HPk1nj/qTAkcl886aM2l/TzfXyeu+EPO
	 /HbpLMaYZL0l7ac7qfB0nm18SRp2XlcF4bZkYAXUY2U1lD4OcqI5C0aALJj+IVHvgXBey
	 RwCF3i7ppxG5pddZtCSpQHDNQO6B+AG4yH59V1KryIPxil4/7c0aEBjZIJbaGF7sKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2ovX1atM;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B005F606A321
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 08:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B005F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2ovX1atM
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ZlyjxwFub4vCDa7EvxwhsJ; Sun, 06 Dec 2026 08:04:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id a7Evxo2sYuGcDa7EvxM04a; Sun, 06 Dec 2026 08:04:57 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b151729
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=Wi9emwvVviE9TbPQz74A:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=8Uq5uE+dWn5Zz6CrAN6BcGlCT9cDums+1hlPQ2vmxac=; b=2ovX1atM5BE0
	yd5j1xHJjT+lBVUSI+EyYN9bFoJLTqkyaNTZuVtV7MOzJH2fXo1jgJWvVoiLAw/DkgCKjeaJR+iEB
	6FQbXpNQCg+L/E4Bn9NG36+KeRART471Pdmh2akzoO2VhMgXPjvsSeUmqqA8HlDpMXb9H0m7ukNRM
	7vrlH2h9Pct+ZkmmpbFS/a/Y+F1KYvWSLX20Ydd9+E6s96K+DTEciRrfXPKQ1MSR03Id6/vN5O3xY
	MgsgVitPCojNRHVVfGP4OoiambqWL0cRUCwnIVP8q8nC78xirbMe2ngZltXsYGkZ9DTJG5W828la5
	WWHtin81r3DKLD7yMrHbkg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60164)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xa7Eu-00000002vjy-3Mss;
	Sun, 06 Dec 2026 13:34:56 +0530
Message-ID: <127ffc49-8561-4ec5-849d-aacf330f6318@roeck-us.net>
Date: Sun, 6 Dec 2026 00:04:55 -0800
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
Subject: Re: [PATCH] hwmon: Add Razer PWM PC Fan Controller driver
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: dmitry.torokhov@gmail.com, linux-hwmon@vger.kernel.org,
 linux-input@vger.kernel.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev
References: <fd216a85-cf51-4d70-b1d3-29b81ed5074c@roeck-us.net>
 <MW2PR12MB252325836EAE9823C329DD61A5482@MW2PR12MB2523.namprd12.prod.outlook.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <MW2PR12MB252325836EAE9823C329DD61A5482@MW2PR12MB2523.namprd12.prod.outlook.com>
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
X-Exim-ID: 1xa7Eu-00000002vjy-3Mss
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60164
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfMTV8Ag/OTCPDRHLDTAACNNvCgHU4Mp9uEy8lGOsdqFnRTvI99xWtGCb+iBqkgOlQ6PTym1TvR1H+DpnuTvtriGDIc2tTiHGCye/5EIn6YazPZu35xug
 wetEEBPpLxRWjTRauSUTGgbeUsDHLIQwe0NbJM+NVs2PhoW+nsL2TByGk4IjxD0MDykSqyU6EfDGI1nJGcdcrAdHbzFQy6Wu4ShHq/rpPATm32+4ZP33tXTO

On 12/5/26 16:06, Victor Chernyakin wrote:
>>>>> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
>>>>> +{
>>>>> +	unsigned long timeout;
>>>>> +	int ret;
>>>>> +
>>>>> +	++d->current_sequence_number;
>>>>> +	d->current_sequence_number %= 31; /* Synapse also wraps around after 31. */
>>>>> +
>>>>> +	d->report.sequence_number = d->current_sequence_number;
>>>>
>>>> [Severity: Low]
>>>> Is there an off-by-one in the sequence number wrap-around?
>>>>
>>>> Using %= 31 wraps 31 to 0, so sequence number 31 is never emitted and the
>>>> counter wraps after 30 instead of after 31 as the comment states.  When
>>>> d->current_sequence_number wraps to 0 on every 31st transfer, an all-zero
>>>> response would also pass both the checksum and sequence_number checks and
>>>> return -EIO immediately instead of retrying.
>>>
>>> I messed up the comment, the code does match Synapse though.
>>>
>>
>> That seems unusual. It makes the sequence number space 0..30.
>> It _might_ make sense if the sequence number space is 1..31 (with 0 being
>> invalid), but that does not seem to be the case here.
>>
>> Sashiko's concern is specifically the use of sequence number 0,
>> with could result in accepting an all-zero response. Is it possible that
>> the intent is to use 1..31 for sequence numbers ?
> 
> It *is* weird, but Synapse really does seem to use 0..30.
> I've looked through my packet captures again to make sure I'm not
> missing anything, and yes, the highest sequence number is 0x1E (30),
> after which the next packet's sequence number is 0.
> 
> Re: accepting an all-zero packet: yes, I can see how that could
> happen. But is an all-zero packet a particularly likely failure mode
> that we need to guard against? We don't validate the reply packet
> too rigorously anyway (e.g. we don't check that the .command or
> .payload_length fields match what we sent). If you think this is indeed
> worth guarding against though, I'm happy to add that, it's only a couple
> extra lines.

Did you try to use 1..31 and/or 0..31 for sequence numbers instead ?

My personal preference would be to either use 1..31 or to use 0..31
and have an extra check to ensure that packets with 0 sequence number
are correct. I am not convinced that the Synapse code is correct.

Thanks,
Guenter

