Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189177;
	b=CCx05DzG9m+sZw0GRwVwwucVanf11/BhVLB+U4PN7sNTAKooos9B3xzLbKEsKb+lCNES
	 nbBAH3Odqwz7uKM+ef1p0qLP7htOJrHME9qohiED3nZeEzaZj2VQzw0+pqZpqqScHPUWG
	 LQrApv9ybGRLIo1I5oK2DVsrQAr8wANt6gVt+olr5ILF4HzK94K6sXZNvM1tyRUabdDUp
	 1t4ZlPmQT7QQxHcH/zC1at1VCeyVcotWg0judg/qpJXAHn1HG/51HjPsk2VKU0xVNluqw
	 VKwss7jmArxk5+3BTgU/Zf4W7TZH56qy9Pa9hH6MY+/wNOqdC16JEFrvdswVYiKEwDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189177;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=pH5DUZuG930j+r/O4vv9MPjdmoJNQeOffd+TTOOrFY8=;
	b=PQeT/NuEl0UZFPb2ugu4Zriu55R1wPr+ZAUTjoGz1SnT6SylV4gulYprq4hqAhQjWmgv
	 TNrmjvnAcqpyvOKEwxJjYqqRRnxa/An4NoNEusNSmHQJRmNYTwyzpNGLKV4gfY9XiGtuU
	 9AfojQFYdyCuMhYfp21de0CQcvpxI+GhG2JEQS0vTzWzsxrWqPNoZF2LQVtKZZD+1peRa
	 JAUBls4qgnWOKUElnK8p6nE3CuFjL0afZuGxeN8SCPimuSQS+eyB17Gjx8A9aQ03/KE+i
	 xN24eN9J9h6/YcPHPNZoJYySx1AtPTiULzNT6Tfyt7yl+UIVV9382NM8TjfV3sdQovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=hKrrr3SP;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D5E606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=hKrrr3SP
DKIM2-Signature:  i=1; m=1; t=1797189174;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGxpbnV4LWh3bW9uQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.net;
 s=s31663417:rsa-sha256:eEQyOt3qbO4E61/M7czJQVTvXA0D
   Yyf+Qxg1j3dBFPWeRAi8ZeJojjqwLDBIDebcKHb/uFVqYbLaQIQ4pZGzgvmZOAfB3wzvNUL8loc
   EHo55WoDtwdnvn2KTj6a6uq/1sAyUNWN/Ho2RTlNdN92L+g3Oyo3TEpLnIWJfC8EXJTO01FaNcK
   epBfy369GXss2gKviup7fKYjYJq0csZTV7xEyUkVgpUI2ouHQinWihW2w+PnYd6Nazp91uhT/cL
   L/Sxn3/9Uq+/S5+nUCSgPuT94y9XhMRMQRB7TwMlNhqBddupqDtNrFPcF221m8OfaG/zPg8mLkj
   AkDSXUnXRGqvVg==;
Message-Instance:  m=1;
 h=sha256:
   MfTTwYcyycpEuVNWDkrg7Fj7KFlvwheorRfVorePiNI=:
   1oeUnqyCYySiEiplYu6WvVMDtb+Y7dx15SIeMT1wgBg=,
  sha512:
   JFyvb6p3+wGCR9sQGw8vamN4AwvSZOBlKPfHJmOkYJZUtl9V+I4c3SAl+k+ngHYmKRoMIHPIqZqhgj8aYsgyCg==:
   xPFLMkzI8QT2btts2MDdjOxO4zw9PWGyD/fAfTtIflZDKzY1kZD7nNZWHZm5W+rj/IcH5S4MsDV1TeAqOYwdgw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797189140; x=1797793940; i=wahrenst@gmx.net;
	bh=pH5DUZuG930j+r/O4vv9MPjdmoJNQeOffd+TTOOrFY8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hKrrr3SPo7QMt9rJmlCBYGTOpycMnGDBcwxoqJdog3r7rVekACredrEmpfaadNT7
	 UJ6AxFYSSQ6omkJH2/hQXOHXCSvV7O/74aWb1vs1NloWtRXltUMTE2P8y6lqrvzlX
	 MfSdfnnheoKlA/Wahfl4uXprwEnuS3dQmOGjcldOgVr5Mz7DDYwZtTWZbLEe93BIn
	 g1xDWbkbAoxUqz7l8yhB9enyH3O+xFcBbDDRLexaYOhHN4FOWS5k8ux2TlStChShh
	 AAoZaGjg9987Sc36tpa0wgh4jBUIDrxRAPXoZEiTYrl3Nf1/BHSfaKDnJaNpWFFrx
	 6AZb/blZgtdoNAfcqA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MRCOK-1xorh2229k-00L3tv; Sun, 13
 Dec 2026 20:12:20 +0100
Message-ID: <1854e2a5-a2dd-4aca-ac2a-2859bf8077b3@gmx.net>
Date: Sun, 13 Dec 2026 20:12:17 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] dt-bindings: hwmon: Add Raspberry Pi RP1 ADC
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Phil Elwell <phil@raspberrypi.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
 Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
References: <20261213171445.85910-1-cheng-yang.chou@linux.dev>
 <20261213171445.85910-2-cheng-yang.chou@linux.dev>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261213171445.85910-2-cheng-yang.chou@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:1hedCS/C2r1r6lpIcbsf3etLHSG5rrFr0WOo6JrsxVQzBY3TbiV
 XhiXpvPqf70x8NE8WB9wHi0OOuB+stKREFRbVKYBKzat/cfRVoJghwRQG01xBEebZt9nkCG
 2KtayL4RagaMqS0kta07UT18iWNqumpQ3KAFkLURGO06MHZ2JnzCb0WBKFdeZttvy89yvC3
 azXlQBNEEZcweokjW7oUg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uQDNiYY9GsY=;o1IEzuRmHgIbrT+tuVGmF81vKC5
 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
 delhSh

Hi,

Am 13.12.26 um 18:14 schrieb Cheng-Yang Chou:
> From: Stanimir Varbanov <svarbanov@suse.de>
>
> Add a binding for the ADC in the Raspberry Pi RP1 I/O controller, a
> 12-bit SAR ADC with four external inputs and an internal temperature
> sensor. The binding also describes the ADC interrupt and DMA request,
> which a polling driver does not need.
>
> What the external inputs connect to depends on the board, so the
> binding includes #io-channel-cells, which lets a board describe devices
> that consume them. The hwmon driver added next does not provide these
> channels to other drivers, but an IIO driver could, without a change to
> the binding.
>
> Signed-off-by: Stanimir Varbanov <svarbanov@suse.de>
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> ---
>   .../bindings/hwmon/raspberrypi,rp1-adc.yaml   | 65 +++++++++++++++++++
>   MAINTAINERS                                   |  7 ++
>   2 files changed, 72 insertions(+)
>   create mode 100644 Documentation/devicetree/bindings/hwmon/raspberrypi=
,rp1-adc.yaml
>
> diff --git a/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc=
.yaml b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> new file mode 100644
> index 000000000000..6756226c97ab
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> @@ -0,0 +1,65 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/hwmon/raspberrypi,rp1-adc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Raspberry Pi RP1 ADC
> +
> +maintainers:
> +  - Stanimir Varbanov <svarbanov@suse.de>
> +  - Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> +
> +description: |
> +  The RP1 ADC is a five input successive-approximation ADC with 12-bit
> +  resolution (ENOB 9.5-bit) at 500kSPS. It has four external inputs
> +  and one internal temperature sensor.
> +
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
> +
> +  dmas:
> +    maxItems: 1
> +
> +  dma-names:
> +    items:
> +      - const: rx
> +
> +  vref-supply:
> +    description:
> +      Reference voltage regulator 3.3V.
> +
> +  "#io-channel-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - vref-supply
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    adc@400c8000 {
> +      compatible =3D "raspberrypi,rp1-adc";
> +      reg =3D <0x400c8000 0x4000>;
> +      interrupts =3D <52 IRQ_TYPE_LEVEL_HIGH>;
> +      clocks =3D <&rp1_clocks 30>;
Please use the RP1_CLK_ADC define
> +      vref-supply =3D <&rp1_vdd_3v3>;
> +      #io-channel-cells =3D <1>;
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ffbaf454866b..be47745c7f22 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23461,6 +23461,13 @@ S:	Maintained
>   F:	Documentation/devicetree/bindings/media/raspberrypi,rp1-cfe.yaml
>   F:	drivers/media/platform/raspberrypi/rp1-cfe/
>  =20
> +RASPBERRY PI RP1 ADC DRIVER
> +M:	Stanimir Varbanov <svarbanov@suse.de>
> +M:	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
> +L:	linux-hwmon@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/hwmon/raspberrypi,rp1-adc.yaml
> +
>   RASPBERRY PI RP1 PCI DRIVER
>   M:	Andrea della Porta <andrea.porta@suse.com>
>   S:	Maintained

