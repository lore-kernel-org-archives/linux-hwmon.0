Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608088;
	b=bzTrJi++gO3H67HJj2cT0fOom0uID0GpZq+qTfXWegnR0CLAy06Oont/NJD4RjrmMHbb
	 6JlUnUZYphmK5x2SZUI4H2wDMMnggJjxVB8TS5/1to3HFtWJUxLLy9E5vxa47HZqkzpFq
	 nqeMwm5C8uL5B6S6+HZD61ZIXKsPy7Om4G8tcEx77gScFGe6ad77Tzfcb0n/JKZEukPWN
	 LOeGet90cYqdjvQViqXdhXCqjk63pDJ7BM+uYKutd8CRRWElI4CqK9k9jVpeCAjaTQVFO
	 Y3Fcv00C0Ux+IMwIeFj+WcEwxq1kEZJ2i4zOKsY2oGCDN0yfTyXwsnouWvJjQO2lEYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U5nmwMFFbfYdA6VZvfEFu5oqdVo7VFG5jrNcFvx6PMA=;
	b=CdwCg3SP+8/FO5cCez495OoF8IEVOECt7t35pfsJjzrLsOCFPTnKaypx/cpydkaqSOMa
	 kkCDaHercFUqG/JFn8cwP7wPrpptI+KpIFWD5+PoF5oFaRrrVh/7cqfsTtKrIF23TTQaa
	 Rwr6LzkTG6OEvE0MW5e5ZUEaBVKvpkXSXRVlmhe9QexAWaQqYV9StaKWqLwGNfqDsnwsX
	 HEe6XeN0fUuLLUM+qQOYHd6WA3VjyvaiRq9SBvXvif/ZCK1XippgUFy5NaGEWfH/K1gm1
	 fSQ24CF4y/jhOgvcEfoiO7zoYzeq0tEGM9/qRM67NfodtFVPca3s7TJ70TkgH1JSZig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y81OEFWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88BF606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y81OEFWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A30491F000DD;
	Fri, 18 Dec 2026 15:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608088;
	bh=U5nmwMFFbfYdA6VZvfEFu5oqdVo7VFG5jrNcFvx6PMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y81OEFWIDzUHWGJ/QLPuCRI9/RxPSExRZZtZdKOMCW6CkyAhEWUXB2yFLCmQC53vb
	 01DWMVgDYSIWO2VCGE7Kp/S0sZScZwzqlr+jbe4TIWdMzottAD+Cym2gx34Sz9gPdG
	 FoTOl+50eY6FIr5TJmNzIzWAlF5cjeKm7/gkYwkdkv2e5FIKEpAv1VCETkEZn2u1Sr
	 bxLw+pNg/q+DpFCVAas7aIefhiBpywy3egK8fYvwNrmpes38VmClS07KYSaFFoy1/b
	 tKwWQNxQZpuiLKSJuXp8NuWeBMJanNapX43Q3pVvgFnUTeD2oPm4ojRAwNt1iPuHst
	 VYD1Wwomu4bBg==
Message-ID: <sashiko-outbox-278044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/20] hwmon: (pmbus/max20751) Unconditionally reference
 of_device_id array
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <2ae9f7d56c598661367e9af104704591ce0d6c75.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <2ae9f7d56c598661367e9af104704591ce0d6c75.1797606280.git.u.kleine-koenig@baylibre.com>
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
Date: Fri, 18 Dec 2026 15:34:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: commit message references stale rebased commit SHA
  bbb8f767c345
--

commit 3de37bbeb756a86a362c690ff4c3d54c5d4b56f8
Author: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>

hwmon: (pmbus/max20751) Unconditionally reference of_device_id array

This commit drops of_match_ptr() around max20751_of_match in
max20751_driver so the OF device ID table is always referenced.

> Commit bbb8f767c345 ("hwmon: (max20751): Add OF device ID table") added

[Severity: Low]
Should this reference 517ea86ac675 ("hwmon: (max20751): Add OF device ID
table") instead?  Commit bbb8f767c345 ("hwmon: (max20751): Add OF device
ID table") is from a rebased branch and is not in the ancestry of this
tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797606280.gi=
t.u.kleine-koenig@baylibre.com?part=3D3
