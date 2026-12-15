Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371782;
	b=0R+nk6E1oECtd3VQQrrEVXCH5e78gMAORkmngSS/K2bqBY9IDWMNV4NMngvG1nyW7X2+
	 t4SnMIyYqqHQ200HkLEYJDOmS5xQRIaKOksdP53gbcy/KCtv5QpHR8ElpXLJ8eeqpjrwe
	 G0WPtRCS+AxtheLP3M/f9l2B/68GJKD2ZhJl9prsg0Uvp0C2KZlXwFTL4hQRJGk0V9LJ3
	 6/4i7EtStor7FRZP6VPIIltWcQuzJEjnkXpxMdpoi0F0LoMqUHZYVE6ehddWF1pH1g34T
	 7fVWDZauUgUa4Dd+RyauRJWu2UMdUm5B+QJgFT20p0jaS4rcjIwMDlEiBmWJKrmrwIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371782;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=hsho5ihVVHZnIVhiF65QHzOmDvoNSyjPwBzxHoZONYo=;
	b=11Wq4ipq2L10x001i+wEQJnRDfTorF2vmLEo8KLgYXZhu9g2Quo/15zWTBiUs6PE1S/a
	 KVazJ0TLxRwObrBRLlFjqjIwLVhRwMYUYyQjpENqqxxNBJXI/sEF/aUgsnL4GGElaqRiz
	 ZODWYpsi0r2OOAv3EBe0ZtMjDgK6pR44qer0YgjGLvQJ/9ew0m5ys2eHodblXxnwX4A9N
	 bHa+pvDoNncXBTiLKxoDiGMBZ6UjruzFjdzydUWVRXDUz6B/gNO0H2BRqAO/K9zA53AfI
	 CdLaaL3a31STjNFfUMt5PZ/W9hvZSBPggmbX6hQdH4GaSRXxQG8wqF0tnC0gqeBg0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=TlqjYI9I;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FCB606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 21:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=TlqjYI9I
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id dXn6xQBudOOJndaVQx88XO; Tue, 15 Dec 2026 21:56:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id daVPxgwhhl0cZdaVPxhZ5J; Tue, 15 Dec 2026 21:56:20 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b21b784
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=8k6WQxmsAAAA:8 a=B8qZ0zoFPkE0VFo9juoA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:To:Subject:MIME-Version:Date:Message-ID:Sender:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=hsho5ihVVHZnIVhiF65QHzOmDvoNSyjPwBzxHoZONYo=; b=TlqjYI9IcTp0
	B2E18cxqaQXnDDeB6/zydnExHEsDzraEItsCpd2ohks5Q/FMH5dTVvtGVMsm/VqT0RyI5zpG9tUAu
	dSOu8/1AYG4OM6VPJDRmvSCcEHMUe2/DzTcQE55hJMgv7w80O0ulJT52bLjAMdJhrD4s4a8mi8yfn
	Wm91ZEzW1zSZVGCByL8h2vbaxYlWAjkWrjB7UJQrh6Z0bQKyz+1y7jIPIDH8A85Lu4O2kxjGfs0hz
	/aBl20J3xCx/ltCQx/34XY26V6TEfU46dpgwkENhnNy4cw3VUhMxoupi9GCQuScuii59COR9jL1h9
	ty86itq+U8aAEWOn9DJhWQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:44402)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdaVO-00000003VXT-3Szz;
	Wed, 16 Dec 2026 03:26:18 +0530
Message-ID: <546732a5-13af-47a0-931d-a58b6885b898@roeck-us.net>
Date: Tue, 15 Dec 2026 13:56:17 -0800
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
Subject: Re: [PATCH v1 2/2] hwmon: (lenovo-shm-sensors) Document the NCT6692D
To: sashiko-reviews@lists.linux.dev, Jiqi Li <lijq9@lenovo.com>,
 linux-hwmon@vger.kernel.org
References: <20261215070019.32490-1-lijq9@lenovo.com>
 <20261215070019.32490-3-lijq9@lenovo.com> <sashiko-outbox-270101@kernel.org>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <sashiko-outbox-270101@kernel.org>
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
X-Exim-ID: 1xdaVO-00000003VXT-3Szz
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:44402
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPZg0Jv6nj6YQqZLBlOkAezop7zrPAcmzrdzdFMPQOz/yt9+o6REuh4Mi6ZYkFn46kEbpMfhvUumSU8LZbKeeGGvOX2Jo6uAffEYE4uasoqImN0gdNBa
 JOy2qlYtHhEotQxMT+lhpOjbJKI4yh1CMOFX8iO2zdgP3agDpkQXfubbgwxmeR/SxOiOW6Z6swECWl0U8LUNTWbhDgj0tvlJrOYf7fPWRnCuY0X+xZTHQclY

On 12/14/26 23:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] hwmon: lenovo-shm-sensors doc omits NCT6692D despite commit
>    subject
> - [Low] hwmon: lenovo-shm-sensors sysfs table lists temp[1-5]_label
>    unconditionally
> --
> 
> commit 724ce4c52b0660d1f24b32b1d0d39ec9d3139d73
> Author: Jiqi Li <lijq9@lenovo.com>
> 
> hwmon: (lenovo-shm-sensors) Document the NCT6692D
> 
> This commit adds the Lenovo ThinkStation P3 Tower (board 1064) to the
> supported systems list in lenovo-shm-sensors.rst and notes which
> temperature channels carry labels on that board.
> 
>> hwmon: (lenovo-shm-sensors) Document the NCT6692D
> 
> [Severity: Low]
> Should Documentation/hwmon/lenovo-shm-sensors.rst mention the NCT6692D?
> 
> The subject says to document the NCT6692D, which commit "hwmon:
> (lenovo-shm-sensors) Add support for the NCT6692D" added to
> lenovo_shm_chips[], but NCT6692D does not appear anywhere in the file.
> The Description section still names only the Nuvoton NCT6801D, which
> implies board 1064 uses an NCT6801D and means searches for NCT6692D in
> Documentation/ will miss this driver.
> 
>> diff --git a/Documentation/hwmon/lenovo-shm-sensors.rst b/Documentation/hwmon/lenovo-shm-sensors.rst
>> index d4534398ddaaf..917d30a6e027d 100644
>> --- a/Documentation/hwmon/lenovo-shm-sensors.rst
>> +++ b/Documentation/hwmon/lenovo-shm-sensors.rst
> 
> [ ... ]
> 
>> @@ -27,7 +28,9 @@ than by the controller, and therefore differs between machines. The
>>   driver selects a layout by DMI and then checks that the candidate window
>>   holds plausible sensor data before exposing it, so a machine whose
>>   firmware lays the window out differently reports no sensors rather than
>> -incorrect ones.
>> +incorrect ones. On the 1064 board the offsets are the same; its firmware
>> +describes the CPU, PCH and system temperatures, so those channels carry
>> +labels there, while the remaining ones and the fan headers do not.
>>   
>>   Sysfs interface
>>   ---------------
> 
> [Severity: Low]
> Should temp[1-5]_label in the Sysfs interface table below also be
> qualified as conditional on the layout?
> 
> On board 1064, lenovo_shm_temps_p3twr_g1[] leaves two temperature
> channels with NULL labels and lenovo_shm_is_visible() omits the
> corresponding sysfs attributes.  The table currently qualifies
> fan[1-10]_label as "Fan label, when the layout names it." while still
> listing temp[1-5]_label unconditionally as "Temperature label.".
> 
Please make the changes suggested by Sashiko (in both patches).

Thanks,
Guenter

