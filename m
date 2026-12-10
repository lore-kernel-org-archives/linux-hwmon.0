Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887474;
	b=KKDX3EczP+0NnLQdhHt0JvsGY+EnrHcnwmSc+le2jiynWAk51AQUqvzWU5etavBQW2jC
	 aG1WLWuuHaAHBHX/oOcKLk5NxtwseWWhjsKjZaPdOh1RoAmdS91igXZLnchjj31IJ0ddi
	 7WyQD3wbIX1bdkVUywiiSJrWO+VrVwG2obBC0N58Gw9Nd2+6mOx/YfPIqj0fxU3jRabzX
	 Ne7xexsTfm+2wQRS1pBfQYb2K59g8hRHZNlw2kbnXBGyETC3O5Z9lPcbwfMJ++7hXZ0ro
	 ajLJz3V6YtdTf2T0K/9YBQJDQLEy1JW15HtBJOi8DV3MX0aoh67bvXOGdIgcDnXuBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9bR/yOmKitDSpdkN72CIIJ4rnYeISXoSmgT8KuQVCdw=;
	b=BoYW65KEof9m5h1F05x4et2XKKnGHtQXEErehVWzaONprlo0ugDMW9//v5FVmR2ckyoR
	 +lC5bl+qPqGzE3tZQxONSfSNGq1nOcd42c5CzGVRfr7n4XauISdeI/uSXuwcrjhHGIE60
	 FajG/NqJD70wMqw+y7MdWm/yAGb8TwOTcghcLz9QpbQAu0+H6CHSdIYS1yhO7XS8nglLK
	 rgLcFYcMr5Xx/rrXG6M2uEWDh6esb/+pY/pEydK9ZQBD6juW0TNSjw/zLKfN+hpXQQyAi
	 yMDmLojpSvFoguCcZnNMx7ToP59uQmz53/Wu2QrAYAaks2xpkShkkLwsFvqaaIqatvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjR+ujDT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A7C606A33A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 07:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjR+ujDT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F38921F00A04;
	Thu, 10 Dec 2026 07:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887474;
	bh=9bR/yOmKitDSpdkN72CIIJ4rnYeISXoSmgT8KuQVCdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjR+ujDTUHaFjuQNOsUs6q7YgDUDuOJvpkau+NJO7misHNoG066cjhw9VmS9fXlus
	 836To5a6E70235XxFpec4YhkuQd17WGLX/PyIpV4EO60PcRnhrmKSFUQAqgWJg6BTc
	 DbNAUVPEhmF3vkZgdSIpkoCc7lroHpsSuCIghHmyCopCjYqWkWYILxBzZ5ZSBww/qZ
	 MD89Y9uWd3kjwBEts3M/rBaAhMrJb4MAZcHS05r5VPf4VyxBe+7SaWDlqE5O9g0V3f
	 YIPhPd/UfvAwgELHkGw4MWOA5L8BpkXr2EOszpM9MsJpjmL2J1S5V/qbBpdtQcwRDZ
	 JsGonnbBrgysQ==
Message-ID: <sashiko-outbox-260399@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] hwmon: (gpd-fan) Allow forcing the Duo board quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia@uniontech.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
References: <20261210-gpd-v1-0-299f1027eeec@uniontech.com>
 <20261210-gpd-v1-1-299f1027eeec@uniontech.com>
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
Date: Thu, 10 Dec 2026 07:24:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: (gpd-fan): missing Fixes trailer for omitted
  gpd_duo_drvdata entry
--

commit e08f923072fcaf266c403315eda4c792f805a4c6
Author: Cryolitia PukNgae <cryolitia@uniontech.com>

> hwmon: (gpd-fan) Allow forcing the Duo board quirk
>
> The GPD Duo board data is not listed in gpd_module_drvdata, so the
> gpd_fan_board parameter cannot select its quirk explicitly.
>
> Add the missing entry.
>
> Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
> Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
> Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>

[Severity: Low]
This fixes an omission in gpd_module_drvdata[] from the original driver
submission, where gpd_duo_drvdata defined .board_name =3D "duo" but was
left out of the array.  Should this include:

  Fixes: 0ab88e239439 ("hwmon: add GPD devices sensor driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-gpd-v1-0-2=
99f1027eeec@uniontech.com?part=3D1
