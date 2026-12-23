Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039178;
	b=M/TRxV6pLYfhZSuWjod/KMDzO2rfeXBJJX7vwWK6cCAoMmn85zP8i9Side36LNa2bJxN
	 wSqSrxVpmkrkjskFx3TNa83ahFthKogZWnksTPQ/IS6MrQ4Z0UG3hvVjgJSL1Aq4Rc38O
	 /ci5zEaigA2k/Fd6QhDg2H6zc2w37UTo4XNCtp2RrmHmpPgCTGPFjdRt0Qk7a/lGyw+7J
	 zTDRf2XD+BqSzUjNZE2KRYwWBhD0O3uG5R18RfpOKxjF+S1SI/4chAnWeeKIKh7zwBzqN
	 hUWzvCGZVFxgnjpOhsZqM1tG4aQbLI9bGsdRHM7f+zB7P7YE+YW5lGcwcQwb3I2plbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039178;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tfjzPKizjAx1zj4SsOkMy2x88ml4jzdFbYbuwGUCFNI=;
	b=sW9j0Xk4JSc3inGbpWQpTmpBbanJgnWHv9jFcfN+cV6ebwFqMm6p3tAjVzp01BAg7tbe
	 OvT/j4vcc1ME9clj5bd8UEPWSINgiMQO8f1axNA3FK64cBbMaSAEGz9+vb5w5rGeQvrXC
	 1JysG1dWpI4r16gFrrdHAZTFACNB629NNobVtYJ8uGcRDoGcPFMtUgWXf71cdMm5EL5XQ
	 IGQqO359H9a9phCab0WgDeL7DiJL6tD0FVUO66IwloSw6t2s/yYsbE1nEbLdsCat1rx2i
	 D81vUUfpN4pnkP3ZNYa211+b3KNu4wR4GSQgT8KbqbvZEZr2Y9dnnKinH7osPvnrbuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wYQFASNB;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16AD606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 15:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E16AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wYQFASNB
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sFFiAz9MGussUPmwk6iDOFazc5Pkplryyw2J6GlLTl8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798039175; v=1; x=1798643975;
 b=wYQFASNBUIp7VmoJ4Vk/Vs2PG5Z6hLfLYBMnVlWHiB75SzRX0E3CVtCgKJ01tCTwGhTREr+s
 gEtOXPdr5/Fsi1mlF5k0V0mvmzZJZIbh2eIV4UNyrHkjekiSKmtSFVzcJA0gOLSPGjeCiAxiAhu
 r0RiEOtLQuVNCFCrXhdZ8KoU=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b9a136418cbd8ff1;
	Wed, 23 Dec 2026 15:19:34 +0000
X-Mizu-Trace-ID: b9a136418cbd8ff1
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 23:19:22 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Phil Elwell <phil@raspberrypi.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Stanimir Varbanov <svarbanov@suse.de>, Andrea della Porta <andrea.porta@suse.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261223231641.573e@ccyhp.duckdns.org>
References: <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
 <20261223222405.d56e@ccyhp.duckdns.org>
 <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>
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
In-Reply-To: <36ac6bcb-bec7-4c37-8f9e-7b0345ae40d4@gmx.net>

Hi Stefan,

On Wed, Dec 23, 2026 at 04:09:01PM +0100, Stefan Wahren wrote:
[...]
> > I looked into what ain0 - ain3 are on my RPi 5 (8 GB):
> > 
> > - ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
> >    8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
> >    to mark 8 GB of RAM, so I think this is the RAM size resistor.
> > - ain1: steady at 2.59 V. Probably another configuration resistor, but
> >    not sure.
> > - ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
> >    often they are read. The CM5 schematic only has two ADC inputs wired,
> >    so I think these two are not connected.
> > 
> > Phil, does this look right to you? No worries if you can't share the
> > details.
> > 
> >  From what I see, only the die temperature is useful for monitoring on
> > this board. I would keep the hwmon driver, add the channel sub-nodes,
> > and disable all four inputs in the rpi-5 dts.
> Thanks for the investigation. I mostly agree with your suggestion, but I
> would enable the first 2 analog pins for RPI 5.

No strong opinion on this, will keep ain0 and ain1 enabled in v4.

> > Guenter, Stefan, does that sound good to you, or would you prefer an
> > IIO driver? I'll hold v4 until this is settled.
> IMO, please stick with hwmon.
> 

Will do, thanks.

> Best regards
> > 
> > [1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd472722dad6702e/CM5RevEng.pdf (page 11, top left)
> > 
> > Thanks
> > 
> 

-- 
Cheers,
Cheng-Yang
