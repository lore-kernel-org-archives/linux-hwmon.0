Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400813;
	b=460QIrv9NcETIOcLZ8SPzoD94eatqVK4BWj9ljJTo805dC5HpZjLggySpBEqpSRUMe4B
	 qz/llMCyT5qrpatDYBO1GHewb4TklPAEPv3QJfzrTMFlRJrZnuYnA0eaQ0MFZD8klCzDe
	 61ZGSHeriCQhnjIzVo+jVicO+wN6CxN3feTCAGBvKuK/oGtiQaCKq0C9DoqnuEZ3O4bhX
	 jBymaNKWt+V9WXf9++0ogcv/tlkXYCPI8fWTJBnWMU5BVsQGFEEhTOWX8wakngzbW+BXe
	 tVC7oJ9i/mbTlnOXJvgWVm0YQfBqmKsPLmNch5xQ/14YKNDASAtOqirzryAMZc9VPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wWQUIcwVv7RCD8jYo4micQN9/dtJ50KnkPq9T3QU3hs=;
	b=xs/8TmzESkp9To8aztdluq07/thZv7FuH7+A+bieIx65PdRsIP98tZD/KvyK7+4Nxy0Y
	 OWkp8e9pahccCP359SpJGA9gkKWgytXc9hjy1397faR3XV3BhHGCnO+g+nFejzgyph4Yd
	 +fMKgHiVTGiZwl/DWAwuqViKloIC3z7+64bGApBCns9M/eZ9ZZ5rB7iTy5MbOCNC6MiLd
	 ZGrf1Jitbdb6lhjhw+2w06Q4gROwSScRpqOzPBktONvdrEjpLy7/SuWnwdJ8clS4Ph0NJ
	 qJi5d9ZqpzD1XXd9JsmZ1EDgN09XCcJasWIdOvm0ol+5whwCItwfYQCdnmjYjnkb+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPm76i7e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7131606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bPm76i7e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FAD01F00936;
	Wed, 16 Dec 2026 06:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400812;
	bh=wWQUIcwVv7RCD8jYo4micQN9/dtJ50KnkPq9T3QU3hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bPm76i7e+QH+HqXMHj+2fxxZ/OpfOEQ+z2GiNxtAT61bxGn/P8yK6ROndB5IBnkBe
	 Xc10Y62lJbstPzMfcW8VReoXvXoBA+PPW0nK2jDvQdu4TGcyt94oPl2eQjv1rN5L7i
	 0gyEqWnv2hsojXJddFCd+ECO3O3MhKdLtFrrE/jd3WeEFRTWkKLL96ozpTTUjeMYYk
	 ItJ3S3+M32P+3BQ6TFepxI8LFTwMCLO1wTEkk8jqpa3VPyaxuOzRK1CmHOf+sf/kmi
	 EVG/prYvDnaKM1qjqwBu13jOf7zyZX2wLcGnyWPWcQXrl1KmGFs3IHi91jpsUAqau0
	 WeOREvjQnXaHg==
Message-ID: <sashiko-outbox-272234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/5] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216053053.22756-1-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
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
Date: Wed, 16 Dec 2026 06:00:12 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("platform/x86: huawei-wmi: reorder probe and error cl..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053053.2275=
6-1-denis@mfthesun.ru
