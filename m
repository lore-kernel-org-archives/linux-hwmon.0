Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999442;
	b=Tn2MQ6wjDSbFMzDI6x1Ux2z79R2jm3Qk/i+1o8ooV2eAjRzlN3Xq2eeqE2XqJ0jFN67o
	 xqhZyU3OcIVOBSG2eqK0tVg+fDkFsANwWHAnEELxznIxJCv8magNEmiDYE7xK//008s3O
	 5rYjEudoAPA9gvOqxF9qpYugI6vlqLx2eUQ/pqJ0PPmTqf/fQ+p79XoI01t1iOEQd2s6d
	 YmFpPbdhULdf1mZVve/RDB3wb6ZqJ7Q/lhUkVc/IbfivevnXdDYwTzeOQHlxukH2FbVza
	 vwFWsLHOsQz3nz1TjfwG03ceSiyWGYoWgMKHU/v46+cE/8tE5eQiFj669qBhzQ2KyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999442;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=sVHtKLVNmLIN2yuBH3QxFU/EuGvYkBzs6pjKxgTco0M=;
	b=nso8ZGyyE1B+nldwtMfTsGnQzviq/x26RtnZyMcC0HGBKvui3Z5zW3Uj1GwcmvPP91di
	 nffzCOr4SNXvUs10H1tfHOmx40QYInVp4eDXRTgHNmdscNSjZdsVE9UqssWM6qzBLJZHJ
	 pZ+nbRaAVgHY2II6x1P3kyl2Ll/htQmg/tgOGI4ZlFmvKGi4Oasa+PDRiKwvz+AJPPI+z
	 DLDM8j2Ry0kNTzMaExxjmer/FdtKvA74zoc0obXAQjlaN2kGtpi3VblWE1O97S2EyEppO
	 baVzPdS9i23WeK8FwrxBaAmIbGGPgp6KhhOl9a0Ew6JgGc7+SAoDS+ZffSExTbve9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=x1ZG4gQm;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05FD606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=x1ZG4gQm
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id c13uxXKZlVK9Uc1dxxTmrS; Fri, 11 Dec 2026 14:30:41 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1dvxz34gYsqSc1dwxeTpj; Fri, 11 Dec 2026 14:30:40 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b1c0911
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=qU6alNxDx8UOXlCuyDQA:9 a=CjuIK1q_8ugA:10 a=Asn1RMqS9z6HrMjPut1V:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=sVHtKLVNmLIN2yuBH3QxFU/EuGvYkBzs6pjKxgTco0M=; b=x1ZG4gQm0H63+ncq3lCKDOwh0x
	kQZuu1E8DnyPl++LDHrh/bSVhxLFR0elxssRDPpGrnHkqqUNa8VlkPo4PS7BGzfD0MYUoFpeEd8sD
	MyOcDgSlc4mEIMfWhqTRB9kg2r0YhLNwchBBl9K+mify8LLV3Q5J82Hmxy0Ak474zgRtlO2uKL85W
	JFFLx0TwQtrJeROBW7Sc+ze7CthFGW/HP+OmBy5ad8CO8/LBO3l7Du/kW3ZmkqlEYPN4fekqA/gGS
	aRlX3NhGB/fdLa8ehZuHQEuWSelvQuwfk8X4khfj4SGsmf6I2CzQCKGx9LXBZpqaHpiKLinKVxPxu
	L7LkqfjA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:52754 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1dv-00000001aDA-3AkR;
	Fri, 11 Dec 2026 20:00:39 +0530
Date: Fri, 11 Dec 2026 06:30:39 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (it87) Clamp limit values before converting
 them
Message-ID: <a1f8b391-ca2b-471b-a499-b939a2545d41@roeck-us.net>
References: <20261211042431.787217-1-rosenp@gmail.com>
 <20261211042431.787217-2-rosenp@gmail.com>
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
In-Reply-To: <20261211042431.787217-2-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1dv-00000001aDA-3AkR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:52754
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 56
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGJCU57QcNiTP/+vDFnnKFY7BRxj4ujauf+BP/ZKCtHKpydiJBu/zeqhC+ifFV12Mx18P//ffkV4KJY/lU7zbHxLdu79TkQMLse9wYdp36x83ZAw2KAk
 b+tzMhps6cPTObiATO3I6Ct/c+SpyyW3rbglKAXIMs8VUpNmVIkVuRYBYJ/llUMK0nw8FI1sDBYzvniasnEmqMTJXmoHy6SP4xElD3I6vUTP76C5KKjwTQgP

On Thu, Dec 10, 2026 at 08:24:30PM -0800, Rosen Penev wrote:
> Writing a very large value to a voltage, temperature or 16-bit fan limit
> attribute overflows the conversion to the register value, so the limit
> ends up at the opposite end of its range:
> 
>   in0_max   <- 1000000000000000000    reads back 0
>   temp1_max <- 9223372036854775807    reads back -128000
>   temp1_min <- -9223372036854775808   reads back 127000
>   fan1_min  <- 9223372036854775807    reads back 10
> 
> in_to_reg() multiplies the value by 10 before clamping it, and values
> above LONG_MAX parsed by kstrtoul() turn negative when passed in as a
> long. TEMP_TO_REG() adds or subtracts 500 before clamping, and
> FAN16_TO_REG() multiplies the speed by 2 without clamping it at all,
> unlike FAN_TO_REG().
> 
> Clamp the values to the range the registers can hold before doing the
> arithmetic. Rounding of in-range values is unchanged.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
