Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436725;
	b=BDB4YRkjuFNRISgM5wFZ3pUQhQv+mvRyT1v6y24hcVzOUJNQpnfHufu7DiCkAshIfIjq
	 eBiyVM1kFCfmNsgXRpJGknhXbBbctrLAfYYGe1to0jfF9fjkVg6ZCdFAj2M0FLngX6M0w
	 XRFqsmYY+Adoo2WulOuoivADhIj8XAnYVmAOKRom/9ubiSyWncZ80GSepdjGaKCQIJlwu
	 fhA7bffr9weH32uIlhM7G9WGJYVaWdKKamPxAAHR1fnW/LjhZnWkimndyvkrFf7QUYpD9
	 ghqxXj/DFF2a96bngjTlmyEYDjSgVIlAMvbD4YDho/boy4dwHWtfiAfcUU2k6w21LDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436725;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DQB+0I9Mnvo/2N2qaxKI5c6v25HWEM0WJqCKzOEQyR0=;
	b=ILjm7oALmoESCuC1+1L9fkmqQo6MQRfDx7jL33NFaRYJMOeQ+OnGsBQD3ZxathLODFWJ
	 KNE7bD2h1MsNwX7YtXK6i4gPypixnJHDqBuM4pBZzin9U3idO6edJoF7ug7tOI/B6ryyF
	 YdyawSoO0fmHNI/MLUOcQ1Z0nrh3YPuLvuyNUa8iiWyor4u76KTfsy8jCpKPdBb8Fq8oZ
	 p2NQFfVbMhJd8Hl3s8ft3dsRRhqYzndhjiv+JFQaOouDCKKIyp7/rh/grB4S9IWvtRNTQ
	 GQCzMBKs0le6LC8Hnx1u9VZyj8ywfxE67Q5gShVTRYsUcRZgm0xugDEUoux5vTZV64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P6wySy5e;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43901606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 15:58:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43901606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P6wySy5e
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nzEP2tzwE3DqZ/d9zEaGZr8dtE9m2Xbh8FHgGipUJ5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797436722; v=1; x=1798041522;
 b=P6wySy5ezzTJr466/0ZTBqYDsPEnhE2DvomotbtsAxEDRCHje2m9FPdzYymELfrmTRjKLGLo
 KytbV91zaQpLCdvp89jNumiwD00PRxNYk3xrGS1spQ8GGt2t8sItrXgBNQ1uJf+ecU68+Q1msqG
 9aJ0Sp8SeYN/UxjxQ4aBRe/g=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7d0a453fe7e0099f;
	Wed, 16 Dec 2026 15:58:42 +0000
X-Mizu-Trace-ID: 7d0a453fe7e0099f
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 23:58:27 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261216235800.367c@ccyhp.duckdns.org>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
 <ayBRnESegbOh8bm8@monoceros>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayBRnESegbOh8bm8@monoceros>

Hi Uwe,

On Mon, Dec 14, 2026 at 09:30:14PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Tue, Dec 15, 2026 at 12:52:53AM +0800, Cheng-Yang Chou wrote:
> > +#include <linux/mod_devicetable.h>
> 
> Please drop <linux/mod_devicetable.h>. of_device_id is already provided
> by <linux/platform_device.h> without pulling in all the *_device_id that
> create unneeded build dependencies.

Ack, will drop it in v4. Thanks.

-- 
Cheers,
Cheng-Yang
