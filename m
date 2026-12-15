Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318381;
	b=5BUqypVMzi/u2qwe6J4yRthTpFZNcupIHRl6t/XQKNCYKRjvCKA34yHczJ+Q+0J0zMN/
	 xOFfIHwCOsFj74dp37yGq644JJJbDWKFNC8GdrNAEb9VWUtLFJcQAv7TNxAzzCXCzy2JF
	 i4e09q1L5LZ+4eJTnkirWhC+NWOjKWGp6SxxzFDorNLbSKsVCx0HwjRQRYRQvQ/6NeF4r
	 h50r29YMNHoYpuo5RikQouSmOQglZfjRY8NEiukyPAp0wZ/rm+D+NY3hxiimGMSCB8ZrX
	 LrMog3WozDN/dm2yNhwQdWMcVwrNSeXuhf5RyghEqMUfn3i6kijU79CcGWqgLG00zzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fS4wiUwOuErFlG0+BjxUhfgYogqPQf1WLktOF4IaVuk=;
	b=VATYE1bl7jZsUmdyPxSbOwDbKqbFyARCpkLS1ahXE529b2NR33MUQ2HwNzQh15GSBVdN
	 UQ2QW04KvAoLE/7KtNEAwlCRVU709PtpQ52gsyvmmNd3gTSb3LksyN2QOtENbrhIfX9KU
	 oDBF5VEueUPb+MW9CkH3J0OSt4OZ7IedJRX4+uE/xXIvhIiX+CMEwvyq7vQps5pqb1D7a
	 yKqwJU4b2Zt++d4D+SHQP8XAqGvJKr2luFKsGT9anBr3iT1+vz70JTADY6JXO2s5j8AhE
	 pNz3tuhlXwV/G4C06bypRwEVL+4yWNjaOIqmd0VsG/cF4EUm/o0Jcxo8byWph5t0LiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1O8xP7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1426606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 07:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1O8xP7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED4D1F01564;
	Tue, 15 Dec 2026 07:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318381;
	bh=fS4wiUwOuErFlG0+BjxUhfgYogqPQf1WLktOF4IaVuk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=J1O8xP7GoXm7KvP/b0mJzyN7SwghjlpYm1lUiGo0RNIq6/+QqNlPql3bdueTcSR0E
	 y34XPAtoOv+yaU27/dLjApW88tFC2JH6kih2xL33E+w9Vxj1edP+MC42uhzus7mzva
	 yL3sH+6FFjQUc7DGFEPtA4ntdb0YkzWZL8lflru756gx3K8u45y5PzRcC6Kya38wHr
	 jX86Sc+Mn/u8038kLERHthJnnkBzKqXnfs6gwcRFTnBaiB8NgTYa2Sz5Mdb5QkHlhn
	 M9wgbT++BbFf+6ASLAYUNWSOQ0DjWvh/eUSOhurM1VhrVmXrvlmsB5JqUpr/V7+C7C
	 E5gBgrs+txFFw==
Message-ID: <sashiko-outbox-270101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] hwmon: (lenovo-shm-sensors) Document the
 NCT6692D
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiqi Li" <lijq9@lenovo.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261215070019.32490-3-lijq9@lenovo.com>
References: <20261215070019.32490-1-lijq9@lenovo.com>
 <20261215070019.32490-3-lijq9@lenovo.com>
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
Date: Tue, 15 Dec 2026 07:06:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] hwmon: lenovo-shm-sensors doc omits NCT6692D despite commit
  subject
- [Low] hwmon: lenovo-shm-sensors sysfs table lists temp[1-5]_label
  unconditionally
--

commit 724ce4c52b0660d1f24b32b1d0d39ec9d3139d73
Author: Jiqi Li <lijq9@lenovo.com>

hwmon: (lenovo-shm-sensors) Document the NCT6692D

This commit adds the Lenovo ThinkStation P3 Tower (board 1064) to the
supported systems list in lenovo-shm-sensors.rst and notes which
temperature channels carry labels on that board.

> hwmon: (lenovo-shm-sensors) Document the NCT6692D

[Severity: Low]
Should Documentation/hwmon/lenovo-shm-sensors.rst mention the NCT6692D?

The subject says to document the NCT6692D, which commit "hwmon:
(lenovo-shm-sensors) Add support for the NCT6692D" added to
lenovo_shm_chips[], but NCT6692D does not appear anywhere in the file.
The Description section still names only the Nuvoton NCT6801D, which
implies board 1064 uses an NCT6801D and means searches for NCT6692D in
Documentation/ will miss this driver.

> diff --git a/Documentation/hwmon/lenovo-shm-sensors.rst b/Documentation/h=
wmon/lenovo-shm-sensors.rst
> index d4534398ddaaf..917d30a6e027d 100644
> --- a/Documentation/hwmon/lenovo-shm-sensors.rst
> +++ b/Documentation/hwmon/lenovo-shm-sensors.rst

[ ... ]

> @@ -27,7 +28,9 @@ than by the controller, and therefore differs between m=
achines. The
>  driver selects a layout by DMI and then checks that the candidate window
>  holds plausible sensor data before exposing it, so a machine whose
>  firmware lays the window out differently reports no sensors rather than
> -incorrect ones.
> +incorrect ones. On the 1064 board the offsets are the same; its firmware
> +describes the CPU, PCH and system temperatures, so those channels carry
> +labels there, while the remaining ones and the fan headers do not.
> =20
>  Sysfs interface
>  ---------------

[Severity: Low]
Should temp[1-5]_label in the Sysfs interface table below also be
qualified as conditional on the layout?

On board 1064, lenovo_shm_temps_p3twr_g1[] leaves two temperature
channels with NULL labels and lenovo_shm_is_visible() omits the
corresponding sysfs attributes.  The table currently qualifies
fan[1-10]_label as "Fan label, when the layout names it." while still
listing temp[1-5]_label unconditionally as "Temperature label.".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215070019.3249=
0-1-lijq9@lenovo.com?part=3D2
