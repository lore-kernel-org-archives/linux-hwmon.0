Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740318;
	b=yd4Oz4Fe+bJ3icB8dwpb1QsMiSiQYdOzMf2y7NXF0cSIJY9+x0wvrdk4afp/0/hUG8yt
	 ajcAO9dGowmezgj3b6LeHMdruM0Dn86bdCz4n8xvRguqAvwpHkJmIvBhv2DfuemwRJzBG
	 j5OdgVGeafIHfnhE2iCINQn37cb8+Y81xFFEMtdSFFcG4BAcQYxOW2eLjJvkhUVnGPvUh
	 inikPjY6Z+lj8LAuXDO5h4wfLzQeW4g6wJI+ZIoCQTLIR1K64FUNOENJSKPkYsnqsfcLv
	 95Iy9PoazcvXJbpFvMfuMN6wT6zEgvmAzRWeglA2AniObYZ6f4L8qAAAVF62ABkHvrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
	b=Ekx4BtcBs8ZK0ytuynRmyKcIw8Hg6KjHJSi2eDEbk+thVjpIBNBmJRgg9nXxWImoHJx9
	 TtgoizcbowcnVGWx0wn+DlCXdsMOcCUaE5KBsSbyBM28oOM4IAs0D3v3yRS038RyLtmHC
	 hnA9/hvbeWLoF7SGIz0d7iJq7J29CqdbjTp/OLf3kcuJsc5Vo7qvyEjrhTtcQBTIVmtAB
	 RZN5bddE+1aLC4ateqxGyxeGqAsqbGpwyVM1DFIiTtq/hhegj5o5mXWs2Mt64pAg+mL+h
	 I0RWha9Xk+wwoHJ1RRmdYfZi3/TVRkXuaqGMPXmiL7n7mFD+ZXeLbHkrNqy+PGWlBmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA25606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 14:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuB8c0Iw
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2798378b3a.3
        for <linux-hwmon@vger.kernel.org>; Tue, 08 Dec 2026 06:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796740317; x=1797345117; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=cuB8c0Iwzjeh2gY3S+vOKWUResMf272w2OR4M3p4PqYXyn8sLUZxFWAn87gr32P+in
         sCelNwFMXxlemyldYyTDBDiLV1UI5JFbo6QvkuOOn40RJ8uSkwpRJbF1iK/hW3Et9u7p
         cUfLAIR+6SqOU2Kjo4o+/tzJQLmhpXaFI8W350EOVH2HnZ4+lVp3u0OIaUSbzTFjZq6I
         /2LaGLYc1YB0tMtYNAE26GOWAkdNmuvc/0Z95JssRq4J8BlnGyZ1zpp53ye+16lGaxKL
         ea5BApYmBrmVObgwBZaK13xxn37035UKu6BTXXC7t5Nq+hKEXxVHtDFveITjWwnf6Tas
         Bn9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740317; x=1797345117;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rl1pLa/5fuap3eAixUioAQGDiAAygN6/ZRz+UQ4/ZHM=;
        b=UidFi7MoJnMbjOweQVQ/l/SZCbgO5QZ0WA+UP/V2hk9MsEkVrFeyIzTgpytkT4xwiM
         yV4e29BP56pmgsXtfhAe3Tsj7nd84gUZqVYOLZcVcGHY4QORKSB6Fqcel21P9ISfkQ3g
         RerO6XqFATDqttwmxWwb81/I/wTDAxvH1ihfE3OUS8XuG6SRDErSbOqwBudeHBJZasnV
         E23b8LdpYZw9jqrvqblh+ERXmMtkHAqFEoxL4qWlNEzOyub+Hww/hjUZGjIfXEWQvBg5
         Kl1nuE8q0ydhT8M2P7psV6zAHWitlKbjPCU/JAlqJhTZ6DE4NfQOliGOAmw/axKSPtfN
         ECYg==
X-Forwarded-Encrypted: i=1; AL+hErFrjzRKGiUFbXbJq08dAtNyS7cf6jnxyB/ilYu+GddDxqyOc8+F1agpmKF4QLw9JCZvzLwtL82CyBfg9A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlsZR3OxmVbadpoLEyfsayZbJgeQ+zcVUwQyOUSsWanKuLeeTX
	CYOGSg1+khfw1ZCVbLwIfxdrsMKfAkaaWJtKHKeKVxZiEbR5roQF4oXu
X-Gm-Gg: AZFdTZcAXROe4/TM0GrQeKJA9wXHAYoZOnZ9njC7VSJ87adgK4QqzeRzMxNBG+Io3Yx
	F4WhwdwYTMVKaY/44y2cH5Kru7AZB/Na5L+AugVURgRkSJAY3RflPR+3mcl+sJZ/Aq2wu8776it
	mYFUPMPTKA9jybM2o615retEP4oWShEjdnQG/khDfiOsEIYLvOygiptemAt7/koRzbz8WjUchrX
	vadx3tm79StB4duO0WJGR0HiXqJlA8rie8hG03+8xs4G4t2uibN/Ua3q9Q7ai2YygpInoJEPyie
	qnA0YuErywVXIUIGv5aff2BcTT8i7wmkTH2VklS6WD5XUJIuT0VNZK2SuwQJe9ELE+XSFf7krJ2
	RDIAeO+2HKG9M2c6JUPgG5eSWPpSfeVMyTvgrP/uhR2eYqOR3G8CMlTPTFoSDz2rQiwJVUCkEKI
	fbA40urU3190GhLe4eCH7S/lZfqRqJw+ftS2Hc+qVzQoRi7xOsdn4wk1e9gSRLmDDbaFmosIE16
	Nk/8K6Temp6hrBZNn9yYuFkNj1Cc6GtlzNHXqMeFbJV6HpBwD2BxkV7GxFo+F2pHLnU57SV0XZj
	nY5JpFMDP/SXqq/A7p5NYSvS0mBsma17qJdk4OMitT+VvdLvzwjOISMpJ4BftxbOYhU1wwoFWgJ
	L887Nqx/jvsyIwRrS8R07ewOms32ezpq4
X-Received: by 2002:a17:90b:580c:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b5e067ebe3mr11079334a91.36.1796740316812;
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-64-96.dynamic-ip.hinet.net. [1.164.64.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm4752667a91.11.2026.12.08.06.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:56 -0800 (PST)
Date: Tue, 8 Dec 2026 22:31:49 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, Jean Delvare <jdelvare@suse.com>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Stefan Wahren <wahrenst@gmx.net>, 
	Saenz Julienne <nsaenz@kernel.org>, Andrea della Porta <andrea.porta@suse.com>, 
	Phil Elwell <phil@raspberrypi.com>, Jonathan Bell <jonathan@raspberrypi.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>
Subject: Re: [PATCH 0/4] Add Raspberry Pi's RP1 ADC
Message-ID: <20261208222326.Gc84b@cchengyang.duckdns.org>
References: <20250925000416.2408457-1-svarbanov@suse.de>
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
In-Reply-To: <20250925000416.2408457-1-svarbanov@suse.de>

Hi Stanimir,

On Thu, Sep 25, 2025 at 03:04:12AM +0300, Stanimir Varbanov wrote:
> Hello,
> 
> The following patch-set is adding support for RP1 ADC driver,
> and enable it for RPi5.
> 
> Comments are welcome!
> 
> regards,
> ~Stan

Are you still working on a v2 of this series? If not, would you mind
if I picked it up? I happen to have a RPi 5, and have a v2 that
addresses Guenter's and Conor's comments on v1 and rebases these them,
and I would keep you as the author of the patches.

The v2 also adds a MAINTAINERS entry for the driver and the binding,
with both of us as maintainers. Is that OK with you? If you would
rather not be listed, that's fine too, thanks.

Cheers,
Cheng-Yang
   
> 
> Stanimir Varbanov (4):
>   dt-bindings: Add Raspberry Pi's RP1 ADC
>   hwmon: adc: rp1: Add Raspberry Pi's RP1 ADC driver
>   arm64: dts: rp1: Add Raspberry Pi's RP1 ADC DT node
>   arm64: dts: broadcom: Enable RP1 ADC for RPi5
> 
>  .../bindings/hwmon/raspberrypi,rp1-adc.yaml   |  46 +++
>  .../dts/broadcom/bcm2712-rpi-5-b-ovl-rp1.dts  |   8 +
>  .../boot/dts/broadcom/bcm2712-rpi-5-b.dts     |   5 +
>  arch/arm64/boot/dts/broadcom/rp1-common.dtsi  |   7 +
>  drivers/hwmon/Kconfig                         |  10 +
>  drivers/hwmon/Makefile                        |   1 +
>  drivers/hwmon/rp1-adc.c                       | 301 ++++++++++++++++++
>  7 files changed, 378 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
>  create mode 100644 drivers/hwmon/rp1-adc.c
> 
> -- 
> 2.47.0
> 

