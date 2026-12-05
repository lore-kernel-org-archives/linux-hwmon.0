Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488589;
	b=uHbU8li3TftsWjcpXJp8JvxWXj18z+zhG14B3xeDkAYvWvdiVSbtawgPMLZquOyn2AZ5
	 GCroKSDVoSxcaZBoBidcL6mAaFhhktnCeD4QftRMu8f6jLTF6evBXUGvVaGPENEabAnas
	 anH4hxFOtjotQ2NilQaYfZ+3+z3gK56VYJaM1rMIOv42KZ60u1MnjG6ZzyFX39cd59AMM
	 /NFD7PAe2oHDqC+sW1Njmsw6JkWMLxt2JvGGQgwHGWIyM97nfMb6B0hwPhWLJcLxjKCS0
	 q5r+KKntVvkrvCXiphPuk/yCOLGwTWVBxw0LeVXRQLtimhI34ljKBC8iwSriJOyqUdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488589;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=jVvAGOBxmoByOSzRHvnoDK2E/LSppZjix8zr9M97nyQ=;
	b=cHudBNlqWeFupoHWG385FXGxDvFOPcYo9M/hQMBi9QGZx/CYpPb+xZiTkTIKigugq/lL
	 n3n48ITrWlu08do+DC7nOdXmXydf8GYlAZeHt4zNKY1jjnwnrMqKXFArb0VRG6AXqAcTt
	 10hMUEwf69gyVxeOlWEzgyIiIftRyG7NFifa4UPsWG5ivf7TfznZQLdPMD2uBR1tpd3xO
	 6J+Q9zB6wCz7zlvHZm7u9mqCBUqyqzTWuS9gThHR9U/TZRL5QdvyTjR+Ao2MSK1NJK+XL
	 IgDyZTXUd6NXXTJl/R+0ML6Fq0+8Sm3gr8EoK+0kjstsjgF5CXkiU/kyoguLVeNJtlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KfUdccGF;
	arc=none smtp.remote-ip=44.202.169.32
Received: from omta033.useast.a.cloudfilter.net (omta033.useast.a.cloudfilter.net [44.202.169.32])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278DB606A31F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 16:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KfUdccGF
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ZpdHxzaCIB830ZskIxT9M8; Sat, 05 Dec 2026 16:36:22 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZskHxNMnOXtLnZskIxSqPX; Sat, 05 Dec 2026 16:36:22 +0000
X-Authority-Analysis: v=2.4 cv=fPQ53Yae c=1 sm=1 tr=0 ts=6b143d86
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=1LpXkxCSbGVQ_iJUK5oA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jVvAGOBxmoByOSzRHvnoDK2E/LSppZjix8zr9M97nyQ=; b=KfUdccGFBUnlETSm5ks/uhpiUx
	XlT6q1svFaFnQ4YCbWuYfneUIgsCo9M4rpPmJeG3Z0vR9zTlclUZ4u37T3/OLmSFZmHR4meLEZwYd
	ES+N+7ihuT5ACrXKcvTRz3sIxh/PSdVWKnc9BnOGL/P1DNbKn1GjlLKQwkLw2/wX6V9QuON24uLnE
	Lx00U1GhFzBsIjQ6EX569qr8cgnVoYyfgVlAwj9dz5k/eor9Gwrcg9y+p8pojwO1+bEOZ4ofWdeAb
	ydGYnqghjKHFeFUsq7yz9E26dMsAehpm55QJpDOabCn3g6WPxWAV1QFi2tG1O2TzbN4F0bPVsec25
	tXQYQR4A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:59790 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZskH-000000000v2-2BI2;
	Sat, 05 Dec 2026 22:06:21 +0530
Date: Sat, 5 Dec 2026 08:36:21 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Henry Burow <koinos@posteo.de>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6775) Add WS C246 PRO to ASUS WMI monitoring
 list
Message-ID: <16cd3c78-cd59-4e41-af68-67e185af027f@roeck-us.net>
References: <20261204215312.37584-1-koinos@posteo.de>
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
In-Reply-To: <20261204215312.37584-1-koinos@posteo.de>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZskH-000000000v2-2BI2
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:59790
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfC0GiaV5B+sOr4iMCjMDJSfSaRTg4IVoZNlUpU1dA/25HFePnBK5GxV/AQl5lBlh7zgbXYHqyr4yecZYz1oVv5L2ZeMyTSlZCuYpd9nByv7eoWqcvZ/c
 OViEL3BwLukvpjsW93zZQmYAyZzI+UvQi1GEJ51mlpzFGq8niFX0bzTOg0CxKOgaOUOBIyXaL+EUjRrVMi61+CjNQC0AhDewZoD47OUa3OvJnu1fEo1bowZj

On Fri, Dec 04, 2026 at 09:54:49PM +0000, Henry Burow wrote:
> The ASUS WS C246 PRO motherboard is equipped with an
>     nct6775 chip. However, there is a resource conflict with
>     the ASUS WMI interface.
> 
>     This patch adds the board it to the WMI monitoring list,
>     resolving the conflict.
> 
> Signed-off-by: Henry Burow <koinos@posteo.de>

Applied.

In the future, please watch formatting of patch descriptions; there should be
no spaces at the beginning of description lines.

Thanks,
Guenter

> ---
>  drivers/hwmon/nct6775-platform.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/hwmon/nct6775-platform.c b/drivers/hwmon/nct6775-platform.c
> index 7e09fd387d96..85677a173736 100644
> --- a/drivers/hwmon/nct6775-platform.c
> +++ b/drivers/hwmon/nct6775-platform.c
> @@ -1291,6 +1291,7 @@ static const char * const asus_wmi_boards[] = {
>  	"TUF Z390M-PRO GAMING",
>  	"TUF Z390M-PRO GAMING (WI-FI)",
>  	"W480/SYS",
> +	"WS C246 PRO",
>  	"WS Z390 PRO",
>  	"Z490-GUNDAM (WI-FI)",
>  };
