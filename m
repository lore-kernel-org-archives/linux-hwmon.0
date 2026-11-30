Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051880;
	b=SI6raNqmHQNG/RH5o1R9rcJlhD/KxeIFzltm5owuSEtRCpDcCGgReJnP9RB/T9uyhTEO
	 iSH4ehjuL4x/NA7DFRS3nWosR8dm3RXB04VRru/g4n6Q5q2BWRuLNqRCj+sjGwy5kejYd
	 N+7x2biYn+VMvfhDUjHqsYmCvJ2gJnv/WPQDTCoE7uu0aZZIkv3VvQXtTJG+Kfdg2m+hq
	 tPaoKD6pM3BUbFR4rFiER6HwzAD5STTx4nGJDFN1HauPQQSQ45HSQUcoxh3qiVSg+ORVe
	 FxBTwYoTTibP0m+kMzC6vhyQXpaKILKmC2FWgt/9iIOgQBq1UgjNh7u6MlQ/uAkNQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051880;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=ea8/UTNxkQ0KXEULp5vm7tIQepYRsoVMGiLERa7N2hY=;
	b=cH9LaeOf/Pq5mI1FrGt0uRRxwbvjVCiVOe93/U8A3HHK3nzTgiuv/eOqkOkqDhM6SyAk
	 cgxBQuGqkuLqjLw9yrK7QSL3/FMaF2PBsh2PcdNE+dOBs6Wad+PUX72VO7tRY+dUpVaRf
	 sO0WVTCj3vrBia8SxUZtans9BhcZZbT5k6gRjTPPpoS7/g8CQA2glOIwGB6Y245iuDDKH
	 nX4Hj9xHfCVE9J/Ze5bz8qZw4fMP2Dm58ZpQpGIp6c6KWxhereq30+UaVfcAdduOtYCbp
	 dD5Gn43BU9pln3Y8sP1N/FZ05ZIHNo9ExY5coopUtRGvU4D9oDkC8i713Eybweqlbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=m+tG7OCz;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD565606A31C
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 15:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD565606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=m+tG7OCz
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id Y03GxRh8b4vCDY38hx6zeA; Mon, 30 Nov 2026 15:17:59 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Y38WxpiINSgq1Y38WxE6mC; Mon, 30 Nov 2026 15:17:48 +0000
X-Authority-Analysis: v=2.4 cv=c8KrQQ9l c=1 sm=1 tr=0 ts=6b0d93a6
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ea8/UTNxkQ0KXEULp5vm7tIQepYRsoVMGiLERa7N2hY=; b=m+tG7OCzREE3EZGebQieFSMEyV
	ekgRep7jvVIBUAF2ODQlwSOzVpLQph+JU2YtsC3RFM7vOgfItY4VEbmncZeSoGa/ROQmqFxINT9wV
	zDm9SgU00SVHC3egbieQ3SEimb/G8tm0yJDUkB87oMeBQB+ZIZHDYm0V9Hfk4DbadrndmtVUUtkRR
	KKXRow6swkf3rcVSnV3HtuMgRyPECtrSG6SVpeRdUbhSKlEUeKXlnLC8QUbzgJq9ekwFxTJe1U3ko
	IQhhUeP2OoVGQ6uOxO7piLQ3xtNpY6JVEq43OXwsHlXefo36DwBtsC2oEDM5WQAmYCpYafeAqiWPh
	hA1VKxqA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:48356 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xY38W-0000000271q-0bSJ;
	Mon, 30 Nov 2026 20:47:48 +0530
Date: Mon, 30 Nov 2026 07:17:47 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (lan966x) Select the MMIO regmap backend
Message-ID: <e982d1db-e1b7-4089-b437-02a9b3b30298@roeck-us.net>
References: <20261130132053.82864-1-hppiscas@163.com>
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
In-Reply-To: <20261130132053.82864-1-hppiscas@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xY38W-0000000271q-0bSJ
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:48356
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOqnhxBwq+SoLtJ4ZulFPTqRb2ud9RlJ55H5radITfoVaRK2Jx8tnc/5t35WJt9hIOw1FdsXszhQ6iZSu58HxeXOz2ZxEElsrZJFZoKc1lPXTUHCz4qO
 BZVyuHHfP+PwV+rIYDWXS7AzgD4FpNv/lp7ebKKS2il+cQ4gIWRnmOvIWo5lWthcAIzLr1Q2+V0nSEIbZeZkARZCC53VBMN2lBXQ/A3CItWzf49u7h61/uaM

On Mon, Nov 30, 2026 at 09:20:53PM +0800, Pengpeng Hou wrote:
> lan966x-hwmon.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
