Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432154;
	b=mP+9YbNdIw/JyFDSrop6eF2bOF3lqy8Jo4ZOOLjsG4yq/2ACNio/89TbjkuNToPYw2AP
	 BlphiNJLMWmm4AWO+yMXU4YpZwlt4HG+480AlNlOG+Rz3L59lPGOiDy/FJ4Gkns05oy9c
	 xz8IsWLbPbRWXuicTylYsDbt5JpFD865YyeFPjnAqmZ8U457PdvbV1AJtzQMMYfHvNzJM
	 ldtGrWL4ON3Mhsts39ahuR+tgO85zlIflhw1bzG65erwx5+trbAOeLCd+qjFasR2gQh3F
	 mhaFzY5hXH+oG5dPAPV77W1wkrm32IQvZCwyF+oLbgXcyhba5X8AofnDdDMHm2I3ZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432154;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=+VkEifF6Tsb6HeGjU2xiHk/9dvMV+MDUuUyB6i8aClY=;
	b=mhKQ2lSQ1paqHNcrODYQ8EPRZd5fI0RWQeq/bQQlgkFh1TfmI1xK7MbUn5KE3249H0ly
	 wpE6Po3BXMH64pGE6yM/UnWVpPM7G3GPn0Tlg1K8GQF/Bui5UwBXB8SihJGrytu1p/yZ1
	 qPPj0Up2dN46tltvQyxSV6HX2eNOWlZYI+KxG6E0pXtctU6LdLJj157Mt2oKMzE0IKWkc
	 TBv1jVKfgmeyhnDWotAl62m35/iGSIfdKUOtxynA2UrFs+9CUrcrQ5PAxglS3WdTqWKaK
	 Le3jHo0VtSqLoohv8Jqc5jrFCQYYyYceFXOJxA77nU4qdWekHeP7fqLCH7HRnaF+Pkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V0QxxmWh;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67795606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67795606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=V0QxxmWh
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id dmbVxBt8lAR1idqDCxgW9G; Wed, 16 Dec 2026 14:42:34 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqDAxoXMSuGcDdqDBxXpVs; Wed, 16 Dec 2026 14:42:33 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b22a359
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=N54-gffFAAAA:8 a=pGLkceISAAAA:8 a=LrAwFbGsVjm955D87roA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=+VkEifF6Tsb6HeGjU2xiHk/9dvMV+MDUuUyB6i8aClY=; b=V0QxxmWhrdb3OkNZVXYRTqjTEj
	UoQ+PaM6aVm8sQ06lOqDKJzV9bYEp5GG6HngQZhb/cK7T576sp66TdJMqkeIqLZTTOhKSaaSVOwSP
	up35ixX+vFHbEgn4EmxB5qR5yuHgAmMxEyvplG2FXGM+oSV9AHHdD1urF6EnI29BGnUaefnzRYR0Y
	ddP4avNLAAYMzs801NBQEoTj+XJDp+JGya0HjdONHfNLuhaa0YZu5BMa8U3P8Nb4oqYr2AJWJsC/5
	CjXMfmWpVUK/Vy88LYi6H5arRx7UKF/SIZ6TESGe4j0LDAki/kvAkSYSvXbf1f9dvFbs6NRqlmXpG
	hCbUpNjg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40278 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqD8-00000002U4W-3Uem;
	Wed, 16 Dec 2026 20:12:30 +0530
Date: Wed, 16 Dec 2026 06:42:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent
 IRQ names
Message-ID: <be40bc79-18a1-4167-bf38-9a2afeebda55@roeck-us.net>
References: <cover.1797287344.git.bvanassche@acm.org>
 <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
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
In-Reply-To: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqD8-00000002U4W-3Uem
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40278
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfAYbbI3xo5ISInkuVZe3j4YeLN/o5uL0Ym4pr3Z3xuJZv8PbKHQ+Ts9mDlg7L5POP+QjBP6+k77m4JoA5EqrRq4jEt0nyi3uHXAquM8sPl+nD2veXmVq
 IKOu23RslmecsQiASDX7l6z9N0aFZsb4QHuIoRkdkQr2vIFxkAZJ6/p6X2pzxI2OgcqpDRewBfPRsyznnXVAFZnjBdyqw5ygAS80pn4eIMJm2kgvV7D/bX8Q

On Mon, Dec 14, 2026 at 02:33:42PM -0800, Bart Van Assche wrote:
> npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
> formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
> module loop, and passes that pointer to devm_request_irq(). Because
> request_irq() stores the `devname` pointer directly in `irqaction->name`
> without copying the string, every loop iteration overwrites the buffer
> and returning from npcm7xx_pwm_fan_probe() leaves all eight
> `irqaction->name` pointers dangling on reused stack memory.
> 
> Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
> dereferences those dangling stack pointers and exposes corrupted stack
> bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.
> 
> Remove the stack buffer and allocate a persistent per-IRQ string with
> devm_kasprintf() inside the loop, returning -ENOMEM on allocation
> failure. Because devres releases resources in reverse registration
> order, devm_request_irq() frees each IRQ before devres frees the
> corresponding devm_kasprintf() string on probe failure or device detach.
> 
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Applied.

Thanks,
Guenter
