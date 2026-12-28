Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457409;
	b=hAj33J+6kfbmPBLUTtUJ8d5EO3vlvMjQHo9umjqI2JLgXjiRVRCyggAFSG7OjxMcpbh4
	 tfZH2aDoDrYq00B606YfUEZlw0liCaMsMIFsNLxvzlL1UA7O8UkeSv9o1I9TxO7w9O+OM
	 jnPq+XPm9OEhCGE2tU9T+/z2yxFUlaUU6dLpA4G7ixORON7sOMjSybuN0LZpXw9/Jp5Wa
	 XuE0z7GgmHMNwg4obGj1dYUriIx0bRztBp8NDY1Wf5nes1gQPAPciv6qKcgIyfU9RXTXD
	 HzposjPi42pqYEdfNRCIhaOS5d+s6deltyd6Bb2aqayaT9m6dbtA5nFvpYCEP97xXRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dNqkL6YKinUGob8EJPhGMPcWHNWkJHcrCuXDGc4Qtd4=;
	b=srhVYXtT/O3MwMPhAIVLrEHSuu/v+LicKd66yNkB6tB8c4oegIN9MY9tNlglZknyf7um
	 +jn00LzO5bzaPT8LCjISZA0iwVGw8meAHWy+FUcqbDHCL9s1KH61OF4+ZlC5bUTPtOgqa
	 vhDX78Uo3yR8BP8iII/+Uq6CRMfua8iOwuv+yrVtC7R8DwnVM0/o1MfKN4HNsa3i5hb/U
	 te5HKw2yf34ueLF5poJRWgspIklxo4EfYC4tk3oJcCx/LBXgvfhBmsUT/SDP2UHsgRQHq
	 7CpM+6qluT1vnbS1pgAYEoYoW5Tl9aZ+s4qfj5M+PNKmjzkSWvW1wrk8QySnd0AGcUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrV+ww+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503E7606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 11:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrV+ww+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C54831F000D9;
	Mon, 28 Dec 2026 11:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798457408;
	bh=dNqkL6YKinUGob8EJPhGMPcWHNWkJHcrCuXDGc4Qtd4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OrV+ww+evIXGxBfdsIQOS2A6mRItV+aQSTyV2Fo/WBhkdpXUgyzIAnRfgaPhJCVeS
	 3BmbNYdNImuSfcNrm1EGi24jyU0k7Gaam/c+2nWnztyqXtK3o4nOTlZDPXLWu5Ysbs
	 hQ+w675wKDCTmgshs/xCB0PTuj0GeAsef9PV5Xm9S9lamJjffDoUMO3nVpMmF8YoRP
	 j31RNRzYuHcHHx698VHmjKWCQsX4zRkFQxI0l1/B7cbgaqKYMYWKNag0Szo5O0TQgG
	 9IPo5mpmL1WRTZ6W0ehVakYcwxqYrFS5gXfV7iueqiEcT81jyvO2IXujqX0xCWM/HF
	 mlRpo+tfvbMMw==
Message-ID: <sashiko-outbox-290307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Enable fan control on ASRock B650
 Steel Legend WiFi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nick Ermakov" <e@4779.name>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261228112442.3672567-1-e@4779.name>
References: <20261228112442.3672567-1-e@4779.name>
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
Date: Mon, 28 Dec 2026 11:30:08 +0000

> The NCT6686D on the ASRock B650 Steel Legend WiFi (customer ID 0x163e)
> uses the same fan mode register and configuration phase as the NCT6687D-R
> on MSI boards.
>=20
> Enable fan control for channels 0 to 5 on this board, and list the board
> in the documentation next to the B850.
>=20
> Tested with the driver built as an out-of-tree module on 7.3.6, with
> the state of the hwmon-next tree on 2026-12-07 plus this change: with
> pwm2_enable set to 1, pwm2 written as 120, 160 and 89 gives 1654, 2080
> and 1411 RPM on fan2. Writing 2 returns the fan to the BIOS curve, and
> so does unloading the driver with the channel in manual mode. The same
> build has run the pump and one case fan of this board in manual mode
> since 2026-12-08.
>=20
> This patch and its changelog were drafted with an AI coding assistant
> (the pi agent with the GLM 5.4 model), which also ran the tests above on
> my board with me present. I reviewed both.
>=20
> Signed-off-by: Nick Ermakov <e@4779.name>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228112442.3672=
567-1-e@4779.name?part=3D1
