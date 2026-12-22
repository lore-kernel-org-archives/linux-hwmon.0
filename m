Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977256;
	b=EE7QiisaDB0j2u9hOi5QR/enoHFVWIxxcwDQNLSpwXu7g8VkXrsAA4QJLn2oVlkHYbw4
	 BbAi2Yt0we0z8GTDga3AlUf/E/UjA8kF3oOVR6bv5yVr6L8vg318wFJvtPUhJlmuJDOU5
	 fZDLhung+cv9NIX+yrIhmn+jTwmirL9e+AMRbMnokhqIcjCJeb8hmAiiK+pPovUEGlHBx
	 JozoKJsL8mYhgi2jXnWUC02PumFwAhTWp5CqefkdWmoYZlloIx/RxOA6saDgL9bIqcDw5
	 DE6D4f4ZjEuyIdQT8H+5OUnP4LPwV5p7Fu0KUdCLG1x3zLTKdp8cWanLCBgDfO040lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977256;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=piXWEzCi09k9IdScM49eh0VXD81hfJQ4hpSyhkZHq/E=;
	b=5OpAoP0w+WQ4Qm1TIi6asQPk3yxdrg30F8LoE4XYNWncAzEq5ZiX1dPgT1h7+SGDkAre
	 ALOCEf59Xj5Gf+c+hDgvq8usFh9UW9ZD3eB9FZpU0cEipnW4LJm1qqX0uUvbrqzNgT1X6
	 at497mhTEk0eaYNh82FjrXXvUwac1AQ9gkCLmizk7Th/edE1Mfb7gx9XfHjCe86zLOfmj
	 i33B/P1Q98BGN24FOUFFQXExlII9b3KFwofBFrPDAFyszGPDpE2ahjexXDy6nzaklxTb2
	 C8IDN7ByjbOaJZXoEM9YfzVD8p9NeFAG1h+A4EVRNHn9RpRWy/TK62s0xTynGylKjNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="lm6jgZ/O";
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39E0606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 22:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=lm6jgZ/O
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id g4lmxT9ZlVK9Ug819xwig2; Tue, 22 Dec 2026 22:07:35 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id g819x820mxnYNg819xLgwb; Tue, 22 Dec 2026 22:07:35 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b2af4a7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=89EiruBwIdiPIAyi03sA:9 a=CjuIK1q_8ugA:10 a=zgiPjhLxNE0A:10
 a=ZXulRonScM0A:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=piXWEzCi09k9IdScM49eh0VXD81hfJQ4hpSyhkZHq/E=; b=lm6jgZ/Oq/BZHSyZ7FZgQTzI0p
	7uvfGtFqsqRmWfgsHO2fG/ZaNYoGTqnnUiE3oIh2azpLvzr1mQpJCJnQGw+8n1+SOAGCVf1VVgenn
	GYZQk3zev2FzDng4gZtpUoY62TGTW8qHTsaiax3ylclzwLlxy+kwlZjpVdag/F9Ps8SaNCnUuxA2g
	Q3ZEuM5IZXJ9gxv56jZOHR8O+kC0WSyh/2kn8VCvIK4WkY1ltw288nhlCKptNyAsSdFGMXuzopPuB
	AJenqnvtOYzuFWtB5O8T4umpFaGHuOyx1cQg0lahDvmiX2DReNJ7GNk17w2GZC21+QBT+jMTS8BxN
	6/dZUf5g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49274 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xg818-00000000UmR-3f9J;
	Wed, 23 Dec 2026 03:37:34 +0530
Date: Tue, 22 Dec 2026 14:07:34 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 12/14] hwmon: (tc74) Register temperature sensor with the
 thermal subsystem
Message-ID: <5be78cd0-d4ab-4360-b051-6dd35fad0240@roeck-us.net>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
 <20261221102225.3299763-13-killallthehumans@gmail.com>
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
In-Reply-To: <20261221102225.3299763-13-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xg818-00000000UmR-3f9J
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49274
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfI/1KoM2V5H0iNZtEYn13kDTX50AxlwsHIZwydKpAZljCLxMg5hWEw8whYddBPLqgD9PeLQ+rfCp1t5Po3NbmVtsaaUMQNqbyt9IuOKQMFUGyXKv0RRq
 gkzCdGVK+shEgqslTPoJKVHdbpzIyFA/Fn9/N8euOYRtIqYX1mcoPuO37mnNwLFjhLbYzttkqfdPB2U13kJrnLRzzgRb/YGwxxSwFur2SzwpfWhUN0oe28bl

Hi Darren,

On Mon, Dec 21, 2026 at 10:22:23AM +0000, Darren Horrocks wrote:
> Set HWMON_C_REGISTER_TZ, so that on device tree systems the hwmon core
> registers temp1_input with the thermal subsystem, and a TC74 can be
> used as the sensor of a thermal zone.
> 
> If no thermal zone refers to the sensor, the core logs that temp1_input
> is not attached to any thermal zone and carries on. Without a device
> tree node, or without CONFIG_THERMAL_OF, nothing changes.
> 
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

I have been thinking about making this more generic, by checking for
a #thermal-sensor-cells property in the device node. This way drivers
would no longer need HWMON_C_REGISTER_TZ in the first place.

I plan to apply the rest of the series (unless I find problems with them),
but hold off on HWMON_C_REGISTER_TZ patches for the time being.

Thanks,
Guenter
