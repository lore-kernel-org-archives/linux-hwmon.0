Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847004;
	b=xHRP/VQM2G4bwJhOK/e9r+Dua2D7Lz/mcB7CH2PQLom6hifeIRSoBs8G6BV1KS7qB6tO
	 QbR6q2uulLntekTKO0QTt7MxCrIo7fSSzwzifPBK9GUA7Eckzs6TwFjV2QnVOK/xWxKvj
	 OnYP4dj9v+ZCGjtqVwTE915fP4Iydd6Ggcf6Xhl8pHVcM/P4R8z8u/Sk4TIpMn1/JDHgY
	 1DQ4Lc/Jdj/4pO7OqMtjpcpApTsJHPpl8mQTfhYRVsBYhLOj0vc70ah3WCyTB+A0EMlja
	 E62sLzYEsuy8R8IEs/jI9dKWxORytIoFVbhdFkqzk8Pjb+VEwu/1ToantqE3Q3dCowg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5vZrn6OvsyiLTg9i6OT5/pNmPRlNtFHuunt8EUvdgkI=;
	b=rNe/c9Ynntih2Nzt1jHgz4MVJEU8Jjd4voxRCaYpxLzE2uIOXAH4cLzOJlY+U+6BTxW1
	 P+FgpP9hveyyOWfDMGB2LwNTqGh7z/qIFeK63x7vWW9jxl+cEUS3J08/3v8TgA8EbFtRH
	 LfItGOo5RC2qv4h5GBOaIuxnVat2i0q6lriwQFo6s1DUpSxhf7e7ocCtN3FQMDFxWeyZM
	 78aCM3ALn4u8rzNNTrDjqEtWMzNYF/Niellgy2eFcBd+lzw1X2131R3R6wabrfWtW2zmC
	 Gxm5xlFlCMkXP76IOkEyHm7T0I3eAq2AIq0tJ8dcGfxG4JRAaKrZlFtP9DNib78OuQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dJALCre/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F98606A337
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJALCre/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C151D1F000D9;
	Mon, 21 Dec 2026 09:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847003;
	bh=5vZrn6OvsyiLTg9i6OT5/pNmPRlNtFHuunt8EUvdgkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJALCre/bDMmfgJCiRDBM9Y3jXpMaPZQWZPjvm8KWjVmD/U00kq1TamnnDr3nAI/f
	 MgbohvEk4eIvuB26M4QKMLn42/UCKko+6unCF3d28+vJ+8aI1kvR0nXpbmeAL4cILA
	 saWqRfB8SmG2himqRFcWmiA0IS1KvFbd8+71Xa5yFoVFz5t0NEEYIXZod/rvlZBccF
	 a3+0T/OPubVf3Qgnlxkal4MIrLtLmK3V0VJbcxxPX34cpVanIENzXEjY3Dr7wI9rPB
	 k2EUh8Rigfe40FZhdThI+xpEGOCtiGkjp0zF0uTq+cLu6WVG9EZGnMALYIIAasFTx8
	 AjdrT0kc5oQMQ==
Message-ID: <sashiko-outbox-281386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] hwmon: (it87) Add IT8696E support, MMIO, and fan
 control fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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
Date: Mon, 21 Dec 2026 09:56:43 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-3, 7, and 9: no issues found.
- Patch 4 ("hwmon: (it87) Fix in5 and in6 high limits on IT8696E"): 2
  potential issues (2 Low)
- Patch 5 ("hwmon: (it87) Add MMIO support for IT8696E"): 1 potential
  issue (1 Medium)
- Patch 6 ("hwmon: (it87) Take ACPI global lock on resource conf..."): 2
  potential issues (2 Medium)
- Patch 8 ("hwmon: (it87) Enable low limits of temp1 to temp4 on..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 4-6 and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092829.1053=
733-1-brian@bmak.me
