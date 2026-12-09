Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835075;
	b=073Uhqyo1mU3eosIeSq2NblEAB1LTbfWYbLOiYXRKX5Qa4QttD5qKmcmgTr1NLnKdHUT
	 9uBhUISjHM6ryu6iCNfXBaicoHfu6Tt0kE4QadwOB3iWIYCTjiUW4hh5izQ4WbaJ2t668
	 y/ouFTB3JOSoT83RFYejDs6hsz1QCi+l1Jz+cFwtKNxncFmpfUmety3hWafz7Z0AhELCt
	 GxLP11gsEvoCkB84LcIgkFDsaMDe7/+KExSzLwVXLmznEmGxCgyWJmrMxHAS3OAI9+s+f
	 SWVC3Cy8FUHa9qCYD6BjANNeonGUtidG2aRkJOU9QLJB/LAxx6t5kVy4wiUbKcpsbUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a5Th3pSxstIIm1RVZ7A7Nl+1NfLabUffU1OeBN4ynME=;
	b=sn44TsgbA/nTRIHRDGT1GLsZFQxcx8a7H4rC2MoQAIWaSv99w1TSDf8bHlBw2rjdJDzM
	 o8icSlDvO19AGr9mYVKUVapMKtmzJQEIIGRmzjQaHJhPSFD97W3umRGQouahZ1doRTC1H
	 53PHE7HB4ODHu36YO7JFC5Y165TX+sHsxoAc0t7n2V53L4n3K75B39NUGsVascmCeYQLj
	 bhacv7m7MJTs+UZQ23DENom46qQwg/+2xEpDiTPaq4kvg2ObF6Lvf7RXmoXGcZfYplVdv
	 D/IdaO2iPLlvMLAU9W31MGgaJkXv4q1pYZZXUMsXitQYvNLms7QCcs3975oci166p4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7RPCrDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C206C60A2639;
	Wed,  9 Dec 2026 16:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7RPCrDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0151F00936;
	Wed,  9 Dec 2026 16:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835075;
	bh=a5Th3pSxstIIm1RVZ7A7Nl+1NfLabUffU1OeBN4ynME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7RPCrDBTFA+XB5XLhAo3g8ZQ8WDP+col0d/mxK4OuZAn82jQtqzprips5l/mKnt0
	 bPt9/ddbHRXw4lQdxZE9mm72OQTviC/LlRBHUk4xuUJerIUzM4P1g7E9xarbDCSKfV
	 wMQbwkowCWlflTxdBXw+s+Qg67Az5Ts3lDGEzhV/JH+ZbNdddK2DWX6uZZfaHal1UP
	 lgsaKbh2qgvkoqf956wpGFft0E5k0/Qzp/qY+6WGc8eRUZzzEY7tYaUnUH+JD9AIbP
	 xiqYMRDvwpEcjEPJCz/oNP9ec2uEsXMdilL3p8C6tex4Z0rT6FQA4N4GcpiQsO4meZ
	 RLPhKfXFL//Bg==
Message-ID: <sashiko-outbox-259192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michiel van Beers" <michielvanbeers@gmail.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-max17135-v2-1-83c7d4e04dba@gmail.com>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com>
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
Date: Wed, 09 Dec 2026 16:51:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: regulator: use items list for fixed 4-entry delay
  properties
--

commit ad5ffeaf9583f66230a65b210ea470ca26fb840a
Author: Michiel van Beers <michielvanbeers@gmail.com>

regulator: dt-bindings: Add Maxim MAX17135

This commit adds the Device Tree binding schema for the Maxim MAX17135
E-paper display PMIC.

> diff --git a/Documentation/devicetree/bindings/regulator/maxim,max17135.y=
aml b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
> new file mode 100644
> index 0000000000000..a4883827e58f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/maxim,max17135.yaml
> @@ -0,0 +1,155 @@

[ ... ]

> +  maxim,power-up-delays-ms:
> +    description:
> +      Delays t1 to t4 of the power-up sequence, for GVEE, NEG, POS and G=
VDD
> +      in that order. If absent, the values preset in the non-volatile me=
mory
> +      are used.
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      maximum: 255
> +
> +  maxim,power-down-delays-ms:
> +    description:
> +      Delays t5 to t8 of the power-down sequence, for GVDD, POS, NEG and
> +      GVEE in that order. If absent, the values preset in the non-volati=
le
> +      memory are used.
> +    minItems: 4
> +    maxItems: 4
> +    items:
> +      maximum: 255

[Severity: Low]
Should maxim,power-up-delays-ms and maxim,power-down-delays-ms use a
four-element items list with per-entry descriptions instead of listing the
rail order in the top-level description?

In DT binding schemas, fixed-length properties with distinct positional
entries describe each entry in an items list (with maximum: 255 on each
entry), which also makes explicit minItems and maxItems redundant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-max17135-v=
2-0-83c7d4e04dba@gmail.com?part=3D1
