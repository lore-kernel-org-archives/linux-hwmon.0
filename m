Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665090;
	b=4fYdZ2XoZz2mRstEQhROY5n+muD+jV4JTB0IVjL5g6rNNA5ZJ6sIXCexnAUOnBnRyOrK
	 yTA+oRrC4qktBN4pFhKCudS+MmxtcnY+ZPS/DxvQXszG9BsZ1DZKtj1+NAVUBVWL2Hf2O
	 x0vzJGnbiAt9CMVr4gBuvydGeIoVHg0O917xBuDsYhDl9ofetZX7rlzCvYLRAp6J7YG0B
	 OiF1ef4DE3eeCQaWMCWAqimaFAlZnGWD7Cwfc2kLwAhlhr6+VepPFkdOCzpkZpo4r8ZZj
	 4tYNytf4ZbjiWpmmIeXc9AUFY7frpSPASVsjL9B3oV73/HllRaX8liTvLrKsbebMSgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wwOY7SyfXNuwdcluQPHyITbutfuXBTTb2tJzWbuA+xk=;
	b=h799RJTNPfyuc6VLY4zWY9Ps38KEUMZVpJgs2q0cB7HU9svslE/0LUvPSiCCogzbP8ag
	 bPPehgAloUx8vYQr8pu+GITxZy9jumYYhymk6iAISgeateorvL39HzYAbS5pQ04nzeGK4
	 pDHVmoXAk92B67SAno16GGZ2bP5LATHxY3sum1zCBryQII9f2OkpH9EmXN4A3+Zt+hWlZ
	 Ube7tQzbyWEn+1J36zP7Xhiaoilgn7GF466tq0nl7QfvBAybF/mmMfTxf22QkcIlp77DE
	 QnCFQTvGhlhb5XwOKhptqgPmMdnlPpzbmoI4rfwUvkYqH6e0K7LBj+5A/gs3a2FZJ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPUAgwSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7338E606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 17:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPUAgwSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7591F00A04;
	Mon,  7 Dec 2026 17:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665090;
	bh=wwOY7SyfXNuwdcluQPHyITbutfuXBTTb2tJzWbuA+xk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dPUAgwScGXklZdT6LunCPdt57AhEAv9GKNrFqybW2LbsyTzek58eGzbH3k5APLeKM
	 eRDbqKZX83XDi7zFM1n7OWgpI6HyNpjumTJxUrLOZ0vKAMbUMMErnhOcDzv835A0dh
	 IvKqNEexoFtsxXMHmu5sT7+j5QapNavnILbahU1iOHq1lxRpFBVIVFJ4KQ0uC/9fH4
	 pGIBZWgLGp3WD0C4IzBi4HyF6kVuBX7t3wM6Vl9txNtMWWPCi+W14bVVLCzWwM3LW9
	 mWQjv6L3anm3VjAnrmICAjtcDUn3nRB+/FDhFM/PTbA2FSouf8MUwWij/l5hmm1d0r
	 nqRXwc/JwYI4Q==
Message-ID: <sashiko-outbox-254629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] platform/surface: Surface Book 3 thermal sensors
 and fans, DPTF battery data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lars Schellhas van Kisfeld" <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
References: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:38:09 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 2-4, 6, and 8: no issues found.
- Patch 1 ("platform/surface: aggregator_registry: Add thermal s..."): 1
  potential issue (1 Medium)
- Patch 5 ("platform/surface: aggregator_registry: Add base fans..."): 1
  potential issue (1 Medium)
- Patch 7 ("power: supply: surface_battery: Add DPTF battery data"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 5, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-surface-sb=
3-dptf-v1-0-491025abc4f8@schellhasconsulting.de
