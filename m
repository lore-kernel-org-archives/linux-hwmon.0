Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003317;
	b=3ku5uUELeLhzTgwIHGq3oi0wF5CIWD6Wytzo/nAI1IJ+R+vJVF+a16i+AAa2GRplawZB
	 iafvHIqm1OYWhtff9puUMr5BltpFCtirHLFF3nKiGkYUr7tjr9LTMI/hkWmp80G20XuYZ
	 V2XxcYs4uFNNd0qrAxoRrKkg8nKxBXlTXy/KDqgHkDjVFXPpDafXe2+i2bV6LLbFy85gT
	 MPdpF/ciCKqfuF4BhGfFudbgBfPL7tfye0Hruh4hwPJzTkcB+XoZoyLgp9swDgMSYbPsU
	 +Q2gIZ8NL006QUYqJSXdGv68VBIfJ5koo2Xwz8ggN8p7irLwrWwZEKQtAri09UOvRPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003317;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=uLdbF7+P7Ux1oohTRMxXVbcv9cjPf+xc55OJ8p3+32Q=;
	b=Y9Mq/kPqkN9CECTlrYEkF/JLgxndULXhmX516AJudf7sSBSSyoIfqgijUag7hgwNa1tu
	 l8gW7UqIBA45cgn3ekcYpJMO/PB8PEo0Vr1F28wxO77NKshd46FLyDQ3Kvu36YDnJ/PFB
	 +HiuMkwQA+SdNcuTGIl2P3GMnE66+YIWZqgAR6pVv1V1fVpD/VRt/h2Gaya+iJPTC3fh6
	 4mhljTTVbBNNKQeQPNBy4ILdfZH4jwHWlxC9sZdw2NEWrmVmICJBIuKnxhB+0Rtmd6Ugo
	 Wmsv73g9KJshOXxy0RTqKw4kVpXc2P76qOYpiPWmdJmWa6TI4/b4yhz8FGw/vegOCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Q8IUI1CP;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3056E606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 15:35:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3056E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Q8IUI1CP
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id c1FRxX6aSV16Ic2eSxNEAW; Fri, 11 Dec 2026 15:35:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c2eRx8zIAZHbuc2eRx3HA8; Fri, 11 Dec 2026 15:35:16 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1c1834
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=sq6MWXD_C0Hd_pBMudwA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=uLdbF7+P7Ux1oohTRMxXVbcv9cjPf+xc55OJ8p3+32Q=; b=Q8IUI1CPDA1g
	eqXc9r1x5enp0Y0uKPaJFM4YIgV324tOj6zD9fH1OSjIW4aQcvvUWix8C3bvKZ9UdN+IPDLH6LTCW
	+Vkm0EQABT0X2Ganmq5p5yute6dS1GMl2yibuxww1XRt1AbwjANsIGknSRcRw2p+3OOIcaj9nHVGN
	V6VJrPSETAQkzGFWYrim06IGCs0AT+5YBj9cVf+2PmzlXQoStF/K2O8jpe/aqmIaHRJknvbUwmk07
	3QiO0vtNngquO+06xoe3ELAlPcxYc2glxRhGQOGRCJ9QhH0zIg0M3npdxUDDQ8wB19jB94azzJNTK
	fg/TjZ+ddH26FNrshceTEw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51798)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc2eR-00000002Atj-1Pys;
	Fri, 11 Dec 2026 21:05:15 +0530
Message-ID: <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net>
Date: Fri, 11 Dec 2026 07:35:14 -0800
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
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: Dave Hansen <dave.hansen@intel.com>, Aveline Noir <jm5905938@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
 <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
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
In-Reply-To: <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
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
X-Exim-ID: 1xc2eR-00000002Atj-1Pys
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:51798
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIhv7WODFrDfIugcRaB7QHVXksFnh9EDn0iovWZNn+bugyULbo6XTgirCdOcrJn4vAVzggItBOhM3mUMf96eDxJNaCdk+F83MqiUvpJK6QZ0OCHSEmtT
 5e5NZBmdq9qxFae2XlVJSNGsKuAiJohQ2sz35ml779PVG2FEVpZvntOlqDIT5REO53UyN3FEnuu4F00CIZMJbWERiU9P8VSbKql4ATNuJbF82k2lrtAyCnrt

Hi Dave,

On 12/11/26 07:18, Dave Hansen wrote:
> On 12/11/26 06:08, Guenter Roeck wrote:
>> On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
>>> The coretemp driver is orphaned. I'd like to volunteer to maintain it
>>> and share the workload with the hwmon maintainers.
>>>
>>> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
>> Sure, why not. Applied.
>>
>> Asaf, if you would like to add yourself as maintainer as well,
>> please feel free to do so.
> 
> Not my subsystem, but I was cc'd on this, so I'll offer my opinion.
> 
> Aveline, it's great you're contributing and volunteering. We as
> maintainers need *lots* of help from other humans these days. But the
> way I'd ideally like this to happen is to see a record of contributions
> over months or years _followed_ by recognition in the MAINTAINERS file.
> 
> A quick git log shows a single contribution from you to the area:
> 
> 	 coretemp.c |    9 +++++----
> 	 1 file changed, 5 insertions(+), 4 deletions(-)
> 
> 	commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
> 	Author: Aveline Noir <jm5905938@gmail.com>
> 	Date:   Sat Dec 5 17:12:43 2026 +1100
> 
> 	    hwmon: (coretemp) Fix missing sensors with uneven core...
> 
> This is a good start, but timed a bit early for a "M:" entry. Maybe
> starting as a reviewer would be more appropriate.

In general I would agree, but I am starved. At this point I am willing
to accept the risk of adding sub-maintainers early and monitoring them
closely over having to deal with the entire subsystem myself. In a perfect
world, someone from Intel would maintain this driver. They don't, so I'll
take what I can get.

Thanks,
Guenter

