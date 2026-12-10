Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930395;
	b=uuaRQzgSP0idq0XJ/qVpD8rsjPOaO1VtcYqO5DWhVIR6aGtYONGEL2Y14Fp82pZQxoM8
	 ihXclCkfzdI1mI0C3790WrefSr9hgI0QRwnF/ZKFn/kGQKHz5WDc9q3OfZBuV3uJHgLcA
	 aSfmTDf1asb5zHILDmkDpPdQziNx8zH1g2PSewvJrZplzOlLyiOq4VqL2jfJqogRBcIHn
	 aEDC3R+zE4rOFeM6vTJCQj8qYVUAO3Fv8eyyGi4lW3eon+5NxHn2C3okGQgSMmjKeOrZN
	 AqLS5cadi8gOc38eq62WgqyXfkWen4q8MvePesvMFAGvUpMxrvxRQA853lJ6wqUMdQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+LCZtbn01VWE9AfrYBaYc0zgmnsAopQg4+ah/Uyzn44=;
	b=l8I/UtCW21j76m/sU+cl9J9ykBu4NFa1KK3gT9HisbSPCNjN7NK/GGXVq2UfHkEuda0v
	 4OB7BibJ1flzm7kXZs88OHmxqsz9SVLswt8tKO3s8wbYLd+RuH5ir08vdokaKUEbEPPtm
	 nMKR2fPhB9hlymhTp+86TlL8Ltu8QOO4pTr/ZsdaSPGzeHm9q7NutnMyr5hSxR8iYVIvd
	 mO+ATGIAN9z7z9oTY48A4zf3pB9SZ/LY9VaI1I5WvN5YReN6tIdslyJux50JvoH7lsZGc
	 dN5h+zi9g+95j5XjTD2tTjYX0dmnjRE9EvK9V3ob98Gvi50H5D47QT1IzV9D0G55oZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozOdEYbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39D2606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 19:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozOdEYbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DADA1F00936;
	Thu, 10 Dec 2026 19:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930395;
	bh=+LCZtbn01VWE9AfrYBaYc0zgmnsAopQg4+ah/Uyzn44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ozOdEYbCcNO0pUDj3CDXL+fkH8IXaSBL/eGgXBO0FxjwMPwpwEVhaxlSPe6xLmAPr
	 aM0wwPhpJ33tStKvIw+OeoOkZWmcHadC/E7aZvpHQRRlJ8cWLrB3Iw3dnVj7P/Hhgg
	 QYX+qZoyxY0jqKWB4b+Hl3gFRhG3tH2jyZAPen27Bg/cq5qHu6y+CfIjsgxg+amtf+
	 5kwIiQEgOhG084/f2KStgVpdq+newtNM3ukNbfNIXVUZIACbT4NTe1eYrpX/j+FbCC
	 yagSbA4EY6SHya6ts0Sk0L3zCvCes8pyeLc384STgrBd6WIq1jTAdqleqPzK9KpdGc
	 U3B57MnQoVH1A==
Message-ID: <sashiko-outbox-261909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210184549.20798-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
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
Date: Thu, 10 Dec 2026 19:19:55 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 6
  potential issues (3 Medium, 3 Low)
- Patch 4 ("platform/x86: huawei-wmi: add hwmon fan speed sensors"): 2
  potential issues (2 Medium)
- Patch 5 ("platform/x86: huawei-wmi: add platform_profile support"): 4
  potential issues (2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210184549.2079=
8-1-mfthesun@vivaldi.net
