Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796488133;
	b=Rc1rjsmoN/NC/cVWsoW9m4EGi1uL1L6w3Z6AZnIDLme5xnxAdzLfrc4hjTFGlUBWl9Nv
	 rKH7GqerGYFlgwnDxTsCMynVw5t2MgA2s0makPjTkh1Fh/wOhPF3VkdMcYVkfxTWQFJBW
	 3bOW1bydsbN6Hnp3tFY6cU84axbXdiUu0KCHQp4zNDFC9p5EOUK/NAz5QjO/rPzoDy2SZ
	 CCBazoqYdP5CZNHEFX01X+0iUE8i3ytKph816CkP3wtLxGYwJCZG9UEa2xIk7Y5Ovzir+
	 8RTfCBwdjJt+AbLVZBvn+Mu7PSF0/yPD5zxxb0caq0gR0F6dNB18lKDAgh4yJNfVwiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796488133;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=Q96imZ65aH7NjMVwZsqdnBhAZVdraRah16Fd6sdKq+A=;
	b=RxgTXXPnLt+sxtefXVf1pTLI+ICS4+1qHSu1pt3tfHmo6NZTrDgiBb9iY2XDZYa4up5H
	 sgDnC2n5DpDgCiHKRH37YoJz5ZXFChzGEh7OMvOZ8nb9z7ut/Cd5JbLMpQQ+DCvOGfSHU
	 TdNDiPn8wuCnrfh13gINWEaTBtjkwKuD2jEehSYRAFUKvE4k6s3r+B/CF6uR4gzLV/ljs
	 2o1dS1mimXxkATqJB4OQ5oFnwMF8ZtsSg5sG9KoViXXshHq8ehceNiKcISS2LgeZVne8F
	 84LdBypd5Y3pCJc65LoxPpZPnegL/NvKsbsMcl9mV+F4KCV94xlmGuccb77mwyLr+oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=JYv1M2Jm;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8064D606A322
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 16:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8064D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=JYv1M2Jm
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ZXZjxtoCwVK9UZsd3xfYbh; Sat, 05 Dec 2026 16:28:53 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Zsd2xN8SMXtLnZsd2xSdVe; Sat, 05 Dec 2026 16:28:52 +0000
X-Authority-Analysis: v=2.4 cv=fPQ53Yae c=1 sm=1 tr=0 ts=6b143bc4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=Byx-y9mGAAAA:8 a=qZTq1F0F7KEqKJcRXwkA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Q96imZ65aH7NjMVwZsqdnBhAZVdraRah16Fd6sdKq+A=; b=JYv1M2JmrIf1Ta3KOOsYHeTrtK
	A9fTXkbP68Vxpx9xJgyshEolPb4QpOkJAJuWUY4Ru7fJQPeOKIRiCjgalOwZKWKbIB0NH+TY/YBNe
	UkRdWELuiWcogE7qMO711fshiP6KvuJDcRUhyCdL9Z/mVEu86J31g1OLeFxV+7AzwQwbTe0I/WhtQ
	NMU0yI5gXAXriyrxB7NQAdThoRS76XuvTbXIaLwjuIdzTNtDCYaqQfeVVStizLUwIREYPLRWUgDK3
	995QbdHNlGA2GYZoLwX+PZY1+DHmp2QR9FtH1gx4YrM680zfYPsZFuRdYcuti/7PIF1+jUvkdLeOp
	stiy0cJw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50800 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xZsd2-00000004Li4-0H1s;
	Sat, 05 Dec 2026 21:58:52 +0530
Date: Sat, 5 Dec 2026 08:28:51 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Eric Tremblay <etremblay@distech-controls.com>,
	linux-hwmon@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] hwmon: (tmp513) avoid divide by zero from
 rounded-down current LSB
Message-ID: <10f52887-d590-4297-be04-95f2dff238c6@roeck-us.net>
References: <20261205014552.39-1-shxzhaosr@163.com>
 <20261205043727.18-1-shxzhaosr@163.com>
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
In-Reply-To: <20261205043727.18-1-shxzhaosr@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZsd2-00000004Li4-0H1s
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50800
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDWBUbEOA24i4l2BxUK/zrjXfAufTqQKDJ/WaLhiSwydQJgCtaGNGnAArJRQGPlSxJRMiDq516vk86pAXHeT1CLki+uCAN7gzARXpilC9e0t3lBpkEvS
 my6z1vQf8Ou8pKBm2G/Nm8i09vcq3uoSpSTd9WvZDY0aIuTuTypBMsQjABL6XxM7s5a6LQSdNt201wyMMvirBvgnLxZSc5nY+NQM6iytnGWPVQsdbeaSrY5D

On Sat, Dec 05, 2026 at 12:37:27PM +0800, Shirong Zhao wrote:
> tmp51x_calibrate() computes the current LSB as
> 
> 	curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);
> 
> and then derives pwr_lsb_uw = 20 * curr_lsb_ua and
> 
> 	div = DIV_ROUND_CLOSEST_ULL(curr_lsb_ua * shunt_uohms, MICRO);
> 
> so the calibration register write is DIV_ROUND_CLOSEST(40960, div).
> curr_lsb_ua decreasing with a larger shunt means that for large shunt
> resistors DIV_ROUND_CLOSEST_ULL() rounds it to 0.  Both div and
> pwr_lsb_uw then become 0: the calibration division traps, and a later
> write to power1_crit (tmp51x_set_value(), DIV_ROUND_CLOSEST(val,
> pwr_lsb_uw)) traps as well, because tmp51x_is_visible() only hides the
> attributes when shunt_uohms is exactly 0.
> 
> curr_lsb_ua is a minimum resolution that only needs to be >= 1 uA; round
> it up with DIV_ROUND_UP_ULL() instead of to the nearest.  This keeps
> curr_lsb_ua, pwr_lsb_uw and div >= 1 for the entire valid shunt range and
> lets large (but valid) shunts calibrate normally instead of being
> disabled.
> 
> Fixes: 59dfa75e5d82 ("hwmon: Add driver for Texas Instruments TMP512/513 sensor chips.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

Applied.

Thanks,
Guenter
