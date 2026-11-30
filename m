Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013132;
	b=v0pbuksB6LkWXwtCP5KNaW2HhUmMFQbmQ20OYs/l+Iw1SctpUqTJfZmXCF04Ub874tIK
	 vFl25sPB/h05kD41CkQriBeEltOhvxcmrM44Eq1MNXE+Er7tf1C89sobMQFZCBnuAuVsE
	 xS+BjZFQoAap3HFgnPqXbFdv4FgBX+1680kJhDdk6Mbt31RWJ3aYmYhPDNfateZWKvq0w
	 P/C1Ft5MvqKLwJGB6MUYaEhG3FselxzZHoksnX9L2u4B1Rj/tCteKgA7l8dicHaTxDkld
	 0mSXelHsJm79axCFCq4+/dSYsKj367/tI6zuJmr9ySxH/hFpAfwFNKwWmzo2ywDguPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013132;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=cRK399AnUjErbtjyPNe7MR8V5llGRltkJkCr6xkPaNM=;
	b=Z5tHilVqOG48t0wOht6O7ZDNukQjO0LFmp7/7i3ecwLVTO4dKFfpecOOnq6/gQrtXlSQ
	 D10HiapvjGDHba1wDL8YzUV8kiQICXa7sdPT6og5IhpBIvltOx/VrJHuhU5BjHqmBiom4
	 8HhfLVPHdvL+ZaNMWyi4+SEu0kz7uXhkYmlVb4bZMLEMcbdZf+x5DuVBBI/HFySC7qv38
	 VXp7fWWjRNclNybKjEjnL7XU2CDBsNI0NkThd4qZgSduT2sTMO36CTFguiwpZuuuoT4nK
	 bCdTxA4fYHD1aGm1xRr5yW6B+FAQyzW6KbI2Emc2a+FWd34tJqFkjC6s3+UgV0O2fhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rr92QJWA;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A380606A687
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 04:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A380606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Rr92QJWA
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id Xo2SxoIr6OOJnXt3dxx7EW; Mon, 30 Nov 2026 04:32:05 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Xt3cxTo7Dxmi7Xt3cxeCsS; Mon, 30 Nov 2026 04:32:05 +0000
X-Authority-Analysis: v=2.4 cv=KuFN2XWN c=1 sm=1 tr=0 ts=6b0cfc45
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=l0hiEBf7AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=iQ7CCqst5iZPApxGOY8A:9 a=QEXdDO2ut3YA:10
 a=ynCB8LqupOr-u-Kv-6Up:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=cRK399AnUjErbtjyPNe7MR8V5llGRltkJkCr6xkPaNM=; b=Rr92QJWAjV3k
	cJmk39xlVfyTLy6k3NWluHg6eh1PpLGbVd1Y+ejIhK4cIoLoNqDvrt+dUue4JdleBS+0eYgaizytz
	v3o9rNon6LlfftbMatrBupfMVFE55O+OOofYMMGuKn0isA34lLM3GmjsWgYXJ5iRVf++bYBLYo/hb
	wJ5p35h3KzmZ8DMJ0jZtTtbdXK0bjmO+IUearDVyREFrYBP+UU7Kqxp0WEcbVcZexmp/GeIM6yxJr
	rXaAvGQh52QjIkuLxS10C4rB311yo2hd2+fjQ+Csp+mGq3pnL/iJl9IM59sEI/wK5820xgB8ix2B/
	CfsOYOzgDhVS275dp6ADCA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60116)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xXt3Z-00000001dxh-1Xhw;
	Mon, 30 Nov 2026 10:02:01 +0530
Message-ID: <5f8a702d-34f5-4a92-aa1e-52d1be970ace@roeck-us.net>
Date: Sun, 29 Nov 2026 20:31:58 -0800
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
Subject: Re: [PATCH 2/2] hwmon: (pmbus/rtq2886b) Add driver for Richtek
 RTQ2886B
To: cy_huang@richtek.com, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
 Sanman Pradhan <psanman@juniper.net>,
 Ashish Yadav <ashish.yadav@infineon.com>,
 Matti Vaittinen <mazziesaccount@gmail.com>, Colin Huang
 <u8813345@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>,
 Ziming Zhu <ziming.zhu@silergycorp.com>,
 Carlos Jones Jr <carlosjr.jones@analog.com>,
 Wensheng Wang <wenswang@yeah.net>, Charles Hsu <hsu.yungteng@gmail.com>,
 Brian Chiang <chiang.brian@inventec.com>, oliver_tai@richtek.com,
 lucas_tsai@richtek.com, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796005535.git.cy_huang@richtek.com>
 <a38945fe8ff955a9585b273f2a5a8f0b52c001d0.1796005535.git.cy_huang@richtek.com>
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
In-Reply-To: <a38945fe8ff955a9585b273f2a5a8f0b52c001d0.1796005535.git.cy_huang@richtek.com>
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
X-Exim-ID: 1xXt3Z-00000001dxh-1Xhw
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:60116
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCjnok6M5cDtO8g9530OXyxJChVLKgJEq3sihNs+Zoe4Tkj08Rz9UrzUHh/qYDtRf1nZQC8PeSmYj5LOHTp8910scfxwNdIlHGweISYhSPTUgyVxabRb
 +GGRCq6irUPLQGrwh5viUbMupYSqKC+OU7CGYRR8zNz7kOUi9ZbFlkfGkaxSjDyc56+u3oVjg3LVXqSscTr05/08qR4862GZdXjSyH0ZxQq4AqQqyN/8pVaR

On 11/29/26 19:01, cy_huang@richtek.com wrote:
> From: ChiYuan Huang <cy_huang@richtek.com>
> 
> Add a PMBus driver for the Richtek RTQ2886B single-output
> synchronous buck regulator.
> 
> The RTQ2880B and RTQ2882B are register-compatible derivatives of
> the RTQ2886B and are supported by the same driver.
> 
> Signed-off-by: ChiYuan Huang <cy_huang@richtek.com>
> ---
>   Documentation/hwmon/index.rst    |   1 +
>   Documentation/hwmon/rtq2886b.rst |  54 ++++++++++++++
>   MAINTAINERS                      |   8 +++
>   drivers/hwmon/pmbus/Kconfig      |  19 +++++
>   drivers/hwmon/pmbus/Makefile     |   1 +
>   drivers/hwmon/pmbus/rtq2886b.c   | 117 +++++++++++++++++++++++++++++++
>   6 files changed, 200 insertions(+)
>   create mode 100644 Documentation/hwmon/rtq2886b.rst
>   create mode 100644 drivers/hwmon/pmbus/rtq2886b.c
> 
> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
> index 199ca79621e9..ca8f30a48695 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst
> @@ -240,6 +240,7 @@ Hardware Monitoring Kernel Drivers
>      q54sj108a2
>      qnap-mcu-hwmon
>      raspberrypi-hwmon
> +   rtq2886b
>      sbrmi
>      sbtsi_temp
>      sch5627
> diff --git a/Documentation/hwmon/rtq2886b.rst b/Documentation/hwmon/rtq2886b.rst
> new file mode 100644
> index 000000000000..91e65e346376
> --- /dev/null
> +++ b/Documentation/hwmon/rtq2886b.rst
> @@ -0,0 +1,54 @@
> +.. SPDX-License-Identifier: GPL-2.0-only
> +
> +====================================
> +Kernel driver rtq2886b
> +====================================
> +
> +Supported chips:
> +  * Richtek RTQ2886B
> +  * Richtek RTQ2882B
> +  * Richtek RTQ2880B
> +

Are there only "B" variants ? No RTQ2886A or chips without trailing letter ?

> +    Prefix: 'rtq2886b'
> +
> +    Addresses scanned: -
> +
> +Author: ChiYuan Huang <cy_huang@richtek.com>
> +
> +Description
> +-----------
> +
> +The RTQ2886B is a single-output synchronous buck regulator with a PMBus
> +interface. It exposes voltage, current, power, and temperature telemetry through
> +the standard PMBus hwmon interface.
> +
> +The primary difference among the devices in this series is their maximum load
> +current capability. The RTQ2880B, RTQ2882B, and RTQ2886B support maximum load
> +currents of 20 A, 16 A, and 8 A, respectively.
> +
> +Sysfs entries
> +-------------
> +
> +======================= =======================================================
> +curr1_crit		Critical output current limit
> +curr1_crit_alarm	Output current critical alarm
> +curr1_input		Measured output current
> +curr1_label		"iout1"
> +
> +in1_alarm		Input voltage alarm
> +in1_input		Measured input voltage
> +in1_label		"vin"
> +
> +in2_alarm		Output voltage alarm
> +in2_input		Measured output voltage
> +in2_label		"vout1"
> +in2_rated_max           Maximum rated output voltage
> +in2_rated_min           Minimum rated output voltage
> +
> +power1_input		Measured output power
> +power1_label		"pout1"
> +
> +temp1_alarm             Temperature alarm
> +temp1_input		Measured chip temperature
> +======================= =======================================================
> +
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..0bc9ee8c2b9d 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -24074,6 +24074,14 @@ F:	include/linux/rhashtable.h
>   F:	lib/rhashtable.c
>   F:	lib/test_rhashtable.c
>   
> +RICHTEK RTQ2886B HARDWARE MONITOR DRIVER
> +M:	ChiYuan Huang <cy_huang@richtek.com>
> +L:	linux-hwmon@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
> +F:	Documentation/hwmon/rtq2886b.rst
> +F:	drivers/hwmon/pmbus/rtq2886b.c
> +
>   RICOH R5C592 MEMORYSTICK DRIVER
>   M:	Maxim Levitsky <maximlevitsky@gmail.com>
>   S:	Maintained
> diff --git a/drivers/hwmon/pmbus/Kconfig b/drivers/hwmon/pmbus/Kconfig
> index fd6641316454..876e389a7ec9 100644
> --- a/drivers/hwmon/pmbus/Kconfig
> +++ b/drivers/hwmon/pmbus/Kconfig
> @@ -728,6 +728,25 @@ config SENSORS_Q54SJ108A2
>   	  This driver can also be built as a module. If so, the module will
>   	  be called q54sj108a2.
>   
> +config SENSORS_RTQ2886B
> +	tristate "Richtek RTQ2886B"
> +	help
> +	  If you say yes here, you get hardware monitoring support for the
> +	  Richtek RTQ2886B and compatible PMBus regulators.
> +
> +	  This driver can also be built as a module. If so, the module will
> +	  be called rtq2886b.
> +
> +config SENSORS_RTQ2886B_REGULATOR
> +	bool "Regulator support for Richtek RTQ2886B and compatible devices"
> +	depends on SENSORS_RTQ2886B && REGULATOR
> +	help
> +	  If you say yes here, the driver registers a regulator device for
> +	  the Richtek RTQ2886B through the PMBus regulator framework.
> +
> +	  This allows the regulator output to be controlled through the
> +	  regulator subsystem.
> +
>   config SENSORS_STEF48H28
>   	tristate "ST STEF48H28"
>   	help
> diff --git a/drivers/hwmon/pmbus/Makefile b/drivers/hwmon/pmbus/Makefile
> index b67ec382328e..88fbde32f212 100644
> --- a/drivers/hwmon/pmbus/Makefile
> +++ b/drivers/hwmon/pmbus/Makefile
> @@ -67,6 +67,7 @@ obj-$(CONFIG_SENSORS_PLI1209BC)	+= pli1209bc.o
>   obj-$(CONFIG_SENSORS_PM6764TR)	+= pm6764tr.o
>   obj-$(CONFIG_SENSORS_PXE1610)	+= pxe1610.o
>   obj-$(CONFIG_SENSORS_Q54SJ108A2)	+= q54sj108a2.o
> +obj-$(CONFIG_SENSORS_RTQ2886B)	+= rtq2886b.o
>   obj-$(CONFIG_SENSORS_STEF48H28)	+= stef48h28.o
>   obj-$(CONFIG_SENSORS_SQ24860)	+= sq24860.o
>   obj-$(CONFIG_SENSORS_STPDDC60)	+= stpddc60.o
> diff --git a/drivers/hwmon/pmbus/rtq2886b.c b/drivers/hwmon/pmbus/rtq2886b.c
> new file mode 100644
> index 000000000000..f197cbac4d97
> --- /dev/null
> +++ b/drivers/hwmon/pmbus/rtq2886b.c
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Hardware monitoring driver for Richtek RTQ2886B
> + *
> + * Copyright (C) 2026 Richtek Technology Corp.
> + */
> +
> +#include <linux/errno.h>
> +#include <linux/i2c.h>
> +#include <linux/kernel.h>
> +#include <linux/module.h>
> +#include "pmbus.h"
> +
> +#define RTQ2886B_PMBUS_VOUT_MIN	0x2B
> +#define RTQ2886B_ONOFF_DEFAULT	0x1E
> +#define RTQ2886B_N_VOLTS	65535
> +#define RTQ2886B_STEP_UV	(1000000 / 1024)
> +#define RICHTEK_MFR_ID		"RT"
> +#define RICHTEK_MFR_ID_LEN	(sizeof(RICHTEK_MFR_ID) - 1)
> +
> +#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
> +static const struct regulator_desc rtq2886b_reg_desc[] = {
> +	PMBUS_REGULATOR_STEP_ONE("regulator", RTQ2886B_N_VOLTS, RTQ2886B_STEP_UV, 0),
> +};
> +#endif
> +
> +static int rtq2886b_read_word_data(struct i2c_client *i2c, int page, int phase, int reg)
> +{
> +	switch (reg) {
> +	case PMBUS_MFR_VOUT_MIN:
> +		return pmbus_read_word_data(i2c, page, phase, RTQ2886B_PMBUS_VOUT_MIN);
> +	case PMBUS_MFR_VOUT_MAX:
> +		return pmbus_read_word_data(i2c, page, phase, PMBUS_VOUT_MAX);
> +	default:
> +		return -ENODATA;
> +	}
> +}
> +
> +static int rtq2886b_identify(struct i2c_client *i2c, struct pmbus_driver_info *info)
> +{
> +	/*
> +	 * The device powers up with PMBUS_ON_OFF_CONFIG configured for
> +	 * hardware control. Configure it for PMBus-controlled operation
> +	 * to allow regulator output enable/disable management.
> +	 */
> +	return pmbus_write_byte_data(i2c, 0, PMBUS_ON_OFF_CONFIG, RTQ2886B_ONOFF_DEFAULT);

As the function name suggests, the identify function is supposed
to _identify_ a chip, not to configure it.

Please move this code into the probe function, or alternatively
rename the function to rtq2886b_configure() or similar and call
it from the probe function.

> +}
> +
> +static const struct pmbus_driver_info rtq2886b_info = {
> +	.pages = 1,
> +	.format[PSC_VOLTAGE_IN] = linear,
> +	.format[PSC_VOLTAGE_OUT] = linear,
> +	.format[PSC_CURRENT_OUT] = linear,
> +	.format[PSC_POWER] = linear,
> +	.format[PSC_TEMPERATURE] = linear,
> +	.func[0] = PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_HAVE_POUT |
> +		   PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_VOUT | PMBUS_HAVE_STATUS_IOUT |
> +		   PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_STATUS_TEMP,
> +	.read_word_data = rtq2886b_read_word_data,
> +	.identify = rtq2886b_identify,
> +#if IS_ENABLED(CONFIG_SENSORS_RTQ2886B_REGULATOR)
> +	.num_regulators = ARRAY_SIZE(rtq2886b_reg_desc),
> +	.reg_desc = rtq2886b_reg_desc,
> +#endif
> +	.have_pmbus_revision = true,
> +	.pmbus_revision = PMBUS_REV_14,
> +};
> +
> +static int rtq2886b_probe(struct i2c_client *i2c)
> +{
> +	u8 buf[I2C_SMBUS_BLOCK_MAX + 1] = {};
> +	struct device *dev = &i2c->dev;
> +	struct pmbus_driver_info *info;
> +	int ret;
> +
> +	ret = pmbus_read_smbus_i2c_block_data(i2c, PMBUS_MFR_ID, buf);
> +	if (ret < 0)
> +		return dev_err_probe(dev, ret, "Failed to read MFR_ID\n");
> +
> +	buf[ret] = '\0';
> +
> +	if (ret != RICHTEK_MFR_ID_LEN || strncmp(buf, RICHTEK_MFR_ID, RICHTEK_MFR_ID_LEN))
> +		return dev_err_probe(dev, -ENODEV, "Expected MFR_ID 'RT', got %s\n", buf);

'%*pE' or similar instead of '%s' might be safer here since it is not known if the
manufacturer ID is printable, and it would avoid the need to add the '\0' string
terminator.

Either case, just checking the manufacturer ID is an exceptionally weak validation.
If there is no means to check the device ID, you might as well drop it.

> +
> +	info = devm_kmemdup(dev, &rtq2886b_info, sizeof(*info), GFP_KERNEL);
> +	if (!info)
> +		return -ENOMEM;

rtq2886b_info is not modified, so I don't immediately see why it would be necessary
to copy rtq2886b_info.

> +
> +	return pmbus_do_probe(i2c, info);
> +}
> +
> +static const struct i2c_device_id rtq2886b_id[] = {
> +	{ "rtq2886b" },

	.name = "rtq2886b"

as suggested by Sashiko, please.

Thanks,
Guenter

> +	{ }
> +};
> +MODULE_DEVICE_TABLE(i2c, rtq2886b_id);
> +
> +static const struct of_device_id rtq2886b_of_match[] = {
> +	{ .compatible = "richtek,rtq2886b" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, rtq2886b_of_match);
> +
> +static struct i2c_driver rtq2886b_driver = {
> +	.driver = {
> +		.name = "rtq2886b",
> +		.of_match_table = rtq2886b_of_match,
> +	},
> +	.probe = rtq2886b_probe,
> +	.id_table = rtq2886b_id,
> +};
> +module_i2c_driver(rtq2886b_driver);
> +
> +MODULE_AUTHOR("ChiYuan Huang <cy_huang@richtek.com>");
> +MODULE_DESCRIPTION("PMBus driver for Richtek RTQ2886B");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("PMBUS");

