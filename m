Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155167;
	b=frYweReouQ+CAvR26KeGkAHOsgOuP1DbgF1akcPCVg5kEaQr2ycJH/ecElY3o1FBL/yW
	 3euvTDKLYckyYmTwNfaFfz9pYTErmQi7CduRjcEISz6JfvMTqMavPxj0RLca7SkyrB0ql
	 u8o45LYHizkJDsWLFGePx1g07FDZMmVuOh8SEkyklQOzoCt+G6czEpVCSICgbpOzyPzAs
	 59+o5EhFYtmIXTV7WoA7YlTvCTZDW8FoFfSgNKz2pNNXfo4RMzmVc3dPlGLiHU43rbBOP
	 6rua4d+E5kov/lMxQrG2DXmXU7b27LSN+mQSecJjaTyTGIpNYP4SRVIXlgHOs7WSgkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hUdE9ixrZgToxlm238jpeLZ4gEmxauYSgB1LCxd6NbE=;
	b=T3CRiI3aVnOaae1MuYQenu24+m6bWSymVr8ajEN5SPCwHnH83oMhB2MZmdX21H+wqgS/
	 SEnlkED+pLpagu3bSlGxeR6wz88vwAHxMff+wJ8IhUMr2OfUXE6dQ/ElFdzNal2fuGJ5/
	 gHVEOpjYF5IsQyhKqv4ut15T5TK4N4B23Y0qKCriLmG/fPVKYeDvSix0EI5QJlQxHCbYv
	 PHUS+KoFW++SsJQSWgFj1kFfjVqIqDm/ZxsXi8SW6MRL6s8Jx7CoGPBLNUB3B6S9NF7nJ
	 EXhKQstWT/iIWdKaLJrCyv+g+7rGT95luFR6MSNLKsvy7EVw8wV2DEx7cxPRjlakTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drUl1XUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030C9606A31A
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drUl1XUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66181F000C1;
	Tue,  1 Dec 2026 19:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155166;
	bh=hUdE9ixrZgToxlm238jpeLZ4gEmxauYSgB1LCxd6NbE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drUl1XUOlZ2HoIOtS9ANQEqJDy4bYNCaIbQ4EGgBIjf8AaDrwT036cOGuIYlFrHzY
	 MtFG3+oXQOfrkDIFGDmgH7hIbofxjt+x9EXbVtcVTVro6pL7nIeDbCLxkdUY/QcrsX
	 yawXzoWxwhF+v9oAK9MUuu/D6vsXZXnUyYHr8Q5ypzohSRjnG8pFvYuZno9gHkcv6B
	 QvGRYaRp4BOtqClW9ba4lCCsAJc8dfy17pGnOM5EN56C2fDxxowS7piF5CHWi5Dbm6
	 A5qrIiwPVDRUyIcxLHuPHt1aaCF5VFplzalrCwbCDcvzbJFFVLKX96/tIiPIS5/I90
	 9H3AqL50onsUg==
Message-ID: <sashiko-outbox-244141@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790
 PG-ITX/TB4
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Meyer" <kylemeyer0000@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <aw8mrCT3wFLjeKFc@gmail.com>
References: <aw8mrCT3wFLjeKFc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 19:59:26 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.
>=20
> Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/aw8mrCT3wFLjeKFc@gm=
ail.com?part=3D1
