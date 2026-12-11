Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999506;
	b=itYUFtiXbA+p9SysBElW9QyRSo2iCmZfbEBQdwarSq31oyB4fKJ23cpo9sUTPx+0QNay
	 AJUMT6s8w7QyKS/HZiQPiqRpGi3kX4BIWdQ+pxfvZJdsGQlCf2zYEWkhjDxSU+fMKANjO
	 S++Nf3EowH1zrdqT4BLKRz/r6z4MyqoF80SbOLS4wHTV81kjrkQSkPWkhHKplVKof1uy9
	 0EkYNug/6g/cu9xARGGP0RpGv9rT7iFuFu+LvKToIeSD9T8G8B6LQZDniFVyjmI/WQwor
	 La+LJuRCoxJVBpuZeH3igdYZAllWx5ciOG/JQev4wSXZix43UveeT5pigxkGZJ+/bQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999506;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=31beIg4OkmLRCPaQe6echI49vbde3gae+I/4GjDbfvU=;
	b=YxccTw4xWZ6ZsR0HxVLLVLSBofnV4VmKJQd/eqbye+7QT01s+aB7Bfqomg2ORiXiL/ib
	 DqNe4KaAAlcd5ZOKVGYtJ6mHj4DnNO0wL26UdhfINmkYknDcncJeFEA5cr9lBc/D8RfJZ
	 UgKpbIbjHbe8qMKYcOkxS6XIHAtvS7Deim7jpOY5p88OCHHcZ1XAU3lM4qPUAYCh88t46
	 FDGEk95lal9VaJTGbdVD3CgFwPrp40q2mG78LUar+vh0BNBjFlgLfnsIEy4cSZZ43UcmK
	 nE7s8DQwaSMy7yMTBooBfgGZJapSz6XcsLS3O979nqj/eaHYx/8JD5kihoEGb7fTzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1IgFy2Ox;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2EF606A325
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2EF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1IgFy2Ox
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id bjN3xwFfwOOJnc1ezxcjCS; Fri, 11 Dec 2026 14:31:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1eyxF9oluGcDc1ezxGBpd; Fri, 11 Dec 2026 14:31:45 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b1c0951
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=KrGXPzT_9_ydQCK5TTIA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=31beIg4OkmLRCPaQe6echI49vbde3gae+I/4GjDbfvU=; b=1IgFy2OxzRbWzqadNRqHPGnN1h
	LOGJvIuHQG8u5tsFG0pBunBGLSH0IFdezG5sI7N92uTUijzExJLu4UNzy7ru2jUc5MBDv9rBMkHed
	JaK+PsfiWerqFJhm2cbbHpkN7uDTE6C9nNaiQEuEbZdehkIaRTP5vn7whEpZDa4clA093UV7nqgHn
	B5lD33ipblHk3kqjBRx/XLYXvMfkqX+2ZJo2Q5XU3zHBW0UdB0pfE49VcXfRM+0JT6VJdzVq2kVmm
	Klx1wioNbBzfu26HSPi1307fFJP7NQEA09siv+9fZ1HAqgilwkpjUqDVdoDTh9QXYP1MQbaZuZF3S
	jMEYS+Wg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58248 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1ey-00000001adA-25JC;
	Fri, 11 Dec 2026 20:01:44 +0530
Date: Fri, 11 Dec 2026 06:31:43 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>, linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan
 control attributes
Message-ID: <cb0e2d63-ac9e-4187-9166-d1fe69953973@roeck-us.net>
References: <20261211042431.787217-1-rosenp@gmail.com>
 <20261211042431.787217-3-rosenp@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211042431.787217-3-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1ey-00000001adA-25JC
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58248
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 60
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAkWHYWKRmoQs9GyCQkKr6T9+pgR2XmeCZioiy48ggT42ggp08W1d369HJ6cukJPvJKEomWrrGdWWWJAzHOS0ubOZGu7DQH3L7PCW+5alvNGHYcjzFVw
 ckxmfxL9rDVfCVzJMwWXNbO64G9be8iChv8fdUD3gFtdITXcaD41JhGqNEYXzNaVtA28hNKBQIlqQRxIyNgABcFJlrUR9gx1hYlWljVS0TrzY7THtGfVXJyw

On Thu, Dec 10, 2026 at 08:24:31PM -0800, Rosen Penev wrote:
> The automatic fan control attributes of pwm4 to pwm6 have two bugs:
> 
> - The auto_point1_temp_hyst and auto_point{1,2,3}_temp attributes all
>   pass channel index 2, so they read and write the trip points of pwm3
>   instead of their own. Writing pwm4_auto_point2_temp changes the fan
>   curve of pwm3, and the pwm4 to pwm6 curves can't be read or changed.
> 
> - pwm4 to pwm6 have no auto_point4_temp attribute, but
>   it87_auto_pwm_is_visible() maps their attributes as if they had one.
>   pwmN_auto_start ends up on the auto_point4_temp slot, which is hidden
>   on chips with the newer automatic fan control, so pwm4_auto_start to
>   pwm6_auto_start never show up there.
> 
> Use the right channel index, and skip the missing auto_point4_temp
> slot when mapping the pwm4 to pwm6 attributes.
> 
> Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
