Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685999;
	b=m58r4kx71T1NIZGrgLwWwqUtVJhyrtHdQWyN52hto5Xcdtf2zPT4MzWDiQ1Xtjk/0tRq
	 LQbsB8cUlDfcLdHsRLzzYBl9osh9i0hXPKccONc2hp2Gdeg0gRKuJGiNbkjkUPsLFTdHZ
	 zAh0nxF9DHs3sy5ZZz4fGec/z7MuiKjfyzL6AQj+/4XvbgtjQJDvZSlNZPAgNJcm0eBd/
	 PcouYjIa111N7XeHfgffynCdfpXylJk8oO5aVXhwwJxJcrcFvTfd/EA2eBq5Lfe2YWrI/
	 jSNvDuldmSOlCdt2rpfFTUIII0kr34NmLjGvudlGZa9jh1KGwYGUlenDh3WWb3cKkKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685999;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8JQ+UtLzpOkpydxj7jssObJAIC2tjnESmWZ4UL7Gy7s=;
	b=CEXch+BzEipRDeZV55qgaRc1f/5ukaifh5mMgRdri/8LaWYiDseA2jfgmyxZGNxXFPhg
	 Elfh/zcIA/W0mSq5rVrLWVqQKkma0+LOvE+Zog3EY9wy1MyFf8wId21VqnzhLCVa2kZ3R
	 Rm/KqrF9qMY9HCMEWoa2YHQuUqtZi37qC/nivUYhSQgfPYOJtzE9wlEhtXQVZ5m43OP9M
	 Mqfa1hY6F48IaIHEOkldFmyONaEWGeyKNVvkC6SZa1GesgP+t7wXXkmD6xRyswRNpbKcl
	 ONmcVR5nEbUP+SdUIN894OhmXnDBOikcBaDrDQFypRcSaLOXJUTE7adkQRnSCZ3t6nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=txILAoeA;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0E0606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 23:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=txILAoeA
Received: from eig-obgw-5007b.ext.cloudfilter.net ([10.0.29.167])
	by cmsmtp with ESMTPS
	id ab1uxKHa8X1kwai6Rxjmha; Mon, 07 Dec 2026 23:26:39 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai6QxDNEh4Qrnai6QxKlWE; Mon, 07 Dec 2026 23:26:39 +0000
X-Authority-Analysis: v=2.4 cv=PJAP+eqC c=1 sm=1 tr=0 ts=6b1740af
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gAnH3GRIAAAA:8
 a=fO8FA8A5T2qymeCR3noA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8JQ+UtLzpOkpydxj7jssObJAIC2tjnESmWZ4UL7Gy7s=; b=txILAoeAwrkENUJePpU7XoDqGT
	clz3N7gvQaGEpYmIoxCXcwPjfuvZRKjJ8spiKFST46cIr2OO58t+NPJRty9h3d7PUjDl1fk02L6Uh
	PJC4tApq7gWenvgPvde/zWvVRQdI4AWtCH4hQtJNHkkZEQbsbocIoQScQoW6NCpy6UsXICFtZNkck
	lSKFk5YrMHZk+jpQ/APsceeEBNLZ/xTDR27kJCp9bBzc9D2tIhVdgCWlaJCqSBVm7wOyzOCEvKzUG
	nXltuWR33GYrCtXGGWCkKojmnxyiQemIT7uNVxhfBZWL+kq2ajwjDEMavXpyMFroTCjLAgkRX/dC5
	CMCo4KgQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:50914 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai6Q-00000000OVq-0pQI;
	Tue, 08 Dec 2026 04:56:38 +0530
Date: Mon, 7 Dec 2026 15:26:37 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Christopher de Guzman <christopher.deguzman@analog.com>
Cc: Guenter Roeck <linux@sinkhole.paloaltonetworks.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/3] hwmon: (pmbus/ltc2978) Add support for LT7170L and
 LT7171L
Message-ID: <d6e1a17d-b815-47c8-8bce-cb1507cecc67@roeck-us.net>
References: <20261125-ltc2978-lt7170l-lt7171l-v1-0-7b8d0d5f4266@analog.com>
 <20261125-ltc2978-lt7170l-lt7171l-v1-2-7b8d0d5f4266@analog.com>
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
In-Reply-To: <20261125-ltc2978-lt7170l-lt7171l-v1-2-7b8d0d5f4266@analog.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai6Q-00000000OVq-0pQI
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:50914
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBhDi2KMf/RWh0hK2+xSTCRYUg2vREnRrs7jmu5OudWz3AXSlpIC7vUst+JPvYviJQavbATsHyD0b3dET7TXDLewvdtCcctf2OShbw6x2DcZYktosDIN
 vQuRme1I5wQsP7KNUX9sf7BjIWi8hCKjANqey9LASs/s5SuhO6CKhB06BwnO1DufNL2NztSpot2zAdsAixUeXJmEVhwOU+fJ+G39tq99jVSMpM+SzZ4x0TBf

On Wed, Nov 25, 2026 at 12:47:36AM +0800, Christopher de Guzman wrote:
> LT7170L and LT7171L are pin compatible with LT7170 and LT7171 and add
> a pulse-skipping mode for improved light-load efficiency. The
> pulse-skipping mode is a configuration setting only; telemetry is
> identical.
> 
> The L parts report the same MFR_SPECIAL_ID (0x1C1D) and IC_DEVICE_ID
> strings as LT7170 and LT7171. Add i2c device IDs and OF compatibles
> for them, mapped to the lt7170 and lt7171 chip types.
> 
> The i2c device IDs are also needed for DT instantiation, because the
> client name is derived from the first compatible string.
> 
> Signed-off-by: Christopher de Guzman <christopher.deguzman@analog.com>

Applied.

Thanks,
Guenter
