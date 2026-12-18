Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599930;
	b=xPzW4f3MyuGmhX+tl3E9b+lBCO/D6bh2MZWbKplnvPV82WmGDscLskeMsC5lGm6bQVzS
	 xuaIOcChtw9hsMGfZuVrvGOaV2BhZUkyuRnCBqEYSoi+0lzzT64G9w1fXSCzaEneuLcOn
	 bDlLOpgIygZxLT1BWaKMnD9zjaJYmLe3Hm/6GvR56h9plCfNZFb9XoWAQwpylGDa5ivYE
	 e2abCcqLgXlEKgAZn2v9OwamjLf+pr/Uds6KkbN3CVQ0/L7S139AlknXjMbYLs0ZFy3KN
	 1rOIdrsaZ3ZP7fxGJc0Gt2IHhAqiUbDiIB60dJ0VL1ZaaFcKiTpPa8d2v5pus8WAgsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vmPEZbkGNGGjFwz+T1XI2s0IWmY6Q0/w4hwjfx7AuRI=;
	b=Tsc8tBjHAQAyI8ej3xAWfSGrQ4clBNUom4SkNP1Uf2hTqpQc8MtgdC5HMl4SxeJW+7co
	 2qSRYilUYGfJzMYI5IO/NJ+1bQUv3CYrZgFZMa848yTOu+ez9u6WEt7ZzUxC3e7AHbo60
	 LRfnqxqNrOYfN69obCp8iysIRdUyJKmNABXwXeBi+lHlGtFmqW0VqgJgRVqqHf0XdodPM
	 ldL2ssU/1fbTDhws1HM7X5UOFoOYXB8xx+l37nS6eXO9vBt8CByrvnZdELLgnqQGBmF/n
	 EYUnvL2t4OumkfAMA82u4r1fVzW08QN9Krrvf8M6FnSwGrHXRR2OYqud695GI2lxeuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSxWE9Ht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDD8606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 13:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSxWE9Ht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EB21F000DB;
	Fri, 18 Dec 2026 13:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599929;
	bh=vmPEZbkGNGGjFwz+T1XI2s0IWmY6Q0/w4hwjfx7AuRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSxWE9HtFSIDAuXE5H2DJxDiUsef2SH4FdSzH7TcVbMTK5mFBpJyex+4n92F0h8Sg
	 OoO0Kal0SyTaPp+tnyswba25N9ZeKyD0J3ocfwicA3usryXhUmkuBtH+Chev+YgvDQ
	 V2C1aNlAUOSz6VPD4Qz35pkQ3rBYC24cgqnxo1JW1jPzXB+Lxng4ylj6cFDza9Vg5m
	 sFkItYhu+cHh87vJ5tVE7XRxbOdvvCKBjdsBqUH+PTY6E+XRN4fIz3IU9YVA8Ix6uc
	 k5cEZcFtGIdTF8lVgfXR/MRL8vMVUNm8NXIh/fqr85X4ZF5+VOBi81LRNejnyUL1pQ
	 LLkaJtxs6CKbg==
Message-ID: <sashiko-outbox-277752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full
 speed via pwm1_enable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladyslav Karpenko" <karpenkovladyslav227@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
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
Date: Fri, 18 Dec 2026 13:18:49 +0000

> The Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) has no LENOVO_FAN_TEST_DATA
> and its per-fan RPM setters are no-ops, so its fans are exposed
> read-only. Its LENOVO_CAPABILITY_DATA_00 still advertises the global Fan
> Full Speed switch, which toggles all fans between automatic control and
> full speed.
>=20
> When no fan channel is tunable and the switch is advertised with GET and
> SET support and an initial read succeeds, expose pwm1_enable without
> pwm1. Accept 0 (full speed) and 2 (auto) and return -EINVAL otherwise.
> Per-channel control already owns pwmX_enable with 0 simulated through
> the RPM setter, so prefer per-channel control whenever it is exposed.
>=20
> SetFeatureValue() gives no reliable confirmation that a write took
> effect (the no-op RPM setters on this laptop return 0), so read the
> switch back after each write and return -EIO on a mismatch.
>=20
> On the tested laptop, the EC retains the switch across platform profile
> changes but acts on it only on AC power in the custom profile, where
> both fans ramp to 5200 RPM. In other profiles or on battery, pwm1_enable
> still reads 0 while the switch is set, even though the fans follow the
> automatic curve. Do not gate writes on the GameZone thermal mode: the
> HWMON interface does not depend on lenovo-wmi-gamezone, and GameZone
> still reports custom on battery.
>=20
> Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-feat-lenov=
o-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com?part=3D1
