Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236284;
	b=Kb5WfQ4lMQAcPdSSyR8Cuq6iXy+I2gTYOGdsMHAEXukdgeGxuD9dhX53yxPl/GAVX8wD
	 rR7VUFU5Q6OPdydCV1LexPp4hiGXRCZdxmz/wKNyJ2E0SB2NoVSGjFYIsZPUErnJZGc9T
	 L8+HxNCoPipIXssfyCi8FcqkG7VTtHwTTMC7jqvhfFACb7Ghp2rgfAnOpMZuz+L+yyOyA
	 n0v40s+EnM6iQy1IOzy7PsPJbD+FMsSEg/R+6dSkSlCIc3fifm/Emq1j9srat3wAzyyE8
	 i5hNroJQTBZS2GQLU/8s/1wu/gUx1Tq+24IMDlOgxgq3vj89LlFolFGxkWKpEUsgqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236284;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NWoEEK/zmzQ/RwtK+Ls93Ju1UGiO7/kj4Vaybo7UJv4=;
	b=HNcTxOXuNilkPN+3iS6hC/hi93u9bv57EK1bknIxmNomxH06h6W0gSSGw3SjUE9egPNR
	 1d/pdCDr24IIr96WYNqLnaArdXTKdzD65O0K3QuyzVsDP8kWqii/cCRQVtYUR3KPlDXpp
	 q88q68M7LL0bLcMD2Wp3RSptRRvATPujeJ9exFGIvfAZ4Mm8eNg5cbqMa+qQmaniSYQ7R
	 GU9Nq5vMHNbtsnLGs/xbovpcR03nZDp9eVDm6C6X/kvQglioduTX1VUU+/L8RYXATaVqO
	 uefMMnZ/3U922jFDR0WcbwN6oA88iWturYi/LDbjEfEIlYXzbcFwoQKePoALNFPJWhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXjlPqNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9A2606A682
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXjlPqNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7811F00936;
	Mon, 14 Dec 2026 08:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236283;
	bh=NWoEEK/zmzQ/RwtK+Ls93Ju1UGiO7/kj4Vaybo7UJv4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXjlPqNzuZwcFpynpIpWarAYdWt6rNj3qBJZdptDiOB1WoY60EiIEQJO3HK9+TI3Z
	 LxRc9lFc4DzDMvdc/6+KMRFNuqfJnqJWoSw00GxWBYRwZXySsMmBdU7OQ+bzuLXfGa
	 Zeb63C21704jaqiTgmPBfwpwv/3EBPtXx2Mv9gtuopbsh1g39O1emBg5g+jjcjpnBE
	 znyQIyzA8P+5pvqQ+QEXuB2s0lqsrf5CljlN3n0SpKmnUL6hk4FUSuMcRINFgjx6Xa
	 Dyyz70ny2hRVsOxn/UVAhhNapDZL2Uf6OAAKUARP/SjmiNYCwyJwb2UgjUfXYCt0Ct
	 dl6mv4Zt/ssVQ==
Message-ID: <sashiko-outbox-268077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/8] hwmon: surface_fan: Add support for the KIP fans
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-surface-sb3-dptf-v2-4-7d845d21032c@schellhasconsulting.de>
References: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
 <20261214-surface-sb3-dptf-v2-4-7d845d21032c@schellhasconsulting.de>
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
Date: Mon, 14 Dec 2026 08:18:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: surface_fan: missing docs and Kconfig updates for KIP
  fans
--

commit 90c2e8bf203447a3eebee00e65af5c9eac7aeef6
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

hwmon: surface_fan: Add support for the KIP fans

This commit adds SSAM device match entries for the two KIP base fans on
Surface Book 3 (instances 0x01 and 0x02) to surface_fan.

Link: https://github.com/linux-surface/kernel/issues/117

> diff --git a/drivers/hwmon/surface_fan.c b/drivers/hwmon/surface_fan.c
> index aafb4ac92e6c6..5fb18ae6c025c 100644
> --- a/drivers/hwmon/surface_fan.c
> +++ b/drivers/hwmon/surface_fan.c
> @@ -64,6 +64,8 @@ static int surface_fan_probe(struct ssam_device *sdev)
> =20
>  static const struct ssam_device_id ssam_fan_match[] =3D {
>  	{ SSAM_SDEV(FAN, SAM, 0x01, 0x01) },
> +	{ SSAM_SDEV(FAN, KIP, 0x01, 0x01) },
> +	{ SSAM_SDEV(FAN, KIP, 0x02, 0x01) },
>  	{},
>  };
>  MODULE_DEVICE_TABLE(ssam, ssam_fan_match);

[Severity: Low]
Should Documentation/hwmon/surface_fan.rst and the SENSORS_SURFACE_FAN
help text in drivers/hwmon/Kconfig be updated for the Surface Book 3 KIP
fans?

Documentation/hwmon/submitting-patches.rst asks for both driver
documentation and Kconfig to be kept up to date when adding hardware
support to an existing hwmon driver.  Both files currently mention only
the single fan on Surface Pro devices such as the Surface Pro 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-surface-sb=
3-dptf-v2-0-7d845d21032c@schellhasconsulting.de?part=3D4
