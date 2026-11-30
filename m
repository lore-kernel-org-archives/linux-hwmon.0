Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796078327;
	b=FRZc1XGdFDJEMCBCyZkBkC/wNsIHe8QNhzpnF/aGxXp4jKalqDzCIWQVL4kfjMe2pCyj
	 PBaxJshlDw3bc0eGKAWTkWI/gkC5FVCq+oWt+FyOe9+cMFDoxwV+gvDK86aKCdWrMnVBM
	 chIlzcJXzt6PFSz4mz6P8Km34FumTm6uM2IOABw3dbtsctXRi4+w6WwsaNGAksFnL2WdO
	 Gr+zo9EnaXP1aTYzm88RBprcjISIyidt1LRHhEFaSwRE6Yc96AVbFBbHALZatO3sT3TFJ
	 VO7vBmCcMPVPzhJpG9seqglG3PJQebQ2bIK+ap5Ns+SNwWIN36/FldI7TuAfNZarVBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796078327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/C97DwsT83afGlMY1tA5HVwBrmcERwQJE4I2foD6py4=;
	b=h28DUcz12KJOabgLrUebuQvOBnZ0qnFi5DlNO2NCZCjbcU5LoMAkFVkvI0TjHAIiVN2h
	 MtJdhpaopIcJ6ZQcShnfJbcd1w729KL+cZUK5wGanZqhHousQj3sy3ahJMWp2R/ePDiOP
	 fsJqWW1s91gD5NUZkFT4Y5Hh2uukgiskG04mjjABtxm8aX1iD1cvNcTDPj226tTEFEPcU
	 7TkR5NJeFLx71IW05wVzaoM/bE6vENkT/i9zIyWTQmkzRiGS2aMgYzWQfu4Gfzmj4J7lX
	 havw5W/Nq5PTo4+WUpFzyVkfht3R79vRvtu3ONJGb7x6bwPHQZqmzl6iFgRw1Tifcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV9sGolQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BF8606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 22:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kV9sGolQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48CFC1F00898;
	Mon, 30 Nov 2026 22:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796078326;
	bh=/C97DwsT83afGlMY1tA5HVwBrmcERwQJE4I2foD6py4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kV9sGolQF7alkrkED/T4vf5+KCEKIgweCR0JI1xlxdFUeDnEDou9FNvEtdYllWpXA
	 GtJPatQU4eDBRDF0tL1h9uw/A8c+FdJiaMZDX2kYaZSZ/UldFfJapuGiDIjrpsulZs
	 7LJwrj06NdzFhmM/zF99RdfZ0Dyte+ouvCywlzGwkwQo33Uz5PFNPvg2ttd3lT5l/8
	 Whorm9CNMCPHp5rFsPysF2MMVG1d4qJxJSk44a0lWll7XTeb/InvPnhyqRPdEREcx9
	 7Enq4F/PxJ+1XqOM4A1KBd8XpkW8CUdG4MlCH19kUYqo/wcPBc6fOQ2nHUeE9u62QF
	 ImSU6pxgCPFbg==
Message-ID: <sashiko-outbox-242125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: TI INA236 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Florian Fainelli" <florian.fainelli@broadcom.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkhBUkRXQVJFIE1PTklUT1JJTkc=?= <linux-hwmon@vger.kernel.org>
In-Reply-To: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
References: <20261130223310.2979752-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 22:38:45 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: ina2xx: add support for TI INA236 power monitor"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130223310.2979=
752-1-florian.fainelli@broadcom.com
