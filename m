Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627088;
	b=fyMyj0DTHwKE9sbBrpXhUGj1udxh8el33LOMiecNH9YHZcoOf6uTACqK7AH4Fjdgqs6s
	 FqXgUzpWtY1TSVsSuBiGxGO55NTa0jGINkFWzs6zGP9/Yi+fg73LDXxM5L1VXgX1S9j7P
	 CafvEEMOLlVr134BWJtArAW9oU+8MTseB4vD8y7m9djtCvWRmE8GmAZ4pQtJD/2vi3Fvu
	 JR/IiCzVAXItuIwmeg+YhCTyZfPAbXnq0Uf2O8WaJzkEvAwqy+d57Lxl8KapY7vu08gT/
	 nqxyYmjOryajUpO7fW5nSHbcTIICjNe/VdvuuLUfl0Kxa6iYeufmBQ2P4WGfXZOwjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4WuAPbtK1LvPleM5KT/60m8ux3qdCVVmXfSxF/HFVNQ=;
	b=jbHhffQ0QillDK0W3VaX0m2gWR7QdI6BPwtSv+000vM++58qM81j+z/GZZ3uLZixL+aa
	 YP2Ep42dwGDHcekreWFwi615IjEcomoFrjxgvo6rDErbh5VKNeJQidbQoWdLAWHF0ofNA
	 NVZma2FQ/SnseQ+X0FgzoY7VctBg6Qb7jY8tLJ3SsMK/p/d5Xx03TQPMs/udmffK4lZi7
	 uNHtojcz44zBjvNcN+KDAC/F+9UZnNIds7Xs2ny+xEAds6ktieW3yD574Bvo1oHPw6Ia2
	 cqPmgg1FE48mUOcW7ozxqr8/WDfkdvDP6/p///4YeXKV/klv8QLAYbJXHymzCpD5Z5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oi80bnBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56835606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 07:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oi80bnBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF1E1F0093B;
	Mon,  7 Dec 2026 07:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627088;
	bh=4WuAPbtK1LvPleM5KT/60m8ux3qdCVVmXfSxF/HFVNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oi80bnBnqud2l9fiHuzGv6OtEjXfI0WuHBrNV1lTUAK9cwo8OxCKqBF7jDLd8QUBs
	 jFvMYJgS2rIwAfiYUQ6Jy/fhJ7L2JIs86CV813V4rhpfugNA/9Aa1869h1KIFTpgPg
	 WMbEyx3yFmVJHf0ehWAx917kcrTGOdkD0idO+OVFk3rXtip1jDUGwOZcDCppxiriR7
	 WAZP1p/TydECiFBawbxFSEsqJeEH089h1qWUllg0tRnBlqcFwyUtLRcjgq7cGlr8vp
	 XJl82g9RyjD3sCIjf2wBaQ50cTpTm6Bu7G4e14oOEf4CU6g9ZZeLFSJs2pV/W4N0Bk
	 Gz+VZWLMbSE7w==
Message-ID: <sashiko-outbox-253443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] platform/x86: dasharo-acpi: Add fan control
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RmlsaXAgR2/FgmHFmw==?= <filip.golas@3mdeb.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207064819.1981211-1-filip.golas@3mdeb.com>
References: <20261207064819.1981211-1-filip.golas@3mdeb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:04:47 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("platform/x86: dasharo-acpi: Add EC fan curve support"): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207064819.1981=
211-1-filip.golas@3mdeb.com
