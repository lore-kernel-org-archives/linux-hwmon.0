Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321801;
	b=2b+WTETpQ76GFIAH00c/r7me8X6iiLEsytblmMJ7chGFI8QyLXfRNDwe3amLpLwunYZ2
	 BtIc2UmMl/oEy3g7VuLyS0l+9bXQhBNXlpcu89ligHxjmA4mSuSRH/ZrZdUetD+ZKMdEV
	 A0xV0KzH51bfr7XERUjNfrQq0Wq4E9wFygO8J7oJujVs51yy6gDZ9HMwdJV7W0kMrOf09
	 nWlDCjqsSxCkE4tk8P+fJCv1vMHWX4Es87/PIS3gangboo2UV/0jbC2+38YAN+35YXWzu
	 cRjTw/oD8QmVUSV91AY6FRhpl+1Emd89RQbtlugmgO636u8jGasVHkUysDdAV5IWhVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321801;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=fV+XVoirL07+M3xnmBiJNNvUzx+SEVFtylwPmHhPOcA=;
	b=mhdYj+2bc2gJdIiheKwEl/iawDXkL/5kITaOmXB7igNKh2wtQuNzIkHrIKT/T3GIhWzJ
	 00qtmGP47W3adNylEofzDB6dxHfWsI4OW4UUR6GpEX+Z+m4cQ4T2Lb6SO2rimAXkOtLHE
	 E837Pfe3TrGdjwHpju7tCfXt4ErrpCoqXWiLZF9LPAgFAsFoCseb1hcst5JU20lIfugZg
	 cZ5LlKwgzgB40+E0dHNmInIBs8Gtfpf2o6VE9x9w7G/SBVtqG2ZBFhgYmd4qO5eP4J9Gx
	 Uo1yZ5vCWW8ZnvbP9O9/OtsvJym7bsaSEQHDiWr/L5Z6zeFFbzntxM7cYPLpSGbdxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bezArgNO;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFAD606A32F
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 18:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFAD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=bezArgNO
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ZAd9xkKBIV16IZBMFxIiIB; Thu, 03 Dec 2026 18:16:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZBMEx4eR6uGcDZBMExnrbP; Thu, 03 Dec 2026 18:16:39 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b11b207
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=BxgfbMJPAAAA:8 a=XwKJzJyuix3x-qzYtNoA:9 a=CjuIK1q_8ugA:10
 a=-j4ASRGczZqhCHD74e4j:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=fV+XVoirL07+M3xnmBiJNNvUzx+SEVFtylwPmHhPOcA=; b=bezArgNOPQ2Hy1RAwMePDjbS4w
	vHnnLzijmqzcp9fiQcQvJqj0qHpdGLY5MwxudzNP580Qm+dmu1xULg3M2/QMXgq/KLOwKRWq3roio
	fN5lQXzJQg4fvmi+tfnEl/JlgVHH0ILn0KmgAOBKaKv2MGYOyJSHiiOeTLbTcR6NwwUtjXTYh98do
	ayby18ShnVsgeWrdmUwZaYwoYqOk/u7HmtvbE33/Jqz5/TDax+AFE10dpvLq0WZBFy63rCQJwlZXh
	H0eGro1Uzk5JNEdQP/BBpsE62cPIgnsMBPLGXKuyDFJd+Vx9eRX4KfYQaP+y/vaMclWhHePvfoxuu
	cFhqHHtg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:32794 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZBME-00000000B9s-17qy;
	Thu, 03 Dec 2026 23:46:38 +0530
Date: Thu, 3 Dec 2026 10:16:37 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: hsyemail2@gmail.com
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH v1 0/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Message-ID: <52b39a88-3172-4c32-9f18-c8950faef801@roeck-us.net>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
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
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZBME-00000000B9s-17qy
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:32794
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFiDb055SiF2TPH1g9qnYtC8CuNQJhgeL6LLOWbTSbdIfEhSkP3XyzsCXisWlIfZOd6npg0BUqrd6x8W7FIwDKJgpuLTdjknQwS7iFzIPED2WE6sxbrg
 sK7q8cv1oxlqirwVvUfakPSbIHMmLWcXNLw0/ic7P8n+Te3T2WgVBaozXtTR+g3iPNlrqX12HlduTI/10bVUUOJnPX3wRRDOUx31Y8QKTYSjmQ3g3ORjldxF

Hi,

On Thu, Dec 03, 2026 at 04:46:33PM +0800, hsyemail2@gmail.com wrote:
> From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> 
> Add support for the Nuvoton NCT7719W, a temperature sensor with one
> local and two remote channels.
> 
> The first patch updates the Device Tree binding. The second adds
> driver support and updates the hwmon documentation.
> 
> Sheng-Yuan Huang (2):
>   dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
>   hwmon: (tmp401) Add support for Nuvoton NCT7719W
> 
>  .../devicetree/bindings/hwmon/ti,tmp401.yaml  |  27 ++-
>  Documentation/hwmon/tmp401.rst                |  14 ++
>  drivers/hwmon/tmp401.c                        | 213 ++++++++++++++++--
>  3 files changed, 227 insertions(+), 27 deletions(-)
> 

These changes look quite invasive. I'll need to determine if it even makes sense
to add support for this chip to the tmp401 driver, if it would be better to add
it to another driver, or if it should be a separate driver. Would it be possible
to send me a datasheet ?

Thanks,
Guenter
