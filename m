Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548543;
	b=JtxNaSR8/QHZ/xlTgSKlS66a1jXoxOKb8w2FBmO8ZeHa5olku4W+nolt/pUvJqofo4NZ
	 9hhT+0ADZflBLxLzvrb79T9Fo4X+0hOYZOqAhhO8HjWEWG33Gv5h02ws2y19j1JMx42Wf
	 5GPWPzMl+fSeMtxMiAjs371YG5JGxdfRcWoDv2mIwwwBKckzuuDTRHOMbD9D1ihO9FZRy
	 O8B52/k4eq5FuRnd9OzoAqyKZ3tlyOhCaY6K7gF2wC3KqJS/ZrV3ysJgtwCq/FwCHs5ZM
	 IUQ/dmIZ47SpxeItrsx2Bg+6RjTwz4+98MlrLVE6fcvafEXhr7kE/q2EPiKAwgZvDcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548543;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=1alzqB5CfBndeCDHN7YrEKces5YIaNFVSioDRAi/VtU=;
	b=sx84Nm9uNyoKIpnxN07LT96hmiHyj8QW+G7L9VzATOknCchPzDBrOsdKzdMlxKSNWgzP
	 nIltVctOBBTNi4zbRmN+O5hjRJLXqF7pujUiMOelxt0tQvDaYzSXQwSwAdpaXqARo+OJy
	 s8LlO7XkQaXWn4+csmoBnkBEDMy5zLQ9hbEyi8ie9KXN7o7jHRy1L1pHxprCle0MfiTyF
	 ayBS0AXUVMLKfPVH49VwbI2iSUBRp+aRmMqdG+sh1RVg52POH2HpQR2BgpfrdIb9Rf3cf
	 N8Y9rz+avfwwgbFyq6MZb/3WuU+CDG7wdUNau039+qcea548fZkz+lneAnHlvah9wQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=T2EKmn5e;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AA6606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 23:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=T2EKmn5e
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id eGhxx4zqUV16IeKUJxDwyy; Thu, 17 Dec 2026 23:02:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eKUIxeYOIuGcDeKUJxIr5U; Thu, 17 Dec 2026 23:02:15 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b2469f7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=dJbJSeq-akQO74QlTewA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=1alzqB5CfBndeCDHN7YrEKces5YIaNFVSioDRAi/VtU=; b=T2EKmn5eLHpV
	9QGjq7nO262AnCbofkos0sTDAxwOvIqbHTZt+X7TFm1FV6STSgx5C7ep6Uv3BXfn0AFUs5Dq5ApxX
	R4UoXMKLlRq+zdQ0zkW9guJCsoAqI1Ysc/iAAshw60Xk819QDRQ3TgC6w7vSCEprOxGFwXQM+85bA
	xj7KrHfTWH31n76ZaAqZXO5KbYtLfV0nHYxws6m5Q3PA2Y2g4CZ0DrnncsOC2zod4gsx/Ve3+iNJD
	oGSJwRizuR3Jw62QgOuzGuadK4aLe5p0UF43qJA9AAzee0r5iXTDlcBCpy8kamN8i9VDjicoXFZuN
	v4fKYKrHOqp0NuJzVQHAOg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48896)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeKUI-000000013EI-3RTX;
	Fri, 18 Dec 2026 04:32:14 +0530
Message-ID: <89643766-5455-4e22-908a-bc632cdda136@roeck-us.net>
Date: Thu, 17 Dec 2026 15:02:14 -0800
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
Subject: Re: with_info conversions of small I2C drivers, tested on i2c-stub
 only?
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
References: <b3513b82-e8ba-45d7-9f78-dd490ac61597@roeck-us.net>
 <20261217224143.408242-1-killallthehumans@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261217224143.408242-1-killallthehumans@gmail.com>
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
X-Exim-ID: 1xeKUI-000000013EI-3RTX
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:48896
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKkJqud1I41GrH98beG1EAOIOGLeB86Ss6a3L2PEWFeL9x/2sEHkpl4YUfUVrVR2DPdmrQMxa9dLSf9m1zFjF9oy4TSbCsQoR4AoT/fvImOLPiU9GP3E
 K5HK0HCzhMtdkG78GRgGZVM3XjAz0qszMiX9my7BrcpbTGytBouE3fcQ6iVQKaq+aF6ZZDMMmIwPz07KN3TAtL8uDXg0PTO8cFP35d/OFqQ03V5Lx+sphMCo

Hi Darren,

On 12/17/26 14:41, Darren Horrocks wrote:
> On 12/17/26 14:07, Guenter Roeck wrote:
>> I have been using git@github.com:groeck/module-tests.git for similar tests,
>> and I'd definitely accept code which is tested that way.
> 
> Thanks. There was no lm73 script, so I wrote one and ran module-test.sh
> in QEMU on the old and new driver. Both pass. I'll send the lm73 patch
> shortly and can send the script too if you want it in the repo.
> 
Yes, that would be great. Or even better send a pull request.

> Two things I hit running it from a fresh clone:
> 
> - src/getval.c isn't in the repo (.gitignore has *.c), so the build
>    step fails.

It is there now. Sorry for that.

> - load_i2c_stub() greps /sys/class/i2c-dev/*/name for the stub. With
>    only one adapter grep doesn't print the file name and the bus number
>    comes out empty. grep -H fixes it.

Fixed.

> 
>> A better approach would be to convert a datasheet into markdown,
>> have an AI agent implement a qemu emulation, convert the driver,
>> and test the converted driver within qemu using test code also written
>> by AI.
> 
> I have a claude pro account, which I have avoided using for this so far.
> Given the Documentation/process/coding-assistants.rst docs and your
> comment about AI, are you happy for me to use my subscription to aid in
> these patches and setting up the test harnesses, as long as the same due
> diligence is followed as I would if I was hand writing everything?
> 

Sure. Note that qemu has an explicit Anti-AI policy; you'll have to tell
the agent that the code is for testing only.

> All code would still be reviewed and tested, as I subscribe to "whoever
> tells the AI what to do, is responsible for what it does in the same way
> they would be if they wrote it themselves".
> 
> Lastly, while the rst does not say that attribution to the AI should be
> made, do you as the maintainer require/expect/want it?
> 

Here is an example from another patch, added to the patch description:

   The patch and this changelog were drafted with an AI coding assistant
   (Claude Code); I reviewed them and ran the tests above on my board.

I'd appreciate such a comment, but it isn't mandatory. I don't usually
add one myself, so I can hardly expect others to do it.

Thanks,
Guenter

