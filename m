Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913882;
	b=fZyQo0Voop2LV2A2hoR4GQ59Cl1fQKf0jX6t3ADbZsoiGGRcWGJvUQQhSctAPsxcsirH
	 S43X7dJWvNs9dynDKlA7h0hKqLeos4nViSqJWGCq1nFy338M/3rD0Do0H/G0Eg1SwhLAK
	 HYsV5dIW1c4xzY3nM1WyOme/LleN5QZR0apwkIlDpirgHvZhKWWTll/hzGTGeNYwmGKPi
	 zfaH9ctrQsEMomexEcVSWRrCNpimZh4RFy/XTkL5Y9tr8j3/N4OnxapFfRljTU7JGbiTn
	 b0/TceJA5VorgKKJb9aWwYXFtp8DrVbOxSHXMSMohHnfq0lYbWz4JQMxZFKoLc4qL4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fI+ahuf4v/XViL8nTyN3LnHDZniwET9C0rx40Fq0tlY=;
	b=Sx/S+pVBTO1NDWYBAZYrhH59Axjcc3oFEewwIcIfzRQ+7YdJOFu9q2udAcAAKcK/D/p6
	 CdSAgxTzTwAm7G2PiCuGq8KPbBi98qu+X2IRtNIcl7xZ+3Pj1GE+xr8ZD3c2YsvMXXk/o
	 59GQEMBdYPzYuNBUHwStynRGzrTWzLmRlIrvAkwjJAmoZzuRE3Ni/bLjXdcvHUUpBzhkT
	 oTYv1TzKcjVEp4r78bGUCfJFzm429NbXSNcTLQ0JJ26BlW6q4lQ5+JleXEgJauQlx4I+s
	 DiwuHtsOLPDn71BCkjjwnsMoj/vHiLIkv/9xmb5GrPhoq6iKia2UriGUMzZT/oi1UMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7HpaLhU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AFF8606A31A;
	Thu, 10 Dec 2026 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7HpaLhU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAFF01F0092B;
	Thu, 10 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913881;
	bh=fI+ahuf4v/XViL8nTyN3LnHDZniwET9C0rx40Fq0tlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n7HpaLhUvhlxAwGTAH5LnfiBm6tsBUu3v1kvduKzRoEvwwSjbOD3a2NcYrFZyj151
	 PfjFDyMlntYasDnzXU32RmwSTpFVLaOQDtHJDm4cdpBE3wWgRV2nYRaU0vEoJ7Y7Mn
	 PCjTj1LaTNk7FEUpYq1/eSAZD00ghRS0Lmhk+4DBqx1OG3cA6KfhpDPWEk0spDfwRj
	 lngEuJEXSll77/1DWn44jMHDabQPQRUZcJMe4IGoee3G+lDZ0umi5kmEkX4CHSuxP1
	 YoXVKdqHowmWp4OOwEAYCjFKNdCVEkPttZCnIZX8obdsIInmfRhGZjZCwn48G5Mhqh
	 rKRSk5cgiyTMQ==
Message-ID: <sashiko-outbox-261339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/4] iio: core: add IIO_CHARGE channel type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ariana Lazar" <ariana.lazar@microchip.com>
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-pac1711-v6-2-2be708c1376d@microchip.com>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
 <20261210-pac1711-v6-2-2be708c1376d@microchip.com>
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
Date: Thu, 10 Dec 2026 14:44:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iio: ABI: outdated KernelVersion 7.4 for in_charge_raw
--

commit 36d27837ce28cb251b3e3a63b0a24208142253e3
Author: Ariana Lazar <ariana.lazar@microchip.com>

iio: core: add IIO_CHARGE channel type

This commit adds the IIO_CHARGE channel type for Coulomb counters along
with its sysfs ABI documentation and iio_event_monitor support.

> diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/=
testing/sysfs-bus-iio
> index a4f5595722ade..3d569a2169c21 100644
> --- a/Documentation/ABI/testing/sysfs-bus-iio
> +++ b/Documentation/ABI/testing/sysfs-bus-iio

[ ... ]

> @@ -2509,3 +2512,13 @@ Description:
>  		Raw (unscaled) volumetric flow rate reading from the channel.
>  		To convert to standard units (cubic metres per second, m^3/s)
>  		apply the channel's _scale (and _offset, when present).
> +
> +What:		/sys/bus/iio/devices/iio:deviceX/in_charge_raw
> +What:		/sys/bus/iio/devices/iio:deviceX/in_chargeY_raw
> +KernelVersion:	7.4

[Severity: Low]
Should KernelVersion be updated to at least 7.5, or omitted?  The 7.4
merge window has already closed, so this ABI entry will not land in 7.4
(and Documentation/ABI/README notes that KernelVersion is optional).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-pac1711-v6=
-0-2be708c1376d@microchip.com?part=3D2
