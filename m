Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259923;
	b=g+ne05I47V7p1BlKDQ0K4OHwK2Fyne7/vzMMVAedYVqH0Zrhg0HBgddjXcYbnEQazSxd
	 6np//l3XbSLj7pmlPlMTBwy0nOigh3yEHPhgilO6b85TlNaZF2Iwgo+k7DI1rFsMLlKXj
	 z0kEpDouyUetCzDnp4C2uO7vRoaqJ84Vs4jcQOwpGz+SrZ6DEFdH8OPtMz5zRPI4rRCIo
	 UFR8hjf9ZEZ4WtVmX2p0S1/nbXy4gYRQ9QqBWkUmhMqxFhoJmuOqElPPy3WIrn5AgGYbE
	 p0+LE/aEu5CnhDMlRGfaGrcnhvoYxx1RMJJ3YgzXoupn7EpsCR5ivfsszTtTVztaHQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259923;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zDFTYQAGcEmI+Us+eAvHaQbi+4CYdAuVRyBJuaFJLe8=;
	b=QxHh4BQHaT4lQP/q31Ng4YdGGTUsRoOglfFsLeZ3NyycvfYgm5YppyLn67ouydQuQLdQ
	 1iE76vu9Hji/jbjp3tt1Atcl2d0Oshc6WgGByaycMw+Dh5W6gJRMm1z8emTBmFEetjbTO
	 kVoEd9l+MIeyyHZ5yTGNYBqbe88PRKpuf010hcEnbGvY5qlr9WPwuxqmWX4CzYaxPd9r9
	 6ynp5h/bsRG6pPcnqPuqOKMAHT5ohcA6K66pD18SarF8J+dbllUjbmD53BOAE4B019GXv
	 Yey0R5Yo+IWr+NncITUNoz/B1JBG/1XnoMFxn672VRIYO+QWjkuFNpNrZNtaAQZ4XAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVcnm7AE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7288606A33A;
	Mon, 14 Dec 2026 14:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVcnm7AE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123041F00936;
	Mon, 14 Dec 2026 14:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259923;
	bh=zDFTYQAGcEmI+Us+eAvHaQbi+4CYdAuVRyBJuaFJLe8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVcnm7AE1LePZLRk7YI7AHiHYI13/++R1O1u6AVfeOqBbqVMsbjKcAC52ax8hkCIE
	 wh0KVUzgCLUYN5JcaFllux//Xg5PBruHp4LdkkwbgwTyhyVJ4EQL3z3sycCNHU6iMv
	 VxdH0Nd6fc6K7K+SNKqLDaQJtNQkzI3BK/W3UwCkbJ4CTKjUIR2WPT+mYlplLCC1+Y
	 ySnoQF0pfgLX6wjqTBNiOhxgnkzIfVGhQnhZXYS278ErLMGITUWemL9xB6IUUHHUk8
	 QwUoEa+hXrCb6bsvdNd/up+ZXlnSPj0Bn2PQp/MnjnB0IOnwZmOx8qS38QYAPPMYFk
	 pFd5qA7Z+etoQ==
Message-ID: <sashiko-outbox-268777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] docs: hwmon: lm25066: Document the LM5066H1 and
 LM5066H2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-10-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
 <20261214-lm5066h-support-v1-10-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:52:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs: hwmon: lm25066: debugfs write format misdocumented as hex
--

commit 9774d6c2e69d5f423d811d0dc5878523fae02fa2
Author: Julien Panis (TI) <jpanis@baylibre.com>

docs: hwmon: lm25066: Document the LM5066H1 and LM5066H2

This commit documents LM5066H1 and LM5066H2 support in
Documentation/hwmon/lm25066.rst, covering the CL pin current limit default,
additional sysfs attributes, and LM5066Hx debugfs entries.

> diff --git a/Documentation/hwmon/lm25066.rst b/Documentation/hwmon/lm2506=
6.rst
> index a2098eb240904..31720ff1cf26f 100644
> --- a/Documentation/hwmon/lm25066.rst
> +++ b/Documentation/hwmon/lm25066.rst

[ ... ]

> @@ -137,3 +159,80 @@ temp1_crit		Critical high temperature.

[ ... ]

> +Debugfs entries
> +---------------
> +
> +For the LM5066Hx, the manufacturer specific status, configuration and ac=
tion
> +commands which have no hwmon equivalent are available below the debugfs
> +directory of the device. Register values are read and written in hexadec=
imal,
> +action commands execute on any value written to them, and block reads are
> +dumped as space separated hexadecimal bytes.

[Severity: Low]
Does this accurately describe how writes to the register and action debugfs
files are parsed?

lm5066h_debugfs_byte_ops, lm5066h_debugfs_word_ops, and
lm5066h_debugfs_action_ops use DEFINE_DEBUGFS_ATTRIBUTE(), which parses
writes via simple_attr_write_xsigned() -> kstrtoull(..., 0, &val).  With
base 0, an unprefixed value like 10 writes decimal 10 (0x0a), not 0x10.

For the same reason, writing non-numeric text to an action file fails with
-EINVAL rather than executing the command.  Should this note that register
writes use base-0 parsing (requiring a 0x prefix for hex) and action
commands require a valid unsigned integer?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com?part=3D10
