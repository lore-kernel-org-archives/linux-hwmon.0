Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108375;
	b=d1K+hWANA8Qni2ZzG5y6e2dRfGI2iCQIZhFXqx2+jjL29QrOtKT8JDvacD1mOGAbNqas
	 ljXVx3XYNWCrx+vR9znS8E7BWfUk55QHYi8LsVnMudPcIRALRfHxPIECuRd8osxeToHYg
	 +1Rwe4AWL76YC/FBqLHZAr26Oufar/twQm3TIp8dyeZ6lnbJm4LDQGUdZG//JJBps/3J5
	 ggGfp4qAtNw+/YccebIx5TSYYyZeki4Yi+36fv5WXZxssIoLyvzODhTCote7g6r76q7Be
	 uWIgrEJilTF4eGpYVtECPyZUBBFLL4cqa3HKGTpV46z7X5HpxCjcpPNeuhncjTqEBHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QkuZhP3l6yrvmBHPQxKoMCbBkhpMjC4nxKAZ7jPpXQk=;
	b=fVaWZ4XwemWhz/jR9yO4Phby7rSJUkGvC4LiY+5+tSVg+9CAtJx7kxnuanpgE2n9B852
	 /Q0+rGtWKtHdWXESjQSBwX/3ct1L5ZP+te2Ez+qeHKlOgeQNVSEgdGeSQKtViieAVYR8W
	 HtQN1D2ZtSixrWYECQieIAlII/ElEt5CUmwbIuydW5cmTOr7rYWlj6c8YbF/NG0tP02MS
	 tt3LXswf4oXQ9SfLUrGd60s4sa6bOceggQlikXBqFVG7q52JBbNM3gkvOsvi/X3LfUn+w
	 feRx6KmJ9HfBzw8smdWrt8MWtcV1uy33lozGCD9G8O2FkGJLMMG9PUdSgXOIryeqJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jn/K42K6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E72F606A320
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 10:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jn/K42K6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667AC1F000DA;
	Thu, 24 Dec 2026 10:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798108375;
	bh=QkuZhP3l6yrvmBHPQxKoMCbBkhpMjC4nxKAZ7jPpXQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jn/K42K6UQrunOSo+/pNGJ1quqktmZd4BPOP8sVjoDRMzIyQik5afAwVuCRkvnPgb
	 caZxCgkHF+R0M8I9Ta9ldl9D5wtv+SIQQ0j/VqpqYNV+POWvTy0zTTWqV01ILuAJjU
	 IA+HwT26/gqFh22EAWX+ZC5KmPfd/Ursd0EkQrfSGdAXJJw0pv/nIquCZ9SrUwjn61
	 +p7vventbwxx0O4kdSial2WKUVI2rA9OIVpXnO6qMurLQD2irkkHQ2jNGumxU/vbaj
	 kwl4LhUZKedlLupSnq/5qyrvRWLiKdPN0Ws2I44x7ZAjaTH+zsjQ1nng+twuKLQwOo
	 0Q+9nnjiJD9fQ==
Message-ID: <sashiko-outbox-287197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (max6620) Limit the fan target count to its
 register width
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261224102629.1988131-1-luciano@lucianonery.dev>
References: <20261224102629.1988131-1-luciano@lucianonery.dev>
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
Date: Thu, 24 Dec 2026 10:32:55 +0000

> The target TACH count has 11 bits, but the count computed from the
> requested speed can be larger, and the excess bits are dropped when it is
> written. The fan is then told to run at a different, usually much higher
> speed than requested: with fan1_div set to 32, writing 3000 to
> fan1_target programs a count of 573 instead of 2621, which is 13724 RPM.
> The default divisor of 2 is affected at 240 RPM, the lowest speed the
> driver accepts, where the programmed count is 0.
>=20
> A count of 0x7ff is not a speed either. According to the datasheet it
> makes the drive voltage go to 0 V immediately, to shut down the fan.
>=20
> Limit the count to 0x7fe, which selects the slowest speed that the
> divisor can express.
>=20
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.
>=20
> Tested in QEMU with i2c-stub only, not on real hardware.
>=20
> Fixes: e8ac01e5db32 ("hwmon: Add Maxim MAX6620 hardware monitoring driver=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224102629.1988=
131-1-luciano@lucianonery.dev?part=3D1
