Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849340;
	b=dbuhClFUGifk28UrTXACgW3MTQqoChXRZRp0d3u3u9bjlfaRseaAo+JWF2nw7mRFWbp8
	 MdY29yfBuMuFiMRW+7CPimMqlqKDwwUaO9/AlE9Nt3QkSi1aNUzDfrS5fUh+ICqiNQqOv
	 3NaMMKev+hBXYlc4n5J3t04xu2Lb5gEVOnOxcz41mKtr76bDkX1b1oVOACdvfilkMpMVo
	 cGgNofFvCxpR6XJPh8T3cpgQ7ox/DS5CQ9oYtIVp80XiUoTPv8YO/3YIyPyyloBLaV4zx
	 VeFb7BpZ+B9LcLq2CnGCNOKjF8IcQy9rR9JX9BZjzsqzDmlRlzxpbC5fVPA2QT2Yj9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwuUmqgju82BW0SE4LEi3x+dlp/WhV1FcKIToa5UB6c=;
	b=Wl2IwCP9fAajmoqE9OTyf8A9b2Xr9BrIAGLP8HZIkWuJxqDz/U95soPwcRgBYx7l+jVR
	 4Ox90ubusc62KZEAosvzpCauJl99FEyfT2CsWMZxaOPfQc7pF7XZMpPSR1ibqIlJuqpK3
	 Y95NRDeZJESDx1/TZVtprSqXo0Ft3cs4+1a2xRljOSotsH4qGIoWBHhD8rWyIBz9dyLa7
	 YwpuEspZlYo8GdqLPeFCHurfzRUQXdisVwa9OqP5gidYaseM/EVyF5ThTOOGAbGa/vDpd
	 wiwSRZkXPMzFQtZ4C919Z9Zc8yd7iHtuSrL9meqEqTd8fMttYQzvM7qeUhbPPX+p1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1rqF4wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3F1606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1rqF4wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B611A1F000D9;
	Mon, 21 Dec 2026 10:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849339;
	bh=mwuUmqgju82BW0SE4LEi3x+dlp/WhV1FcKIToa5UB6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y1rqF4wiD/JNhYWl5CuPb7FvJ0dKB+a10+UNHRnMo+UskxlwDOXCj73d6RigyIkRW
	 LOMdUEa1XX7C03Ts/1HOhnGbE9/EarvsdsMJdS1rROW4QykmeBE3lHRSYL/DlkNQfb
	 6k6gmSr843Sgm2XPW3fZLL30/A3GpeLkzUipaIKNLKPc1r9emafi1a/MqLx3efr6gS
	 4dDJqIOD9OQPzEymkMGZtSi2/0rruP9HagdFOPruCoC4VzjzxmJyCJd7VsqWMsX05G
	 n7pvkeglLU1sH4ATRkZ2PPkuIZlxtOovMnDAWKmY7LcpC8xrY1o2i1arpZqdp6y2Lj
	 OP7c6SUmigz7w==
Message-ID: <sashiko-outbox-281491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/14] hwmon: (hih6130) Register temperature sensor with
 the thermal subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221102225.3299763-14-killallthehumans@gmail.com>
References: <20261221102225.3299763-1-killallthehumans@gmail.com>
 <20261221102225.3299763-14-killallthehumans@gmail.com>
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
Date: Mon, 21 Dec 2026 10:35:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (hih6130) missing DT binding allowing
  #thermal-sensor-cells
--

commit 78ad8b9114d11cf21c28b5a73f6c76e7ea19bbce
Author: Darren Horrocks <killallthehumans@gmail.com>

hwmon: (hih6130) Register temperature sensor with the thermal subsystem

This commit adds HWMON_C_REGISTER_TZ to hih6130_info[] so the hwmon core
registers the HIH-6130 temperature sensor with the OF thermal subsystem.

> diff --git a/drivers/hwmon/hih6130.c b/drivers/hwmon/hih6130.c
> index 937bae4de32ac..bb17e62a99e43 100644
> --- a/drivers/hwmon/hih6130.c
> +++ b/drivers/hwmon/hih6130.c
> @@ -178,6 +178,7 @@ static umode_t hih6130_is_visible(const void *data,
>  }
>
>  static const struct hwmon_channel_info * const hih6130_info[] =3D {
> +	HWMON_CHANNEL_INFO(chip, HWMON_C_REGISTER_TZ),
>  	HWMON_CHANNEL_INFO(temp, HWMON_T_INPUT),
>  	HWMON_CHANNEL_INFO(humidity, HWMON_H_INPUT),
>  	NULL

[Severity: Low]
Does using HIH-6130 as a devicetree thermal zone sensor require moving its
binding out of Documentation/devicetree/bindings/trivial-devices.yaml?

To bind the sensor to a thermal zone, of_thermal_zone_find() requires
#thermal-sensor-cells on the DT node.  Since trivial-devices.yaml sets
additionalProperties: false, any DTS adding #thermal-sensor-cells to a
HIH-6130 node will fail dtbs_check without a dedicated binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221102225.3299=
763-1-killallthehumans@gmail.com?part=3D13
