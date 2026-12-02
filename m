Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175274;
	b=XVyVfA4+McPuGTiyY3n25AKFD43vkm9a/2uJFG+akKcyAD4uj5bfZhgu+XnLbJWmKWGu
	 EOZSmarAK9wQLWnWP+q6FcIIWgPcEf7jF+v5LuaXjPp3Wh7txqq9Ek96Te/CuejgOZkJN
	 eaLuTWudh4ca/+3jlFXLu6cRqpBVuD1aGwnopIIdRFFUBvq1DUmKB/lrgK/OAOmLrEUwL
	 95zOYDHIcHUqwXtgPhOgnorT1dKr08L/F5RKNM+4C7GB1XpQJpMK3jET99zB2LrU91EMk
	 bJ/GOJKShU1DTfomeaPiAzUuZcUmUFlrUO8i+DhiTtALt8r2EjLslxLndD5XrRliO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wlIYzM0nCp+7/ua5NmTNzrxf8hLrAeuNbzGQp1gwAcc=;
	b=Pt+V6A8Eyr2karDJmhqxt7hMY8Mq29Ksc/Pdj+7osXpb5EhoEzhkrev8hEyKb+0aHW6m
	 ppKnlckzbTxJ9rBJi/v9aLXtqPoa13wupqVf1F9AbtVgcicr1nJkoFL1LA8d/Y6zvf7Zu
	 m29T+li6Ku69iY1oCnXwSKyF0VYe+R2E5kG/xcnYJRC4lypxrxzwCUGj//LM2jGCcQ9d3
	 KXmMo0AabZ4EPH8zDbvpqRR9BeJLGwl1GiJGAotn14SJXIpLK6quq9ZaI67dj/Su0iPWQ
	 pH5PUZpysXxCbDyKy5ErC1IrEMVx+6PDMxj2szBReibF+WmzxvOXl+P0QMgz8owvGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjSexXJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF652606A329
	for <linux-hwmon@vger.kernel.org>; Wed,  2 Dec 2026 01:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjSexXJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E73A1F0092B;
	Wed,  2 Dec 2026 01:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796175274;
	bh=wlIYzM0nCp+7/ua5NmTNzrxf8hLrAeuNbzGQp1gwAcc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TjSexXJY5O3R/Bvjm7DGERd7ohNb9dI1N56rN9L898HKPpMh/xzpCQWDJkZxWL1Og
	 Cdjba81iHHhbBYmMp9ciDBGoZAO0sKUjcQi0Sr25a7S1Lgxe8+8QyVwuMXGxZmUAp1
	 JlUog7OoRiFl7wyCB10cgfs8i66qtYL2czREtUHU/0QX3KriWvxbXW5rFXir+5TnqC
	 wNBq64dDNQaa8f5xXxRTNnWXHlv55e3VQxcoco5EAi6uRAra8sa82NLhnlE8BCZqlM
	 pAH96kXR0ZU4Tgk8XXC76hUfc5VTEaIGH473sYn1uS8P7Mfmmz1Aub1YFpAP+Asj0a
	 B2q3Vmi1WlUVA==
Message-ID: <sashiko-outbox-244608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] hwmon: Add support for pmbus max20754 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Debjit Ghosh" <dghosh@juniper.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261202012744.2802478-1-dghosh@juniper.net>
References: <20261202012744.2802478-1-dghosh@juniper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 01:34:33 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202012744.2802=
478-1-dghosh@juniper.net
