Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024642;
	b=l0rM4aOpjg9aHjiVEvswGQxNQKdxvZcACzIhUHJSDfioHnOWQa52MG8sT5amEcQ/ZOgl
	 XMbZmiQ/GbNTM9eaiA5NniL9E4HHkxLoX/O1+T8LVIvorWHi8W70M8/JKXwEMSXZ0CaSH
	 CG20UjFwb9vVPQ14PG/SXGMqoG0SL18lt+Gr1ki4DWSIxPZLU2UTe7fZ1HZOnzEcwavjD
	 1bQBnxXVaV3fOxVxrefGbMy7oRUfeFoCRo2sVsJsB2atBtoemDKGXrWgIPR7psfxpmWhH
	 OoPduU+R61Fwv2i8wCvJ0yBk2j3zNXASYm2kqLssG+QtUnsT/7vhRhrBDSmMSR1ZhTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024642;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4rxjQdLUmxxrD9Dn794wQUyw6/EPZvCdU9PSFvWa0Wg=;
	b=4JnR/B0xTPR1voSTcPIZfSu2RkmmevicnCkYSGaKzD/Y4sK35cvA5LjNQ3c7ETdSV8p6
	 Y1NvcGIbtwl7fWqWLXjHF63EwEl3D6BAFSwL4Lop2IBqVNEIiQ23wAqP/VGbCF2jWjM/X
	 9pkVULruwNTtuzNivEw5A8++p0ttgms7DzSzOyDlbYdxtrbmHWQA90LF8AW7NL+O/bfQS
	 7sbESOeaU+6vnK9jbN9tsOq7ythHoz2Y+bucp0AfUz94ak9Tyvi+5oUhT68fjna5EprQG
	 2U1rmq3aWwO2eVjB6A5erMkTVaZmPFxz+jNvLSRUh+Uj67YEqw/8R88l5gnwxMyDXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT+hSSua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B38606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT+hSSua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3BC1F000D9;
	Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024642;
	bh=4rxjQdLUmxxrD9Dn794wQUyw6/EPZvCdU9PSFvWa0Wg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NT+hSSuatWtzsYm0OLSebQBDNTSKzeDqXDXDQkC3Ujn4k6Y0u74z0o/CZvGnXI1gz
	 K4DxUZhGJmdJPa+BlA7YHlTJfFGigEwkOK49T5SHFjoEI+H/1W4RibAtkh8nSkzQIb
	 0n3UA2tcCGdlXfIl6hE4Me+eEpETL9PMnCFnJt1rlJp2bwLynbIJ2w6b6diitzGhBz
	 SUTvoBkBgMowWC5zRygqsTmaROkC2UvkLO0RWaZBL8GGBrE8xkGMrb0Q6WRVrMJEFi
	 86fxfocsoLDtvT8lXR6Gv37A3XBDkWVGCrLTf3rbZsymGQxwBEgrJRaWiapqIC7i4Y
	 9R1IcuWcjuCCg==
Message-ID: <sashiko-outbox-285966@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (asus_wmi_sensors) Fix memory leak when
 refreshing sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Lloyd" <aaron.ilift@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261223111129.126145-1-aaron.ilift@gmail.com>
References: <20261223111129.126145-1-aaron.ilift@gmail.com>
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
Date: Wed, 23 Dec 2026 11:17:21 +0000

> From: Aaron Lloyd <aaron@iterationlab.io>
>=20
> asus_wmi_update_buffer() passes an ACPI_ALLOCATE_BUFFER output buffer to
> the firmware's update method but never frees the object returned in it.
> The method returns an integer on the supported boards checked, so each
> refresh leaks 32 bytes. Reading a sensor triggers a refresh at most once
> a second for each sensor source, and any user can read the sensors.
>=20
> The driver does not use the returned object. Pass NULL instead of an
> output buffer so that ACPICA discards it.
>=20
> Fixes: 548820e21ce1 ("hwmon: (asus_wmi_sensors) Support X370 Asus WMI.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111129.1261=
45-1-aaron.ilift@gmail.com?part=3D1
