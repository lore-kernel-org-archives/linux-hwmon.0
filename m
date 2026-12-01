Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154672;
	b=L9zH5GOuELGlR5UxlaZRFc023jerh7PhOO1vRNXjqgGVHPGuzkqbIQ/TA6nCFODyPxOi
	 D7hGNufqBNt12rWFsYspiDOqAOgyS2qTh8HdfY3RONuHAQlhTNgQKv09ZOSMe42wsYFQq
	 J0ZrjGUtqRRA/ZqowE2rXjy5/m1wM6CgZysjYUhKLUVNvDde8D0tWNYmCf4Xv9emXIAzL
	 dY8pvGUdyonKCiAh0OkGOmrzqOo4xAgNLz6uemRJPIVF2KsBWYJZ9FuWQ9u/AsMqoaAfk
	 /0/6sKGrgELedzgfmPkPMgIMPpyCAaIEiXLQKyA+pIMb9Zr9pdmpnFeOvWRWJSEhuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Vpw602gDPAqH8B68HtxKAKCkvhAL2t6bsDmFDcRjX5U=;
	b=We/TGizOvfklA9lgWOGa6LQI7pXTVBpLP7GF4/q2/2IaNUDMzdcs5hRVjUy580Zg/VYP
	 WfCv4vO/aoMapcukGc4yRIqaFfd4/hZgLbs/K4IQz34gOzAlOyZ/3zA4jUtKJGOgb+SnY
	 85T7PxX11ErUR3abkh7oGFUUZCQiybr6Tczl+YXaRJda7GDF7ZW6uya3Fhba8cgNQhljn
	 VsKLMhKjWDkCYTgRLiHa6lO27Nrfos7+oUDncHmo0kie3Sw6vIB5/RKL6XCXAX7nE4z2S
	 fHm4ze8I56DinPzZve5u+0CBKLzHtjfYSD4YweiJSrwwM1iOXlQL5sauePUB69pw7fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGaXHHIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690A6606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGaXHHIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C3B1F000C1;
	Tue,  1 Dec 2026 19:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154672;
	bh=Vpw602gDPAqH8B68HtxKAKCkvhAL2t6bsDmFDcRjX5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MGaXHHIaJhFIrlZfSYT0JewyhIcKtuX8UTq9QbSh98HFlyGQIw2e2eosIu49wJZLx
	 aujcRXTjni6bE6OYLdrXBax+cVAYdsyYPh9cUanxWPrOLDbgvSp7KeEfiK+KAHlhz/
	 VZRofQgKYMfg9xAhsVBIEJkaRV1/yXtKbkwPKuFUOwh+XlWVlfMeibE3QqA2wwQCNq
	 ozz7EsKFwxCFI2Y+J7WcVM6pxmf57XPR0qCqs6YBX+kL9rvAz/35G8r6lDHuhxpYKd
	 jJDlTkxtxiGIjHeTk8vfb7ysx/TqeUY2Lh+kWe95B3f2a+HVQXAbcVh4Sj35Llb0Hh
	 QfMQ/4jZ1Ic+Q==
Message-ID: <sashiko-outbox-244124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sander Speetjens" <sander.speetjens@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:51:11 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-hwmon-da90=
91-v7-0-cfe7a426f645@gmail.com
