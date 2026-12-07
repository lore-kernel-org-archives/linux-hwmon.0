Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663397;
	b=J/RpNn5PqTCXInrq9qyWMobiDhgYLoDxSZkwohjMq671BXhE8niX8Qqy+G5HRJmlasq+
	 m6SnYj+9Uz4EFMZA+KBYjiZSeKE5KzcNaoWqYMcmpjEwuNlwx3IxN/zOW2z0De6l5mvSl
	 QBLnNfzjssbggNmzOlDQ/VRcCwcU3M5CxJ9u3j2Al5esROOfo4C5Tcyy8TWuTl/uod1Cr
	 PYGSjWraGJQbXQ0eH8hayyuZo1RGjdxjbOo2mgKVHaYDW+hhqewqWREzMgqSjtVP8cYbm
	 y4BO7iIF0MG2/mzLWCRhRm5FHLrHBIhTiXFxl8WXg9B0YprVRJ0jZgM80NvHlJDj5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=66xQLXT2f4N3P87iDPHBDU8R7HEVdQsppUQBXXJOdzA=;
	b=ZLGNiqVw0PjeTHFZA9EAO7EZRRV0uz/Feof7pPNJxSyFW4Nja3Sw31/P9TDTVt2KiyIE
	 Y7lrNMQlBWKeG/vZXxKmX+abmUsDxqaQTj7ImV5NsPP9E7iRFv6ghGthoEdRLJBZYGERr
	 A96fXYL9FuX2MY5bSjCA3JV9kIedLb4MI+1UHWgZq7GXDyyCzhWu8vGAp+uZvh42jz88U
	 F1j70fnuje4cWykjVpivykFLUnERPRyjg/F7XtnLQCEVKxpBEZJhWw/K4DbGjALq8ON6u
	 A4XirD9xWvcI47jcHvaYsgZ3BS5UQSR8NYJR9uPa+65Dp53dHYsT8rQZIWCHZI3a6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ2qyv2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E846A606A322
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 17:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQ2qyv2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804D91F00936;
	Mon,  7 Dec 2026 17:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663396;
	bh=66xQLXT2f4N3P87iDPHBDU8R7HEVdQsppUQBXXJOdzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UQ2qyv2KYOvVtQIYEvgDbgkJgivhi0R9J7quRsRtHAeLHmdKqLFweg4K7T+XJsOMT
	 xBdkPxqimLJuv2YVo3vKENTBvyGYOLEjknr0WTD+2CMl7qbwppf9LISMTBV9IUfAYT
	 EWn/jF+5gsMghi0YzD2SzlwSDvF6ne0B7aCdgue3l3lpsBZbXjet/+GRONTInHbA2x
	 GRYPAbHBGpY0BWCjeskjKOWSqGGNs+i0cv/Pw9E5icdmtIsIiQBhdLT5KXRma7sG+O
	 RiiC0w5EX2dQ9/E/wLz/szQO5YrZaCF/ZatjzbJ8goDeG52jt/b0fW+lLT16f4nzjZ
	 FU//7ELlZneAw==
Message-ID: <sashiko-outbox-254552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] platform/surface: aggregator_registry: Add base
 fans for Surface Book 3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207-surface-sb3-dptf-v1-5-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-5-491025abc4f8@schellhasconsulting.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:09:56 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] platform/surface: unconditional SB3 base fan nodes on shared
  MSHW0117 ACPI ID
--

commit 40cd6aa95e96bb375622a011835fd57ecf8cbd00
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

platform/surface: aggregator_registry: Add base fans for Surface Book 3

This commit adds two KIP fan speed software nodes under the base hub for
the Surface Book 3 so that the surface_fan driver can bind to them.

Link: https://github.com/linux-surface/kernel/issues/117

> diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/dri=
vers/platform/surface/surface_aggregator_registry.c
> index 24cee5a724871..1967376ae3c17 100644
> --- a/drivers/platform/surface/surface_aggregator_registry.c
> +++ b/drivers/platform/surface/surface_aggregator_registry.c

[ ... ]

> @@ -250,6 +261,8 @@ static const struct software_node *ssam_node_group_sb=
3[] =3D {
>  	&ssam_node_tmp_sensors,
>  	&ssam_node_tmp_sensors_sb3base,
>  	&ssam_node_fan_speed,
> +	&ssam_node_fan_speed_sb3base_1,
> +	&ssam_node_fan_speed_sb3base_2,
>  	&ssam_node_bas_dtx,
>  	&ssam_node_hid_base_keyboard,
>  	&ssam_node_hid_base_touchpad,

[Severity: Medium]
Can unconditionally adding ssam_node_fan_speed_sb3base_1 and
ssam_node_fan_speed_sb3base_2 to ssam_node_group_sb3 cause 3-second
stalls on Surface Book 3 variants without two base fans?

ssam_platform_hub_acpi_match maps MSHW0117 to ssam_node_group_sb3 for
all variants, including untested 13.5" models with fanless bases.
surface_fan_probe() registers fan1_input without probing EC support, so
hwmon tools like lm-sensors automatically poll __ssam_fan_rpm_get().

If the KIP EC ignores unsupported requests, each read blocks for
SSH_RTL_REQUEST_TIMEOUT (3000 ms) and holds one of the 3
SSH_RTL_MAX_PENDING slots, delaying other SSAM traffic.  Even if the EC
replies immediately, phantom hwmon devices are exposed for absent fans.

Could these nodes be gated by variant or base type, or could
surface_fan_probe() verify EC support before registering the hwmon
device?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-surface-sb=
3-dptf-v1-0-491025abc4f8@schellhasconsulting.de?part=3D5
