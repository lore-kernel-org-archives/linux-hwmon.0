Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893589;
	b=t7HVTciEEIxdkmQlzBvBsiktyRSLSi5lkLtbOF/5gCNBpl8dWbKGASyUWSlbE51idUMF
	 H3ABwHMp5oMqwrmpAknC5iLr7rYciMy6RmVMRlzS3tqTd6wZ65RFDbgrtL0SsLGLM7x27
	 207TZTUSLao5Ey7jlq+T7MksgBiqeQ64qXtt/zm/LNfSnwTMuBZlYKVvnIGfY0CJMSbE4
	 55E54drEinOEAWgom2blpHF2JayUO8ga0XeQkMZ21o4Vmit1ayCQQYse3kMnx/4o8Wkax
	 GFRsG5Wn2eaglSL4a+KPobr6LvyQTTEQUOaHSIMenI8Xkj2HOSa2CZFIp989os+UObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QgJXAHNzQI5bBrwophdl2b6etE7NDIHEHB8A0P37S0c=;
	b=W4J7911ShxwqCyhHLKvgAKhrjijL6xWDqlg+O9zsF53tsW2ovcxRoWG/GbepzEU4Flyg
	 AA6IzMokDbYy+X3Ld07ryS1KsNhU+YWSBLXMjxjS7tGD54JkLnWBFRXp+FdQy03lPG6VY
	 E+9baz+RfwZ6PxVvX4+QehwmE2ucilk2ctLr4zNjptFO5yt6bdO8ALDNcGXhg1noQua1n
	 TKKq2xYJ/ILx/sR1JE7O9MCdfZ0up0orWY1/ikizsqnulwjielkTUeSytH7BAKEumaHY+
	 XrjjZWQqTsFFWe5rPZSwVDpNONDRHbjQrAtmIbSjrH3YR6w2ZIs68NLdi1ia54NcgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJQ0ZnP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF08606A325
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 19:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJQ0ZnP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1FA1F000C1;
	Sat, 28 Nov 2026 19:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795893588;
	bh=QgJXAHNzQI5bBrwophdl2b6etE7NDIHEHB8A0P37S0c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AJQ0ZnP3YjE+IXwweXUg6bbjedhx924S/cyn4M+CYVX93CtCIwBBSGyqK0VKrCtRK
	 1slBj4exPlsT4X4AkKFdHzlbrDGdRYUEtkJ0niVaybq8U7pHmQjYT6JE8R1XFMnNXG
	 SYJzOyIF2tgtnaWeDYDa5Qb20yC62KzR7VpHme6ZzUhixFXEvXDR/CrHIFqA3zH7tz
	 yrFxbJ8Cm8i28oPrCuUSFvLpy7GA38+hPEprvtcgEhn+r7YRuG8tM7rJ7lALPq91Cb
	 fjxu6ZtuDzUaLtQ5g5MhQdinO6xWjmffzpewiDltMijmsps237s/S3hvMy+L6KX0wy
	 0lL/XqYFdFxwg==
Message-ID: <sashiko-outbox-238992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/3] hwmon: asus-ec-sensors: MAXIMUS XI HERO Fan
 Extension Card
Reply-To: sashiko-reviews@lists.linux.dev
To: "John den Heijer" <jdenheijer74@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261128191225.2990-1-jdenheijer74@gmail.com>
References: <20261128191225.2990-1-jdenheijer74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 19:19:46 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("hwmon: (asus-ec-sensors) propagate EC read and selec..."): 1
  potential issue (1 Low)
- Patch 2 ("hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI HERO..."): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128191225.2990=
-1-jdenheijer74@gmail.com
