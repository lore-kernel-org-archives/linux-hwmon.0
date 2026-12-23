Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798029793;
	b=uD0jqOFHGugvIi32ffv6hb5HxV6qSY0YzrB7g4F6CaolHig4II1L9dlp+KzohUUHvM7e
	 0IS7zZltqY3RkJuZ3W6YA7Dnd329bVF7qbchkLj2HLxwUQmoO0v2ajRGjXnlFn5gBSurH
	 cR6qalMw9EekysmqeTIYjT3veLG1f2mCxqwzVk2dDPaaEDTGtzuRXlLDJK+CUs/aaQDj/
	 9d7wcaPqXpj7UYE81c4/eU0hUsX0s6HUoagZYQSS4FWgHkkr04H/6DL38Ggt7+5y5NV40
	 t3PH64NbB7XrxhMjgko8QnvhlqpKoX7me6TumQ4BBG8UemVzcfW7D6kfyFucYDPwmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798029793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lPvtQNIQpMszjBudE7n+wk9S1moRQ/0DPPEUF7fodlY=;
	b=jhp+oBiqiZcB662ekFY2vuvFeoDE1odRvw5tX6R1t9IZugNZ4catsLeQdW5kUvFtY9Sq
	 Ca2XvITZR3xE37J3U9PX/pCiyUNQX5Z3YvpPQKEgOSfC3Q7JfxGS0OdfDnhQXE4ZqxIWL
	 bE8+V37tBOPC1eV2VWof+pvuKPebiYvp39tAy7FkvMf8USKZke5tO5yOFJGU9gNvqrmPB
	 g/WsUvi3kYAZgCGE/1rnVdseHZYXec4ckhLvos3i70ADqOvOMUKupDwkxB2gyxVppMB46
	 KFQX08ne3YiBvoBxX1CTR3asKTIn0ytHbSZjONloM3wcZgmb64PIHcMS6Onq+d4KFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU1Ixpmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA469606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 12:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU1Ixpmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11601F000DA;
	Wed, 23 Dec 2026 12:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798029793;
	bh=lPvtQNIQpMszjBudE7n+wk9S1moRQ/0DPPEUF7fodlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VU1Ixpmpv+/RhXOxjnfYS7uCUo9emfuEbySxL8Hq1L++OEr+QbOsjRTNbh7pBVJw9
	 KNhOu8p6yThwEZMlq6WF73liZYSK7khYl8aaIiLAHePVvBcFZmYHjgnQ+XMLJDsITu
	 NKRZ/ry138VYtAljEyIpVvCoq6Ooo7auDSWclMGsDQ02xucXfQC9rVXuWTbBEspu3c
	 iAfvB6YI24twvGkLn2ClWeYoo8PbPWEOYIwicpFhb8HenM9ZC7bUd19VNCvscNs+Hg
	 yNVGHWqbUGc+shTsTR26sV/B9QNyzks2AGIjb1psQ771XV0QdB0jQCTSvp1PY7R7Bv
	 JVsbL0IFNHKKw==
Message-ID: <sashiko-outbox-286131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch,
 radar and cooling device fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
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
Date: Wed, 23 Dec 2026 12:43:13 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 3, 4, and 6: no issues found.
- Patch 1 ("wifi: ath11k: report radar hits during a channel switch"): 8
  potential issues (6 Medium, 2 Low)
- Patch 2 ("wifi: ath12k: report radar hits during a channel switch"): 9
  potential issues (7 Medium, 2 Low)
- Patch 5 ("wifi: ath11k: do not send the old beacon on the new..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 7 ("wifi: ath12k: keep the vdev up when the width change..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 5,
and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798010044.gi=
t.julius@bairaktaris.de
