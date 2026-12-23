Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036249;
	b=rUK3CEGry2cf98PETbb8f9iJ1Vuk3TBruYoUkpTbL0unSI7w6LZMb+IYbdkwY1mKadNY
	 kLmxdOLbWMU/P99N0vra1ZHd1zHMoOUl5tDNq5wRUbb47DBOTZDi4Lpsh1QK32j1IwEU/
	 ypUkkkSp2OkymYtg4TM/tRMaN6TZ0NX21jPIwPK9A6zwbHArXMETGc1YZEbi39CdH6YuC
	 dylgZ7I5dlBuBtTvJ/osvsQgVzy/653GNVnLxNtG8lzEBLanhHWyXZOzkz8Bll78xERhb
	 DNpLBWUCZe3hQxND7dkop3qlPgEfFUFz5CGXCHDunIkLCLCRn2UiMdnBlzCqxYF81vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036249;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oML6TTpfvF6F1bcB1qn2K3QunbI9F7/BOWiC4Ty0cSs=;
	b=ozZquFSebHD8Z88KLO9BIMJM62lWLCtgMWNGJ9R9kdXbj/jh6am7FCC6fV6vEBuJvCHV
	 Yh02oGdlTf1Wb0psCMHBg3wdc3+8Ugtg1R9fh7QeurobRFF/7R8KIGSh7n2ZX4i6U4dFm
	 o1iaxdu9Z3vA2w4TombU28fRtvm++U7iEEgEJIDQPPnffq8E2erfrJTyKHsf5JAVGAc8J
	 912K+TdbcTs0945U2HdGklYzzJDNqcG7r6E8BhI3HKnqZ5+ttUYZUC74MLMoTE8eZyhrV
	 BHhEMYC2ZKb5urTMJq4E9aH4ON4wp8d3H+2ilj/JdbgnUeMz8UZGMWoSinS7DOXVj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AqAp7yin;
	arc=none smtp.remote-ip=95.215.58.17
Received: from mta1.migadu.com (out-17.mta1.migadu.com [95.215.58.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8108D606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8108D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AqAp7yin
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0cMBPpcDPIOG1JudqXKoa7CZAdKncXwAoWEOP4Euy8s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798036245; v=1; x=1798641045;
 b=AqAp7yinx9OuaiCVpT3DxaPBkw/7H0Rl0TiqRp1wIWu4RHTaQx0oqemPj720zvltk9MO+Pe0
 EQhZLFPZHN4i95GjV9nHT2Zm/VB97Uh19UqIGi0qY+T+LaBo8rj8vIZ4etMNf9tPUROWh4O5p7D
 yIRUa7LqX1mdCEWR8O1wyUf0=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4ff864d1b3c72c27;
	Wed, 23 Dec 2026 14:30:38 +0000
X-Mizu-Trace-ID: 4ff864d1b3c72c27
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 22:30:24 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Guenter Roeck <linux@roeck-us.net>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v2 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <20261223222405.d56e@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171954.86438-1-cheng-yang.chou@linux.dev>
 <717559ee-36eb-49ef-a670-c5367b73aca1@gmx.net>
 <20261214155220.1137@ccyhp.duckdns.org>
 <f4651a65-cd71-49da-9a17-b23ef9d6dd29@gmx.net>
 <d77a3995-f0c2-46f1-8598-1a5a7723e37c@roeck-us.net>
 <73c687a9-ea4d-4cc8-a2c1-7ed1e4a3b594@gmx.net>
 <cf292867-0549-4469-bd56-f19f38e57176@roeck-us.net>
 <20261217001506.fa77@ccyhp.duckdns.org>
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
In-Reply-To: <20261217001506.fa77@ccyhp.duckdns.org>

Hi Phil, Guenter, Stefan,

On Thu, Dec 17, 2026 at 12:26:50AM +0800, Cheng-Yang Chou wrote:
> > > > > > > > +======================= ======================================================
> > > > > > > > +in[0-3]_input        Voltage of ADC input ain0 to ain3 in millivolts
> > > > > > > > +in[0-3]_label        "ain0" to "ain3"
> > > > > > > It would be nice to document somewhere if and to which signal ain0 ... 3 is
> > > > > > > connected on a Raspberry Pi 5.
> > > > > > Well, i couldn't find this in any public document. On my rpi5, ain0 and
> > > > > > ain1 read steady values (about 1.47V and 2.59V), and ain2 and ain3 drift
> > > > > > as if they were not connected.
> > > > > > 
> > > > > > Phil, or other rpi folks, do you know what ain0 and ain1 are connected
> > > > > > to? If that can be shared, i will add it to doc, thanks.
> > > > > please slow down before sending a new series, I don't think the new series has a chance to hit v7.5. We should give them a realistic amount of time to answer.
> 
> Sorry for sending v3 so soon. No rush for v7.5, I just had time to work
> on it. I'll wait for Phil's answer on ain0-ain3 before sending v4.
> 
> > > > > 
> > > > > Since ain2 and ain3 are not connected, I think this driver should be an IIO ADC driver and we should map the really wired channels in the board device tree:
> > > > > 
> > > > >      iio-hwmon {
> > > > >          compatible = "iio-hwmon";
> > > > >          io-channels = <&rp1_adc 0>, ...
> > > > >      };
> > > > > 
> > > > > AFAIU a hwmon driver should know about the function of its channels. This doesn't seem to be the case here. This also refers to this older discussion [1].
> > > > > 
> > > > 
> > > > Does it ? Why ? Many hwmon drivers are chip drivers, and the driver
> > > > has no clue what its sensor pins are connected to. The question is
> > > > if a chip is typically used for hardware monitoring, not what
> > > > specifically it is connected to.
> > > > 
> > > > There may be reasons for making this an iio driver if it is known
> > > > that the ADC inputs are (or may be) not associated with hardware
> > > > monitoring, but your argument, without context, is just bogus, sorry.
> > > Okay, I'm sorry for the confusion; I misunderstood. From my understanding the chip is used for hardware monitoring and the 4 analog channels are not general purpose.
> > > 
> > > But shouldn't the driver avoid exposing unconnected ADC channels?
> > > 
> > > I'm not aware, how to achieve this without io-channels.
> > > 
> > 
> > I hwmon drivers it is usually done with per-channel sub-nodes which
> > would be disabled or not provided in devicetree if a channel is disabled
> > (and could provide a label if the use is known for a given hardware).
> 
> 
> If some of ain0-ain3 are not connected on the RPi 5, v4 can add channel@0
> to channel@3 sub-nodes with reg and label, like ti,tmp421.yaml, and the
> rpi-5 dts can disable the unconnected ones. Would that work for both of you?
>

I looked into what ain0 - ain3 are on my RPi 5 (8 GB):

- ain0: steady at 1.467 V. That matches a 10K pull-up to 3.3 V and an
  8K resistor to ground. A reverse engineered CM5 schematic [1] uses 8K
  to mark 8 GB of RAM, so I think this is the RAM size resistor.
- ain1: steady at 2.59 V. Probably another configuration resistor, but
  not sure.
- ain2, ain3: drift between about 1.4 V and 0.9 V, depending on how
  often they are read. The CM5 schematic only has two ADC inputs wired,
  so I think these two are not connected.

Phil, does this look right to you? No worries if you can't share the
details.

From what I see, only the die temperature is useful for monitoring on
this board. I would keep the hwmon driver, add the channel sub-nodes,
and disable all four inputs in the rpi-5 dts.

Guenter, Stefan, does that sound good to you, or would you prefer an
IIO driver? I'll hold v4 until this is settled.

[1] https://github.com/schlae/cm5-reveng/blob/7fe61ca84dcf674cf672bb0abd472722dad6702e/CM5RevEng.pdf (page 11, top left)

Thanks

-- 
Cheers,
Cheng-Yang
