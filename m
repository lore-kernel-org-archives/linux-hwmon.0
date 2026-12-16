Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432423;
	b=QFiJ5CsNIsIojZ1LqsckaEhwe2A6lx3+H6YIQOMdzEYWljjN2mwjWkuVPs2dhSMIvapT
	 sAjJveFACptV/7qvmdyakaBTuTYx5YNOqOy5jI5lmjnStSBC6DORal9SZ5E0ge6GrofYk
	 yE+UaECxS8z/EZdt2uP+VoTKGd4emy6UfmXJCyM5YmD6DM7kUec9ooAMCkUCRli8S9GaX
	 HlXbCbKY/CSbQdj7B6jQKpqnfBEjFaj87afNCg20IxbWzL8NdZgzd8C8kr/o/pZRfx1eu
	 m5aG/dyeS1Tj3naNuBY3JGfy8pxjxsVzZzPem2j96gBn8XKa7q7KNuWGqkex9uoUGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432423;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=UodQaLMWUBDN/pb0MUhnnVs8MTotpm6UDs4v9WTFFP8=;
	b=moB0+AwksY+DXiv1wLRoXHKSR4UUpv5gVXeWEeBsnRPpdSSTF4ajbS2XNDAjkHZv/XqO
	 KtalQxicHUGzu5Am3k6oZ4R34KCz3sOCdfJmIKdXm95LEB5Zz/k1HTrUxKh9gnORIbF3S
	 oVkdfPdKzs/ox//62jD1rhw93f7RV2Lrk3tQjj2Qg4jhKOQR/UNafDFbQYfJJUoU6rw/D
	 pdmVyMXUqnOuzhR4Lwa64ugGiyuvF5g2Ib0zsps/q3+ZuahaOYqk3e1VSY42TUbABljcS
	 qMZ5jOyQu6RkkS04ffyI6OyK2c08t2Cjw3vOWCixp8JncHIw8RYQLJjh8oG+CEZCT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wS7uYkE3;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0641606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0641606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=wS7uYkE3
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id dnlNxwl3sV16IdqHWxxQ4A; Wed, 16 Dec 2026 14:47:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqHVxP6MnhDA5dqHVxs7TC; Wed, 16 Dec 2026 14:47:01 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b22a466
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=8k6WQxmsAAAA:8
 a=FROK_t6BrNYJIVeBOooA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=UodQaLMWUBDN/pb0MUhnnVs8MTotpm6UDs4v9WTFFP8=; b=wS7uYkE3vRj2OFB0+SojFxn0ng
	8XY789FFO+fggEVjiKM9DGRyjq7nmleP7PxD7smtrQjkNCEY2igmq5J0hxtp3FEvFMvtZkKcj/jwQ
	yksjrWgAsjO0fwci7VsCaOqzZnwbJzfutASkjNcbwuCKAxS/2mLRWAaZzD6q7SIDZ91AjEWQm8TM1
	msMutQAHAK97Z1/S10G4I3MCg0jVyCgzJL3zEeOmGruLfQ0/jVjNwziMGQjUrQRRIAYNzdvBMBFVa
	tmGR4kfn0xcyGHf8KtN+G8cUnsOsVUAM4JBPv9Knr6iBwKe9zzUtk+5QwyTj55e8/YLPBOhyHLag4
	vUs7grAg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33574 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqHU-00000002XNT-24s4;
	Wed, 16 Dec 2026 20:17:00 +0530
Date: Wed, 16 Dec 2026 06:46:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jiqi Li <lijq9@lenovo.com>
Cc: linux-hwmon@vger.kernel.org, jdelvare@suse.com
Subject: Re: [PATCH v2 2/2] hwmon: (lenovo-shm-sensors) Document the NCT6692D
Message-ID: <2533833c-03cc-477a-a806-5d9da29f7a76@roeck-us.net>
References: <20261216082059.61796-1-lijq9@lenovo.com>
 <20261216082059.61796-3-lijq9@lenovo.com>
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
In-Reply-To: <20261216082059.61796-3-lijq9@lenovo.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqHU-00000002XNT-24s4
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33574
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 35
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAFIyROuastz01hX6vJdYvAFAmyaqEghf48lLCLXlQT5+zFVYGGarDNxatpFYwcN6dEqj58mJut2H73BeySnWIv0mIxPJK/aKkC28jH7H6yDfImGAzY/
 imqT/p1MpiQq70SW+ES+wPIvCVEiaGVWD91rm/Q8cVhA/KvmAk0IX077bAS6SMz1k9kO9hPjdZ4JSpUTSVBFjXRJSahGzG0C6LVrmcqCm/xsmSmN/gGuN9UT

On Wed, Dec 16, 2026 at 04:20:59PM +0800, Jiqi Li wrote:
> Name the NCT6692D in the description and list the ThinkStation P3 Tower
> (board 1064) among the supported systems. Note which channels its
> firmware describes: the CPU, PCH and system temperatures, while the
> remaining temperatures and the fan headers are exposed by number only.
> Qualify temp[1-5]_label as present only when the layout names the
> channel, as is already done for the fan labels.
> 
> The new entry follows the product name of the 13th generation board; the
> existing 106f line is left as it is.
> 
> Signed-off-by: Jiqi Li <lijq9@lenovo.com>

Applied.

Thanks,
Guenter
