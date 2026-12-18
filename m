Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590199;
	b=nD5ikhv/9f5+nob9SjoC1AUvj3LlnW2jwSLyYP/obt5LvcebL4YM1FkKbtIg4JIQ+Nor
	 w2O0jlp2eXhuDH5gMJP/s/kuALrgT8xHg+bk6DBvjJWh0XE87ZpaRLdJl0EzLKsk66q8t
	 GCw6x13aYBFx/kQjGCU5UNS+OeFezXjXI/pqtOatKYT5fp5ReMUdtt1sXomuw/BeJdDX0
	 UbnueY2jiywFu8Sm2vZdRBAF+n63Oy4wVv1yVpoQMRvd7ifkVBKoy6RMteOxr+lgLIzqu
	 zMTXhK1z8f/eALzfAIJ0KTc9wcyABSjZXNm2hYB3xc9FQ+DThJJDBMJX4TO9Qtwc3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VpNHheafswT1bMiTjym7ZMuJ14HQ7cW+PF7NloMBv1c=;
	b=w8pLZPojPrKq/vGFgy2BXbsV2m/02FEcHstLaNukcwTvDzGiWURJW/EXLYyAo5k6ag1o
	 BrZZvfq7zURQ+StJRuDxuNaWRWsc9xOWp9dgsrlEci5LcpmkjxftCJXVpvtGBHP+ilBWw
	 gyxVSE0x38ULVfvzLydE7vz/f1QTO23gMJEDc2DHh5oitCCqJLkY2Q9j0HlZBXr2ItHmU
	 PAxdiwUnEajcTpullvD2Q25qM1eHHRkfDSB/SPJZgA/L4GIPJf2wISy/M/lDgoMZx7zy8
	 W1th2DzltdGYZzS+5QMGZ9Wvjv8OkSz2BJs13SWoNM/gPTz9sVN2mXYreSDR1xbgwNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QofIYw8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF35E606A32D;
	Fri, 18 Dec 2026 10:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QofIYw8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD4E1F000D9;
	Fri, 18 Dec 2026 10:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590199;
	bh=VpNHheafswT1bMiTjym7ZMuJ14HQ7cW+PF7NloMBv1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QofIYw8dHm7/639cOVxQjFCkHQzzSEKzasqu/9ZAwJXXDL8rs2y3ATGtQoX/phHTr
	 Ujc9hIQFxhlg774tpXnFVoPx1S4xdqDBFt7if9X+j5rVUH3VRQvuVJscRPyuGjO9/5
	 zjwFYl3A2UDUmKGdoTlJtJXiweaU3j7JeQRnRespd40oh+kJ5ecMCC8mwpMchVGyrf
	 1Bf9qqlgszQMthlIq00mnUyLljMWxWeLMZq0jd13YJ8uQ9HmeYc1du1OV12kJDaV7y
	 nJjo2owy6AdaqFDJUChXCJtGIy9HEDiILV4/Y6VUzIRCNW0QGIa4xasTvvYNgRaqyg
	 OGoYHFoWWkd+A==
Message-ID: <sashiko-outbox-277335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-max17135-v3-1-812e15abee9d@gmail.com>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com>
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
Date: Fri, 18 Dec 2026 10:36:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: regulator: max17135: vposneg-supply encodes
  internal supply
- [Low] dt-bindings: regulator: max17135: missing #thermal-sensor-cells
  property
--

commit f8077c3003f8cfbff68d9e05eabd7d847d05a450
Author: Michiel van Beers <michielvanbeers@gmail.com>

regulator: dt-bindings: Add Maxim MAX17135

This commit adds the Devicetree binding schema for the Maxim MAX17135
E-paper display PMIC.

> diff --git a/Documentation/devicetree/bindings/regulator/maxim,max17135.y=
aml b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
> new file mode 100644
> index 0000000000000..b6f29ea77b01a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
> @@ -0,0 +1,173 @@

[ ... ]

> +description: |
> +  The MAX17135 powers an electrophoretic (E-paper) display. It provides =
the
> +  source driver rails POS and NEG (+15 V and -15 V), the gate driver rai=
ls
> +  GVDD and GVEE, a VCOM amplifier with a non-volatile preset, and a
> +  temperature sensor with an internal and an external diode channel.

[Severity: Low]
Should this binding also declare #thermal-sensor-cells?

The description documents a temperature sensor with internal and external
diode channels, but additionalProperties is false and #thermal-sensor-cells
is omitted.  Without it, board DTs cannot reference the two channels from
thermal-zones without failing dtbs_check.

Declaring #thermal-sensor-cells with const: 1 and documenting the channel
indices would match thermal-sensor.yaml and other two-channel diode sensor
bindings.

[ ... ]

> +      vcom:
> +        type: object
> +        $ref: /schemas/regulator/regulator.yaml#
> +        unevaluatedProperties: false
> +        description:
> +          The VCOM output. The voltage is negative; it is given as a
> +          positive magnitude from 500000 to 3050000 microvolts. If no
> +          voltage is given, the value preset in the non-volatile memory =
is
> +          used.
> +
> +        properties:
> +          vposneg-supply:
> +            description:
> +              The vposneg regulator of this chip.
> +
> +        required:
> +          - vposneg-supply

[Severity: Low]
Should vposneg-supply be dropped from vcom since the supply is internal to
the chip?

Devicetree -supply properties describe board-level wiring to external input
pins, not fixed on-chip connections between sibling regulators.  Requiring
vposneg-supply forces every board DTS to add a self-referencing phandle to
its sibling vposneg node, even though regulators does not require vposneg.

Other multi-regulator bindings such as ti,tps65185.yaml and ti,tps6586x.yaml
omit DT -supply properties for fixed internal parent supplies and wire up
the parent-child relationship in the driver instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-max17135-v=
3-0-812e15abee9d@gmail.com?part=3D1
