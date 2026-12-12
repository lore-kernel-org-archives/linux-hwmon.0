Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797095822;
	b=HhrFhGV0USgUXSrKTAGyxnGwVvle8IG01uldE8pUhfPe6Iexb9D683MwM2in6Ufq0Efh
	 hMzLwF10A7orNlvAucw232SNSmdvx0nlg0FPC7hmgb+k2nrORziObBOhjxFFuMqM8cWy2
	 uAq7IBxStRLPdPhV6400kuOyPb2qzIwrSl87grXRLDxct6TpQc5GAEOt6118c/VJiwhw8
	 HcGF/k6nUsAJKbOdYCx15hgZMFOeAJ2Xcb1lJcITCwQZDkE7JNsqrlEBJZoi7DaXQ36ZO
	 J6WsYF4Kijt7l3YlsZ4MoG4h8CFjLsXBvY2GEMQaUHbm+RXVLevoaoLXvwWgTU8kTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095822;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=;
	b=5RyOiZap1JCqB/eQpNuHRxKK7C9DnS+ndE5UdGNlVwuBWn4+OqolUGEKTarIf3yhpR/L
	 tIFgbVtJygRWhu7aG7lIZDTVz2Nrn7r5yaOpelvpxqd0psrQiVtnrgDt7t0iFkl1XD72J
	 ogADrEFoQuASzpmoi7ku3PfvklD2XWbIN0zLUVV7nNunhwU4ce4bXR83jAZvz+PGR2bgm
	 dge4hVIGiORTLOEY8TWHEq6xyNmPGWe1xJw038+0uKSXCBn2deS3u0pnmi6BcHUkfoRKs
	 OfC3Gs6ZtgaMGJZGrIOIln/X+U2ICmWYHw5bOBsI+N1bqHlMPSulCr3ta0cFuk8TLfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D15E606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 17:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D15E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=vBG4lj0h
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id cAWzxnChEyb4YcQiTxVjLT; Sat, 12 Dec 2026 17:17:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id cQiTxuxZXkya2cQiTxEz7t; Sat, 12 Dec 2026 17:17:01 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1d818d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=96nURY37bDirP3XOfnoA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=QtAkpu8HlAeM/a/SZwckEh2m7h+PuXOr6rKLxXKkxY4=; b=vBG4lj0hR+jDtugau/2+rkfIpc
	soclzglQ3lnw0xj7QIUl4mll2H0WPMEtkdO8sf5T7c1l1GOJ2z8FRzgfTRJiyM4fbMeGmGwadxBz4
	df5qYSqSo6O6o/rNm76IS/GD0F0FODndl18HAFrTgLo8mjE80vPYbGZ3Q/Wtv3Z3HU0+IUk/bUkcx
	y0GE5jYjv6HzD/zQKIfcyuD6e/eiFaFvUfQFS/ZAH9h4q2lCPQPkVhwKwmBCoX1bw1SDRNw+DPI4z
	57s9kc7xZaJ4Cz3juMY5QdeLUFnbzDZ97Cxu9G8OFiwrZfYdjkMHPSGLWHVmX0opNwudjMNvqnpNM
	bE8c0BhQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57642 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcQiS-00000001DyJ-2rZZ;
	Sat, 12 Dec 2026 22:47:00 +0530
Date: Sat, 12 Dec 2026 09:16:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-hwmon@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com, c_mykolak@mellanox.com,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (aspeed-pwm-tacho) init cooling device before
 publishing
Message-ID: <386a1f6b-ba06-4b0f-a477-00adb394e888@roeck-us.net>
References: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcQiS-00000001DyJ-2rZZ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57642
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 24
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGa+35aOQEyIE1TGnsQtCfnWCeMy8Cz+DasMXmSPrlGkaRyzPz0r07As7CKo05EvAPt6oOq75CcWBXk/Eg7m2k/n8YWtiStv5wSp1YOC1txq+NGcsR+9
 s5k6kCbeMzHLyFfuUaEjnf4/vcGydXz7q9zN3HwannraZkT0CC6XFPjtJ/0k1xvM0M3eECMPQh5lLwcRED8H0+/Q3Zzi8PciDpbeRvrk02tdHUPPht//XhhU

On Sat, Dec 12, 2026 at 12:19:15PM +0800, Yuanfu Xie wrote:
> aspeed_create_pwm_cooling() publishes the cooling device to the thermal
> core with devm_thermal_of_child_cooling_device_register() before assigning
> cdev->priv and cdev->pwm_port.  The registration reaches
> thermal_cooling_device_add() and completes device_add(), so
> /sys/class/thermal/cooling_deviceN/cur_state becomes writable while
> cdev->priv is still NULL: cdev is a zeroed devm allocation
> (devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
> to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
> dereferences cdev->priv to store the fan control value and crashes:
> 
>   BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
>   Write of size 1 at addr 000000000000004e by task sh/81
> 
>   Call Trace:
>    aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
>    cur_state_store+0xe1/0x140
>    kernfs_fop_write_iter+0x1f3/0x2b0
>    vfs_write+0x5fd/0x7d0
>    ksys_write+0xc9/0x160
> 
> The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
> pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
> uninitialized priv pointer.
> 
> Move the two assignments ahead of the registration call.  They depend
> only on the function arguments, not on the registration result, and no
> failure path between them needs to undo them, so this only removes the
> window without changing any other behavior.
> 
> Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied.

Thanks,
Guenter
