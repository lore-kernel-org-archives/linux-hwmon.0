Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133741;
	b=zZfm99wABeT7zdWWQUXqljpOXkKbznxoudC+5h7+If9IlUcYcX1K4xyLV3ioWsnGpvox
	 uCsmiBLa73gAvHk1VAFNuFGsA01EYsuNfv1VQ+tWUwZLGaZnAN2Mzu3YpdxG1ibyrOrfG
	 xh5qDzEh7ebRRssjPJWa6tHatnvfA399rTUBRVwWMyiTU2InyuHHrfU2j+7p1YDwbDW/P
	 xrsZOUn5/bwP1twyordawx7A7aaOrn2WZjs82G4Qr938msEkQsr78tPnwjZCAjtNZuc/c
	 iAG59Nvk9xoU0xCNPEjTv/qAqKCHEbWf9dmcwZOHoP2dPOx7kowBkTLEQfD2965l0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=58jganAlMMhXphPZo0xrIcwubwSCHjO8GRiC0rBGTeY=;
	b=wmUw/nB6IMnu8RLJt9Zy/76W1KoASO02bdd92dTdWGisjhIcyfDiZPEV7jwt3eSTja+f
	 omwBSJp9hBs1UfcZw7pPYSg8yLX11snn0ul7duS45ODoqkd4XBNn3SjOcukrjWRuPABKd
	 58HRw5E4yEsjwi7InOXqOQtGhTcCaj0NImgSJayhtTlpdi+q+3SIhg1tLzTQlbnCpBHrO
	 +0PTzeNbjLIsQ2eBTQGIUGbwSH+sUTt1p+P8P0FC6JHLJR8ZrRF7eBy3im35drKNKk7P3
	 FB9NIsL2wKnbTtVWkgwzojpwJSyMarwqwImXzZH2hggX17Jqh4edBv+Yhi/gwsaABYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b74lvSUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98051606A32A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 14:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b74lvSUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA8D1F00924;
	Tue,  1 Dec 2026 14:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796133741;
	bh=58jganAlMMhXphPZo0xrIcwubwSCHjO8GRiC0rBGTeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b74lvSUkkNRg7OnLydofpzl/yHxQyq1/rCMfuVF9AlIFYa0zxq4eZD/Eo/BrkZ++B
	 cEwXRCH3c1FuwKSYFCOPo4TLML14A6xWFXhELCNS4ab9lgx6rBxfzcH1/mZ/TIuTjs
	 HUt4lUeXXF1cZ1PYlT1iJ/B0zzM1B2U58zHUyrzWLBGmCklFMO1x8eJLX7IbjWKcWy
	 8miUc/uULqE4Y/Q2r2G8RtQfaR6I9jXGQRa8eyyqW2jl738xDV4tMLFIjGYGuLijRq
	 pZb+zZSafPJyAWqv0Ia1FpBxSkqVxCkwuVqd6U4azXx4yGn6w0MKXpRfr4DXIiQCtT
	 91BglxdbG+Mzw==
Message-ID: <sashiko-outbox-243445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] hwmon: add Raspberry Pi 5 PMIC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sander Speetjens" <sander.speetjens@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:02:21 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("firmware: raspberrypi: Register PMIC hwmon driver on..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-hwmon-da90=
91-v6-0-3e08054ea066@gmail.com
