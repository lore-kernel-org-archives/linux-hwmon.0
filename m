Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660690;
	b=XvyZga/v5iciY5Y13rr6LPLNtWusrFUIZ7l/0eNSUGCEjpDZYViL/TC91gtddVPvVIxc
	 fYqbJVeEmwBKctiuihPYcw2Qr3aBlJb+XUv7+dP2V3sxXWGz+yFWFQ4hGWTiajD3DXwdk
	 GilRdqd7L2mb0uqSJiuEGfO0G210cva97TTKWPk45jbAgAxSpKQRV8LXkItv4b2DQUGvk
	 MPqcb/1HOkJdJfOqds+PGWyph/CIWQPoIBQXVzngcXWSUxZO4KETg0/yplc0XIMnmzV9q
	 +GjEuZVxR9cWlBwLvXGHAU8Cnm4xoqHLj5ZHdcDhjMs2eG8aL3s+mTcloY0EtPEpQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660690;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JQPnZaLJLGQaAlpBXyhCUJ1n3mfO1L7NphQTvrbd4Vw=;
	b=ba5CfDJd4E6KOTj4laRqILSZOHnbq8xP12wf7pQYNa8Jzeqpx7E6lZyfqYPEEp2wBngK
	 rXpjm4k2k6Vx/UpkSzRKm4YyKtuX9wxuektyFd4NjQZBL9gZS4B7mLh3XmZOumKCtcFlq
	 xZR6hoZiAMWhFXv0PCKG/QQgaqkZpohBxGG0YZjwN+kxt2JPaYw3h9sp/egywaMQwH5ob
	 axoc9grspzMqAJVo/HxhiEMCYg7uXCPjBxW9THkfTwi/+9w1nJRdFsyPs/p3av3s3b3cv
	 WNsDge3tvhkYVWeic36LXrWaEkTbKDabl6xBE10qi3yAutbdkUMuC4hCpzYZTgsfIsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrqXVTZk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5E8606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 16:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrqXVTZk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D0BE1F00A11;
	Mon,  7 Dec 2026 16:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660690;
	bh=JQPnZaLJLGQaAlpBXyhCUJ1n3mfO1L7NphQTvrbd4Vw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KrqXVTZkwrjsh/7NltRN8+eFNiyEwA9Rege3eBxhRVnsTd2B9irMzWhq/QsW122K0
	 gw0roQsfepkJujVQ1HJkN1LogoDFo22GjxcyHtd0tfwr99rZaQxjCUAIePD1YY2dve
	 37F9AxNm0kM7vTVNQZO9T+Yi1jcXhsTcg2HLLJvvAjMfwpAnm0bt9r5XY0YQyc9cDs
	 lTlnzC26iOGL2nOQ0JkOacjDNCCntboCuS6Q9O08swamx69K92H9iZNLm16hHjt20m
	 wrgPIDMKMw8ZkYQb/aPS8FYMbJmSSRqL/UKuOdn8AXa12jyXTg241tVtXhKJ3hukgn
	 XbLwqbUNynAdw==
Message-ID: <sashiko-outbox-254463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/8] platform/surface: aggregator_registry: Add thermal
 sensors and fan speed for Surface Book 3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
 <20261207-surface-sb3-dptf-v1-1-491025abc4f8@schellhasconsulting.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:24:48 +0000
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
- [Medium] platform/surface: unconditional fan node on shared SB3 ACPI
  ID MSHW0117
--

commit 80372186a67452725465930672cefe80da639b17
Author: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhascon=
sulting.de>

platform/surface: aggregator_registry: Add thermal sensors and fan speed fo=
r Surface Book 3

This commit adds the thermal sensor and fan speed software nodes to
ssam_node_group_sb3 so that surface_temp and surface_fan can bind on
Surface Book 3 devices.

Link: https://github.com/linux-surface/kernel/issues/117

> diff --git a/drivers/platform/surface/surface_aggregator_registry.c b/dri=
vers/platform/surface/surface_aggregator_registry.c
> index 088bfc4bda7a4..c292ca26d0a3a 100644
> --- a/drivers/platform/surface/surface_aggregator_registry.c
> +++ b/drivers/platform/surface/surface_aggregator_registry.c
> @@ -241,6 +241,8 @@ static const struct software_node *ssam_node_group_sb=
3[] =3D {
>  	&ssam_node_bat_main,
>  	&ssam_node_bat_sb3base,
>  	&ssam_node_tmp_perf_profile,
> +	&ssam_node_tmp_sensors,
> +	&ssam_node_fan_speed,

[Severity: Medium]
Can unconditionally adding ssam_node_fan_speed to ssam_node_group_sb3
disrupt SSAM communication on fanless 13.5-inch Surface Book 3 models?

Both 13.5-inch and 15-inch variants share the MSHW0117 ACPI ID.
surface_fan_probe() registers a world-readable fan1_input hwmon attribute
without checking whether the EC supports the fan command.

If a monitoring daemon or unprivileged user reads fan1_input and the EC
does not reply, surface_fan_hwmon_read() -> __ssam_fan_rpm_get() stalls
for SSH_RTL_REQUEST_TIMEOUT (3000 ms) while holding one of only
SSH_RTL_MAX_PENDING (3) pending request slots on the SSAM controller.

Concurrent readers can exhaust those slots and starve HID, battery, or
thermal requests, or emit un-ratelimited dev_err() messages if the EC
returns an unexpected payload length.  Could surface_fan_probe() check EC
support before registering the hwmon device, or gate this node by variant?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-surface-sb=
3-dptf-v1-0-491025abc4f8@schellhasconsulting.de?part=3D1
