Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432198;
	b=FNrnQC2ylyZrda6SSot3tykGRdk+v7HLKQ9czO8XEc0hyDheei8SQgwIh9DKhbvhPS/B
	 I7pRCHLpHNaFXzboNbiJCLD1lsLhyn9ozCS+7Q2tysNtx8kzhQnGWjF/29e8LyejN8RP5
	 pPne8sbf1Idya+b9M+1Dvrw2iIveJHOm+JyvJVcGZ7E0ZbD86AhWaHzCC6xQbCX+Q1B/i
	 W/YfjxgvPxjvF7d0fF7TEfEGBgVCLnQmhFE5lp3TMwA4kxHiJMzhdeovLmSiY4KCPh56+
	 q7MyUfktc5izY1ralqrwqSzAKlh2F/hOqvRLn/Oc5Oaj+2E8oRBCpv05VFjyHzylhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432198;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wRDqVHOsEyekBB5VlrIi7NSaAXQXyB6f8qUhkDjnGlg=;
	b=ZqXX7rXMfS9uxNRWa1yqxBiZxFIyfURPxd70Uy0mxWYe+x/FBno8hJi+ytY6p3ufaO+L
	 0LD3YYTnVyygtuGR68L6k2bV3K1MOsb+DbJO9/Up8Ie+PJaHZecIEu3osQZcC3lfzwAYh
	 kmQa2ymJ6Oi4hHnTsxRbynpl57bNsumVKvoXe4aCrgDC3iEoMk2wtd1zq0KAb29FwhuY8
	 2YBNGu5tIvc57AzYLcKIRIcwALgcbHgrcgby/5Wgq4oSs9Flo3XXDWDoSfmtRbomVMEz1
	 6zzIgq6/tJoyMlnND5A+87GjjWR0dVKLFZocuDVH2mn/7ldoR0cld1y0pPzslLwdFHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="2f/2dqWW";
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDC8606A320
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=2f/2dqWW
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id dmezxTyR7OOJndqDsxDWUE; Wed, 16 Dec 2026 14:43:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqDqxXWCAkya2dqDqx27pV; Wed, 16 Dec 2026 14:43:14 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b22a384
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=N54-gffFAAAA:8
 a=pGLkceISAAAA:8 a=gE7vlNVZDZ4FHDQinrMA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wRDqVHOsEyekBB5VlrIi7NSaAXQXyB6f8qUhkDjnGlg=; b=2f/2dqWWTZcZdH25e4W0a+Uwit
	kXtlqSj2I2wLv9G2lRLcV8rJK6gzSfH8XkxdTT14gA+Bo4+JpzzKYw+MV5ninDH2JC5K/Vr0DU6K3
	uurwTdSbL4UUxeDv7DAY7P5nSvKimPItlFgUS0Yg5FuyoX3EH1gya0LmuM8Q8vSRyVXvO/L2pUi5g
	IT3li9PtHXXYJ8dmjls9jtSMPXQUg7WDTWyA6qiXz4Es8fIH0Gs9DjxieXPWa/LoX4kGz0On+9CW+
	j5ZEYuGYk9WbnMHVtPFruumeQ1KcIe7xamQ3Ysu/VtwrpdHMwdEUev7NUhiLEdZBuSvXAX4dCnHaV
	uRE1uK8Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39910 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqDo-00000002UQw-24D6;
	Wed, 16 Dec 2026 20:13:12 +0530
Date: Wed, 16 Dec 2026 06:43:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org
Subject: Re: [PATCH v2 02/23] hwmon: (npcm750-pwm-fan) Serialize fan_cnt
 reads in npcm7xx_read_fan
Message-ID: <598c65f8-d50e-45ea-a22d-178e3bc1d851@roeck-us.net>
References: <cover.1797287344.git.bvanassche@acm.org>
 <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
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
In-Reply-To: <e09e2a9fc96eef1ede7e02c0f97de91291108385.1797287344.git.bvanassche@acm.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqDo-00000002UQw-24D6
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39910
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 25
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLCcgH1QazkTweISY4PxnPzCcdq/x8YRvOe6I/H4+SWDMio3T4E3QuGKFWur6y27kjs768Mp7Re1LKzFJeIqZ9X6k3lAqktePbd/BxXnjgMlGGsj2fsn
 mnwWiGVjJR2sBNXANCiMPlbZ0UhO0NE8etq+x/rU+2MyTaDpo+TNZ3yZG7RtA7itROonfNMm8P0PDjX47UAM5vFcuTrLZc2yoH0AGELwvMg4cHjgNsIaaxtL

On Mon, Dec 14, 2026 at 02:33:43PM -0800, Bart Van Assche wrote:
> npcm7xx_read_fan() reads data->fan_dev[channel].fan_cnt multiple times
> without holding fan_lock. Because npcm7xx_fan_isr() updates or zeroes
> fan_cnt under fan_lock[module], a concurrent fan timeout can zero fan_cnt
> between the > 0 check and the division in npcm7xx_read_fan(), causing a
> division by zero. Similarly, a concurrent update from zero to non-zero
> between the <= 0 check and return can cause npcm7xx_read_fan() to
> return a positive value instead of 0.
> 
> Read fan_cnt and fan_pls_per_rev once under fan_lock[module] in
> npcm7xx_read_fan() and compute the RPM using a single assignment.
> 
> The race was found by code inspection and has not been reproduced.
> 
> Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>
> Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>

Applied.

Thanks,
Guenter
