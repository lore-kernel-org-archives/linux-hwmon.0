Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745997;
	b=2j2jCa5JyH9DnrRIHKUDr9qBX+i2YkZkcOMt5VYWN40VjpL1dRib6Hk25GEfpKlnMkY7
	 dQRj+hP6HRpEJkoPkp43VpL8qYcqeWxcZVLtblpz9rWwxRsHKU/5tOemWHnlqY5i+686T
	 Va+UO5Dp0tCaJrmfpA8yL/3gsYezAV3Xv7IsMTN/8yNuRFR1ze97a5GX72X3HrDU71BXt
	 QBWUrIABSLI4AsEyxs620WGgcnj6sAbVGrdCWtSsld0mDfqX+GJ2uJwmCfzjfGpqmnaTa
	 AbzfqI8376x4QMaFYF7L0+cnlgw0EVig6Yl0Q59he23qfcDa4MOlhCdwYD1vm+LWoUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745997;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=vFntc78NEKUy3bDCrFfcdtAh4eBhHtsmssgs67o2fh0=;
	b=v0kk6TTBt6b+3PS7FgIiBT1dba60Vya143hY/0xBbtkADMpEvjHpaNeVzURls+UuRVOS
	 p+W/YtZElS7j3neiAb79jXRBw1WDG+2bR59xKtEpbRZJKaOgDg1usjTtTrUaYUbw+HefP
	 xqNgBDV7gQPU8JoACz4Xm4sJRyfYUBzUoe8CW/Nu4XOnY0B7N5XE2OnOiL5Q2Dp8Q+Vkb
	 6TvSUoHysBtsWKlo8jN1b1hlm8pHKzcDjtk8RKiIG2lOeT1qebZa6oWguhz/FKzdrv3PQ
	 pfF2A//zfy626JbbPBkEgk8D5xMFPfLQ1rvWebvuSGzHXr5UpylfYdSXUy820YgTx2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OZj2QcvY;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B66606A6A6
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 16:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B66606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=OZj2QcvY
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id aulLxUcAdyb4Yaxi9xv5U2; Tue, 08 Dec 2026 16:06:37 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axi8xKbAE2M28axi8xleV0; Tue, 08 Dec 2026 16:06:36 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b182b0d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=YSwbqRZm4tA3cql729sA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=vFntc78NEKUy3bDCrFfcdtAh4eBhHtsmssgs67o2fh0=; b=OZj2QcvY8eBL9fpcFDQpnDhutY
	X9l0Z+HeLSXjWsIiLpADO02jwWAhq17Bz0UH/3+e665B3oPWcOUm6H8GGNMUMsdE3gWGWwDRBjO3v
	AfS2oHGrxZblxV/b1CorDX9Vusnn3k8JIciy4TPIE2jegD09fPBX12ZG33vmjzbPsyrtxyKXmh5Zt
	fVnt4Uqp/hOldlWhuBnAHp4Tk75UvX25lGY52oN/3OIq92//sd+ETorzHPPZBeP/XifpGWaO1k3c8
	4TqYT3JcmKZL6i3wH0n1OGeRAYRUkDx3T7hUEfT80CUDzZL3vp8wWhvbbOsLNFhj8pbumaNGLqpKH
	/cydgDHw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53920 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxi7-00000000DyT-32sA;
	Tue, 08 Dec 2026 21:36:35 +0530
Date: Tue, 8 Dec 2026 08:06:35 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Tomasz Bojanowski <tomasz@bojanowski.me>
Cc: linux-hwmon@vger.kernel.org,
	Hamza Mahfooz <someguy@effective-light.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Keep the manual duty cycle if manual
 mode is set again
Message-ID: <4da0652c-b2c2-4403-8137-312d748b0713@roeck-us.net>
References: <20261208000115.37425-1-tomasz@bojanowski.me>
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
In-Reply-To: <20261208000115.37425-1-tomasz@bojanowski.me>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxi7-00000000DyT-32sA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:53920
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHYukaSsoUKKmzXIg4wByL+ONi/tpKZMzcGnTKpOhFQCIe93ujzE2Ei7EgcmsLQ1olcSOhEEKJhwEcTGCMx7OgYMUK9GJY6QL7eBW143psRyZfrCoQWS
 4SQC8hKJ5axv98PAMy85QdFrElk14esVlMmqYEOKtXoadLZ1EYKZ50V7IiswxMgcpf3P9zeaTtZ/OLzxiXBRsbIcYooBig2nWlSSVcoWULkEptJHF/ni/H6v

On Tue, Dec 08, 2026 at 01:01:14AM +0100, Tomasz Bojanowski wrote:
> Writing 1 to pwmN_enable of a fan which is already in manual mode does
> not write to the EC, but it replaces the duty cycle to be restored on
> resume with the current fan output, which is what pwmN reads. The
> output may not have reached the duty cycle set in manual mode yet, for
> example right after pwmN was written or right after resume. If
> pwmN_enable is set to 1 at such a time and the BIOS switches the fan
> back to automatic mode on the next resume, the driver restores the
> output read when pwmN_enable was written instead of the duty cycle set
> through pwmN. pwmN_enable reads 1, and pwmN reads that output until
> pwmN is written again.
> 
> If the fan is already in manual mode and the driver has a duty cycle to
> restore for it, keep that duty cycle. Switching from automatic to manual
> mode still sets the current fan output as the duty cycle.
> 
> On an MSI MAG B850M MORTAR WIFI (MS-7E61), whose BIOS switches pwm16
> back to automatic mode on resume, pwm16_enable read 1 after resume from
> S3. Without this patch, pwm16 read the following 20 and 30 seconds
> after resume:
> 
> - 153 after setting pwm16 to 153, as expected;
> - 153 after setting pwm16 to 153, then to 102 and pwm16_enable to 1
>   right after that, although pwm16 read 102 before suspend;
> - 102 after setting pwm16 to 102, then to 153 and pwm16_enable to 1
>   right after that, although pwm16 read 153 before suspend;
> - 133 after setting pwm16 to 153 before a previous suspend and
>   pwm16_enable to 1 right after that resume, when pwm16 read 133;
>   pwm16 read 153 before the next suspend.
> 
> With this patch, pwm16 read 153, 102, 153 and 153 in these cases, as set
> through pwm16. In the last case, pwm16 read 146 when pwm16_enable was
> written.
> 
> Fixes: cef9eddf41e7 ("hwmon: (nct6683) Restore manual fan control after resume")
> Signed-off-by: Tomasz Bojanowski <tomasz@bojanowski.me>

Applied.

Thanks,
Guenter
