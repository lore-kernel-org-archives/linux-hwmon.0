Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096723;
	b=HQj1n2UM6cbL3sW11U6Jrv0o/+dPLEDaJK+MbCVow70oS+0dJUNzmEq7zN3RoDoAcvQv
	 AljbdFGHcWMq+MbyflrdIq+sHGdNclUyHuhRla4IvsGlSPEXPXzJcU/HINMZ9TGiO3p5/
	 Ssg1pgjZ2ngqM3Q/Fgrpqn+fxLv50CUoavh6Mfd9F66linX82JsLYOsjQ4A18SL0FAfsH
	 M9AoZ5ZuU5GnddwgSEl9sYAd0xjafF89uNZ8xswReSV4pWn82E/xpFgLFt2tA9wgYqPkK
	 fwGxB9ZmX6Iok0vchhPF1OTFjv/HiJ/jU3xUcZtMmVA+G8S0jsW0lDMPYZ93Gf0Wkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096723;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=NA37oRSb76i4x9oGWuWaqiQvg3MS0JJze0smwrtjBxI=;
	b=lijnLGih4tA/AJALBKC6MQMSCBixtp0XsvS8EKLUhcVWmrjmyQtIiyVFnQjuxUKepYo/
	 aL7JK/baNpe000nT0DWgsANc/lC4a29CgYfKgpCSWNumXRP5NWYFc8lXX8Hv4GIgeN+xF
	 RP3bGYHjpiHI3m8erbnz0XAR3syzU9gvKvLHustypcKVlDOTXQlTw+Olag9zIXK+qd+vg
	 wqkfFTyYv68yF/aCRXFTucoWb7jsuBGdM+aePuZnjNSrsb/B72lwfzlHq1mAZTs+fCHzi
	 Yt0B7L3/Qcsl/TinAm6pe2WET7ZhvnjFRhvIAZOqwCbzW37XmCZyo5cMOh7FEo+DkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="tzU+Mui/";
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78908606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78908606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=tzU+Mui/
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id cQvZxxjRVAR1icQx1xDhUz; Sat, 12 Dec 2026 17:32:03 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQx0xFwB4dTimcQx0xzSB7; Sat, 12 Dec 2026 17:32:02 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b1d8512
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=N54-gffFAAAA:8 a=vEa4sRtnqNROz_MKBIAA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=NA37oRSb76i4x9oGWuWaqiQvg3MS0JJze0smwrtjBxI=; b=tzU+Mui/b6OP
	dOPL28rBhYg2dj88iO2LH5DFy4u6Nr/EeQ1ef3Zguth19pallkBRsCWEjtNRFNK1vPCCBwvKx0J5Y
	7M2k5oDDU/doPaD1WpGzA3tnQjUak3YDvB14F5+hnlpFf2bEopF0TMldH21RNDiVbJy3b/Q5iu+Ju
	DTGjq4964kdDprXzZ5PaQ1jz10wP0hZR9fKw7yCwl2Oya8FNPp10BRvoFVnGVBXrSPIblq9sL9ksI
	ptMKVOwQ8NpIXsb5v7QeAeP7EX4f8FpkdYBPncYGoVqmpa9UNxOZXP32Ci6X38Z08QvcM9wh5VcTD
	qP41mgCncKyVn8ziaHpGuA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56474)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQx0-00000001KwC-1KDi;
	Sat, 12 Dec 2026 23:02:02 +0530
Message-ID: <a9bd3070-33c9-447e-ae05-acecc2a2502d@roeck-us.net>
Date: Sat, 12 Dec 2026 09:32:01 -0800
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
Subject: Re: [PATCH 06/23] hwmon: (npcm750-pwm-fan) Parse cooling-levels as
 32-bit DT cells
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org
References: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
 <bc83c7aaa41aeca9ab531835577c429455ebf175.1797034230.git.bvanassche@acm.org>
 <sashiko-outbox-264804@kernel.org>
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
In-Reply-To: <sashiko-outbox-264804@kernel.org>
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
X-Exim-ID: 1xcQx0-00000001KwC-1KDi
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56474
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 40
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAGvicII4kgmIBamBqBGEPOQHjMIhJ+u25+kMqRNTSAue2qA5eZ8P3YYVsY4yMWcSc2S3mmAWC92ktSJ9Z0TOeDqFJKRAdcjizMvuQE944JZObtqqmhv
 MTxEmGCLPOEP6nRyg0f4kPXNcJRCkiz9vIXrJN4OMj4Y0n4RN4rqQQsuQgiaVDwFudrVdwPQXYUqTpRfSZiRFtm+boe7LYlGsT6+HBP+9CnozsNRO4dnWM52

Hi Bart,

On 12/11/26 16:24, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] hwmon: legacy 4N-byte cooling-levels fail in
>    npcm7xx_read_cooling_levels()
> --
> 
> commit 62ebfdd05a11f3f09bd5cc4ae8d415a7847def61
> Author: Bart Van Assche <bvanassche@acm.org>
> 
> hwmon: (npcm750-pwm-fan) Parse cooling-levels as 32-bit DT cells
> 
> This commit updates npcm750-pwm-fan to parse 4-byte-aligned cooling-levels DT
> properties as 32-bit cells while falling back to u8 reads when the byte length
> is not a multiple of 4.
> 
>> diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
>> index a019330189366..27072a7288f08 100644
>> --- a/drivers/hwmon/npcm750-pwm-fan.c
>> +++ b/drivers/hwmon/npcm750-pwm-fan.c
> 
> [ ... ]
> 
>> @@ -844,30 +845,115 @@ static const struct thermal_cooling_device_ops npcm7xx_pwm_cool_ops = {
>>   	.set_cur_state = npcm7xx_pwm_cz_set_cur_state,
>>   };
>>   
>> -static int npcm7xx_create_pwm_cooling(struct device *dev,
>> -				      struct device_node *child,
>> -				      struct npcm7xx_pwm_fan_data *data,
>> -				      u32 pwm_port, u8 num_levels)
>> +static int npcm7xx_read_cooling_levels_u32(struct device *dev,
>> +					   struct device_node *child,
>> +					   unsigned int cnt,
>> +					   u8 **cooling_levels,
>> +					   unsigned int *num_levels)
> 
> [ ... ]
> 
>> +	for (i = 0; i < cnt; i++) {
>> +		if (levels[i] > NPCM7XX_PWM_CMR_MAX)
>> +			return -EINVAL;
>> +	}
> 
> [ ... ]
> 
>> +static int npcm7xx_read_cooling_levels(struct device *dev,
>> +				       struct device_node *child,
>> +				       u8 **cooling_levels,
>> +				       unsigned int *num_levels)
>> +{
> 
> [ ... ]
> 
>> +	/*
>> +	 * Per the DT binding, cooling-levels is a u32 array, so parse
>> +	 * 4-byte-aligned properties as 32-bit cells. Fall back to u8 reads only
>> +	 * when the byte length is not a multiple of 4 (legacy /bits/ 8 DTBs).
>> +	 */
>> +	if (bytes % sizeof(u32) == 0) {
>> +		unsigned int cnt = bytes / sizeof(u32);
>> +
>> +		if (cnt > U8_MAX + 1)
>> +			return -EINVAL;
>> +
>> +		return npcm7xx_read_cooling_levels_u32(dev, child, cnt,
>> +						       cooling_levels,
>> +						       num_levels);
>> +	}
> 
> [Severity: High]
> Can this regress legacy /bits/ 8 DTBs whose cooling-levels array has a
> multiple of 4 entries?
> 
> For a property like /bits/ 8 <64 128 192 255>, bytes is divisible by 4, so
> npcm7xx_read_cooling_levels_u32() decodes it as 0x4080c0ff and returns -EINVAL
> for exceeding NPCM7XX_PWM_CMR_MAX (255).  That error is returned without
> falling back to u8 parsing, causing npcm7xx_pwm_fan_probe() to fail.
> 
> A 4-byte /bits/ 8 array with three leading zero bytes (such as <0 0 0 255>) is
> also silently misparsed as a single 32-bit cooling level.
> 
> Falling back to of_property_read_u8_array() when a decoded u32 cell exceeds
> NPCM7XX_PWM_CMR_MAX would avoid failing probe on 4N-entry legacy DTBs with
> non-zero leading bytes.
> 

First of all, thanks a lot for the series.

Sashiko has a point. I think something like

	ret = npcm7xx_read_cooling_levels_u32(dev, child, cnt,
					       cooling_levels,
					       num_levels);
	if (ret < 0 && ret != -EINVAL)
		return ret;

should solve the problem. WDYT ?

Thanks,
Guenter

