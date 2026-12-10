Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928172;
	b=D6/exGZ63dftvGvBibN0xxdo0fcSbszQG/mpDL/Uy/gGnt+iPArO2OJWS5C3xNzRlYZV
	 n9Lnydh0YPMR1JCCBckGNy0l7hqGHgS2N0XPwAO31fm/5hfIoRhWgl33ryC75D9AqNaT7
	 vJm7+GjhioCK0yPqsm+0E8fpWTFmemo92V7SArzZ5GdoW55U581/8u94rfKSgzvpP/8io
	 7m3E3hDLi99MYmFo5Ua3ulaOEi6Ep3O1oMuoAZhCJGk7QFIQgGVd5Z1kpjBMHBc5065iV
	 D/l7zPJI1q116DHkQw/l7FgRihEqKhPSgW5EovCNBFBvLMVQ1/L3D0gqp4h8tqsNCfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928172;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SwPiI2h2IcnTXovqY/TIo8kDh5stJkViqoWQECqmSag=;
	b=fwBMXbuCl1q7frQRVJ0MdWOv1vcTSSpDaJQd6Zh2zYhQ3nlxJn1E+MjZh3xinSm16Dz/
	 U+O1LwiEBGZdAZ3j6O9CyIr1YtubEG5YqRvKmWstehO1AVvFTWhnwO2S7ZTKc49dp45jJ
	 +6I5EMSgH7lLLsAElf07RUzcFw3m88Nl+o8A3XqbG3BFq27Be0g8JGFKHQHnDVWnpAOHz
	 TfnNcnX5TuHPpeHJjTPPbWMjWmyz/n6hlZW20ohm5PPvKha9GLkNinT/2PZYRoNQV9S/K
	 lykSHb//qZbDLT9YXgmPODZiNXHjD9JHqAz4mICi80RaW3UxCY89dw54vL17+X5R1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KYo/KLiT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED43606A329;
	Thu, 10 Dec 2026 18:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYo/KLiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965C81F00A06;
	Thu, 10 Dec 2026 18:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928172;
	bh=SwPiI2h2IcnTXovqY/TIo8kDh5stJkViqoWQECqmSag=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KYo/KLiTI0N0P15zVgAzQqScZOjSxuixDxYe7SF9t1PLxdgX1jhomyzD+2zDeAu0v
	 FBVzB38+mY+C7KN0aChG8ESCAvJl+vOMcQ1AwArTiE7YZ3TiEI4Ihq7DZ4dLbl/06j
	 QtyaQYA5ZR6QoWasCyGvWwmboZQgBait2+PoQKQpaIin6SZVaNykij0dXlz0lpno6G
	 1Qqcmr7asIMa6RsOD2qdmLwhm7Ln5AyUPk4xwRTVh0mxqChwlR8aswE/XgD78iOlAe
	 VkBbMOXNrn2w52DE+r7Br4vI8ZKQnZbfpb1fvc4rYDVVQHzNjIA6UvNBExFoptmS+f
	 +7KmjqWRv9TLA==
Date: Thu, 10 Dec 2026 18:42:48 +0000
From: Conor Dooley <conor@kernel.org>
To: 3514767322@qq.com
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] dt-bindings: hwmon: add NXP PCF8591
Message-ID: <20261210-entryway-chivalry-c7d6c94c4cbc@spud>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-2-c68a0f3b769b@qq.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="85vPM9vF0AIFri92"
Content-Disposition: inline
In-Reply-To: <20261210-hwmon-pcf8591-v1-v1-2-c68a0f3b769b@qq.com>

--85vPM9vF0AIFri92
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 08:24:22PM +0800, Miao Tianzhong via B4 Relay wrote:
> From: Miao Tianzhong <3514767322@qq.com>
>=20
> Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
> converter, so that boards can instantiate the device from their
> devicetree.
>=20
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  .../devicetree/bindings/hwmon/nxp,pcf8591.yaml     | 39 ++++++++++++++++=
++++++
>  1 file changed, 39 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml b/D=
ocumentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
> new file mode 100644
> index 000000000000..b7bff64695fe
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/hwmon/nxp,pcf8591.yaml
> @@ -0,0 +1,39 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/hwmon/nxp,pcf8591.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP PCF8591 8-bit A/D and D/A converter
> +
> +maintainers:
> +  - Guenter Roeck <linux@roeck-us.net>
> +
> +description: |
> +  The PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
> +  and one analog output, controlled over I2C.
> +
> +properties:
> +  compatible:
> +    const: nxp,pcf8591
> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg

If this is all there is, surely trivial-devices.yaml would suffice?

pw-bot: changes-requested

Cheers,
Conor.

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        adc@48 {
> +            compatible =3D "nxp,pcf8591";
> +            reg =3D <0x48>;
> +        };
> +    };
>=20
> --=20
> 2.56.1
>=20
>=20

--85vPM9vF0AIFri92
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxryqAAKCRB4tDGHoIJi
0rVAAPsFp9vg+zLKdDJChIWL0MHOXylBoTuRv/hr/cSkwq0y6QD/WxD8wHcycWb5
jW4MS74tKMLsp1xteIQZi21QKB6xEg4=
=+l1X
-----END PGP SIGNATURE-----

--85vPM9vF0AIFri92--
