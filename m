Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022359;
	b=a8gYjX4fNX9zePMXZZwgvvlINQrUbkGm+zlx9x4O2yX0J5T6n0UmAhXZwX9S5l1bXbIz
	 cH+g6Y/Kbs2Z1ysENOKTd56N6uZ7KopY3A8CWqxG6My138ZjFOS9Y1GNUHJwJYq7U86Ix
	 6cU7P7OgJsmPHuGJMudzjWGGe+BCMztJnNp44SCurEi7E8RmVdzZve87MIs+fFjEy062s
	 EeJdH6y/bHu2ytpoa7/tisvGbPnMq5OIYl16NHwiP2HAfN4mADQt2GDw+9zoyNQUKDKwY
	 ZPihPC8TvVaNd947DVubO3DPu8EM30sk2G187Ds4UtLqPORzqM7poksWOUkudVd0QAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rbJ+6LKRq8MeOmi8tGcSi97u+M75Q3OcYogEEgUC94s=;
	b=z3kVjx6dvLq91dnFw+92TXrBvzfu28Gzd9DhTPZUjWwoiMUQhtLM1DNOTmpxf7LRRwRQ
	 nUhQLwzyMyn9AUHfKb/YA5b32cXYpKV5wMxXHbRvMHe7Su5LggbTwbyVydefP3xv3YG99
	 a17zCBwrcHe6jXYWCv7bPECidlPfD85tmYaCECGz04vqlSnfOreSnMXUltn6YnjxXDIrR
	 YZhndFnvFNVc1JWXa4wBDHaP7ZQXjoSZd+V0HqlFfQxjfLiNVx925rwhjGxAgWc+21zI6
	 OIwtrfZzYy4KqxOz2ugYZtKU82L+3ynBQ5voVtv6s2t3Wz/qoYas04mB2I9ZR7kNAfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkLHqr6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A487606A327
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkLHqr6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141331F01564;
	Fri, 11 Dec 2026 20:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022359;
	bh=rbJ+6LKRq8MeOmi8tGcSi97u+M75Q3OcYogEEgUC94s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RkLHqr6Rdy3UJb34v3O2wBZJ+WiliKdzYUobF/MdKyQ0+OHxHFrfQQykJmnD8ZB/a
	 iPS0adPo2TwND+USkkzPn618oCKtHI+lnCrY66eOVvD/wDlXE+oSVW1Vz5oUVXTtjY
	 i9yr76rbCAgnZxn8brfU2oGUjItcT1UnnZodpgdO6nX8G/EfXyKdeNTQ8C7r8nzeod
	 PzTEsSFJz7TW5WbXePSX6bEyC3QDfsiGbJQi+GWf+HtvkwdApmUctEsG+0ulO0wkM5
	 vpiN0zJ6e+6zxfu1/GmVmerOmHgg8+6FfwPxTxNckjb4fLV0TITvTD/ybYllor+s0F
	 CYOY81pvU/K2Q==
Message-ID: <sashiko-outbox-264586@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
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
Date: Fri, 11 Dec 2026 20:52:38 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1, 3, and 5: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 1
  potential issue (1 Medium)
- Patch 4 ("platform/x86: huawei-wmi: add hwmon fan speed sensors"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211201436.7907=
2-1-mfthesun@vivaldi.net
