Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150930;
	b=4rkfI2y7YgywuNs6W2NVZnhKrhxRDbFd1bC0frDh/twKH2yVqsAQ3Aq2lzyVOaxB9Qcq
	 7+vu7gWb3E+LPz8BJT0Dt8JgTx6Rmer6y5rlDo4oG/OkwODPKG8NFjEZ9ZgCUdDxdpNZy
	 ilIyGzIoSTz/7tJYTiXzmhn2JFWtYQDoAcVjDLIkDiYjpptP0cNPWsb1TRzuljITfP6gR
	 Xrhp6dA9L4SVlRL2N9bvN7vryp/h1OKK+P5W0+sFCDJGrSquFMN/A+qz6xcr2WFHVJ8du
	 cLWCp1C6fBi59oaMujpth4gD/ZIDb5YA0f4X+lv0+lM/GV8EDZKM5uEIwCWbV6GeeBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w1tFPBNiFo7r3o56PpCuMga8p2Jx2gzksQF+H+njt4I=;
	b=zPJVU+fqeFjSesE6icaPnquMSTb0Nf8BP8Gqft4xGCPFhxlmA+QX2mxW8jBkN/4xwqCg
	 wLH6Jsu82cWkQaxx/9WJrIpQK966PLttLRRovhqfcwVJOF8MN+WPRuAjFzt5IhKL18l77
	 CjDMOh5ELHpy/gKWOJXdObnri/xoAuLsI2kJakfE8sLoUAsowLZnd1QTT8N7EuKhQ2U07
	 6BsqZCKgs4+BLJLz7kIGEGE3IKCEKBhBQxrz091DjZHwlmHpF1GpUChmXsV/ypCbcPwz8
	 iNabRzGEBRNzYkAtzkDVE6nAPM72Zytn0q77tE6VjFUJ6oYhwb5V0I9oBt0+59Yyzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0QJhQPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D915606A325;
	Tue,  1 Dec 2026 18:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0QJhQPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6188A1F00897;
	Tue,  1 Dec 2026 18:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150929;
	bh=w1tFPBNiFo7r3o56PpCuMga8p2Jx2gzksQF+H+njt4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T0QJhQPCLRfFcSGTpoCbaepK8a2G8F2fihhv//rzmgKkOYf6kdWfvl2n6rZqyg4HJ
	 NnI7PJJyS8lxwP7C5BWcixyRLrme54wyOmqZXAFAcKFAzs/4ZmaJkQaI3kzuzglPBp
	 kYJ1QHCrOVomaNmrIifF1VSdOZGs4MfgDRrpLpVPBCwrG6nBp2xEwHlGyGl0nrlVJI
	 wN+Gq17yQWVx/J8I9yceMhbKWYMH5hIPA7jxl6qe3NGccy6SqdYXEosGhCGh71G0yJ
	 J+bgRB/xtLtACCdAuACPPrY99nHv0iRYonf29PVLnif1uED6Ll0wrJ3B/o8SbD7KDz
	 jaEKd0Zph2vIg==
Message-ID: <sashiko-outbox-243998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] hwmon: (max20751): Add support for MAX20754
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201183859.2704824-2-dghosh@juniper.net>
References: <20261201183859.2704824-1-dghosh@juniper.net>
 <20261201183859.2704824-2-dghosh@juniper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 18:48:48 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] docs: hwmon: broken max20754 toctree entry in
  Documentation/hwmon/index.rst
- [Low] hwmon: (max20751) Kconfig and sysfs doc not updated for MAX20754
--

commit f8c1a12d192b45df3e5f2a2b4fe1c6ed4c75f02e
Author: Georgi Vlaev <gvlaev@juniper.net>

hwmon: (max20751): Add support for MAX20754

This commit adds support and documentation for the Maxim MAX20754 PMBus pow=
er
controller to the max20751 driver.

> diff --git a/Documentation/hwmon/index.rst b/Documentation/hwmon/index.rst
> index ddfcd077d96e7..f6b489260b30c 100644
> --- a/Documentation/hwmon/index.rst
> +++ b/Documentation/hwmon/index.rst
> @@ -173,6 +173,7 @@ Hardware Monitoring Kernel Drivers
>     max17616
>     max20730
>     max20751
> +   max20754
>     max20826
>     max20830
>     max20860a

[Severity: Low]
Does adding max20754 to the toctree in Documentation/hwmon/index.rst break
make htmldocs?  MAX20754 is documented in Documentation/hwmon/max20751.rst
rather than in a separate Documentation/hwmon/max20754.rst file.

[ ... ]

> diff --git a/drivers/hwmon/pmbus/max20751.c b/drivers/hwmon/pmbus/max2075=
1.c
> index e85676433dca1..92103ca5b5758 100644
> --- a/drivers/hwmon/pmbus/max20751.c
> +++ b/drivers/hwmon/pmbus/max20751.c
> @@ -1,6 +1,6 @@
>  // SPDX-License-Identifier: GPL-2.0-or-later
>  /*
> - * Hardware monitoring driver for Maxim MAX20751
> + * Hardware monitoring driver for Maxim MAX20751, MAX20754
>   *
>   * Copyright (c) 2015 Guenter Roeck
>   */
> @@ -12,27 +12,47 @@
>  #include <linux/i2c.h>
>  #include "pmbus.h"
> =20
> -static struct pmbus_driver_info max20751_info =3D {
> -	.pages =3D 1,
> -	.format[PSC_VOLTAGE_IN] =3D linear,
> -	.format[PSC_VOLTAGE_OUT] =3D vid,
> -	.vrm_version[0] =3D vr12,
> -	.format[PSC_TEMPERATURE] =3D linear,
> -	.format[PSC_CURRENT_OUT] =3D linear,
> -	.format[PSC_POWER] =3D linear,
> -	.func[0] =3D PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
> -		PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
> -		PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
> -		PMBUS_HAVE_POUT,
> +enum chips { max20751, max20754 };
> +
> +static struct pmbus_driver_info max20751_info[] =3D {
> +	[max20751] =3D {
> +		.pages =3D 1,
> +		.format[PSC_VOLTAGE_IN] =3D linear,
> +		.format[PSC_VOLTAGE_OUT] =3D vid,
> +		.vrm_version[0] =3D vr12,
> +		.format[PSC_TEMPERATURE] =3D linear,
> +		.format[PSC_CURRENT_OUT] =3D linear,
> +		.format[PSC_POWER] =3D linear,
> +		.func[0] =3D PMBUS_HAVE_VIN | PMBUS_HAVE_VOUT |
> +			PMBUS_HAVE_STATUS_VOUT |
> +			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
> +			PMBUS_HAVE_POUT,
> +	},
> +	[max20754] =3D {
> +		.pages =3D 1,
> +		.format[PSC_VOLTAGE_IN] =3D linear,
> +		.format[PSC_VOLTAGE_OUT] =3D linear,
> +		.format[PSC_TEMPERATURE] =3D linear,
> +		.format[PSC_CURRENT_OUT] =3D linear,
> +		.func[0] =3D PMBUS_HAVE_VIN | PMBUS_HAVE_STATUS_INPUT |
> +			PMBUS_HAVE_VOUT | PMBUS_HAVE_STATUS_VOUT |
> +			PMBUS_HAVE_IOUT | PMBUS_HAVE_STATUS_IOUT |
> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_STATUS_TEMP |
> +			PMBUS_HAVE_TEMP2,
> +	},
>  };

[Severity: Low]
Should SENSORS_MAX20751 in drivers/hwmon/pmbus/Kconfig and the Sysfs entries
table in Documentation/hwmon/max20751.rst also be updated for MAX20754?
Kconfig only mentions MAX20751, and Documentation/hwmon/max20751.rst does n=
ot
document the temp2 attributes enabled by PMBUS_HAVE_TEMP2 or note that the
power1 attributes apply only to MAX20751.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201183859.2704=
824-1-dghosh@juniper.net?part=3D1
