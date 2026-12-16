Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464060;
	b=m/CPlGicS1IqyAUvRr9vNHrZkJ/FGs6Cp5OoAasB7ExHQOIV0Om4bWjXOJxrF7sXFeBC
	 /SqjdlYhvEtEF8Y2MNaxEsIaENtwYKmGAvf4/KgGcRLVvSYney0cv6jmoy9pfDiJkOPkD
	 EfUzkHa9YMqFz8/xgfHZX9z0dNZd6q7BXozoeK5Gam1u7lrkcVR2ouFpZiPN1ztUyOW1M
	 SrzeZh2J0dGKsgVaLsRRZn7/Hwxzqpox05H24oTP616N4L/U0/PJYGJg/xdsUbxC43Rhr
	 PTIEm+x+UP9BmWZB4JWVyZVo7lyoLJgx8t1gUCYQ97ElwGns2m2ZJOoslwhrjhof+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464060;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=xf44KwiSEiHLpN5V4ArL2/XavItOdOYUZecUWf6zEpA=;
	b=ZcVXtzwPEcyAyYPFP1jhRwB7lBmqgtkCncV0MyXD5KAC3cZK5xwXlnRFZ93xF9V1/F2G
	 pa4OgEmA4r67gWR/RzD1aJtLN8rJQu6HH6yhnmKfOlbH8KlWuef8zISCWkgKmv8FTb+7Q
	 aZfKeCpZvlupsfSsp+5xVLy/+Yy9HVz72imCuDDu4VCoK2iyClkeiNoMQoA5FGtqOEHxH
	 5jagGuidKfka6yVWvMdTUqbGkGRcAkPYS+SrtRf0SPkShzMZoHLz95vnPNTGzrd5q7+Hu
	 ltf9g99iK5hRm7IJcyXONIy9Rjrgll7613Ke70LhNFC6VJT/FqYWoVNd/fLT+OzO/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=c2KI4J3N;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CEF606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=c2KI4J3N
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id dtIJxybi74vCDdyVhxNEO4; Wed, 16 Dec 2026 23:34:13 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dyVgxdgBQDPUgdyVhx9Ea6; Wed, 16 Dec 2026 23:34:13 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b231ff5
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=axwhfqO5_iA1eLSIMVcA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=xf44KwiSEiHLpN5V4ArL2/XavItOdOYUZecUWf6zEpA=; b=c2KI4J3NidVZ
	wmsCTp7XUQ9lLbFDtUo545LL8vYvfFatSb6va4IIfTs/ZYb4Fni0VFh/Ta0VDGzYGHkND8EPBuL6+
	+iUvBwaFR/YDQnHc0uYRvjH75RdyTq6DdpUuobas4gStZkTXh4uvODtmrPcPEDoQTdsUHwkgkiCe3
	lCbJcW5FAd+4XK9AQwCQiT7qLJSBuBT6+zM33Um0wEireoM2lxim74rAEjG4GY5pg23JG9ioNW3VA
	8unSm95OotPeKBFdudijl3sBVsSVGNl5hi1aBIeeP2MJrlrvb5mJva4OAOVzjJCLiUnMV9NOcm/bj
	Bov+9IgdfkaRMMQlNmjiMQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56802)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdyVg-00000002Tw8-1YLH;
	Thu, 17 Dec 2026 05:04:12 +0530
Message-ID: <d44fc716-1c9e-4e19-a9a6-da8783e3f5ec@roeck-us.net>
Date: Wed, 16 Dec 2026 15:34:11 -0800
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
Subject: Re: [PATCH 0/3] hwmon: (nct6683) Convert to
 hwmon_device_register_with_info()
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
References: <20261216203352.18448-1-killallthehumans@gmail.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261216203352.18448-1-killallthehumans@gmail.com>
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
X-Exim-ID: 1xdyVg-00000002Tw8-1YLH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56802
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIah3U9vYxOIkSN5gx3cy6qqvju5hz8qm3J1JdizObFytQEcPOaxdXKziWnRvCh4/W2sqrsEJC/FLbQtYitJLwAPD/Og7yOSJBPNjKtO8DLwJEWmYNrA
 6tk43kzMBNox26OTHvaZgeZ0ShWbeffrPKQBeRy5xntiVNMA/p2I8YYk8GSlYeISmK2u0qC/W7ZfLYntdavw+KSgWhpx0zIiEj2ABKy38rKGoebarkplw/6P

Hi Darren,

On 12/16/26 12:33, Darren Horrocks wrote:
> nct6683 still creates its sysfs attributes from its own templates and
> registers them with hwmon_device_register_with_groups(). This series
> converts it to the hwmon_device_register_with_info() API.
> 
> Patch 1 converts the voltage, fan and temperature attributes, as well as
> beep_enable and intrusion0_alarm. The number of channels is only known
> at runtime, so their channel information is allocated in probe.
> 
> Patch 2 converts pwmN, pwmN_enable and pwmN_auto_channels_temp. Only the
> fan curve points and the step times of the NCT6687D-R, which have no
> hwmon core equivalent, remain in an extra attribute group, so the
> single-index sensor templates are dropped.
> 
> Patch 3 drops the driver's update_lock, which is redundant now that the
> hwmon core serializes the attribute callbacks. The attributes in the
> extra group and the suspend and resume callbacks use hwmon_lock()
> instead.
> 
> The attribute names, permissions and values do not change, with one
> exception: since the hwmon core parses written values with kstrtol(),
> writing a value above LONG_MAX to beep_enable, intrusion0_alarm, pwmN or
> pwmN_enable now fails with -ERANGE instead of -EINVAL.
> 
> The visibility rules for Intel and Mitac boards are unchanged, but I
> have no such hardware, so those paths were only checked by reading the
> code.
> 
> Tested on: MSI B550 TOMAHAWK (NCT6687D, EC firmware 1.0 build 05/07/20),
> comparing all attributes, permissions and write results before and after
> the series, across suspend and resume, and controlling the fans with
> CoolerControl.
> 
> The series applies on top of v2 of "hwmon: (nct6683) Add fan control for MSI
> boards with NCT6687D" https://lore.kernel.org/linux-hwmon/20261216142923.438942-1-killallthehumans@gmail.com/
> 
> Darren Horrocks (3):
>    hwmon: (nct6683) Convert to hwmon_device_register_with_info()
>    hwmon: (nct6683) Register pwm attributes through the hwmon core
>    hwmon: (nct6683) Rely on the hwmon core for locking
> 
>   drivers/hwmon/nct6683.c | 997 ++++++++++++++++++----------------------
>   1 file changed, 456 insertions(+), 541 deletions(-)
> 
This is just great - thanks a lot for the effort!

It is too late and too complex to make it into 7.5, but I would like
to queue this up for 7.6 immediately after the commit window closes.
Please have a look at the two minor issues reported by Sashiko - those
will need to be addressed.

Thanks,
Guenter

