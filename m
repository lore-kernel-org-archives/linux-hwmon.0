Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488262;
	b=BtXj6oppENEmmuvoPY+E7pdHvIT5zz9siegL+tlE4IdA/bQwaytlvFot7vBEaoTCfX5W
	 bVKCkD/zfkDm8hsV5B9DSXjieUWaMtGvwcN8Sr3/XSv8QkRVncSr5N72vu4nMeLpigihq
	 802bZNJelVcqhyPlYkrU6HEsbEWFpfJl/p2Opl9LcCXNiQVkmZC8Z32KXML2/l5HQxD8D
	 GU9wmrPYztSgJEoz5lyii0px4aZGAts8uTkQTfOikzm2Zj8LesWzfG7RQ96MW59Fmncky
	 H6pJQcfScoqwBptm0kZ2wK7Jo1SS02L1nxFVc2xLAlPmnGTyMpMKVCr/cw/WAbd2WjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488262;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=WPO/fdz6Ovypt6NfJeMzttSR0o31QNHHmJ4wZqr67ZA=;
	b=QPesK8h/RwY99ZQB7sGo9kkEQ/5LjBFTFo399sFBz48h68c3L3KiuaMPx2LRhAUj0CpR
	 FSVeoBPffpnuvU0Ngo1DwtAPEOtrSePci1MHMWbLmsRoS9xlecNEFflBC2FvXiIZzgIdR
	 3uyuY3Fl4LphHltmWhO+hJvZE91eSPm5zWFKA3/0ePbDW5E6IqICQ2bBHgCbwFRny44rk
	 U3kp1EW2y5a/r+e6Op/1qsXolu14F+YhEe/KKoKMKu3ONnVglk7d91C5QL1sESjTPQl4y
	 bF2kUVEhW8FIJa7Pl3567NHJk/6sV5XDwzdojzqPkWjGiF8YgMqXB5aKZRby6i52o6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="QV/NgvHL";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4584C606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 16:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4584C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=QV/NgvHL
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id ZXIhxtimyVK9UZsf7xfZGQ; Sat, 05 Dec 2026 16:31:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Zsf7xBwg1DPUgZsf7xIASq; Sat, 05 Dec 2026 16:31:01 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b143c45
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=uJO2-7VfApkLUPvrQoAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=WPO/fdz6Ovypt6NfJeMzttSR0o31QNHHmJ4wZqr67ZA=; b=QV/NgvHLgQWE
	Bl+gLPh7EDVLIMz8nOjsYUBi0CLX1HK30R3AKL6/n+4ogF3jTelt9nTIfwkFKEk0QcSRHBYTsMh5X
	rY6nanLlBZkglOqEr70oJb/t1maiwkFDbkIPqqvVtXrkAah3V3CQ/f8oEzTuLjGX0LsyqA+m7hRkw
	wm2sibWGTIwAdDZXhVhO8QanC45sMqrH9QVKoSE4IedNvFksJv72onIJN5+Zt2N1Uat9vr37QvRrS
	EL3hpPHm9/VTuwlDqqsNa6q9nVzDJEYYOZHXRRmCSpFJ9gpjm7G8sPJnb382lfc+KvbbxyAQw7yeV
	LGYJEHCU3s6nQZRMfrLtUA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:46820 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZsf7-00000004NOd-0Gjm;
	Sat, 05 Dec 2026 22:01:01 +0530
Date: Sat, 5 Dec 2026 08:31:00 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: asafbertizlioglu@gmail.com, linux-hwmon@vger.kernel.org,
	sashiko-bot@kernel.org, bakshansky.lists@gmail.com,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] hwmon: (coretemp) Fix missing sensors with uneven
 core counts
Message-ID: <4d07c72b-a3b4-4f03-a413-c312064772d3@roeck-us.net>
References: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-coretemp-core-limit-v2-1-e10810df5a3a@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZsf7-00000004NOd-0Gjm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:46820
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNqzYHFpJOhH+zbb0CZn7vQZy8KuW+ZM956o5pGxG4p8poT0RkX2Ttl2tXEArrNzX9rAvAnwGOdAb7KSvC7nJZ01poBuGVJlRTL7EW3ORSZoDpYlAvPJ
 2cRjD//DvJ2e1SxOcCYgaoIbeEb/oFDcnM/A46u4k06pPOe4U32gWQQDTZ8ZlAOA3PkBqC0zZ1txPmhOZ0G8NsjujMo9LE0V2GokKkue4PJr4H0lCoxd1q++

On Sat, Dec 05, 2026 at 05:12:43PM +1100, Aveline Noir wrote:
> topology_num_cores_per_package() returns the core count of the package
> with the lowest APIC ID. If another package has more cores, e.g. because
> the BIOS disabled cores on only one CPU, the extra cores get no
> temperature sensors and "Adding Core N failed" is logged.
> 
> Use num_possible_cpus() as the limit instead, and allocate the array
> with kvzalloc_objs() so large systems don't need a high-order
> allocation.
> 
> Fixes: b89e1255c92b ("hwmon: (coretemp) replace hardcoded core count with dynamic value")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/linux-hwmon/20260516121622.1E9DAC19425@smtp.kernel.org/
> Tested-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
> Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Applied.

Thanks
Guenter
