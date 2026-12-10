Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888301;
	b=ehLnQ7b3oyJ9iIzK0OwYu5lKYQ24akgnMr1fW3pMwM2s25SPRvxn4pl5w12HcX5cLRFE
	 KDbA36XEEUgkD1tzYFV6sqdske/I490qPVmt1G80H21hsXSqMDMs0oLtsnmFOHREsXilv
	 rVGTQh61tYaYLM1UgW+Y/Z5/wM1fWU4Fh+qsAV9gYS2yZv5GPnNe09mqb8aNTg/Ir+1Yd
	 yN/PnelvUj/O8RyUOq+l10yuD5F5NZJg8EZ3zfqUVoqtNDDwFra7Hiu46UJDj3czvPtKy
	 8rI1ZAVgQm5Dg7n0106nHwK7D9KqOOyrEjkWSZ5ngj9rfwjQC05wPUuP7V6xIkcPp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888301;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=aiZ+vPdQsPcHHk+FlBcWiVYUoxjBoQua/CdMHMUd5RQ=;
	b=GACCyLGF/+hS8CVduh/cqqX21IaNHZvGGJMEtiMl8K9dcqqSqyP/3hyHiYAAbxcFVIbs
	 ySKxF2YDe7CPi45j6qz6LukteiRMsbp+Yz7cRp/XQVWuBDXsg/0iRGrHQvhsppStELdCn
	 XkMstSpidBkMZ9YNwwae0sMQYpz+T13nnkiv9uzW3waQ688OFfnWDX9fORyF1dzjpwNlq
	 zdIud5iqvsHZLdAUx/nmdmSXuizjpqS9q/rLi30ZUyW0IFwp5jtrZYlnBEUQJNg2x5fBx
	 ooDN1Y3LeGdoHA/v8vY0tos0qnzeTUbEtFYc+C+ti6fEZKASUo5H8J6abXpMyMAreEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Yq29cbQI;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE96606A32D;
	Thu, 10 Dec 2026 07:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Yq29cbQI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796888195;
	bh=aiZ+vPdQsPcHHk+FlBcWiVYUoxjBoQua/CdMHMUd5RQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:From;
	b=Yq29cbQIDb4TQoF+fYi/F8gnooRe7UdajwQoPF0VIa+K+Dd0kKKhfHvi+ESAoaKMN
	 UTDfLBk+xEDwgHdMa2qhsU0uIO/w5MONx+CTvZ8vawjMQ/YW0lg+mLWu2yIVrslF57
	 9AXQokMUMhXbEvW45irgZHLW4VyFew/i34jXaL6Q=
X-QQ-mid: zesmtpgz6t1796888192tce70ee1f
X-QQ-Originating-IP: UNYUEd3bGwpniSkB9JPVgrbUJGh17kj/9T8oX6jQ0cw=
Received: from [192.168.50.153] ( [221.232.8.29])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 10 Dec 2026 15:36:31 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 18400642800539975875
Message-ID: <3DCD681626A69AC2+ac488412-21c4-44b4-ad1b-4d6604d269a9@uniontech.com>
Date: Thu, 10 Dec 2026 15:36:30 +0800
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
Subject: Re: [PATCH v2 2/2] hwmon: (gpd-fan) Register both fans on the GPD Win
 5
To: Alexei Solcanu <alexei.solcanu@pm.me>,
 Antheas Kapenekakis <lkml@antheas.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20260926-gpd-fan-duo-auto-v2-0-0a2ea41ee3b5@pm.me>
 <20260926-gpd-fan-duo-auto-v2-2-0a2ea41ee3b5@pm.me>
 <CAGwozwG51ZAWEbhmwAfbU1RNu2QCJ-cnQhXcuKQb8e7bWKVeDQ@mail.gmail.com>
 <1BPT38hSheXA0fiDcjiUhe40l_nA8P9jiPQG4TfQCki6CMVZJr0V2DjfbEvQl1gD1UdajSdRKAlJwAVUWgODbxDTML6hk5lLxkaQeKN0e48=@pm.me>
Content-Language: en-US
From: Cryolitia PukNgae <cryolitia@uniontech.com>
In-Reply-To: <1BPT38hSheXA0fiDcjiUhe40l_nA8P9jiPQG4TfQCki6CMVZJr0V2DjfbEvQl1gD1UdajSdRKAlJwAVUWgODbxDTML6hk5lLxkaQeKN0e48=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: MDqtQ4jGWXAGI0bUoE0xDcE/9e6SvXPasTEbvluQyaEAzFuR3pJmm6bF
	DS9HuM6ZUyQmLQBUm87zd7JzgapopemXSaNMSEnylEGZ4Wn+wAO+ZFv+nEKuT0o9h6RfzK4
	so2vBmlhnIIrohezu3+Jweu8CJC1zZ5TkyVsQ3sUCklQqUOQglryhUM5A5T5NI4jm1e8JJk
	vJwfkZOrRcdVzn/hAfMx8dHRsLjHVZSNkxkas08V5m25PyXspgdCPLBWjM8jZqKjHyJ6pGl
	tO2UH+NUPKmjkpT5n1pO0dkcfRYpu1JD0ZMol2l9u3tQlEPFAiB2A3MYFxP/CzuLMNo3Ghg
	xlJH9oKFUD501yElBwVKFt1TjZ3qvsdP1DZB0OJmnw6bqXVaEhfwdXaAb/nQGJLR/9UvmpA
	vitAFSirETJxcTIdSzSKaNaIj32uSjIIHc0/kWonlhT9OP/tIKj9K6PVPWj0igbXns/2vmQ
	WqQOgGITiMCZcNYIJ9Bzswk11eky6KanHU5GBU4xKELVVOslNLRpSjfx5ac/ZDmNA0YgmI1
	22tWbriltji41w2fycnnac9FKUrYkvf4/dmzWXLMoV4OaSCR5ZTZOoNQUHC8QmQHGpxYvkc
	N0WXEYJR+oGbMbckA2FLdo2dwdDpI1y/c2lzZMtE/EwE1LLhpK7vP0LCoG6XX8Bl2pJGsDf
	O4GrWzQPAW8Qg5MPvVfmmGujz4hZtXDos/JoWZGJfVymlaazW3o99mwyPPJqQ6krS/9vqgc
	BJBa6JCfEtZQI9FdZfJWQDS8Ey6yTSTVOermpk7vyo6FEy0C1RK8Lg+yXPezk3Wn876OuA5
	ket79MvUsvXDslvRKPH6Bra7d1plQ4Q+nkX7Ea8a7G3UODmP+8N4mtIQ8CgH6b+lJbqfnM2
	cBYuvf/AKYFSrUw/5O4+P9e8dGjgJQKFwns9zIqguTk7Zt+mwGOQa8gjYrUlwA/FXx1KYxy
	+HuL5VRGl0nFjiYgA12RpU9dkcKQmTFYQCt8CjRCsib7E239FMaCvo6CPdpkMqRCTyTALW6
	go3Cn2VQ==
X-QQ-XMRINFO: OD9hHCdaPRBwDuIEX4BIm2L8WHmvdW1ZlQ==
X-QQ-RECHKSPAM: 0



在 2026/9/27 05:36, Alexei Solcanu 写道:
> On Sat, 26 Sept 2026 at 22:32, Antheas Kapenekakis <lkml@antheas.dev> wrote:
>> in my view adding all these functions is unneeded complexity. There
>> should be some simpler ternary way.
> 
> Ok, I'll inline them as ternaries in v3.
> 
>> Are you sure the correct number of fans are populated for each device
>> because of the visible entry? If yes, it is fine for this hunk. If no,
>> needs dynamic population for the struct in probe.
> 
> Yes. The hwmon core only creates the attributes for which is_visible()
> returns non-zero. On the Win 5 both channels show up and work
> independently. Loading the driver on it with gpd_fan_board=win_mini
> works as expected: only fan1_input, pwm1 and pwm1_enable are created.
> 
>> You also add a board match for win5, but doesnt the duo have two fans?
> [...]
>> Verify which duo-like devices implement two fans, it should be all of
>> them. I think Cryolitia has a Duo. Win Max 3 according to my GPD
>> contact has a duo layout. Unfortunately, I have no users so no DMI. So
>> it is at least Duo, Win Max 3, and Win5. Then make it so only these 3
>> devices (which should need no separation) report two fans and two fan
>> speeds throughout the driver.
> 
> Agreed. In v3 I'll drop the separate win5 board and give the duo board
> data two channels instead, so the Duo and the Win 5 share it.
> 
> I don't have a Win Max 3, so I can't add its DMI string, but I'll add
> the duo board data to gpd_module_drvdata, so gpd_fan_board=duo can be
> used on it until it has a DMI entry.
> 
> I only have a Win 5, so I can't verify the Duo. On the Win 5 the
> second fan's RPM is at 0x0476/0x0477. Cryolitia, could you confirm
> that the Duo uses the same register?

As I recall, when I visited the GPD office, they mentioned that the Duo
lacks an interface to read the rotational speed of the second fan.
Furthermore, the two fans are not symmetrical; the speed of the second
fan should be 70% of the speed of the first. I have just performed some
reverse engineering on the official GPD Tool, and the findings support
the first conclusion.
