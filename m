Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236757;
	b=OZU657qC+8Dj7Yvg4DIBkusf9pvp+8EZ/enZ/KITLNPu+8i0FD/noXBJKnom0oLyuGO/
	 N+BGV6Jstkus8Sgk4dW+3KvMcoOkfXN9789X0jaUClE9Y8RokwsjlwZEkCKxpFwWW+kNi
	 iTLJ5wwQPZHBKtFLhQ31kFHIp2iuKzy8+14QnksK66alazOWxPDvh//rEALD+YufaS9gr
	 z0xdWdZ1ydBjGYBsRxDyftgBRzi+5LqqMc74HfZMEMM+ZCbETV/ybZHiDHSK8I6guGjA2
	 bJ19Am7nl6iOJoWGW6J0wbaHRoBPZ/YfalBG7RSaYwIlVGC9oEvEeWzIPDC5uYLfYow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o5y5hqg7pNSrufRD5fIHp2fD4jkbJE6LdR+gx4eHuDU=;
	b=IsPClusT7kuKqc4cgmRkSbKIVgGj2gvbx2ZiJ3udrQnSdyCzJzqaWKWjALkHze5FvVOU
	 +7LSptIfWo1w6bLDaKZnVggRVqrSr2EhJ04oMC8tOl8gEqwtI9S2GCVQ7FqdkyE1RVmRK
	 0NLLk8aRHdwiMbZKBCHx4jqAVSJURYxDhrXh3D56hCYwF3OyhK/hoU5gfK/lkFqZEV2ss
	 DKlN3kZO13WjkyB6GU+0zbr9G5gqfuInaxFKFh0Yb+wnbzLBpfqtWwhZ0LafZ/wtpR5xy
	 tcKdDfLXWbPY0wzv4TIGWB/qNNTL3VSKze7MfSiOi8n+pqBZlHBQma77nD5iU9kQeOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KestYVq2;
	arc=none smtp.remote-ip=95.215.58.76
Received: from mta1.migadu.com (out-76.mta1.migadu.com [95.215.58.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DE8606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KestYVq2
X-Envelope-To: linux-hwmon@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zs/hOi5+35FqM805ImyJkvUS1aie7mXYa1nLWeYYuYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797236754; v=1; x=1797841554;
 b=KestYVq2EK+ZY4B9vx02cLASFQ19VIWAxLXXJBL9U5gdD7/utfnO2+KlhlLWvJd+J4qbjF/B
 8/b76gyBVSAOl8AzO+ajesHI7136MTYTBYC7W4uXuNddBuqEHMxLSPHy1mlHwduBGVzioKPJbZ8
 EWzw1Z4XflXF8Fq14Py44U8s=
X-Envelope-To: linux-hwmon@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e6aa3025b8df07a6;
	Mon, 14 Dec 2026 08:25:44 +0000
X-Mizu-Trace-ID: e6aa3025b8df07a6
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:25:29 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Message-ID: <20261214155105.0125@ccyhp.duckdns.org>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171445.85910-2-cheng-yang.chou@linux.dev>
 <1854e2a5-a2dd-4aca-ac2a-2859bf8077b3@gmx.net>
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
In-Reply-To: <1854e2a5-a2dd-4aca-ac2a-2859bf8077b3@gmx.net>

Hi Stefan,

On Sun, Dec 13, 2026 at 08:12:17PM +0100, Stefan Wahren wrote:
[...]
> +examples:
> > +  - |
> > +    #include <dt-bindings/interrupt-controller/irq.h>
> > +
> > +    adc@400c8000 {
> > +      compatible = "raspberrypi,rp1-adc";
> > +      reg = <0x400c8000 0x4000>;
> > +      interrupts = <52 IRQ_TYPE_LEVEL_HIGH>;
> > +      clocks = <&rp1_clocks 30>;
> Please use the RP1_CLK_ADC define

Ack, thanks.

-- 
Cheers,
Cheng-Yang
