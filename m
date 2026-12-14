Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267610;
	b=RNYs/JtY0GajV7d5YGJAqnxbuALvbQFmD9o2/rqmwwwugrlxigM2lWAB2bO5rOUSGY3R
	 WX4UoSE8v8fcWBLtZsoj24l3kk3aO9F6cf/T7DmO9ey7CDyNZIRUPoB+Z8LmXMbF4CbRe
	 +rIwx3bxwu6skSesQgwX9tHRUpv9Rg9waTpxi3p7Qpr+s8UN8434gY1Qn3bf8JFowSWXp
	 2klMPM53Dub0sV1Km4ZU7bLvO8O5tuvVB+nBY8zFiqzvB9SZl/JfV+ivijdZsig9dX7Md
	 lSvQDT5w/QoxDlH2k6R0IOlvwSdruld+jQ/soFU8Nl/qpuIyyp4inCZ7dmRbbAVJnZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267610;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9e1E/wpXaGBnjXjXvFM/sr3gIyMQ+85lZpVbRzpBkUk=;
	b=ZB53Dlh/ggjArOMOd4PVosgE8hbXz+OXwLh4x3VmNV7HaMOQyHY3forKZQieghG+Ar0T
	 E21mV9xWzBJMkOWQUkP2fxiBYaf0dAz4yzEokNKBRd4opJaSPuXBiO6fsF0jDsPUPVsSz
	 m9WzertoGhFJUpc46w5/7HuT8QOfpJ5wdv/8S8HMHZ4MmYalkBbdjbvEcG0iPKcmF/83B
	 Qw5kAsgJrbBVM/d+uy486cKqu9pEIDMFgcR3UtQHC4sDLghLiZP+JxVXZqMM1TRiqnACE
	 IUiHDUIxlT+e4h9gVtF3xxNTh6/oBXeAP3vDkJ7bWkcez6eNpfYHkHfZ2QsjuIs2qfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZIEbSmW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30D606A334;
	Mon, 14 Dec 2026 17:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZIEbSmW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 903521F01569;
	Mon, 14 Dec 2026 17:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267609;
	bh=9e1E/wpXaGBnjXjXvFM/sr3gIyMQ+85lZpVbRzpBkUk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OZIEbSmWqj7ObvGR61xslBEDBXQdwa6c4Z/gYy5vpm8iz6DW5ySvW1a5Odb6eqXeS
	 QF7ObWxaKYaDDsGPufViTm+rwlTGPp6a0MJQEi4rWgBcU5gk9nGFJFoPgZNqqGZpx/
	 QBUNzAc1atplrw7g9s5crVu+gqWIb+7VF3yk2KND6Pl5ZUti5Zg5HaqhuLVji5UgzY
	 2UtkxvdFCA6DS099QuyUjozFiAAWTtxhOovTls4RzTnCmUNRxKZY6VJwkSH+pZBFbM
	 oPy04HQ0nYBGu+9+HRkyUxvLX0/kza2Q8CTsXiqBANxXv2lR9yyisSBWvxjBIlrwj8
	 XcT/m1UDr8WVw==
Message-ID: <sashiko-outbox-269096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214165301.24998-2-cheng-yang.chou@linux.dev>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-2-cheng-yang.chou@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:00:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: list clocks before interrupts in rp1-adc
  binding
--

commit 1df7dae1c4cd3649c5032e764ed231593b970911
Author: Stanimir Varbanov <svarbanov@suse.de>

dt-bindings: hwmon: Add Raspberry Pi RP1 ADC

This commit adds a Device Tree binding schema for the Raspberry Pi RP1
ADC and a corresponding maintainer entry.

> diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.=
yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> new file mode 100644
> index 0000000000000..5058af2cd2143
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> @@ -0,0 +1,66 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: raspberrypi,rp1-adc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - vref-supply

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/clock/raspberrypi,rp1-clocks.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    adc@400c8000 {
> +      compatible =3D "raspberrypi,rp1-adc";
> +      reg =3D <0x400c8000 0x4000>;
> +      interrupts =3D <52 IRQ_TYPE_LEVEL_HIGH>;
> +      clocks =3D <&rp1_clocks RP1_CLK_ADC>;
> +      vref-supply =3D <&vref_3v3>;
> +      #io-channel-cells =3D <1>;
> +    };

[Severity: Low]
Should clocks be listed before interrupts in properties, required, and
the adc@400c8000 example node?

DT binding schemas and examples follow the canonical property order
(compatible, reg, clocks, interrupts, ...), placing interrupts after
clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214165301.2499=
8-1-cheng-yang.chou@linux.dev?part=3D1
