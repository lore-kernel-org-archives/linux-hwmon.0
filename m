Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167627;
	b=c0Wz28/35B2+olSe2+aFbPUiSTZowxtZcR9iFUWoMLpM4e/Pqf+IGJpCrujeeSOVL/vD
	 Igf+JsfotQVLKXh00LsoWrlBaB0QKrb0exrhEUt3irnXTBXxCl5+S9OTY6aigjrJN9fNe
	 EBOQ6yaC0SmEeqbZNT8bcp7Yr9y9IA2Qyqg6KcPWuIdU22UTHS8A6n8Fj/R0sC2+teuIK
	 tED5V8qGJXwjwx3y4yVO8k8ImggOSUZl65LQewAd9obUUY6/WNpEBNlAa/SW+fdcDDYnD
	 u2E/7CoUh8Sw2RvdtnIVFtDlWrU7/eWoTgxev/OWLxU9wvLpJcFEh529ntRe02arWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167627;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=NagElJgeDQGlMKBXwJz7HIZEP/1I1cvXw+8Rf/tScBU=;
	b=1mndNssRd27TX88rQwxRVLvTCRI4QMBkPj429mQzKZQU0M5bEtcM3gBqWwUUos+zy7iC
	 pSAwUBLFmyyOyajF/yVjz389YQ4dSoB5CnTvt6jX1pQuAywx4uHEEmi6ImYNQ9klVM4w+
	 gVUFhgXGBnsdmNWGpNRu8TQCSPHdSbxmZvyPcYk+HXqGQ62ANvHoLb6w8S4o58Cx37Zr5
	 xToGf89/aoAxnpXS4seM180agruxglMrXOhPV/A/ZrBoUlAwyNOpEkRjYsY0B1AAmdGmQ
	 yBAVxs896d6Gm4ZfzGoZPJc9DHWgtZ9nvn5GdcvSomAaNgplGXUg9zxFUFYLwO+cvow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KNhuGBhj;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06F0606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 23:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=KNhuGBhj
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id YVa1xYcagV16IYXFax0xAn; Tue, 01 Dec 2026 23:27:06 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id YXFZxmp5huJrPYXFZxLjay; Tue, 01 Dec 2026 23:27:05 +0000
X-Authority-Analysis: v=2.4 cv=WLZ/XmsR c=1 sm=1 tr=0 ts=6b0f57c9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=o5elp2zfXEKeqIlO5CcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=NagElJgeDQGlMKBXwJz7HIZEP/1I1cvXw+8Rf/tScBU=; b=KNhuGBhjy6Yn4cwOn2/ObSsF1K
	w2D6BBSX04fHc1/rWz89M8MDhj6mG8Ay+ueC57yTdd/alLFRbRENyerfO4MSkwltPKbi7h/P0gCqS
	W57G2Y2u3HZtYts301k/BZTCIpreojLflubEeIo+rC8ufJJbY4KMMKXq99liNmywCemypG+1vO3Yi
	yF7RhxLsvmB0YYNhZvpRYkntRYJbgSaDxIZfP2bv1jMfRzq8L+HAMmpV+dJ163ZR4M5IMdeHD4nG1
	EWlSOGR43yAzeE756cMSoPuzf07ImckgeDRDEZv6IcogQVenHvob6cbNB+BHB+mTVgXP/0ztVXfz1
	8WD5eWQg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:38070 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xYXFZ-0000000304q-0665;
	Wed, 02 Dec 2026 04:57:05 +0530
Date: Tue, 1 Dec 2026 15:27:04 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Kyle Meyer <kylemeyer0000@gmail.com>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790
 PG-ITX/TB4
Message-ID: <73c92edf-8237-4daf-bc5f-ab714725d1c5@roeck-us.net>
References: <aw8mrCT3wFLjeKFc@gmail.com>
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
In-Reply-To: <aw8mrCT3wFLjeKFc@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xYXFZ-0000000304q-0665
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:38070
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 8
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLI9Q/NwqoelwozF5K/VUHqoG7wv+tkt/Wl2AAh3dQV+xGSVxU6fowA+IxObMCIPrdNE2Cv1XbzRVlV2TBLyasdLN5ZdhKBQNKgs/9I5BoPbWYtXUtQO
 TizMheQ1fvbfCfCoVVYgjjhLWtiBSdYPbKvEyeqjV6uiGO51SdN5R1Up76fPM9u+NeU5IK4Hbb67laxowcF62sBX/+HyIRrUu/FYPckP6FK5GT+riTCB90W2

On Tue, Dec 01, 2026 at 01:57:32PM -0600, Kyle Meyer wrote:
> ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.
> 
> Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>
> ---
>  Documentation/hwmon/nct6683.rst | 1 +
>  drivers/hwmon/nct6683.c         | 3 +++
>  2 files changed, 4 insertions(+)
> 
> diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
> index c47b0709c5e7..afbdeb3ac33a 100644
> --- a/Documentation/hwmon/nct6683.rst
> +++ b/Documentation/hwmon/nct6683.rst
> @@ -66,6 +66,7 @@ ASRock X570			NCT6683D EC firmware version 1.0 build 06/28/19
>  ASRock X670E			NCT6686D EC firmware version 1.0 build 05/19/22
>  ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
>  ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
> +ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
>  MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
>  MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
>  MSI B650			NCT6687D EC firmware version 0.0 build 09/27/22
> diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
> index 3e8c4db0ce1f..1f3ae44e6f97 100644
> --- a/drivers/hwmon/nct6683.c
> +++ b/drivers/hwmon/nct6683.c
> @@ -184,6 +184,7 @@ superio_exit(int ioreg)
>  #define NCT6683_CUSTOMER_ID_ASROCK5	0x1621
>  #define NCT6683_CUSTOMER_ID_ASROCK6	0x1633
>  #define NCT6683_CUSTOMER_ID_ASROCK7	0x163d
> +#define NCT6683_CUSTOMER_ID_ASROCK8	0x161f

NCT6683_CUSTOMER_ID_ASROCK8 and NCT6683_CUSTOMER_ID_ASROCK9 are already queued
in hwmon-next. Modified to NCT6683_CUSTOMER_ID_ASROCK10 and applied.

Thanks,
Guenter

>  
>  #define NCT6683_REG_BUILD_YEAR		0x604
>  #define NCT6683_REG_BUILD_MONTH		0x605
> @@ -1250,6 +1251,8 @@ static int nct6683_probe(struct platform_device *pdev)
>  		break;
>  	case NCT6683_CUSTOMER_ID_ASROCK7:
>  		break;
> +	case NCT6683_CUSTOMER_ID_ASROCK8:
> +		break;
>  	default:
>  		if (!force)
>  			return -ENODEV;
