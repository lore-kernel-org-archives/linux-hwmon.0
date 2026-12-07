Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685847;
	b=uxFlhl17fLYAvQYeZ5ZfZM78/t+ihkOZCWT1UPrh82vTmtL+ziMxf3PPntRAvfThPpLP
	 Tqr70fJgnyjswspW+3Zc4FfT20S5obgYOfSFOEtuh7sHoieP31VawuV12XypUFhTrvx0d
	 K+8KW2BTOlSgxU2TWQjrH3yNFNu1FkkhvHORFXU9DkOF9nEtTsSwkYlKaL4TDzL+q7+67
	 0/e1zKI2cBoGjjWVDnsIjcMPZTEml/Z99Spr2kSWduxRGraVZRmLlWttq4tPjJSdpUzyV
	 FvPVpMxDx+6gCkjn7H4+95Awj+OOKfWX79Hp8DGsjq7pQa4LVZxGCwNkWw/4JO2gGeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685847;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=0+BWNa7lUlnLLVFq+xHaRt5hVMlA84UY/nC9mxTMWfE=;
	b=0N9MXxIN7YlliOOdcToT7C1N+KNWB9k9N/rDTFhw5n/F6MS8zqfzcxsqSqGr2ZILog6C
	 bNXCH8foFYOs4FJk+dbzv5UIsj8z37E5hbfupXkZDQVSRFeXRg/mVxnxAoXjLn2HlSGoa
	 nXJvtJgfVI13Pug1F0EhcrqDllb9tk0R9881FgkeLHWcYRCAJCedXBKFHfv5ep1t1oCuI
	 DGMlvHeL6rSw2mcciR2TkAJKjx60K/U6O3bbsgAa1i3U1MbXzEpWc5DYP4oznQXZ7q9kf
	 TguTsBs4tU12KyzmR3CjYEpvgx2ZyTR3BqnDBwFXCvVx7wBiigvP6FmK6Fre148ntdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U3BVoBG4;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36316606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 23:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36316606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=U3BVoBG4
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id aaCDx6iy7VK9Uai3txv5oy; Mon, 07 Dec 2026 23:24:01 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai3sxcsUfhDA5ai3txRnL1; Mon, 07 Dec 2026 23:24:01 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b174011
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=XYAwZIGsAAAA:8 a=bfNfJUR6_U7Cw0WhEHIA:9 a=CjuIK1q_8ugA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0+BWNa7lUlnLLVFq+xHaRt5hVMlA84UY/nC9mxTMWfE=; b=U3BVoBG4tdBCGvmYCY0zc2o+q0
	fpw5gGbjMvStuZs3YfDJOvKY7hI9OlTTYR/707aLiZVGCaBD/okISoCfPKVwu0iJsV3j2Zlge/2sW
	z5DVM+A6XyG1gy1FqstWH6m7hCTtd57GVC/NmFiMOzs2Lm7+MNU5H2KDLThO25tvcgVXuxupO/oqg
	5z+RfY8DuMxVJmG9z0k92kJPlHmQYBTyoe/u+RB98a74aGT89KLRIYS2kqgM27zaUNKOkZFY6FN65
	2gdevCKjG6aDH12UqS0yQ1jtQ+zIg9KrQI+kmAG/OQATxjdcm+rUpu9+kfmQ0aKjcdbDXpMUdL+Py
	wuR3AS5A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34158 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai3s-00000000NKP-2nO4;
	Tue, 08 Dec 2026 04:54:00 +0530
Date: Mon, 7 Dec 2026 15:23:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bruno Thomsen <bruno.thomsen@gmail.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes
 with label property
Message-ID: <ecc68563-ca23-4315-aa7f-abec93297bc1@roeck-us.net>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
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
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai3s-00000000NKP-2nO4
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34158
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 5
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfNz7weDxskCobnrOyjnLsiHdM98jkajHMfScpamShC6B1UmtwGCRWX6Wahv+9jL/jAUFq1OoA603Ku6XOw4sgAOC/ZN8dLkI6vfD/Z4D/CkFCSOqKk4+
 N5E/BJkOZ10MRcx+8VtwB/fl3s39n+q2Jo/ChfVT3eqbjrMKo5YTbxfF+IUVHfXcQWCplICpzF41i05Rpqpflv8PLvDb4ru04N3eahMwjaFZ6qxFPsDFAQzu

On Sun, Dec 06, 2026 at 05:37:16PM +0100, Bruno Thomsen wrote:
> TMP401, TMP411, TMP431 and TMP435 have one local and one remote
> temperature channel; TMP432 has two remote channels. The local channel
> measures the board where the chip sits and a remote channel measures
> whatever diode is wired to it, so only the board design says what each
> channel is.
> 
> kam,am335x-emperor-mini fits a TMP431 in place of the NXP SA56004 on
> kam,am335x-emperor, at the same I2C address. On both boards the local
> channel measures the baseboard and the remote channel the FPGA's
> thermal diode. national,lm90.yaml already lets the SA56004 name its
> channels through channel nodes with a label property; add the same
> nodes to ti,tmp401 so the TMP431 channels get the same names.
> 
> Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Applied.

Thanks
Guenter
