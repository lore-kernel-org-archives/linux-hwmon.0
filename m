Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472722;
	b=fwsEvloCj3/mPlgDLNFPf7OG8IBJQam58zgT2ofQBAdOXn6hypCkS+76LS1o+8fSyZA/
	 poil3VNhK8wWPwwf2PPggN/kQDsJQK56wPiZIwull2V9vJq/s2Q6ODbGlKkaeo2meI5lw
	 HJN5oFDa7zZSP7sLrfz+b5IeCgwqTcbDEtI6ZkIgkZtI/uw0/JTQJ1WgGjS8a5Q5VVW2c
	 QfO1gjNLOZwuA6vsSzDeawpWwCV3FTnBdVqx0NMpqvkwijP3GcWdMHpSn87i3X+O+1w92
	 GXNjPoLRzQQlA6aauXYz/bd8MJhAWVWV38oLyHbWASB8b23WljvP9b2FZzQCKBcMbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472722;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zWsKgrOLuo1ft1XCMR7hSfSrodhbsHqvtlpYYbyR9iU=;
	b=MNOuLfWsUfnP+0Lm/tnhj5S2CLepU4ohAaXkEMZWbCe2BJ+grs8L/A/pIn1CBdVkE+NT
	 n0x1YR7lnFqCMLpwU9A80AhZNUo53KMdQMsJfvmWDVGbyKFS09DasQYcdD0TgZ3CRnYYw
	 i6+UI5BqCnwPxf4UG6wFcapAVeYGSTAZ5lkNwP+9QZdABGoWIpa/apVUounUDKtBI6gDN
	 D4oc6Jxo6Bg07XqQD4be/6PMvz/8gBVUZeY3Jq43fDhqs0x7uqo1zDTJj/lP9yz0PrzM7
	 2Rr6CQMzru1/FOk6AKahfhYUS8G8pFWfkLEgaVGpiDPKvvGYJ8eEDt2AmspSVFoRihw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QARWju43;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE5B606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 15:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QARWju43
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063B31F000D9;
	Mon, 28 Dec 2026 15:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472722;
	bh=zWsKgrOLuo1ft1XCMR7hSfSrodhbsHqvtlpYYbyR9iU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QARWju43Ibsz6fUH+qEMb+UVhoL/l6d4bslL6jQwVniAWqSKTWTruKYzRycWJNyJk
	 lomywxliPQLEOI6G9ABsgcdo1nvwxZuEIF74FEMMS8GS+cAt4HujkgFZWBQCDR1Aiq
	 029X0+Jz40ncQM3ILXZYBUa4EadMGHjx5/agj9wgb0o+Q9gSc5CJgiSBlywNJM5Q09
	 K560M9MpAsB9wVrZPu+R3Rb7SmX+klDH243Fx4hfSW9wSSoNXD29MOTBDQ8oTTuwtt
	 YtIvy9y93EVXhIeHfkKE0gRuTQAWIecOExwQhSMWIbH16mMu+feacqfWELfETFPTR/
	 nCTG3Afk4vQLQ==
Message-ID: <sashiko-outbox-290587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add support for Dell OptiPlex 7070
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
References: <20261229-dell-smm-optiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk>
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
Date: Mon, 28 Dec 2026 15:45:21 +0000

> From: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>
>=20
> Add OptiPlex 7070 to i8k_dmi_table so the driver loads without
> ignore_dmi=3D1.
>=20
> Signed-off-by: Tom Fitzhenry <tom@tom-fitzhenry.me.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-dell-smm-o=
ptiplex-7070-v1-1-9ffc4795b47b@tom-fitzhenry.me.uk?part=3D1
