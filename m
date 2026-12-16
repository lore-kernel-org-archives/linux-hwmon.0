Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432314;
	b=iib+C8DCDbJj4FnleVSi6yALk+h3AqkfkE31Jgw5vW3GNmQ9fmKhX3TDq74aE0HdQQHP
	 HjK/6KTDMr+3Gcx5mEYD0d6g1x5eQoq4Zi8UJ15CJ8pLIdvcmnrJ5uKlLVT5dg9CQdBA0
	 X6eAep9lZTz1VIDP7H2OvG0wf03ugVdMkFMNOBoYYAqyNaf0N5Jj7jCXxFa7AUhhkW6BZ
	 Y5PZ2H22L9dc9G465TX/+G2W4rEeECcKWBHs2yXsJKLsmOIjr4z/QdvqJAOm6/80wzyPu
	 2kGvPgmwsPuftx9MSNBnNPk0G/MwUy8Zc2NW0bjHgiBw6in3uAz1xCNGDBiytO8lbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432314;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=f+ujVeJPLZxXUN1Hcvumb6VVT3ahI/kIXXqqkYosx+Q=;
	b=HsSRZoGGNZVqLV3cLVh0XrMmioN1MStAIfGTHSKE8LW/VY64A8+YsMjNfAB+V6QRzRx9
	 eJqsQECLuFhW1Z+SRn8MkL9abhpc+lcjEcGh6xPcRzrW/wuITAOHXN2lc+zNHiM1Upv1s
	 nnEAfcJrxqmRY62VBTjOYaK2+VEPleShVMoMDvixgFm7wMVf1Oa9Nd9/89iw4WBPfmzIp
	 FB6SQ3QrJnY9DwvT3P/Px4WPj44xNdanGfQlrPwEtLqZGHsZ3C2tBK5BISM7gz5Oc4o+B
	 4PddEA8sYJaqzvXTc9zlP+VQx1Mt2SH0PHuuO4Q47sWvSb17HPbGSKmQh4VTSjiAVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mv0p9vXS;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620C8606A324
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620C8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=mv0p9vXS
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id dlZHxAFMpX1kwdqFlxtFyl; Wed, 16 Dec 2026 14:45:14 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id dqFlxC37pl0cZdqFlx2y1F; Wed, 16 Dec 2026 14:45:13 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b22a3f9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=pcjSzRLX2rPaG8ZAFyAA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=f+ujVeJPLZxXUN1Hcvumb6VVT3ahI/kIXXqqkYosx+Q=; b=mv0p9vXS6OQj4az9Q86ILm0Bmu
	issbfDB6AIPfj1YQMWdAQXs01tKIGt5nBGtMSrFzXpaBehqp8j/UX/sEy48tsm4HWcvMs3w0ZgHad
	Q31tPR9NP3682wwRIm+63ly+PKiGIhiMkbRaXfpD65PaRO+JglXO+Q8v1z+UAZZNHR1RB94H2o9up
	XnW9jm23lna6Xpt9jKrZaabQLk07jQ+E1rvlWC2KCrcH9fQNyxsjwGFs3XzHbPGb9xpxIoIxarpdn
	FyBrlHP2y4bNwSfd3JeV9U8TibIGF+lj/6UXHBQoFunvq3oNgaCIz/djkMFdB1qTM8SJLgsqP73ZC
	2uGMnvaw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51580 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdqFk-00000002VXt-1Iis;
	Wed, 16 Dec 2026 20:15:12 +0530
Date: Wed, 16 Dec 2026 06:45:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Darren Horrocks <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v2] hwmon: (nct6683) Add fan control for MSI boards with
 NCT6687D
Message-ID: <bc42e8c9-d0e1-40f7-87b2-fa896b1ad7c9@roeck-us.net>
References: <20261216142923.438942-1-killallthehumans@gmail.com>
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
In-Reply-To: <20261216142923.438942-1-killallthehumans@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdqFk-00000002VXt-1Iis
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51580
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 29
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOtbiwqqkdOuH+n58n+DsO7rTixJXwtBf++WHslnhw7qOYYCRt0eJjPZ5uTn0R3hXt3YFVQtF2kHai3ANQlvqLUkpf0MwGQ4LXFvozCaS9wjEFgv6KGM
 YfruoUYdD+1oX6lGDlpUjH/SQ36c/w+Q0u/5DKsbev+GPXRzDeVNHzGWwoRZpabpwL/uZUUreSygFWsktEx7i3BgYCsgZqy4F5oLIMGRsOyv7PBfTYg213b1

On Wed, Dec 16, 2026 at 02:29:23PM +0000, Darren Horrocks wrote:
> MSI boards with an NCT6687D (customer IDs 0x200, 0x201 and 0x207) report
> their fans and duty cycles through nct6683, but the duty cycles are
> read-only. These boards control fans 1-8 through the same registers that
> the driver already uses for the CPU and pump fans of the NCT6687D-R: the
> manual mode bits at 0xa00, the duty cycle commands at 0xa28-0xa2f, and
> the configuration phase handshake through 0xa01 and 0xcf8.
> 
> The out-of-tree nct6687 driver has controlled the fans of these boards
> through these registers for several years.
> 
> Enable fan control on the fan outputs of these boards, so that
> pwmN_enable and pwmN become writable for pwm1 to pwm8, with the behaviour
> already documented for the NCT6687D-R: pwmN is only writable in manual
> mode, and fans set to manual mode through the driver return to automatic
> mode when it is unloaded and to manual mode on resume.
> 
> Based on the register usage of the out-of-tree nct6687 driver.
> 
> Link: https://github.com/Fred78290/nct6687d
> Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>

Applied.

Thanks,
Guenter
