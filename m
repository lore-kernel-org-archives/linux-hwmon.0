Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182751;
	b=fIoRZKky3+FyImwVEbHyYLFaPYWJ5/1/SDCKnghNGSLnHVxc1izhF9TaUqpuvx6jzhcr
	 KO/GaJvzaXlsSIlLL/Wa8eNYZV7lrzWfpp1POC4XrguDnSsq08c28POVNJKqG5VIoJNwu
	 yxcuhprjXfp1LygnLzArJAmXRFhua8ZzZfTADJ75HrA3DWXvCdDrHHgcf4F/RHjjdymH3
	 Z2a5dtR3H+IF8EMweWsyylM2j81hdcP+VahkdlUqtkIu57sfCWmHXtGDRXSuHkGWjp2QV
	 +i7pCwIa61lT72uHxNiZ9ZX437v6JLNQ2JzWDTLMeKLD41hoVdPPBf2sLTZyhmLX+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=le/O68w0GDBAgTQDvs2eCK0sT/BLccD5qo3h3mtwYUU=;
	b=VAt4rTtVEGhnj5qMvSjWncbp8ANxVrN7HBCKeSRgZsmEonUZwSr7Xj/KOBSoHrq9yE72
	 GfSvNoLsYraA5A62G8DQptjAbMZAKVY4UTnHzK8Nrd/7c9+WrKs3vTDxf6htO0tCiqTcL
	 P4f9Hq+awGQsMANgJnt/xDCyPydlCt5C19xkRaB/oUvhIn1jVgZ/7vtfdXhviI8hgGliA
	 COjVW+10cClh+g5XCdM+6PbKwHpK/lVt39OvR9nxUPZz0vdM/s4WzplG2wNFAJ3+zMG3P
	 Y3k8XbmfG38X6ZfZuHi76tr0AWL8XGnJlBdREFg8qSi0RZAZyUYOszJB9k/4+6VRDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr27e7SG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C49606A31D;
	Sun, 13 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cr27e7SG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D2A1F00936;
	Sun, 13 Dec 2026 17:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182751;
	bh=le/O68w0GDBAgTQDvs2eCK0sT/BLccD5qo3h3mtwYUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cr27e7SGJXXjMBq89KPqENlQEOV+joDle3kSsF0YczVElqUCftf6HrZvXpfpZ3gqU
	 Mjzpf0u+dbkRq1cOarkr/NI6591NY7FmdfshbHI40hDHbcSxDXH1kqkKbX9iw8JCFB
	 H8P/WgmLwl77UAef6ZqcMEbuZRYcybmseVP+FVrQ7ajB+hbPEcHEr9DVPP9V5pL0vu
	 FgS+JgHmG9kAn6PHF3jCWWWOhZVq7Cws3UrLR2DdWUMoVFd+kvjZB8flYNFxZIMYlj
	 bcb29lc/Gkn73hwaVyrKfeTXEXKBw4GLK5ZJ2BhyDT8ZMMOYYfrS4oQwYpWyqnEKrc
	 oQsyEioPzcfVg==
Message-ID: <sashiko-outbox-267080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213171445.85910-2-cheng-yang.chou@linux.dev>
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171445.85910-2-cheng-yang.chou@linux.dev>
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
Date: Sun, 13 Dec 2026 17:25:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: list clocks before interrupts in rp1-adc
  binding
--

commit 4623f65328e8b5ab1e3d40aeaa5b84acb3472edf
Author: Stanimir Varbanov <svarbanov@suse.de>

dt-bindings: hwmon: Add Raspberry Pi RP1 ADC

This commit adds a Device Tree binding schema for the Raspberry Pi RP1
ADC and registers a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.=
yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> new file mode 100644
> index 0000000000000..6756226c97ab0
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> @@ -0,0 +1,65 @@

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
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    adc@400c8000 {
> +      compatible =3D "raspberrypi,rp1-adc";
> +      reg =3D <0x400c8000 0x4000>;
> +      interrupts =3D <52 IRQ_TYPE_LEVEL_HIGH>;
> +      clocks =3D <&rp1_clocks 30>;
> +      vref-supply =3D <&rp1_vdd_3v3>;
> +      #io-channel-cells =3D <1>;
> +    };

[Severity: Low]
Should clocks be listed before interrupts in properties, required, and the
adc@400c8000 example node?  DT binding conventions use the canonical
property order (compatible, reg, clocks, interrupts) across both the
schema and examples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213171445.8591=
0-1-cheng-yang.chou@linux.dev?part=3D1
