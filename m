Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045037;
	b=j/mnXEJV7U6HfMFws/Y8elDuKDF/8KdIXrzTwmgSOVgQzcZgN8H8gR39Ne3WX9cV7eY3
	 tLbjWbteGgfxf7e4AuBWo1Hwq/Fu9uB//WIQYPvdlVpxcC7x/N/9Eo0z+lpN2OziUt0KZ
	 nKAwtofhbTBr1tInFto6AJSsqGX1OvIfon/2qaVYdDgYFBaGI7B3uH7pUteCrdrIZYisy
	 QG4YkTyktL246EvcRNMHNmtNzOvCC2TSD9MXqJIIgP1vwv33mOYUe3FYKj7/nwpNq9WIl
	 04KMpmj/4FeRMjIXy98xVHvs/2PfOmndO01opNhgEjFl9vBDCbXfhy4r3+420mqyUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DYVjT+rz1SZzj6jcvpuABX7tIMaQLueZAaeYmmhvIkA=;
	b=d9FC20REbe0SC0NaKONyaJmql7UQmk0ImYk/6C2y8QFGG6K6EYN22RrCtFsH60/1RS+N
	 KCLrpucxfCcbGC7a3SI52uSOXPz/W9SYCKNpq4SUBEarkFBp9kFDXXYvyw3zQjWUfsP+I
	 g01tmPDmis97snfjqSmnN63wur4qfuodTqGDnb3T7zrnFZDcEw8UDEyNj6L8BRbXe2We7
	 2pNtJ+6zmJm0kC9gBbb2KJQVaS3NqQWPf6c0kJbvE/yVYs+kTQ+f64BOaGC8UXiZs1JsG
	 Vdq3vfAsdwXNM9oafBul5hLklc/usw5MrZ8n9mTCojXqQ3e2LV48+j2ec6UmA5ej+OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5xNhjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01166606A31C
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 13:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qw5xNhjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CCF91F0089B;
	Mon, 30 Nov 2026 13:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796045036;
	bh=DYVjT+rz1SZzj6jcvpuABX7tIMaQLueZAaeYmmhvIkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qw5xNhjoPhQohZGK53cpNebFAYlZIhr9hqq9imRuELycd57Y9kov/rLFAaeu2j+78
	 QXkLk6Af2PJknKFJJYrQAEwMEoJgufPcL4L2BZicRPChznEbldK0pRJX5Viu0i3mUA
	 taIbZgOn1+Y+u3us0gitYpH0PacmKln4WtRMGbYhb9KXuwW1eBj4hFUeH57lmfQwT3
	 xNodhda2PcpwvSExyfUT9TiAfnnXHmAY/P9iduyMna0SDScOcxQhNkOd+A3tduodc8
	 6uu4B37lwfnZPthQZDrr+DmCv8ul2IyQpCF5Sqz3PijMJtobalgbLYb8ioPtoK2zqz
	 eOQ8LUncSsItg==
Message-ID: <sashiko-outbox-241224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (lan966x) Select the MMIO regmap backend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261130132053.82864-1-hppiscas@163.com>
References: <20261130132053.82864-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:23:54 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> lan966x-hwmon.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130132053.8286=
4-1-hppiscas@163.com?part=3D1
